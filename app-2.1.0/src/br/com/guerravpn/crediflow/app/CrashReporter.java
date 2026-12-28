package br.com.guerravpn.crediflow.app;

import android.content.Context;
import android.os.Build;

import org.json.JSONObject;

import java.io.PrintWriter;
import java.io.StringWriter;

/** Grava crash local e envia após login (client-crash-report). */
public final class CrashReporter {
    private static Context appCtx;

    public static void install(Context ctx) {
        appCtx = ctx.getApplicationContext();
        Thread.UncaughtExceptionHandler prev = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler((t, e) -> {
            try {
                StringWriter sw = new StringWriter();
                e.printStackTrace(new PrintWriter(sw));
                JSONObject o = new JSONObject()
                        .put("app_version", Api.VERSION_NAME)
                        .put("build_code", Api.VERSION_CODE)
                        .put("device_model", Build.MODEL)
                        .put("android_version", Build.VERSION.RELEASE)
                        .put("thread_name", t.getName())
                        .put("exception_type", e.getClass().getName())
                        .put("exception_message", e.getMessage() == null ? JSONObject.NULL : e.getMessage())
                        .put("stack_trace", sw.toString());
                Api.prefs().edit().putString("pending_crash_report", o.toString()).commit();
            } catch (Exception ignored) {}
            if (prev != null) prev.uncaughtException(t, e);
        });
    }

    public static void flush(Context ctx) {
        new Thread(() -> {
            try {
                String pending = Api.prefs().getString("pending_crash_report", "");
                if (pending.isEmpty() || !Api.loggedIn()) return;
                for (int i = 0; i < 15; i++) {
                    Api.Resp r = Api.post("/functions/v1/client-crash-report",
                            new JSONObject(pending), true);
                    if (r.ok()) {
                        Api.prefs().edit().remove("pending_crash_report").apply();
                        return;
                    }
                    Thread.sleep(2000);
                }
            } catch (Exception ignored) {}
        }).start();
    }
}
