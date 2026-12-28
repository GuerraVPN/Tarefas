package br.com.guerravpn.crediflow.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DatePickerDialog;
import android.app.DownloadManager;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Outline;
import android.view.ViewOutlineProvider;
import android.widget.ImageView;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.OpenableColumns;
import android.provider.Settings;
import android.text.InputType;
import android.util.Base64;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.net.URL;
import java.io.InputStream;
import java.net.URLEncoder;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** CrediFlow 2.1.0 — app refeito do zero (fonte própria, sem patch no base). */
public class MainActivity extends Activity {
    Ui ui;
    final ExecutorService io = Executors.newCachedThreadPool();
    final Handler main = new Handler(Looper.getMainLooper());

    // estado cliente
    JSONObject profile = new JSONObject(), creditLimit = new JSONObject();
    JSONArray loans = new JSONArray();
    String clientMessage = null; int minimumVersion = 0;
    int clientTab = 0;
    // payoff
    List<String> payoffLoanIds = new ArrayList<>();
    double payoffAmount = 0, partialAmount = 0;
    String pendingProofAction = null; // "payoff" | "doc:identity_front" ...
    // update
    long downloadId = -1; String expectedSha = null;

    static final String SUPPORT_WHATS = "5555920028349";
    static final int REQ_FILE = 204;

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        ui = new Ui(this);
        Api.init(this);
        CrashReporter.install(this);
        CrashReporter.flush(this);
        Notify.schedule(this);
        if (Api.loggedIn()) {
            io.execute(() -> Notify.check(this));
            if (!routeFromIntent(getIntent())) {
                if (Api.isAdmin()) AdminScreens.show(this, 0); else showClient(0);
            }
            askNotificationsOnce();
        } else showWelcome();
    }

    @Override protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        if (Api.loggedIn()) routeFromIntent(intent);
    }
    boolean routeFromIntent(Intent intent) {
        String open = intent != null ? intent.getStringExtra(Notify.EXTRA_OPEN) : null;
        if (open == null) return false;
        switch (open) {
            case "admin_solicitacoes": AdminScreens.solicitacoes(this); return true;
            case "admin_comprovantes": AdminScreens.show(this, 1); return true;
            case "admin_cobrar": AdminScreens.quemCobrar(this); return true;
            case "client_home": showClient(0); return true;
            default: return false;
        }
    }
    void askNotificationsOnce() {
        if (Build.VERSION.SDK_INT < 33) return;
        if (checkSelfPermission("android.permission.POST_NOTIFICATIONS")
                == android.content.pm.PackageManager.PERMISSION_GRANTED) return;
        if (Api.prefs().getBoolean("notify_asked", false)) return;
        Api.prefs().edit().putBoolean("notify_asked", true).apply();
        new AlertDialog.Builder(this).setTitle("Avisos do CrediFlow")
                .setMessage("Podemos avisar neste celular sobre solicitações, comprovantes "
                        + "e vencimentos chegando? Você pode mudar depois no perfil.")
                .setNegativeButton("Agora não", null)
                .setPositiveButton("Permitir", (d, w) ->
                        requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 210))
                .show();
    }

    // ---------- utilidades ----------
    interface Task { void run() throws Exception; }
    void bg(Task t) { io.execute(() -> { try { t.run(); } catch (Exception e) { toast(Api.friendly(e.getMessage())); } }); }
    void uiRun(Runnable r) { main.post(r); }
    void toast(String s) { uiRun(() -> Toast.makeText(this, s, Toast.LENGTH_LONG).show()); }
    void dialog(String title, String msg) {
        uiRun(() -> new AlertDialog.Builder(this).setTitle(title).setMessage(msg)
                .setPositiveButton("OK", null).show());
    }
    void confirm(String title, String msg, Runnable yes) {
        new AlertDialog.Builder(this).setTitle(title).setMessage(msg)
                .setNegativeButton("Cancelar", null)
                .setPositiveButton("Confirmar", (d, w) -> yes.run()).show();
    }
    LinearLayout page(boolean dark, int padH) {
        LinearLayout c = ui.col();
        ui.pad(c, padH, 20, padH, 84);
        return c;
    }
    void setScreen(LinearLayout content, LinearLayout tabBar, boolean dark) {
        setContentView(ui.shell(content, tabBar, dark));
    }
    LinearLayout clientBar(int active) {
        return ui.tabBar(new String[]{"Início", "Empréstimos", "Simular", "Perfil"},
                new String[]{"⌂", "▤", "◈", "◉"}, active, false, i -> showClient(i));
    }
    void openWhats(String text) {
        try {
            String url = "https://wa.me/" + SUPPORT_WHATS + "?text=" + URLEncoder.encode(text, "UTF-8");
            startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)));
        } catch (Exception e) { toast("Não foi possível abrir o WhatsApp."); }
    }
    void openWhatsNumber(String phone, String text) {
        try {
            String num = phone.replaceAll("\\D", "");
            if (num.length() <= 11) num = "55" + num;
            String url = "https://wa.me/" + num + "?text=" + URLEncoder.encode(text, "UTF-8");
            startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)));
        } catch (Exception e) { toast("Não foi possível abrir o WhatsApp."); }
    }
    void copy(String label, String value) {
        ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
        cm.setPrimaryClip(ClipData.newPlainText(label, value));
        toast("Copiado.");
    }
    LinearLayout header(String greeting, String name, boolean withAvatar) {
        LinearLayout h = ui.col();
        h.setBackground(ui.headerBg());
        ui.pad(h, 16, 20, 16, 26);
        LinearLayout top = ui.row();
        top.addView(ui.logo(true, 20));
        View sp = new View(this);
        LinearLayout.LayoutParams spp = ui.lp(0, 1); spp.weight = 1; sp.setLayoutParams(spp);
        top.addView(sp);
        if (withAvatar) top.addView(avatarView(name, 44));
        h.addView(top);
        if (greeting != null) {
            TextView g = ui.text(greeting, 28, Color.WHITE, true);
            g.setLayoutParams(ui.lpM(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, 0, 18, 0, 2));
            h.addView(g);
            if (name != null) h.addView(ui.body(name, true));
        }
        return h;
    }
    LinearLayout kv(String k, String v, boolean dark) {
        LinearLayout r = ui.row();
        TextView kk = ui.body(k, dark);
        LinearLayout.LayoutParams p = ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT); p.weight = 1;
        kk.setLayoutParams(p); r.addView(kk);
        r.addView(ui.text(v, 14.5f, dark ? Color.WHITE : Ui.NAVY_TEXT, true));
        r.setLayoutParams(ui.lpM(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, 0, 3, 0, 3));
        return r;
    }

    // ---------- welcome / login ----------
    void showWelcome() {
        LinearLayout c = page(true, 28);
        c.addView(ui.spacer(36));
        c.addView(ui.logo(true, 34));
        c.addView(ui.spacer(28));
        c.addView(ui.title("Bem-vindo ao CrediFlow", true));
        c.addView(ui.body("Crédito simples e rápido, direto do celular.", true));
        c.addView(ui.spacer(24));
        Button entrar = ui.primary("Entrar");
        entrar.setOnClickListener(v -> showLogin());
        c.addView(entrar);
        Button criar = ui.outline("Criar conta", true);
        criar.setOnClickListener(v -> showRegister());
        c.addView(criar);
        String pid = Api.prefs().getString("pending_id", "");
        if (!pid.isEmpty()) {
            TextView st = ui.link("Acompanhar meu cadastro", Ui.GREEN_LT);
            st.setOnClickListener(v -> showStatus());
            c.addView(st);
        }
        c.addView(ui.spacer(20));
        TextView sup = ui.link("Suporte no WhatsApp", Ui.MUTED_DARK);
        sup.setOnClickListener(v -> openWhats("Olá, preciso de ajuda com o CrediFlow."));
        c.addView(sup);
        TextView ver = ui.small("Versão " + Api.VERSION_NAME + " · build " + Api.VERSION_CODE, true);
        ver.setGravity(Gravity.CENTER);
        c.addView(ver);
        setScreen(c, null, true);
    }

    void showLogin() {
        LinearLayout c = page(true, 28);
        c.addView(ui.spacer(30));
        c.addView(ui.logo(true, 30));
        c.addView(ui.spacer(26));
        c.addView(ui.title("Bem-vindo de volta", true));
        c.addView(ui.body("Entre com seu e-mail e senha.", true));
        c.addView(ui.label("E-mail", true));
        EditText email = ui.emailInput(true);
        email.setText(Api.email);
        c.addView(email);
        c.addView(ui.label("Senha", true));
        LinearLayout prow = ui.row();
        EditText pass = ui.passInput(true);
        LinearLayout.LayoutParams pp = ui.lp(0, ui.dp(56)); pp.weight = 1; pass.setLayoutParams(pp);
        prow.addView(pass);
        TextView eye = ui.text("👁", 20, 0xFF7EA6D8, false);
        ui.pad(eye, 12, 10, 4, 10);
        eye.setOnClickListener(v -> {
            boolean showing = (pass.getInputType() & InputType.TYPE_TEXT_VARIATION_PASSWORD) == 0;
            pass.setInputType(InputType.TYPE_CLASS_TEXT | (showing
                    ? InputType.TYPE_TEXT_VARIATION_PASSWORD : InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD));
            pass.setSelection(pass.getText().length());
        });
        prow.addView(eye);
        c.addView(prow);
        TextView forgot = ui.link("Esqueci minha senha", Ui.GREEN_LT);
        forgot.setGravity(Gravity.END);
        forgot.setOnClickListener(v -> {
            dialog("Esqueci minha senha", "Fale com o suporte no WhatsApp para recuperar o acesso.");
            openWhats("Olá, esqueci minha senha do CrediFlow e preciso recuperar o acesso.");
        });
        c.addView(forgot);
        Button entrar = ui.primary("Entrar  →");
        c.addView(entrar);
        TextView criar = ui.link("Não tem conta? Criar conta", Ui.MUTED_DARK);
        criar.setOnClickListener(v -> showRegister());
        c.addView(criar);
        TextView sup = ui.link("Suporte no WhatsApp", Ui.MUTED_DARK);
        sup.setOnClickListener(v -> openWhats("Olá, preciso de ajuda para entrar no CrediFlow."));
        c.addView(sup);
        TextView ver = ui.small("Versão " + Api.VERSION_NAME, true);
        ver.setGravity(Gravity.CENTER);
        c.addView(ver);
        entrar.setOnClickListener(v -> {
            String em = email.getText().toString().trim().toLowerCase(Locale.ROOT);
            String pw = pass.getText().toString();
            if (em.isEmpty() || pw.length() < 6) { toast("Confira e-mail e senha."); return; }
            entrar.setEnabled(false); entrar.setText("Entrando…");
            bg(() -> {
                JSONObject body = new JSONObject().put("email", em).put("password", pw);
                Api.Resp r = Api.post("/auth/v1/token?grant_type=password", body, false);
                uiRun(() -> {
                    entrar.setEnabled(true); entrar.setText("Entrar  →");
                    if (r.ok()) {
                        Api.captureSession(r.object());
                        CrashReporter.flush(this);
                        Notify.schedule(this);
                        io.execute(() -> Notify.check(this));
                        askNotificationsOnce();
                        if (Api.isAdmin()) AdminScreens.show(this, 0); else showClient(0);
                    } else toast(Api.friendly(r.errorMessage()));
                });
            });
        });
        setScreen(c, null, true);
    }

    // ---------- cadastro / status / ativação ----------
    EditText field(LinearLayout c, String label, String hint, int type) {
        c.addView(ui.label(label, false));
        EditText e = ui.input(hint, false, type);
        c.addView(e);
        return e;
    }
    void showRegister() {
        LinearLayout root = ui.col();
        root.addView(header(null, null, false));
        LinearLayout c = page(false, 16);
        c.addView(ui.title("Criar conta", false));
        c.addView(ui.body("Preencha seus dados para pedir crédito. A análise é feita pela equipe.", false));
        EditText nome = field(c, "Nome completo", "Seu nome", InputType.TYPE_CLASS_TEXT);
        EditText email = field(c, "E-mail", "voce@email.com", InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_EMAIL_ADDRESS);
        EditText cpf = field(c, "CPF", "000.000.000-00", InputType.TYPE_CLASS_NUMBER);
        EditText fone = field(c, "Telefone (WhatsApp)", "(00) 90000-0000", InputType.TYPE_CLASS_PHONE);
        EditText nasc = field(c, "Data de nascimento", "AAAA-MM-DD", InputType.TYPE_CLASS_DATETIME);
        EditText rua = field(c, "Endereço", "Rua", InputType.TYPE_CLASS_TEXT);
        EditText num = field(c, "Número", "123", InputType.TYPE_CLASS_NUMBER);
        EditText comp = field(c, "Complemento", "Apto, bloco…", InputType.TYPE_CLASS_TEXT);
        EditText bairro = field(c, "Bairro", "Bairro", InputType.TYPE_CLASS_TEXT);
        EditText cidade = field(c, "Cidade", "Cidade", InputType.TYPE_CLASS_TEXT);
        EditText uf = field(c, "Estado (UF)", "RS", InputType.TYPE_CLASS_TEXT);
        EditText cep = field(c, "CEP", "00000-000", InputType.TYPE_CLASS_NUMBER);
        EditText prof = field(c, "Profissão", "Sua profissão", InputType.TYPE_CLASS_TEXT);
        EditText renda = field(c, "Renda mensal (R$)", "0,00", InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        CheckBox decl = new CheckBox(this);
        decl.setText("Declaro que as informações são verdadeiras.");
        decl.setTextColor(Ui.NAVY_TEXT);
        c.addView(decl);
        Button enviar = ui.primary("Enviar cadastro");
        c.addView(enviar);
        TextView voltar = ui.link("Já tenho conta", Ui.GREEN_TEXT);
        voltar.setOnClickListener(v -> showLogin());
        c.addView(voltar);
        root.addView(c);
        setScreen(root, null, false);
        enviar.setOnClickListener(v -> {
            if (!decl.isChecked()) { toast("Marque a declaração para continuar."); return; }
            if (nome.getText().toString().trim().isEmpty() || email.getText().toString().trim().isEmpty()) {
                toast("Preencha nome e e-mail."); return;
            }
            enviar.setEnabled(false);
            bg(() -> {
                byte[] rnd = new byte[32]; new SecureRandom().nextBytes(rnd);
                StringBuilder secret = new StringBuilder();
                for (byte by : rnd) secret.append(String.format("%02x", by));
                double inc = Fmt.parseMoney(renda.getText().toString());
                JSONObject body = new JSONObject()
                        .put("p_full_name", nome.getText().toString().trim())
                        .put("p_email", email.getText().toString().trim().toLowerCase(Locale.ROOT))
                        .put("p_cpf", cpf.getText().toString())
                        .put("p_phone", fone.getText().toString())
                        .put("p_birth_date", nasc.getText().toString())
                        .put("p_address_line", rua.getText().toString())
                        .put("p_address_number", num.getText().toString())
                        .put("p_address_complement", comp.getText().toString())
                        .put("p_neighborhood", bairro.getText().toString())
                        .put("p_city", cidade.getText().toString())
                        .put("p_state", uf.getText().toString())
                        .put("p_postal_code", cep.getText().toString())
                        .put("p_occupation", prof.getText().toString())
                        .put("p_monthly_income", Double.isNaN(inc) ? 0.0 : inc)
                        .put("p_status_secret", secret.toString());
                Api.Resp r = Api.post("/rest/v1/rpc/submit_credit_application", body, false);
                uiRun(() -> {
                    enviar.setEnabled(true);
                    if (r.ok() && r.array().length() > 0) {
                        String id = r.array().optJSONObject(0).optString("application_id", "");
                        if (id.isEmpty()) { toast("Cadastro sem identificação."); return; }
                        Api.prefs().edit().putString("pending_id", id)
                                .putString("pending_secret", secret.toString())
                                .putString("pending_email", email.getText().toString().trim().toLowerCase(Locale.ROOT)).apply();
                        dialog("Cadastro enviado", "Agora envie seus documentos e acompanhe a análise.");
                        showStatus();
                    } else toast(Api.friendly(r.errorMessage()));
                });
            });
        });
    }

    void showStatus() {
        LinearLayout root = ui.col();
        root.addView(header(null, null, false));
        LinearLayout c = page(false, 16);
        c.addView(ui.title("Meu cadastro", false));
        TextView status = ui.body("Carregando…", false);
        c.addView(status);
        LinearLayout docs = ui.col();
        c.addView(docs);
        Button refresh = ui.outline("Atualizar status", false);
        refresh.setOnClickListener(v -> showStatus());
        c.addView(refresh);
        TextView voltar = ui.link("Voltar", Ui.GREEN_TEXT);
        voltar.setOnClickListener(v -> { if (Api.loggedIn()) showClient(0); else showWelcome(); });
        c.addView(voltar);
        root.addView(c);
        setScreen(root, null, false);
        String pid = Api.prefs().getString("pending_id", "");
        String sec = Api.prefs().getString("pending_secret", "");
        if (pid.isEmpty()) { status.setText("Nenhum cadastro neste aparelho."); return; }
        bg(() -> {
            JSONObject body = new JSONObject().put("p_application_id", pid).put("p_status_secret", sec);
            Api.Resp r = Api.post("/rest/v1/rpc/check_credit_application_status", body, false);
            uiRun(() -> {
                if (!r.ok() || r.array().length() == 0) { status.setText(Api.friendly(r.errorMessage())); return; }
                JSONObject o = r.array().optJSONObject(0);
                String st = o.optString("application_status", "under_review");
                StringBuilder sb = new StringBuilder("Situação: ").append(Fmt.statusPt(st));
                if (!o.isNull("approved_limit")) sb.append("\nLimite aprovado: ").append(Fmt.money(o.optDouble("approved_limit")));
                if (o.optInt("verification_score", -1) >= 0)
                    sb.append("\nVerificação: ").append(o.optInt("verification_score")).append("/100 · ")
                            .append(o.optString("verification_level", ""));
                String note = o.optString("correction_note", "");
                if (!note.isEmpty() && !"null".equals(note)) sb.append("\nOrientação do Admin: ").append(note);
                status.setText(sb.toString());
                JSONObject ds = o.optJSONObject("document_status");
                docs.removeAllViews();
                docs.addView(ui.section("Documentos", false));
                String[][] kinds = {{"identity_front", "Documento (frente)"},
                        {"identity_back", "Documento (verso)"}, {"payslip", "Comprovante de renda"}};
                for (String[] k : kinds) {
                    String dsVal = ds != null ? ds.optString(k[0], "pendente") : "pendente";
                    LinearLayout card = ui.card(false);
                    card.addView(ui.text(k[1], 15, Ui.NAVY_TEXT, true));
                    card.addView(ui.body("Situação: " + dsVal, false));
                    Button up = ui.smallBtn("Enviar arquivo", Ui.GREEN_SOFT, Ui.GREEN_TEXT, false);
                    up.setOnClickListener(v -> pickFile("doc:" + k[0]));
                    LinearLayout rr = ui.row(); rr.addView(up); card.addView(rr);
                    docs.addView(card);
                }
                boolean ready = o.optBoolean("activation_ready", false) || "activation_sent".equals(st);
                if (ready) {
                    Button act = ui.primary("Inserir código recebido por e-mail");
                    act.setOnClickListener(v -> showActivation());
                    docs.addView(act);
                } else if ("approved".equals(st)) {
                    docs.addView(ui.body("Aguarde o Admin enviar o código de ativação por e-mail.", false));
                }
            });
        });
    }

    void showActivation() {
        LinearLayout c = page(true, 28);
        c.addView(ui.spacer(30));
        c.addView(ui.logo(true, 30));
        c.addView(ui.spacer(24));
        c.addView(ui.title("Ativar conta", true));
        c.addView(ui.body("Digite o código enviado para " +
                Api.prefs().getString("pending_email", "seu e-mail") + ".", true));
        c.addView(ui.label("Código", true));
        EditText code = ui.input("Código de 6 dígitos", true, InputType.TYPE_CLASS_NUMBER);
        c.addView(code);
        Button ok = ui.primary("Confirmar código");
        c.addView(ok);
        TextView voltar = ui.link("Voltar", Ui.MUTED_DARK);
        voltar.setOnClickListener(v -> showStatus());
        c.addView(voltar);
        setScreen(c, null, true);
        ok.setOnClickListener(v -> {
            String cod = code.getText().toString().trim();
            if (cod.length() < 6) { toast("Confira o código."); return; }
            ok.setEnabled(false);
            bg(() -> {
                JSONObject body = new JSONObject()
                        .put("email", Api.prefs().getString("pending_email", ""))
                        .put("token", cod).put("type", "email");
                Api.Resp r = Api.post("/auth/v1/verify", body, false);
                uiRun(() -> {
                    ok.setEnabled(true);
                    if (r.ok()) { Api.captureSession(r.object()); showCreatePassword(); }
                    else toast(Api.friendly(r.errorMessage()));
                });
            });
        });
    }

    void showCreatePassword() {
        LinearLayout c = page(true, 28);
        c.addView(ui.spacer(30));
        c.addView(ui.logo(true, 30));
        c.addView(ui.spacer(24));
        c.addView(ui.title("Criar senha", true));
        c.addView(ui.label("Nova senha (mínimo 8)", true));
        EditText p1 = ui.passInput(true); c.addView(p1);
        c.addView(ui.label("Confirmar senha", true));
        EditText p2 = ui.passInput(true); c.addView(p2);
        Button ok = ui.primary("Salvar e entrar");
        c.addView(ok);
        setScreen(c, null, true);
        ok.setOnClickListener(v -> {
            String a = p1.getText().toString(), b = p2.getText().toString();
            if (a.length() < 8 || !a.equals(b)) { toast("Senha com mínimo de 8 e igual nos dois campos."); return; }
            ok.setEnabled(false);
            bg(() -> {
                Api.Resp r = Api.put("/auth/v1/user", new JSONObject().put("password", a), true);
                if (r.ok()) Api.post("/functions/v1/complete-activation", new JSONObject(), true);
                uiRun(() -> {
                    ok.setEnabled(true);
                    if (r.ok()) {
                        Api.prefs().edit().remove("pending_id").remove("pending_secret")
                                .remove("pending_email").apply();
                        showClient(0);
                    } else toast(Api.friendly(r.errorMessage()));
                });
            });
        });
    }

    // ---------- arquivo (comprovante/documento) ----------
    void pickFile(String action) {
        pendingProofAction = action;
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        i.putExtra(Intent.EXTRA_MIME_TYPES, new String[]{"application/pdf", "image/jpeg", "image/png", "image/webp"});
        try { startActivityForResult(i, REQ_FILE); }
        catch (Exception e) { toast("Nenhum seletor de arquivos encontrado."); }
    }
    @Override protected void onActivityResult(int req, int res, Intent data) {
        super.onActivityResult(req, res, data);
        if (req != REQ_FILE || res != RESULT_OK || data == null || data.getData() == null) return;
        Uri uri = data.getData();
        String action = pendingProofAction; pendingProofAction = null;
        bg(() -> {
            byte[] bytes;
            try (InputStream is = getContentResolver().openInputStream(uri);
                 ByteArrayOutputStream bos = new ByteArrayOutputStream()) {
                byte[] buf = new byte[8192]; int n;
                while ((n = is.read(buf)) > 0) bos.write(buf, 0, n);
                bytes = bos.toByteArray();
            }
            String mime = getContentResolver().getType(uri);
            if (mime == null) mime = "application/octet-stream";
            String name = "comprovante";
            try (Cursor cur = getContentResolver().query(uri, null, null, null, null)) {
                if (cur != null && cur.moveToFirst()) {
                    int idx = cur.getColumnIndex(OpenableColumns.DISPLAY_NAME);
                    if (idx >= 0 && cur.getString(idx) != null) name = cur.getString(idx);
                }
            }
            if ("avatar".equals(action)) { uploadAvatar(bytes); return; }
            String b64 = Base64.encodeToString(bytes, Base64.NO_WRAP);
            if (action != null && action.startsWith("doc:")) {
                JSONObject body = new JSONObject()
                        .put("applicationId", Api.prefs().getString("pending_id", ""))
                        .put("statusSecret", Api.prefs().getString("pending_secret", ""))
                        .put("kind", action.substring(4)).put("mimeType", mime).put("base64", b64);
                Api.Resp r = Api.post("/functions/v1/application-document-upload", body, false);
                uiRun(() -> { if (r.ok()) { toast("Documento enviado."); showStatus(); }
                        else toast(Api.friendly(r.errorMessage())); });
            } else if ("payoff".equals(action)) {
                JSONObject body = new JSONObject().put("fileName", name).put("mimeType", mime).put("base64", b64);
                if (payoffLoanIds.size() > 1) {
                    JSONArray ids = new JSONArray();
                    for (String id : payoffLoanIds) ids.put(id);
                    body.put("loanIds", ids);
                } else {
                    body.put("loanId", payoffLoanIds.isEmpty() ? "" : payoffLoanIds.get(0));
                    if (partialAmount > 0) body.put("amount", partialAmount);
                }
                Api.Resp r = Api.post("/functions/v1/client-early-payoff-submit", body, true);
                uiRun(() -> {
                    if (r.ok()) {
                        dialog("Comprovante enviado", "Recebemos seu comprovante. A equipe vai conferir e confirmar o pagamento.");
                        partialAmount = 0;
                        showClient(0);
                    } else toast(Api.friendly(r.errorMessage()));
                });
            }
        });
    }

    // ---------- cliente ----------
    void showClient(int tab) {
        clientTab = tab;
        if (tab == 0) loadClientHome();
        else if (tab == 1) loadClientLoans();
        else if (tab == 2) showSimulate();
        else showProfile();
    }
    void loadClientData(Runnable done) {
        bg(() -> {
            Api.Resp rp = Api.get("/rest/v1/profiles?select=full_name,display_name,email,phone,cpf_last4,account_status,avatar_path&user_id=eq." + Api.userId + "&limit=1", true);
            Api.Resp rl = Api.get("/rest/v1/credit_limits?select=limit_amount,risk_tier,monthly_rate,max_installments,late_interest_daily_rate,late_fee_rate&user_id=eq." + Api.userId + "&active=eq.true&limit=1", true);
            Api.Resp rn = Api.get("/rest/v1/loans?select=id,principal,total_amount,installments_count,status,requested_at,first_due_date,settlement_amount,settlement_type&user_id=eq." + Api.userId + "&order=requested_at.desc", true);
            if (rp.ok() && rp.array().length() > 0) profile = rp.array().optJSONObject(0);
            if (rl.ok() && rl.array().length() > 0) creditLimit = rl.array().optJSONObject(0);
            if (rn.ok()) loans = rn.array();
            // mensagem / versão mínima (silencioso se falhar)
            try {
                Api.Resp rm = Api.get("/functions/v1/crediflow-center?manifest=1&channel=beta&current=" + Api.VERSION_CODE, true);
                if (rm.ok()) {
                    JSONObject m = rm.object();
                    minimumVersion = m.optInt("minimumSupportedVersionCode", 0);
                    String msg = m.optString("message", "");
                    clientMessage = msg.isEmpty() || "null".equals(msg) ? null : msg;
                }
            } catch (Exception ignored) {}
            refreshAvatarCache();
            uiRun(done);
        });
    }
    double committed(boolean onlyActiveLate) {
        double s = 0;
        for (int i = 0; i < loans.length(); i++) {
            JSONObject l = loans.optJSONObject(i);
            String st = l.optString("status", "");
            boolean in = onlyActiveLate ? (st.equals("active") || st.equals("late"))
                    : (st.equals("requested") || st.equals("approved") || st.equals("disbursing")
                       || st.equals("active") || st.equals("late"));
            if (in) s += l.optDouble("principal", 0);
        }
        return s;
    }
    double openTotal() {
        double s = 0;
        for (int i = 0; i < loans.length(); i++) {
            JSONObject l = loans.optJSONObject(i);
            String st = l.optString("status", "");
            if (st.equals("active") || st.equals("late")) s += l.optDouble("total_amount", 0);
        }
        return s;
    }
    List<JSONObject> activeLoans() {
        List<JSONObject> out = new ArrayList<>();
        for (int i = 0; i < loans.length(); i++) {
            JSONObject l = loans.optJSONObject(i);
            String st = l.optString("status", "");
            if (st.equals("active") || st.equals("late")) out.add(l);
        }
        return out;
    }
    String displayName() {
        String n = profile.optString("display_name", "");
        if (n.isEmpty() || "null".equals(n)) n = profile.optString("full_name", "Cliente");
        return n;
    }

    void loadClientHome() {
        LinearLayout root = ui.col();
        root.addView(header("Olá, " + firstName(), "Que bom te ver por aqui", true));
        LinearLayout c = page(false, 16);
        c.addView(ui.body("Carregando…", false));
        root.addView(c);
        setScreen(root, clientBar(0), false);
        loadClientData(() -> renderHome());
    }
    String firstName() {
        String n = displayName();
        int sp = n.indexOf(' ');
        return sp > 0 ? n.substring(0, sp) : n;
    }
    void renderHome() {
        LinearLayout root = ui.col();
        root.addView(header("Olá, " + firstName(), "Que bom te ver por aqui", true));
        LinearLayout c = page(false, 16);
        if (minimumVersion > Api.VERSION_CODE) {
            LinearLayout warn = ui.card(false);
            warn.setBackground(ui.bg(Ui.AMBER_BG, 20, 0xFFF59E0B, 1));
            warn.addView(ui.text("Atualização necessária", 16, Ui.AMBER, true));
            warn.addView(ui.body("Atualize o CrediFlow para continuar usando.", false));
            Button up = ui.primary("Atualizar agora");
            up.setOnClickListener(v -> showUpdate());
            warn.addView(up);
            c.addView(warn);
        } else if (clientMessage != null) {
            LinearLayout warn = ui.card(false);
            warn.addView(ui.text("Aviso", 16, Ui.NAVY_TEXT, true));
            warn.addView(ui.body(clientMessage, false));
            c.addView(warn);
        }
        // cobrança dentro do app: vencimento amanhã/hoje/atrasado
        {
            java.time.LocalDate today = java.time.LocalDate.now();
            JSONObject worst = null; long worstDays = Long.MAX_VALUE;
            for (JSONObject l : activeLoans()) {
                try {
                    java.time.LocalDate due = java.time.LocalDate.parse(
                            l.optString("first_due_date", "").substring(0, 10));
                    long days = java.time.temporal.ChronoUnit.DAYS.between(today, due);
                    if (days <= 1 && days < worstDays) { worstDays = days; worst = l; }
                } catch (Exception ignored) {}
            }
            if (worst != null) {
                boolean late = worstDays < 0;
                LinearLayout warn = ui.card(false);
                warn.setBackground(ui.bg(late ? Ui.RED_BG : Ui.AMBER_BG, 20,
                        late ? Ui.RED : 0xFFF59E0B, 1));
                warn.addView(ui.text(late ? "⚠ Parcela em atraso"
                        : worstDays == 0 ? "⚠ Vencimento hoje" : "⚠ Vencimento amanhã",
                        16, late ? Ui.RED : Ui.AMBER, true));
                warn.addView(ui.body("Empréstimo de " + Fmt.money(worst.optDouble("principal", 0))
                        + " · total " + Fmt.money(worst.optDouble("total_amount", 0))
                        + " · vence " + Fmt.date(worst.optString("first_due_date", ""))
                        + (late ? ". Pague pelo app para parar os juros de atraso."
                                : ". Pague antecipado pelo app e economize os juros dos dias restantes."), false));
                final JSONObject fw = worst;
                Button payNow = ui.primary(late || worstDays == 0 ? "Pagar agora" : "Pagar antecipado");
                payNow.setOnClickListener(v -> {
                    payoffLoanIds = new ArrayList<>(); payoffLoanIds.add(fw.optString("id"));
                    partialAmount = 0; showPayoff();
                });
                warn.addView(payNow);
                c.addView(warn);
            }
        }
        double limit = creditLimit.optDouble("limit_amount", 0);
        double comp = committed(false), compActive = committed(true);
        double avail = Math.max(0, limit - comp);
        LinearLayout card = ui.card(true);
        card.addView(ui.body("Limite disponível", true));
        card.addView(ui.text(Fmt.money(avail), 38, Color.WHITE, true));
        card.addView(ui.progress(limit > 0 ? avail / limit : 0, Ui.GREEN, true));
        LinearLayout cols = ui.row();
        cols.addView(miniCol("Limite total", Fmt.money(limit), true));
        cols.addView(miniCol("Em aberto", Fmt.money(openTotal()), true));
        cols.addView(miniCol("Taxa", Fmt.pct(creditLimit.optDouble("monthly_rate", 0)) + " a.m.", true));
        card.addView(cols);
        if (limit > 0 && compActive > limit + 0.005) {
            TextView ex = ui.text("⚠ Acima do limite: pegou " + Fmt.money(compActive - limit) + " a mais", 14, Ui.RED_LT, true);
            ex.setLayoutParams(ui.lpM(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, 0, 10, 0, 0));
            card.addView(ex);
        }
        c.addView(card);
        Button solicitar = ui.primary("Solicitar empréstimo  →");
        solicitar.setOnClickListener(v -> showRequest());
        c.addView(solicitar);
        List<JSONObject> act = activeLoans();
        if (!act.isEmpty()) {
            Button todos = ui.outline("Pagar todos (" + act.size() + ")", false);
            todos.setOnClickListener(v -> {
                payoffLoanIds = new ArrayList<>();
                for (JSONObject l : act) payoffLoanIds.add(l.optString("id"));
                partialAmount = 0;
                showPayoff();
            });
            c.addView(todos);
        }
        c.addView(ui.section("Meus empréstimos", false));
        if (loans.length() == 0) c.addView(ui.body("Nenhum empréstimo ainda. Solicite o primeiro acima.", false));
        for (int i = 0; i < loans.length(); i++) c.addView(loanCard(loans.optJSONObject(i), true));
        root.addView(c);
        setScreen(root, clientBar(0), false);
    }
    LinearLayout miniCol(String k, String v, boolean dark) {
        LinearLayout col = ui.col();
        LinearLayout.LayoutParams p = ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT); p.weight = 1;
        col.setLayoutParams(p);
        col.addView(ui.small(k, dark));
        col.addView(ui.text(v, 14.5f, dark ? Color.WHITE : Ui.NAVY_TEXT, true));
        return col;
    }
    LinearLayout loanCard(JSONObject l, boolean actions) {
        LinearLayout card = ui.card(false);
        LinearLayout top = ui.row();
        TextView av = ui.avatar("Empréstimo", 42);
        av.setText("$");
        top.addView(av);
        LinearLayout mid = ui.col();
        mid.setLayoutParams(ui.lpM(0, ViewGroup.LayoutParams.WRAP_CONTENT, 10, 0, 0, 0));
        ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;
        mid.addView(ui.text(Fmt.money(l.optDouble("principal", 0)), 16, Ui.NAVY_TEXT, true));
        mid.addView(ui.small("Total " + Fmt.money(l.optDouble("total_amount", 0)) + " · "
                + l.optInt("installments_count", 1) + "x · vence " + Fmt.date(l.optString("first_due_date", "")), false));
        top.addView(mid);
        top.addView(ui.statusChip(l.optString("status", ""), false));
        card.addView(top);
        String st = l.optString("status", "");
        if ("paid".equals(st) && "early_pix".equals(l.optString("settlement_type", "")))
            card.addView(ui.small("Quitado antecipadamente por Pix · " + Fmt.money(l.optDouble("settlement_amount", 0)), false));
        if (actions && (st.equals("active") || st.equals("late"))) {
            LinearLayout rr = ui.row();
            Button calc = ui.smallBtn("Calcular saldo", Ui.CHIP_GRAY, Ui.NAVY_TEXT, false);
            calc.setOnClickListener(v -> calcBalance(l));
            rr.addView(calc);
            boolean due = st.equals("late") || Fmt.dueTodayOrPast(l.optString("first_due_date", ""));
            Button pay = due ? ui.smallBtn("Pagar", 0, Color.WHITE, true)
                    : ui.smallBtn("Pagar antecipado", Ui.GREEN_SOFT, Ui.GREEN_TEXT, false);
            pay.setOnClickListener(v -> {
                payoffLoanIds = new ArrayList<>(); payoffLoanIds.add(l.optString("id"));
                partialAmount = 0; showPayoff();
            });
            rr.addView(pay);
            card.addView(rr);
        }
        return card;
    }
    void calcBalance(JSONObject loan) {
        EditText input = new EditText(this);
        input.setHint("Valor que pretende pagar (R$)");
        input.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        new AlertDialog.Builder(this).setTitle("Calcular saldo").setView(input)
                .setNegativeButton("Cancelar", null)
                .setPositiveButton("Calcular", (d, w) -> {
                    double v = Fmt.parseMoney(input.getText().toString());
                    if (Double.isNaN(v) || v <= 0) { toast("Digite um valor válido."); return; }
                    bg(() -> {
                        Api.Resp r = Api.get("/functions/v1/client-early-payoff-info?loanId="
                                + URLEncoder.encode(loan.optString("id"), "UTF-8"), true);
                        uiRun(() -> {
                            if (!r.ok()) { toast(Api.friendly(r.errorMessage())); return; }
                            double quote = r.object().optDouble("payoffAmount", 0);
                            double pay = Math.min(v, quote);
                            partialAmount = pay;
                            String msg = v >= quote
                                    ? "Esse valor quita o empréstimo hoje: " + Fmt.money(quote)
                                    : "Saldo restante após pagar " + Fmt.money(v) + " hoje: "
                                      + Fmt.money(Math.max(0, quote - v))
                                      + "\n\nQuitação de hoje: " + Fmt.money(quote);
                            new AlertDialog.Builder(this).setTitle("Calcular saldo")
                                    .setMessage(msg + "\n\nQuer pagar " + Fmt.money(pay) + " agora?")
                                    .setNegativeButton("Agora não", null)
                                    .setPositiveButton("Sim, pagar", (dd, ww) -> {
                                        payoffLoanIds = new ArrayList<>();
                                        payoffLoanIds.add(loan.optString("id"));
                                        partialAmount = pay;
                                        showPayoff();
                                    }).show();
                        });
                    });
                }).show();
    }

    void loadClientLoans() {
        LinearLayout root = ui.col();
        root.addView(header("Empréstimos", "Seu histórico completo", true));
        LinearLayout c = page(false, 16);
        c.addView(ui.body("Carregando…", false));
        root.addView(c);
        setScreen(root, clientBar(1), false);
        loadClientData(() -> {
            LinearLayout r2 = ui.col();
            r2.addView(header("Empréstimos", "Seu histórico completo", true));
            LinearLayout c2 = page(false, 16);
            if (loans.length() == 0) c2.addView(ui.body("Nenhum empréstimo ainda.", false));
            for (int i = 0; i < loans.length(); i++) c2.addView(loanCard(loans.optJSONObject(i), true));
            r2.addView(c2);
            setScreen(r2, clientBar(1), false);
        });
    }

    void pickDueDate(EditText field) {
        LocalDate cur;
        try { cur = LocalDate.parse(field.getText().toString().trim()); }
        catch (Exception e) { cur = LocalDate.now().plusDays(30); }
        DatePickerDialog dlg = new DatePickerDialog(this, (view, y, m, d) ->
                field.setText(LocalDate.of(y, m + 1, d).toString()),
                cur.getYear(), cur.getMonthValue() - 1, cur.getDayOfMonth());
        dlg.getDatePicker().setMinDate(System.currentTimeMillis());
        dlg.getDatePicker().setMaxDate(System.currentTimeMillis() + 32L * 24 * 3600 * 1000);
        dlg.show();
    }
    EditText dueDateField(LinearLayout card, String preset) {
        card.addView(ui.label("Data de vencimento", false));
        EditText venc = ui.input("Toque para escolher a data", false, InputType.TYPE_CLASS_DATETIME);
        venc.setText(preset != null && !preset.isEmpty() ? preset : LocalDate.now().plusDays(30).toString());
        venc.setFocusable(false);
        venc.setOnClickListener(v -> pickDueDate(venc));
        card.addView(venc);
        card.addView(ui.small("Toque no campo para escolher no calendário (até 1 mês).", false));
        return venc;
    }

    void showSimulate() {
        LinearLayout root = ui.col();
        root.addView(header("Simular", "Veja quanto fica antes de pedir", true));
        LinearLayout c = page(false, 16);
        LinearLayout card = ui.card(false);
        card.addView(ui.label("Valor (R$)", false));
        EditText valor = ui.moneyInput("0,00"); card.addView(valor);
        card.addView(ui.label("Parcelas", false));
        EditText parc = ui.input("1", false, InputType.TYPE_CLASS_NUMBER);
        parc.setText("1"); card.addView(parc);
        EditText venc = dueDateField(card, null);
        Button sim = ui.primary("Simular");
        card.addView(sim);
        c.addView(card);
        LinearLayout result = ui.col();
        c.addView(result);
        root.addView(c);
        setScreen(root, clientBar(2), false);
        loadClientData(() -> {});
        sim.setOnClickListener(v -> {
            double amount = Fmt.parseMoney(valor.getText().toString());
            int inst = Fmt.parseInt(parc.getText().toString(), 0);
            String due = venc.getText().toString().trim();
            LocalDate dd;
            try { dd = LocalDate.parse(due); } catch (Exception e) { toast("Escolha a data de vencimento."); return; }
            if (dd.isBefore(LocalDate.now()) || dd.isAfter(LocalDate.now().plusMonths(1))) {
                toast("Vencimento entre hoje e daqui a 1 mês."); return;
            }
            if (Double.isNaN(amount) || amount <= 0 || inst <= 0) { toast("Confira valor e parcelas."); return; }
            sim.setEnabled(false);
            bg(() -> {
                JSONObject body = new JSONObject().put("amount", amount).put("installments", inst)
                        .put("firstDueDate", due);
                Api.Resp r = Api.post("/functions/v1/client-loan-preview", body, true);
                uiRun(() -> {
                    sim.setEnabled(true);
                    result.removeAllViews();
                    double limit = creditLimit.optDouble("limit_amount", 0);
                    double avail = Math.max(0, limit - committed(false));
                    boolean overLimit = limit > 0 && amount > avail + 0.005;
                    if (!r.ok()) {
                        String err = r.errorMessage();
                        // SIMULAR só simula: nunca erro de limite. Se o servidor
                        // recusar por limite, calcula localmente e mostra igual.
                        if (err.contains("exceeds") || err.toLowerCase().contains("limit")
                                || err.toLowerCase().contains("limite")) {
                            double rate = creditLimit.optDouble("monthly_rate", 0.228);
                            long days = Math.max(1, java.time.temporal.ChronoUnit.DAYS
                                    .between(LocalDate.now(), dd));
                            double interest = amount * rate * days / 30.0;
                            double total = amount + interest;
                            renderSimResult(result, amount, inst, due, total, interest,
                                    rate, total / inst, avail, true);
                            return;
                        }
                        toast(Api.friendly(err)); return;
                    }
                    JSONObject o = r.object();
                    double total = o.has("total") ? o.optDouble("total") : o.optDouble("totalAmount", o.optDouble("total_amount", 0));
                    double instVal = o.has("installmentValue") ? o.optDouble("installmentValue")
                            : o.optDouble("installmentAmount", o.optDouble("installment_amount", 0));
                    renderSimResult(result, o.optDouble("amount", amount), inst,
                            o.optString("firstDueDate", due), total,
                            o.optDouble("interestAmount", 0), o.optDouble("monthlyRate", 0),
                            instVal, avail, overLimit);
                });
            });
        });
    }

    void renderSimResult(LinearLayout result, double amount, int inst, String due,
                         double total, double interest, double rate, double instVal,
                         double avail, boolean overLimit) {
        LinearLayout rc = ui.card(true);
        rc.addView(ui.body("Total a pagar", true));
        rc.addView(ui.text(Fmt.money(total), 32, Color.WHITE, true));
        rc.addView(kv("Valor simulado", Fmt.money(amount), true));
        rc.addView(kv("Juros", Fmt.money(interest), true));
        rc.addView(kv("Parcelas", inst + "x de " + Fmt.money(instVal), true));
        rc.addView(kv("Taxa", Fmt.pct(rate) + " a.m.", true));
        rc.addView(kv("Vencimento", Fmt.date(due), true));
        if (overLimit)
            rc.addView(ui.text("ℹ Esse valor passa do seu limite disponível ("
                    + Fmt.money(avail) + "). É só uma simulação — para solicitar, "
                    + "o valor precisa caber no limite.", 13, Ui.AMBER_LT, false));
        result.addView(rc);
        Button pedir = ui.primary("Solicitar esse valor");
        pedir.setOnClickListener(x -> showRequest(amount, inst, due));
        result.addView(pedir);
    }

    void showRequest() { showRequest(0, 1, null); }
    void showRequest(double presetAmount, int presetInst) { showRequest(presetAmount, presetInst, null); }
    void showRequest(double presetAmount, int presetInst, String presetDue) {
        LinearLayout root = ui.col();
        root.addView(header("Solicitar empréstimo", "Confira as condições antes de assinar", true));
        LinearLayout c = page(false, 16);
        LinearLayout card = ui.card(false);
        card.addView(ui.label("Valor (R$)", false));
        EditText valor = ui.moneyInput("0,00");
        if (presetAmount > 0) valor.setText(String.format(Fmt.PT, "%.2f", presetAmount));
        card.addView(valor);
        card.addView(ui.label("Parcelas", false));
        EditText parc = ui.input("1", false, InputType.TYPE_CLASS_NUMBER);
        parc.setText(String.valueOf(Math.max(1, presetInst)));
        card.addView(parc);
        EditText venc = dueDateField(card, presetDue);
        Button sim = ui.primary("Ver condições");
        card.addView(sim);
        c.addView(card);
        LinearLayout result = ui.col();
        c.addView(result);
        root.addView(c);
        setScreen(root, clientBar(0), false);
        sim.setOnClickListener(v -> {
            double amount = Fmt.parseMoney(valor.getText().toString());
            int inst = Fmt.parseInt(parc.getText().toString(), 0);
            String due = venc.getText().toString().trim();
            LocalDate d;
            try { d = LocalDate.parse(due); } catch (Exception e) { toast("Escolha a data de vencimento."); return; }
            if (Double.isNaN(amount) || amount <= 0 || inst < 1) { toast("Confira valor e parcelas."); return; }
            if (d.isBefore(LocalDate.now())) { toast("Vencimento não pode ser no passado."); return; }
            if (d.isAfter(LocalDate.now().plusMonths(1))) { toast("Vencimento no máximo daqui a 1 mês."); return; }
            sim.setEnabled(false);
            bg(() -> {
                JSONObject body = new JSONObject().put("amount", amount).put("installments", inst).put("firstDueDate", due);
                Api.Resp r = Api.post("/functions/v1/client-loan-preview", body, true);
                uiRun(() -> {
                    sim.setEnabled(true);
                    result.removeAllViews();
                    if (!r.ok()) { toast(Api.friendly(r.errorMessage())); return; }
                    JSONObject o = r.object();
                    LinearLayout rc = ui.card(false);
                    rc.addView(ui.text("Condições", 18, Ui.NAVY_TEXT, true));
                    rc.addView(kv("Valor", Fmt.money(o.optDouble("amount", amount)), false));
                    rc.addView(kv("Juros", Fmt.money(o.optDouble("interestAmount", 0)), false));
                    rc.addView(kv("Total", Fmt.money(o.optDouble("total", 0)), false));
                    rc.addView(kv("Parcelas", o.optInt("installments", inst) + "x de " + Fmt.money(o.optDouble("installmentValue", 0)), false));
                    rc.addView(kv("Primeiro vencimento", Fmt.date(o.optString("firstDueDate", due)), false));
                    rc.addView(kv("Taxa", Fmt.pct(o.optDouble("monthlyRate", 0)) + " a.m.", false));
                    String contract = o.optString("contractBody", "");
                    if (!contract.isEmpty() && !"null".equals(contract))
                        rc.addView(ui.small(contract.length() > 1600 ? contract.substring(0, 1600) + "…" : contract, false));
                    result.addView(rc);
                    LinearLayout pc = ui.card(false);
                    pc.addView(ui.text("Sua chave Pix (para receber)", 16, Ui.NAVY_TEXT, true));
                    String[] types = {"cpf", "phone", "email", "random"};
                    String[] typeLabels = {"CPF", "Celular", "E-mail", "Chave aleatória"};
                    final int[] selType = {0};
                    LinearLayout chips = ui.row();
                    for (int i = 0; i < types.length; i++) {
                        final int idx = i;
                        TextView ch = ui.chip(typeLabels[i], Ui.CHIP_GRAY, Ui.NAVY_TEXT);
                        ch.setOnClickListener(x -> { selType[0] = idx; toast("Tipo: " + typeLabels[idx]); });
                        chips.addView(ch);
                    }
                    pc.addView(chips);
                    EditText pixKey = ui.input("Sua chave Pix", false, InputType.TYPE_CLASS_TEXT);
                    pc.addView(pixKey);
                    CheckBox agree = new CheckBox(this);
                    agree.setText("Li e concordo com as condições acima.");
                    agree.setTextColor(Ui.NAVY_TEXT);
                    pc.addView(agree);
                    Button send = ui.primary("Assinar e solicitar");
                    pc.addView(send);
                    result.addView(pc);
                    send.setOnClickListener(x -> {
                        if (!agree.isChecked()) { toast("Marque que leu e concorda."); return; }
                        if (pixKey.getText().toString().trim().length() < 3) { toast("Confira sua chave Pix."); return; }
                        send.setEnabled(false);
                        bg(() -> {
                            JSONObject req = new JSONObject()
                                    .put("amount", o.optDouble("amount", amount))
                                    .put("installments", o.optInt("installments", inst))
                                    .put("firstDueDate", o.optString("firstDueDate", due))
                                    .put("pixKeyType", types[selType[0]])
                                    .put("pixKey", pixKey.getText().toString().trim())
                                    .put("repaymentMethod", "pix")
                                    .put("readingChoice", "read");
                            Api.Resp rr = Api.post("/functions/v1/client-loan-request", req, true);
                            uiRun(() -> {
                                send.setEnabled(true);
                                if (rr.ok()) {
                                    dialog("Solicitação enviada", "Contrato "
                                            + rr.object().optString("contractNumber", "")
                                            + " registrado. Aguarde a análise da equipe — avisamos por aqui.");
                                    showClient(0);
                                } else toast(Api.friendly(rr.errorMessage()));
                            });
                        });
                    });
                });
            });
        });
    }

    void showPayoff() {
        LinearLayout root = ui.col();
        root.addView(header(payoffLoanIds.size() > 1 ? "Pagar todos" : "Pagar antecipado",
                "Quitação com desconto dos dias restantes", true));
        LinearLayout c = page(false, 16);
        c.addView(ui.body("Calculando valor de hoje…", false));
        root.addView(c);
        setScreen(root, clientBar(0), false);
        String csv = String.join(",", payoffLoanIds);
        bg(() -> {
            Api.Resp r = Api.get("/functions/v1/client-early-payoff-info?loanId="
                    + URLEncoder.encode(csv, "UTF-8"), true);
            uiRun(() -> renderPayoff(r));
        });
    }
    void renderPayoff(Api.Resp r) {
        LinearLayout root = ui.col();
        root.addView(header(payoffLoanIds.size() > 1 ? "Pagar todos" : "Pagar antecipado",
                "Quitação com desconto dos dias restantes", true));
        LinearLayout c = page(false, 16);
        if (!r.ok()) {
            c.addView(ui.body(Api.friendly(r.errorMessage()), false));
            root.addView(c); setScreen(root, clientBar(0), false); return;
        }
        JSONObject o = r.object();
        payoffAmount = o.optDouble("payoffAmount", 0);
        boolean eligible = o.optBoolean("eligible", false);
        JSONObject pix = o.optJSONObject("pix");
        JSONObject latest = o.optJSONObject("latestRequest");
        LinearLayout card = ui.card(true);
        card.addView(ui.body("Valor para quitar hoje", true));
        card.addView(ui.text(Fmt.money(payoffAmount), 40, Color.WHITE, true));
        card.addView(ui.body(payoffLoanIds.size() + (payoffLoanIds.size() > 1 ? " empréstimos" : " empréstimo")
                + " · juros só dos dias corridos, taxa integral", true));
        c.addView(card);
        if (latest != null && "pending".equals(latest.optString("status", ""))) {
            LinearLayout w = ui.card(false);
            w.setBackground(ui.bg(Ui.AMBER_BG, 20, 0xFFF59E0B, 1));
            w.addView(ui.text("Comprovante aguardando conferência", 15, Ui.AMBER, true));
            w.addView(ui.body("Enviado: " + latest.optString("proofFilename", "") + " · "
                    + Fmt.money(latest.optDouble("payoffAmount", 0)), false));
            c.addView(w);
        }
        if (latest != null && "rejected".equals(latest.optString("status", ""))) {
            LinearLayout w = ui.card(false);
            w.setBackground(ui.bg(Ui.RED_BG, 20, Ui.RED, 1));
            w.addView(ui.text("Comprovante devolvido", 15, Ui.RED, true));
            w.addView(ui.body(latest.optString("reviewNote", ""), false));
            c.addView(w);
        }
        if (!eligible) {
            c.addView(ui.body("Quitação indisponível para este empréstimo.", false));
            root.addView(c); setScreen(root, clientBar(0), false); return;
        }
        if (pix == null || pix.optString("keyValue", "").isEmpty()) {
            c.addView(ui.body("Pix indisponível no momento. Fale com o suporte.", false));
            root.addView(c); setScreen(root, clientBar(0), false); return;
        }
        LinearLayout pc = ui.card(false);
        pc.addView(ui.text("Pague via Pix", 16, Ui.NAVY_TEXT, true));
        pc.addView(kv("Recebedor", pix.optString("receiverName", "CrediFlow"), false));
        pc.addView(kv("Tipo de chave", pix.optString("keyType", "random"), false));
        TextView key = ui.text(pix.optString("keyValue", ""), 13, Ui.NAVY_TEXT, true);
        key.setBackground(ui.bg(Ui.BG, 12, Ui.BORDER, 1));
        ui.pad(key, 12, 12, 12, 12);
        pc.addView(key);
        Button copyBtn = ui.outline("Copiar chave Pix", false);
        copyBtn.setOnClickListener(v -> copy("Chave Pix", pix.optString("keyValue", "")));
        pc.addView(copyBtn);
        c.addView(pc);
        if (payoffLoanIds.size() == 1) {
            LinearLayout ac = ui.card(false);
            ac.addView(ui.text("Vai pagar um valor diferente?", 16, Ui.NAVY_TEXT, true));
            ac.addView(ui.body("Informe quanto vai pagar para calcularmos o saldo restante.", false));
            EditText amt = ui.moneyInput("0,00");
            if (partialAmount > 0) amt.setText(String.format(Fmt.PT, "%.2f", partialAmount));
            ac.addView(amt);
            TextView rest = ui.body("", false);
            ac.addView(rest);
            Button calc = ui.smallBtn("Calcular saldo restante", Ui.CHIP_GRAY, Ui.NAVY_TEXT, false);
            calc.setOnClickListener(v -> {
                double v2 = Fmt.parseMoney(amt.getText().toString());
                if (Double.isNaN(v2) || v2 <= 0) { toast("Digite um valor válido."); return; }
                partialAmount = Math.min(v2, payoffAmount);
                rest.setText(v2 >= payoffAmount
                        ? "Esse valor quita o empréstimo hoje: " + Fmt.money(payoffAmount)
                        : "Saldo restante após pagar " + Fmt.money(v2) + " hoje: "
                          + Fmt.money(Math.max(0, payoffAmount - v2)));
            });
            LinearLayout rr = ui.row(); rr.addView(calc); ac.addView(rr);
            c.addView(ac);
        }
        if (partialAmount > 0 && partialAmount < payoffAmount) {
            LinearLayout pw = ui.card(false);
            pw.setBackground(ui.bg(Ui.AMBER_BG, 20, 0xFFF59E0B, 1));
            pw.addView(ui.text("Pagamento adiantado parcial: " + Fmt.money(partialAmount), 15, Ui.AMBER, true));
            pw.addView(ui.body("Saldo restante depois: " + Fmt.money(Math.max(0, payoffAmount - partialAmount))
                    + ". Pague esse valor no Pix acima e envie o comprovante — a equipe confere como parcial.", false));
            c.addView(pw);
        }
        Button send = ui.primary(partialAmount > 0 && partialAmount < payoffAmount
                ? "Enviar comprovante do parcial" : "Enviar comprovante");
        send.setOnClickListener(v -> pickFile("payoff"));
        c.addView(send);
        c.addView(ui.small("Depois de pagar no seu banco, envie o comprovante aqui. "
                + "A equipe confere e confirma.", false));
        root.addView(c);
        setScreen(root, clientBar(0), false);
    }

    void showProfile() {
        LinearLayout root = ui.col();
        root.addView(header("Meu perfil", null, false));
        LinearLayout c = page(false, 16);
        LinearLayout card = ui.card(false);
        LinearLayout top = ui.row();
        View av = avatarView(displayName(), 56);
        av.setOnClickListener(v -> pickAvatar());
        top.addView(av);
        LinearLayout mid = ui.col();
        mid.setLayoutParams(ui.lpM(0, ViewGroup.LayoutParams.WRAP_CONTENT, 12, 0, 0, 0));
        ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;
        mid.addView(ui.text(displayName(), 20, Ui.NAVY_TEXT, true));
        mid.addView(ui.small(profile.optString("email", Api.email), false));
        top.addView(mid);
        card.addView(top);
        card.addView(kv("Telefone", profile.optString("phone", "-"), false));
        card.addView(kv("CPF", "•••.•••.•••-" + profile.optString("cpf_last4", "----"), false));
        card.addView(kv("Situação", Fmt.statusPt(profile.optString("account_status", "active")), false));
        card.addView(kv("Limite", Fmt.money(creditLimit.optDouble("limit_amount", 0)), false));
        c.addView(card);
        Button sup = ui.primary("Suporte no WhatsApp");
        sup.setOnClickListener(v -> openWhats("Olá, sou cliente CrediFlow e preciso de ajuda."));
        c.addView(sup);
        Button upd = ui.outline("Atualizações · versão " + Api.VERSION_NAME, false);
        upd.setOnClickListener(v -> showUpdate());
        c.addView(upd);
        Button foto = ui.outline("Trocar foto de perfil", false);
        foto.setOnClickListener(v -> pickAvatar());
        c.addView(foto);
        Button hist = ui.outline("Histórico de pagamentos", false);
        hist.setOnClickListener(v -> showPaymentHistory());
        c.addView(hist);
        // tema
        String themeMode = Api.prefs().getString("theme_mode", "auto");
        Button tema = ui.outline("Tema: " + ("dark".equals(themeMode) ? "Escuro"
                : "light".equals(themeMode) ? "Claro" : "Automático (celular)"), false);
        tema.setOnClickListener(v -> {
            String[] opts = {"Automático (segue o celular)", "Claro", "Escuro"};
            new AlertDialog.Builder(this).setTitle("Tema do app")
                    .setItems(opts, (d, w) -> {
                        Api.prefs().edit().putString("theme_mode",
                                w == 1 ? "light" : w == 2 ? "dark" : "auto").apply();
                        recreate();
                    }).show();
        });
        c.addView(tema);
        boolean notifyOn = Api.prefs().getBoolean("notify_enabled", true);
        Button notif = ui.outline("Notificações: " + (notifyOn ? "ligadas" : "desligadas"), false);
        notif.setOnClickListener(v -> {
            boolean now = !Api.prefs().getBoolean("notify_enabled", true);
            Api.prefs().edit().putBoolean("notify_enabled", now)
                    .putBoolean("notify_asked", false).apply();
            if (now) { Notify.schedule(this); askNotificationsOnce(); }
            toast(now ? "Notificações ligadas." : "Notificações desligadas.");
            clientTab = 3; showProfile();
        });
        c.addView(notif);
        Button status = ui.outline("Meu cadastro / documentos", false);
        status.setOnClickListener(v -> showStatus());
        c.addView(status);
        Button sair = ui.smallBtn("Sair", Ui.RED_BG, Ui.RED, false);
        sair.setOnClickListener(v -> confirm("Sair", "Deseja sair da conta?", () -> {
            Api.logout(); showWelcome();
        }));
        LinearLayout rr = ui.row(); rr.addView(sair); c.addView(rr);
        root.addView(c);
        setScreen(root, clientBar(3), false);
        loadClientData(() -> { if (clientTab == 3) showProfileRefresh(); });
    }
    // ---------- foto de perfil ----------
    File avatarCache() { return new File(getFilesDir(), "avatar_cache.jpg"); }
    View avatarView(String name, float sizeDp) {
        File f = avatarCache();
        if (f.exists() && f.length() > 0) {
            Bitmap bmp = BitmapFactory.decodeFile(f.getAbsolutePath());
            if (bmp != null) {
                ImageView iv = new ImageView(this);
                iv.setImageBitmap(bmp);
                iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
                iv.setLayoutParams(ui.lp(ui.dp(sizeDp), ui.dp(sizeDp)));
                iv.setClipToOutline(true);
                iv.setOutlineProvider(new ViewOutlineProvider() {
                    @Override public void getOutline(View view, Outline outline) {
                        outline.setOval(0, 0, view.getWidth(), view.getHeight());
                    }
                });
                return iv;
            }
        }
        return ui.avatar(name, sizeDp);
    }
    void pickAvatar() {
        pendingProofAction = "avatar";
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("image/*");
        try { startActivityForResult(i, REQ_FILE); }
        catch (Exception e) { toast("Nenhum seletor de fotos encontrado."); }
    }
    void uploadAvatar(byte[] original) {
        bg(() -> {
            Bitmap bmp = BitmapFactory.decodeByteArray(original, 0, original.length);
            if (bmp == null) { toast("Não foi possível ler essa imagem."); return; }
            int max = 512;
            float scale = Math.min(1f, (float) max / Math.max(bmp.getWidth(), bmp.getHeight()));
            if (scale < 1f) bmp = Bitmap.createScaledBitmap(bmp,
                    Math.round(bmp.getWidth() * scale), Math.round(bmp.getHeight() * scale), true);
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            bmp.compress(Bitmap.CompressFormat.JPEG, 85, bos);
            byte[] jpg = bos.toByteArray();
            String path = Api.userId + "/avatar.jpg";
            Api.Resp up = Api.upload("/storage/v1/object/profile-avatars/" + path, jpg, "image/jpeg");
            if (!up.ok()) {
                uiRun(() -> toast("Não foi possível enviar a foto (" + up.errorMessage() + ")."));
                return;
            }
            Api.Resp patch = Api.patch("/rest/v1/profiles?user_id=eq." + Api.userId,
                    new JSONObject().put("avatar_path", path));
            try (FileOutputStream fos = new FileOutputStream(avatarCache())) { fos.write(jpg); }
            Api.prefs().edit().putString("avatar_cached_path", path).apply();
            uiRun(() -> {
                toast(patch.ok() ? "Foto de perfil atualizada." :
                        "Foto enviada, mas não foi possível salvar no perfil.");
                clientTab = 3; showProfile();
            });
        });
    }
    void refreshAvatarCache() {
        String path = profile.optString("avatar_path", "");
        if (path.isEmpty() || "null".equals(path)) return;
        if (path.equals(Api.prefs().getString("avatar_cached_path", "")) && avatarCache().exists()) return;
        io.execute(() -> {
            try (InputStream is = new URL(Config.BASE
                    + "/storage/v1/object/public/profile-avatars/" + path).openStream();
                 FileOutputStream fos = new FileOutputStream(avatarCache())) {
                byte[] buf = new byte[8192]; int n;
                while ((n = is.read(buf)) > 0) fos.write(buf, 0, n);
                Api.prefs().edit().putString("avatar_cached_path", path).apply();
            } catch (Exception ignored) {}
        });
    }

    // ---------- histórico de pagamentos ----------
    void showPaymentHistory() {
        LinearLayout root = ui.col();
        root.addView(header("Histórico de pagamentos", "Confirmados, antecipados e aguardando", false));
        LinearLayout c = page(false, 16);
        c.addView(ui.body("Carregando…", false));
        root.addView(c);
        setScreen(root, clientBar(3), false);
        bg(() -> {
            Api.Resp re = Api.get("/rest/v1/early_payment_requests?select=id,loan_id,payoff_amount,payment_type,status,proof_filename,proof_path,submitted_at,reviewed_at,review_note"
                    + "&user_id=eq." + Api.userId + "&order=created_at.desc&limit=100", true);
            Api.Resp ri = Api.get("/rest/v1/installments?select=id,loan_id,installment_number,due_date,amount_due,amount_paid,status,paid_at"
                    + "&amount_paid=gt.0&order=paid_at.desc&limit=200", true);
            // parcelas só dos empréstimos do cliente
            java.util.Set<String> mine = new java.util.HashSet<>();
            for (int i = 0; i < loans.length(); i++) mine.add(loans.optJSONObject(i).optString("id"));
            uiRun(() -> renderPaymentHistory(re, ri, mine));
        });
    }
    void renderPaymentHistory(Api.Resp re, Api.Resp ri, java.util.Set<String> mine) {
        LinearLayout root = ui.col();
        root.addView(header("Histórico de pagamentos", "Confirmados, antecipados e aguardando", false));
        LinearLayout c = page(false, 16);
        boolean any = false;
        if (re.ok()) {
            JSONArray a = re.array();
            for (int i = 0; i < a.length(); i++) {
                JSONObject it = a.optJSONObject(i);
                any = true;
                LinearLayout card = ui.card(false);
                LinearLayout top = ui.row();
                TextView t = ui.text(Fmt.money(it.optDouble("payoff_amount", 0)), 17, Ui.NAVY_TEXT, true);
                LinearLayout.LayoutParams pp = ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT);
                pp.weight = 1; t.setLayoutParams(pp); top.addView(t);
                top.addView(ui.statusChip(it.optString("status", ""), false));
                card.addView(top);
                String tipo = "partial".equals(it.optString("payment_type", ""))
                        ? "Pagamento adiantado parcial" : "Quitação antecipada";
                card.addView(ui.small(tipo + " · enviado em "
                        + Fmt.dateTime(it.optString("submitted_at", ""))
                        + (!it.optString("reviewed_at", "").isEmpty()
                           && !"null".equals(it.optString("reviewed_at", ""))
                           ? " · conferido em " + Fmt.dateTime(it.optString("reviewed_at", "")) : ""), false));
                String fn = it.optString("proof_filename", "");
                if (!fn.isEmpty() && !"null".equals(fn))
                    card.addView(ui.small("Comprovante: " + fn, false));
                String note = it.optString("review_note", "");
                if ("rejected".equals(it.optString("status", "")) && !note.isEmpty() && !"null".equals(note))
                    card.addView(ui.text("Devolvido: " + note, 13, Ui.RED, false));
                String proofPath = it.optString("proof_path", "");
                if (!proofPath.isEmpty() && !"null".equals(proofPath)) {
                    Button ver = ui.smallBtn("Ver comprovante", Ui.CHIP_GRAY, Ui.NAVY_TEXT, false);
                    ver.setOnClickListener(v -> openProof(proofPath));
                    LinearLayout rr = ui.row(); rr.addView(ver); card.addView(rr);
                }
                c.addView(card);
            }
        }
        if (ri.ok()) {
            JSONArray a = ri.array();
            boolean headShown = false;
            for (int i = 0; i < a.length(); i++) {
                JSONObject it = a.optJSONObject(i);
                if (!mine.contains(it.optString("loan_id"))) continue;
                if (!headShown) { c.addView(ui.section("Parcelas pagas", false)); headShown = true; }
                any = true;
                LinearLayout card = ui.card(false);
                card.addView(ui.text(Fmt.money(it.optDouble("amount_paid", 0)), 16, Ui.NAVY_TEXT, true));
                card.addView(ui.small("Parcela " + it.optInt("installment_number", 1)
                        + " · vencimento " + Fmt.date(it.optString("due_date", ""))
                        + " · pago em " + Fmt.dateTime(it.optString("paid_at", ""))
                        + " · " + Fmt.statusPt(it.optString("status", "")), false));
                c.addView(card);
            }
        }
        if (!any) c.addView(ui.body("Nenhum pagamento ainda. Quando você pagar, aparece aqui.", false));
        root.addView(c);
        setScreen(root, clientBar(3), false);
    }
    void openProof(String proofPath) {
        bg(() -> {
            Api.Resp r = Api.post("/storage/v1/object/sign/crediflow-payment-proofs/" + proofPath,
                    new JSONObject().put("expiresIn", 3600), true);
            String signed = r.ok() ? r.object().optString("signedURL", "") : "";
            uiRun(() -> {
                if (!signed.isEmpty()) {
                    try { startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(Config.BASE + "/storage/v1" + signed))); }
                    catch (Exception e) { toast("Não foi possível abrir o comprovante."); }
                } else toast("Comprovante guardado com a equipe; peça pelo suporte se precisar.");
            });
        });
    }

    void showProfileRefresh() { /* dados já em memória; re-render leve */ 
        clientTab = 3;
        // evita loop: só redesenha uma vez por abertura (flag simples)
        if (profile.optBoolean("_rendered", false)) return;
        try { profile.put("_rendered", true); } catch (Exception ignored) {}
        showProfile();
    }

    // ---------- atualização interna (barrinha -> 100% -> instalador) ----------
    void showUpdate() {
        LinearLayout root = ui.col();
        root.addView(header("Atualizações", "Versão instalada " + Api.VERSION_NAME + " · build " + Api.VERSION_CODE, false));
        LinearLayout c = page(false, 16);
        TextView info = ui.body("Verificando…", false);
        c.addView(info);
        ProgressBar bar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        bar.setMax(100); bar.setVisibility(View.GONE);
        c.addView(bar);
        TextView pct = ui.body("", false);
        c.addView(pct);
        LinearLayout actions = ui.col();
        c.addView(actions);
        root.addView(c);
        setScreen(root, Api.isAdmin() ? AdminScreens.bar(this, 3) : clientBar(3), false);
        bg(() -> {
            Api.Resp r = Api.get("/functions/v1/crediflow-center?manifest=1&channel=beta&current=" + Api.VERSION_CODE, Api.loggedIn());
            uiRun(() -> {
                if (!r.ok()) { info.setText("Não foi possível verificar agora. Tente de novo."); return; }
                JSONObject m = r.object();
                int vc = m.optInt("versionCode", Api.VERSION_CODE);
                String vn = m.optString("versionName", Api.VERSION_NAME);
                if (vc <= Api.VERSION_CODE) {
                    info.setText("Você já está na versão mais atual (" + Api.VERSION_NAME + ").");
                    return;
                }
                StringBuilder sb = new StringBuilder("Nova versão disponível: " + vn + " (build " + vc + ")");
                JSONArray ch = m.optJSONArray("changelog");
                if (ch != null) for (int i = 0; i < ch.length(); i++) sb.append("\n• ").append(ch.optString(i));
                info.setText(sb.toString());
                String url = m.optString("downloadUrl", "");
                expectedSha = m.optString("sha256", "");
                Button dl = ui.primary("Baixar e atualizar");
                dl.setOnClickListener(v -> startUpdateDownload(url, bar, pct, dl));
                actions.addView(dl);
            });
        });
    }
    void startUpdateDownload(String url, ProgressBar bar, TextView pct, Button btn) {
        if (Build.VERSION.SDK_INT >= 26 && !getPackageManager().canRequestPackageInstalls()) {
            dialog("Autorizar instalação", "Na primeira vez, o Android pede para autorizar o CrediFlow a instalar atualizações. Autorize e volte para baixar.");
            try {
                startActivity(new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                        Uri.parse("package:" + getPackageName())));
            } catch (Exception ignored) {}
            return;
        }
        btn.setEnabled(false);
        bar.setVisibility(View.VISIBLE); bar.setProgress(0);
        pct.setText("Baixando… 0%");
        DownloadManager dm = (DownloadManager) getSystemService(Context.DOWNLOAD_SERVICE);
        DownloadManager.Request req = new DownloadManager.Request(Uri.parse(url));
        req.setTitle("CrediFlow atualização");
        req.setDestinationInExternalFilesDir(this, null, "crediflow-update.apk");
        req.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE);
        downloadId = dm.enqueue(req);
        io.execute(() -> {
            while (true) {
                try (Cursor cur = dm.query(new DownloadManager.Query().setFilterById(downloadId))) {
                    if (cur != null && cur.moveToFirst()) {
                        int status = cur.getInt(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_STATUS));
                        long done = cur.getLong(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_BYTES_DOWNLOADED_SO_FAR));
                        long total = cur.getLong(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_TOTAL_SIZE_BYTES));
                        int p = total > 0 ? (int) Math.min(99, done * 100 / total) : 0;
                        uiRun(() -> { bar.setProgress(p); pct.setText("Baixando… " + p + "%"); });
                        if (status == DownloadManager.STATUS_SUCCESSFUL) {
                            String local = cur.getString(cur.getColumnIndexOrThrow(DownloadManager.COLUMN_LOCAL_URI));
                            finishUpdate(local, bar, pct, btn);
                            return;
                        }
                        if (status == DownloadManager.STATUS_FAILED) {
                            uiRun(() -> { pct.setText("Download falhou. Confira a internet e tente de novo.");
                                    btn.setEnabled(true); });
                            return;
                        }
                    }
                } catch (Exception e) {
                    uiRun(() -> { pct.setText("Erro no download. Tente de novo."); btn.setEnabled(true); });
                    return;
                }
                try { Thread.sleep(400); } catch (InterruptedException e) { return; }
            }
        });
    }
    void finishUpdate(String localUri, ProgressBar bar, TextView pct, Button btn) {
        try {
            File f = new File(Uri.parse(localUri).getPath());
            if (expectedSha != null && !expectedSha.isEmpty() && !"null".equals(expectedSha)) {
                MessageDigest md = MessageDigest.getInstance("SHA-256");
                try (InputStream is = new FileInputStream(f)) {
                    byte[] buf = new byte[8192]; int n;
                    while ((n = is.read(buf)) > 0) md.update(buf, 0, n);
                }
                StringBuilder hex = new StringBuilder();
                for (byte by : md.digest()) hex.append(String.format("%02x", by));
                if (!hex.toString().equalsIgnoreCase(expectedSha)) {
                    f.delete();
                    uiRun(() -> { pct.setText("Arquivo baixado não confere. Baixe novamente.");
                            btn.setEnabled(true); bar.setProgress(0); });
                    return;
                }
            }
            uiRun(() -> { bar.setProgress(100); pct.setText("Download concluído: 100%. Abrindo instalador…"); });
            DownloadManager dm = (DownloadManager) getSystemService(Context.DOWNLOAD_SERVICE);
            Uri uri = dm.getUriForDownloadedFile(downloadId);
            Intent i = new Intent(Intent.ACTION_VIEW);
            i.setDataAndType(uri, "application/vnd.android.package-archive");
            i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_ACTIVITY_NEW_TASK);
            startActivity(i);
        } catch (Exception e) {
            uiRun(() -> { pct.setText("Erro ao preparar instalação. Tente de novo."); btn.setEnabled(true); });
        }
    }
}
