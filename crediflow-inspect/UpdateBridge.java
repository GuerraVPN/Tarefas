package br.com.guerravpn.crediflow;

import android.app.Activity;
import android.app.DownloadManager;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.StatFs;
import android.provider.Settings;
import android.webkit.JavascriptInterface;
import android.webkit.WebView;

import java.io.File;
import java.io.InputStream;
import java.security.MessageDigest;

/**
 * 2.0.1: atualização dentro do app, sem abrir o Chrome.
 *
 * A tela de atualização (WebView) chama download(url, sha256, size) pela
 * ponte JS "CrediFlowUpdate". O APK baixa pelo DownloadManager do Android,
 * a barrinha de progresso da página é atualizada via evaluateJavascript e,
 * ao chegar em 100% com o SHA-256 conferindo com o manifesto, o instalador
 * do Android é chamado. SHA divergente não instala.
 *
 * Fonte compilada para smali (UpdateBridge*.smali nesta pasta) — o patch
 * copia os .smali para dentro do APK. Não editar os .smali à mão.
 */
public class UpdateBridge {
    private static final String APK_MIME = "application/vnd.android.package-archive";
    private static final String APK_NAME = "CrediFlow-update.apk";

    private final Activity activity;
    private final WebView webView;

    private static String pendingUrl;
    private static String pendingSha;
    private static long pendingSize;
    private static boolean downloading;

    public UpdateBridge(Activity activity, WebView webView) {
        this.activity = activity;
        this.webView = webView;
    }

