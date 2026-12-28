package br.com.guerravpn.crediflow.app;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

/**
 * Transporte Supabase (HttpURLConnection + org.json), mesmo contrato do app
 * anterior (api-spec-2.0.4.md §1): apikey sempre, Authorization só com token,
 * refresh único em 401 de token expirado.
 */
public final class Api {
    public static final int VERSION_CODE = 210;
    public static final String VERSION_NAME = "2.1.0";

    public static class Resp {
        public final int code; public final String body;
        Resp(int c, String b) { code = c; body = b == null ? "" : b; }
        public boolean ok() { return code >= 200 && code < 300; }
        public JSONObject object() {
            try { return body.isEmpty() ? new JSONObject() : new JSONObject(body); }
            catch (Exception e) { return new JSONObject(); }
        }
        public JSONArray array() {
            try { return body.isEmpty() ? new JSONArray() : new JSONArray(body); }
            catch (Exception e) { return new JSONArray(); }
        }
        public String errorMessage() {
            try {
                JSONObject o = new JSONObject(body);
                for (String k : new String[]{"error_description", "msg", "message", "error"}) {
                    String v = o.optString(k, "");
                    if (!v.isEmpty() && !"null".equals(v)) return v;
                }
            } catch (Exception ignored) {}
            return "HTTP " + code + (body.isEmpty() ? "" : " · " + body);
        }
    }

    private static SharedPreferences prefs;
    public static String accessToken = "", refreshToken = "", userId = "", role = "client", email = "";

    public static void init(Context ctx) {
        prefs = ctx.getSharedPreferences("crediflow", Context.MODE_PRIVATE);
        accessToken = prefs.getString("access_token", "");
        refreshToken = prefs.getString("refresh_token", "");
        userId = prefs.getString("user_id", "");
        role = prefs.getString("role", "client");
        email = prefs.getString("email", "");
    }
    public static SharedPreferences prefs() { return prefs; }
    public static boolean loggedIn() { return accessToken != null && !accessToken.isEmpty(); }
    public static boolean isAdmin() { return "admin".equals(role); }

    public static void captureSession(JSONObject o) {
        String at = o.optString("access_token", "");
        String rt = o.optString("refresh_token", "");
        if (!at.isEmpty()) accessToken = at;
        if (!rt.isEmpty()) refreshToken = rt;
        JSONObject user = o.optJSONObject("user");
        if (user != null) {
            String id = user.optString("id", "");
            if (!id.isEmpty()) userId = id;
            String em = user.optString("email", "");
            if (!em.isEmpty()) email = em;
            JSONObject meta = user.optJSONObject("app_metadata");
            role = meta != null ? meta.optString("role", "client") : "client";
        }
        prefs.edit().putString("access_token", accessToken)
                .putString("refresh_token", refreshToken)
                .putString("user_id", userId).putString("role", role)
                .putString("email", email).apply();
    }
    public static void logout() {
        accessToken = ""; refreshToken = ""; userId = ""; role = "client"; email = "";
        prefs.edit().remove("access_token").remove("refresh_token")
                .remove("user_id").remove("role").remove("email").apply();
    }

    private static Resp raw(String method, String path, JSONObject body, String token) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(Config.BASE + path).openConnection();
        c.setRequestMethod(method);
        c.setConnectTimeout(20000); c.setReadTimeout(30000);
        c.setRequestProperty("apikey", Config.KEY);
        c.setRequestProperty("Accept", "application/json");
        if (token != null && !token.isEmpty())
            c.setRequestProperty("Authorization", "Bearer " + token);
        if (body != null) {
            c.setDoOutput(true);
            c.setRequestProperty("Content-Type", "application/json; charset=utf-8");
            try (OutputStream os = c.getOutputStream()) {
                os.write(body.toString().getBytes(StandardCharsets.UTF_8));
            }
        }
        int code = c.getResponseCode();
        InputStream is = code >= 200 && code < 400 ? c.getInputStream() : c.getErrorStream();
        String text = "";
        if (is != null) {
            StringBuilder sb = new StringBuilder();
            try (BufferedReader br = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8))) {
                String line; while ((line = br.readLine()) != null) sb.append(line);
            }
            text = sb.toString();
        }
        c.disconnect();
        return new Resp(code, text);
    }

    private static synchronized boolean refreshSession() {
        if (refreshToken == null || refreshToken.isEmpty()) return false;
        try {
            JSONObject b = new JSONObject().put("refresh_token", refreshToken);
            Resp r = raw("POST", "/auth/v1/token?grant_type=refresh_token", b, null);
            if (r.ok()) { captureSession(r.object()); return true; }
        } catch (Exception ignored) {}
        return false;
    }

    public static Resp request(String method, String path, JSONObject body, boolean auth) throws Exception {
        String token = auth ? accessToken : null;
        Resp r = raw(method, path, body, token);
        if (auth && r.code == 401) {
            String low = r.body.toLowerCase();
            if (low.contains("jwt") || low.contains("token") || low.contains("expired")
                    || low.contains("unauthorized")) {
                if (refreshSession()) return raw(method, path, body, accessToken);
                return new Resp(401, "{\"message\":\"Sua sessão expirou. Entre novamente.\"}");
            }
        }
        return r;
    }
    public static Resp get(String path, boolean auth) throws Exception { return request("GET", path, null, auth); }

    /** Upload binário (foto de perfil) para o Storage, com refresh único em 401. */
    public static Resp upload(String path, byte[] bytes, String contentType) throws Exception {
        Resp r = rawBytes(path, bytes, contentType, accessToken);
        if (r.code == 401 && refreshSession()) r = rawBytes(path, bytes, contentType, accessToken);
        return r;
    }
    private static Resp rawBytes(String path, byte[] bytes, String contentType, String token) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(Config.BASE + path).openConnection();
        c.setRequestMethod("POST");
        c.setConnectTimeout(20000); c.setReadTimeout(60000);
        c.setRequestProperty("apikey", Config.KEY);
        if (token != null && !token.isEmpty())
            c.setRequestProperty("Authorization", "Bearer " + token);
        c.setRequestProperty("Content-Type", contentType);
        c.setRequestProperty("x-upsert", "true");
        c.setDoOutput(true);
        try (OutputStream os = c.getOutputStream()) { os.write(bytes); }
        int code = c.getResponseCode();
        InputStream is = code >= 200 && code < 400 ? c.getInputStream() : c.getErrorStream();
        String text = "";
        if (is != null) {
            StringBuilder sb = new StringBuilder();
            try (BufferedReader br = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8))) {
                String line; while ((line = br.readLine()) != null) sb.append(line);
            }
            text = sb.toString();
        }
        c.disconnect();
        return new Resp(code, text);
    }
    public static Resp post(String path, JSONObject body, boolean auth) throws Exception { return request("POST", path, body, auth); }
    public static Resp put(String path, JSONObject body, boolean auth) throws Exception { return request("PUT", path, body, auth); }
    public static Resp patch(String path, JSONObject body) throws Exception { return request("PATCH", path, body, true); }

    /** Mensagens amigáveis pt-BR a partir do erro do servidor. */
    public static String friendly(String msg) {
        if (msg == null) return "Não foi possível concluir. Tente novamente.";
        String m = msg;
        if (m.contains("Invalid login credentials")) return "E-mail ou senha incorretos.";
        if (m.contains("Email not confirmed")) return "E-mail ainda não confirmado. Fale com o suporte.";
        if (m.contains("Token has expired") || m.contains("expired")) return "Código expirado. Peça um novo ao suporte.";
        if (m.contains("amount_exceeds_available_limit")) return "Valor acima do seu limite disponível.";
        if (m.contains("required_documents_missing")) return "Faltam documentos obrigatórios do cliente.";
        if (m.contains("application_already_exists")) return "Já existe um cadastro com esses dados.";
        if (m.contains("application_closed")) return "Este cadastro já foi encerrado.";
        if (m.contains("application_already_provisioned")) return "Cliente já ativado; não dá para mudar essa decisão.";
        if (m.contains("first_due_date_in_past")) return "A data de vencimento não pode ser no passado.";
        if (m.contains("first_due_date_too_far")) return "Vencimento no máximo daqui a 1 mês.";
        if (m.contains("invalid_first_due_date")) return "Data de vencimento inválida.";
        if (m.contains("early_payment_already_pending")) return "Já existe um comprovante aguardando conferência.";
        if (m.contains("repayment_pix_not_configured")) return "Pix de pagamento ainda não configurado. Fale com o suporte.";
        if (m.contains("unsupported_proof_type")) return "Arquivo não aceito. Envie PDF ou imagem (JPG/PNG).";
        if (m.contains("proof_too_large")) return "Arquivo muito grande (máximo 10 MB).";
        if (m.contains("loan_not_payoff_eligible")) return "Este empréstimo não pode ser quitado agora.";
        if (m.contains("nothing_to_pay")) return "Nada a pagar neste empréstimo.";
        if (m.contains("rejection_reason_required")) return "Escreva o motivo da devolução.";
        if (m.contains("payment_amount_exceeds_payoff")) return "Valor maior que a quitação de hoje.";
        if (m.contains("Unable to resolve host") || m.contains("timeout") || m.contains("Timeout"))
            return "Sem conexão. Confira a internet e tente de novo.";
        if (m.contains("HTTP 429")) return "Muitas tentativas. Aguarde um pouco.";
        if (m.contains("Sua sessão expirou")) return m;
        return "Não foi possível concluir. Tente novamente.";
    }
}