    @JavascriptInterface
    public void download(String url, String sha256, String size) {
        long parsed = 0;
        try {
            parsed = Long.parseLong(size == null ? "0" : size.trim());
        } catch (Exception ignored) {
        }
        synchronized (UpdateBridge.class) {
            if (downloading) {
                return;
            }
            pendingUrl = url;
            pendingSha = sha256 == null ? "" : sha256.trim();
            pendingSize = parsed;
        }
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                start();
            }
        });
    }

    /** Ao voltar da tela de autorização de instalação, retoma o fluxo. */
    public static void onResume(Activity activity, WebView webView) {
        synchronized (UpdateBridge.class) {
            if (pendingUrl == null || downloading || webView == null) {
                return;
            }
        }
        if (canInstall(activity)) {
            new UpdateBridge(activity, webView).start();
        }
    }

    private static boolean canInstall(Activity activity) {
        return Build.VERSION.SDK_INT < 26
                || activity.getPackageManager().canRequestPackageInstalls();
    }

    private void start() {
        final String url;
        final long size;
        synchronized (UpdateBridge.class) {
            if (downloading || pendingUrl == null) {
                return;
            }
            url = pendingUrl;
            size = pendingSize;
        }
        try {
            if (!canInstall(activity)) {
                jsStatus("Autorize o CrediFlow a instalar aplicativos e volte para esta tela. "
                        + "O download continua sozinho.");
                Intent settings = new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                        Uri.parse("package:" + activity.getPackageName()));
                try {
                    activity.startActivity(settings);
                } catch (Exception e) {
                    activity.startActivity(new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES));
                }
                return;
            }

            File dir = activity.getExternalFilesDir(null);
            if (dir == null) {
                jsError("Não foi possível preparar o download neste aparelho.");
                return;
            }
            if (size > 0) {
                long available = new StatFs(dir.getAbsolutePath()).getAvailableBytes();
                if (available < size + 1024 * 1024) {
                    jsError("Espaço insuficiente para baixar a atualização. "
                            + "Libere espaço e toque em tentar de novo.");
                    return;
                }
            }
            File old = new File(dir, APK_NAME);
            if (old.exists()) {
                old.delete();
            }

            DownloadManager dm = (DownloadManager) activity.getSystemService(Context.DOWNLOAD_SERVICE);
            if (dm == null) {
                jsError("Não foi possível iniciar o download neste aparelho.");
                return;
            }
            DownloadManager.Request request = new DownloadManager.Request(Uri.parse(url));
            request.setTitle("CrediFlow");
            request.setDescription("Baixando atualização");
            request.setMimeType(APK_MIME);
            request.setNotificationVisibility(
                    DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
            request.setDestinationInExternalFilesDir(activity, null, APK_NAME);
            final long id = dm.enqueue(request);
            synchronized (UpdateBridge.class) {
                downloading = true;
            }
            jsProgress(0);
            new Thread(new Runnable() {
                @Override
                public void run() {
                    poll(dm, id);
                }
            }).start();
        } catch (Exception e) {
            synchronized (UpdateBridge.class) {
                downloading = false;
            }
            jsError("Não foi possível iniciar o download. Verifique a internet e tente de novo.");
        }
    }

    private void poll(DownloadManager dm, long id) {
        int lastPct = -1;
        try {
            for (int i = 0; i < 2000; i++) {
                Cursor cursor = dm.query(new DownloadManager.Query().setFilterById(id));
                if (cursor == null || !cursor.moveToFirst()) {
                    if (cursor != null) {
                        cursor.close();
                    }
                    fail("O download foi interrompido. Toque em tentar de novo.");
                    return;
                }
                int status = cursor.getInt(
                        cursor.getColumnIndexOrThrow(DownloadManager.COLUMN_STATUS));
                long downloaded = cursor.getLong(
                        cursor.getColumnIndexOrThrow(DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR));
                long total = cursor.getLong(
                        cursor.getColumnIndexOrThrow(DownloadManager.COLUMN_TOTAL_SIZE_BYTES));
                int reason = cursor.getInt(
                        cursor.getColumnIndexOrThrow(DownloadManager.COLUMN_REASON));
                cursor.close();

                if (status == DownloadManager.STATUS_SUCCESSFUL) {
                    finish(dm, id);
                    return;
                }
                if (status == DownloadManager.STATUS_FAILED) {
                    if (reason == DownloadManager.ERROR_INSUFFICIENT_SPACE) {
                        fail("Espaço insuficiente para baixar a atualização. "
                                + "Libere espaço e toque em tentar de novo.");
                    } else {
                        fail("O download falhou. Verifique a internet e toque em tentar de novo.");
                    }
                    return;
                }
                if (total <= 0) {
                    synchronized (UpdateBridge.class) {
                        total = pendingSize;
                    }
                }
                if (total > 0) {
                    int pct = (int) Math.min(99, downloaded * 100 / total);
                    if (pct != lastPct) {
                        lastPct = pct;
                        jsProgress(pct);
                    }
                }
                Thread.sleep(300);
            }
            fail("O download demorou demais e foi interrompido. Toque em tentar de novo.");
        } catch (Exception e) {
            fail("O download foi interrompido. Toque em tentar de novo.");
        }
    }

    private void finish(DownloadManager dm, long id) {
        try {
            Uri uri = dm.getUriForDownloadedFile(id);
            if (uri == null) {
                fail("O arquivo baixado não foi encontrado. Toque em tentar de novo.");
                return;
            }
            String expected;
            synchronized (UpdateBridge.class) {
                expected = pendingSha;
            }
            if (expected != null && !expected.isEmpty()) {
                String actual = sha256(uri);
                if (actual == null || !actual.equalsIgnoreCase(expected)) {
                    dm.remove(id);
                    fail("O arquivo baixado não confere com o manifesto e não será instalado. "
                            + "Toque em tentar de novo.");
                    return;
                }
            }
            jsProgress(100);
            jsStatus("Download concluído. Abrindo o instalador…");
            Intent install = new Intent(Intent.ACTION_VIEW);
            install.setDataAndType(uri, APK_MIME);
            install.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION
                    | Intent.FLAG_ACTIVITY_NEW_TASK);
            synchronized (UpdateBridge.class) {
                downloading = false;
                pendingUrl = null;
                pendingSha = null;
                pendingSize = 0;
            }
            activity.startActivity(install);
        } catch (Exception e) {
            fail("Não foi possível abrir o instalador. Toque em tentar de novo.");
        }
    }

    private String sha256(Uri uri) {
        InputStream in = null;
        try {
            in = activity.getContentResolver().openInputStream(uri);
            if (in == null) {
                return null;
            }
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] buffer = new byte[8192];
            int read;
            while ((read = in.read(buffer)) > 0) {
                digest.update(buffer, 0, read);
            }
            StringBuilder hex = new StringBuilder();
            for (byte b : digest.digest()) {
                hex.append(String.format("%02x", b & 0xff));
            }
            return hex.toString();
        } catch (Exception e) {
            return null;
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Exception ignored) {
                }
            }
        }
    }

    private void fail(String message) {
        synchronized (UpdateBridge.class) {
            downloading = false;
        }
        jsError(message);
    }

    private void jsProgress(final int pct) {
        js("window.__cfProgress&&window.__cfProgress(" + pct + ")");
    }

    private void jsError(String message) {
        js("window.__cfError&&window.__cfError('" + escape(message) + "')");
    }

    private void jsStatus(String message) {
        js("window.__cfStatus&&window.__cfStatus('" + escape(message) + "')");
    }

    private void js(final String script) {
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    webView.evaluateJavascript(script, null);
                } catch (Exception ignored) {
                }
            }
        });
    }

    private static String escape(String s) {
        return s.replace("\\", "\\\\").replace("'", "\\'")
                .replace("\n", " ").replace("\r", " ");
    }
}
