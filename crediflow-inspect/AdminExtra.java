package br.com.guerravpn.crediflow;

import android.app.AlertDialog;
import android.content.Intent;
import android.graphics.Color;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.text.NumberFormat;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;

/**
 * 2.0.1: painel ADM no visual dos mockups aprovados (azul escuro/verde) e
 * itens 3, 5, 6, 7, 8, 9, 10 e 11 da auditoria do painel ADM:
 * resumo financeiro, fila de comprovantes só pendentes agrupada por
 * comprovante com "Confirmar todos", clientes com busca/filtros, detalhe e
 * histórico do cliente, crash reports, exportar CSV e datas/valores pt-BR.
 *
 * Fonte compilada para smali (AdminExtra*.smali nesta pasta); o patch copia
 * os .smali para o APK e injeta inject() na tela inicial do AdminUi.
 * Não editar os .smali à mão.
 */
public class AdminExtra {
    private static final int NAVY = Color.rgb(6, 20, 38);
    private static final int CARD = Color.rgb(16, 41, 69);
    private static final int GREEN = Color.rgb(88, 214, 141);
    private static final int BLUE = Color.rgb(35, 135, 255);
    private static final int MUTED = Color.rgb(169, 184, 205);
    private static final int AMBER = Color.rgb(255, 209, 102);
    private static final int RED = Color.rgb(255, 155, 170);
    private static final Locale PT = new Locale("pt", "BR");

    private final MainActivityV06 act;
    private final Ui ui;

    private AdminExtra(MainActivityV06 act) {
        this.act = act;
        this.ui = act.u != null ? act.u : new Ui(act);
    }

    /** Chamado pelo patch na tela inicial do Admin, após o card de resumo. */
    public static void inject(MainActivityV06 act, LinearLayout root) {
        try {
            new AdminExtra(act).injectInto(root);
        } catch (Exception ignored) {
            // O painel original continua utilizável mesmo se algo aqui falhar.
        }
    }

    private void injectInto(LinearLayout root) {
        LinearLayout card = ui.card();
        ui.cardTitle(card, "Resumo financeiro");
        final TextView loading = ui.body(card, "Carregando valores...");
        root.addView(card);
        loadSummary(card, loading);

        LinearLayout actions = ui.card();
        ui.cardTitle(actions, "Clientes e conferência");
        actions.addView(ui.primary("Clientes", v -> showClients()));
        actions.addView(ui.outline("Comprovantes pendentes", v -> showPendingProofs()));
        actions.addView(ui.outline("Relatórios de erro do app", v -> showCrashReports()));
        actions.addView(ui.outline("Exportar relatório CSV", v -> exportCsv()));
        root.addView(actions);
    }

    // ---------- item 5: resumo financeiro ----------

    private void loadSummary(final LinearLayout card, final TextView loading) {
        new Thread(() -> {
            String text;
            try {
                // Prefere o resumo calculado no servidor (admin-summary).
                Api.Resp summary = Api.get("/functions/v1/admin-summary", act.accessToken);
                if (summary != null && summary.ok()) {
                    JSONObject o = summary.object();
                    JSONObject pending = o.optJSONObject("pendingProofs");
                    text = summaryText(o.optDouble("receivableAmount", -1),
                            o.optDouble("dueNext7DaysAmount", -1),
                            o.optDouble("overdueAmount", -1),
                            o.optDouble("receivedThisMonthAmount", -1),
                            pending != null ? pending.optInt("count", -1) : -1,
                            pending != null ? pending.optDouble("amount", -1) : -1);
                } else {
                    text = summaryLocal();
                }
            } catch (Exception e) {
                try {
                    text = summaryLocal();
                } catch (Exception e2) {
                    text = "Não foi possível carregar o resumo agora.";
                }
            }
            final String result = text;
            act.runOnUiThread(() -> loading.setText(result));
        }).start();
    }

    private String summaryText(double receivable, double due7, double overdue,
                               double receivedMonth, int pendingCount, double pendingAmount) {
        StringBuilder sb = new StringBuilder();
        if (receivable >= 0) sb.append("A receber: ").append(money(receivable)).append("\n");
        if (due7 >= 0) sb.append("Vencendo em 7 dias: ").append(money(due7)).append("\n");
        if (overdue >= 0) sb.append("Atrasado: ").append(money(overdue)).append("\n");
        if (receivedMonth >= 0) sb.append("Recebido no mês: ").append(money(receivedMonth)).append("\n");
        if (pendingCount >= 0) {
            sb.append("Comprovantes pendentes: ").append(pendingCount);
            if (pendingAmount >= 0) sb.append(" · ").append(money(pendingAmount));
        }
        return sb.toString().trim();
    }

    private String summaryLocal() throws Exception {
        JSONArray loans = getArray("/rest/v1/loans?select=id,total_amount,principal,status,"
                + "first_due_date,settlement_amount&limit=1000");
        double receivable = 0;
        double due7 = 0;
        double overdue = 0;
        long now = System.currentTimeMillis();
        long week = now + 7L * 24 * 3600 * 1000;
        for (int i = 0; i < loans.length(); i++) {
            JSONObject loan = loans.getJSONObject(i);
            String status = loan.optString("status");
            if (!"active".equals(status) && !"late".equals(status)) continue;
            double total = loan.optDouble("total_amount", 0);
            receivable += total;
            long due = parseDate(loan.optString("first_due_date"));
            if ("late".equals(status) || (due > 0 && due < startOfToday())) {
                overdue += total;
            } else if (due > 0 && due <= week) {
                due7 += total;
            }
        }
        JSONArray early = getArray("/rest/v1/early_payment_requests?select=payoff_amount,status"
                + "&status=eq.pending&limit=500");
        double pendingAmount = 0;
        for (int i = 0; i < early.length(); i++) {
            pendingAmount += early.getJSONObject(i).optDouble("payoff_amount", 0);
        }
        return summaryText(receivable, due7, overdue, -1, early.length(), pendingAmount);
    }

    // ---------- itens 3 e 6: comprovantes pendentes agrupados ----------

    private void showPendingProofs() {
        LinearLayout page = page("CONFERÊNCIA", "Comprovantes pendentes",
                "Só pendentes, agrupados por comprovante. Confirme somente depois de conferir o Pix.");
        final TextView status = ui.body(page, "Carregando comprovantes...");
        final LinearLayout list = new LinearLayout(act);
        list.setOrientation(LinearLayout.VERTICAL);
        page.addView(list);
        new Thread(() -> {
            try {
                Api.Resp resp = Api.adminEarlyPayments(act.accessToken);
                JSONArray items = resp != null && resp.ok() && resp.object() != null
                        ? resp.object().optJSONArray("items") : null;
                if (items == null) {
                    items = getArray("/rest/v1/early_payment_requests?select=id,loan_id,user_id,"
                            + "payoff_amount,payment_type,status,proof_path,submitted_at,created_at"
                            + "&status=eq.pending&order=created_at.asc&limit=500");
                }
                final JSONArray all = items;
                act.runOnUiThread(() -> renderPending(list, status, all));
            } catch (Exception e) {
                act.runOnUiThread(() -> status.setText(
                        "Não foi possível carregar os comprovantes. Verifique a internet."));
            }
        }).start();
    }

    private void renderPending(LinearLayout list, TextView status, JSONArray items) {
        Map<String, List<JSONObject>> groups = new LinkedHashMap<>();
        double total = 0;
        int count = 0;
        for (int i = 0; i < items.length(); i++) {
            JSONObject item = items.optJSONObject(i);
            if (item == null || !"pending".equals(item.optString("status", "pending"))) continue;
            String key = item.optString("proof_path");
            if (key.isEmpty()) key = item.optString("user_id") + "|" + item.optString("submitted_at");
            if (!groups.containsKey(key)) groups.put(key, new ArrayList<>());
            groups.get(key).add(item);
            total += item.optDouble("payoff_amount", 0);
            count++;
        }
        if (count == 0) {
            status.setText("Nenhum comprovante pendente. Tudo conferido.");
            return;
        }
        status.setText(count + " comprovante(s) pendente(s) · total " + money(total));
        for (List<JSONObject> group : groups.values()) {
            double groupTotal = 0;
            String oldest = "";
            for (JSONObject item : group) {
                groupTotal += item.optDouble("payoff_amount", 0);
                String when = item.optString("submitted_at", item.optString("created_at"));
                if (oldest.isEmpty() || when.compareTo(oldest) < 0) oldest = when;
            }
            LinearLayout card = ui.card();
            ui.cardTitle(card, group.size() > 1
                    ? "Pagar todos · " + group.size() + " empréstimos"
                    : "Comprovante pendente");
            ui.body(card, "Total: " + money(groupTotal) + "\nEnviado " + waitText(oldest)
                    + " · " + dateTime(oldest));
            final List<JSONObject> confirmGroup = group;
            final double confirmTotal = groupTotal;
            card.addView(ui.primary(group.size() > 1 ? "Confirmar todos" : "Confirmar",
                    v -> confirmGroup(confirmGroup, confirmTotal)));
            list.addView(card);
        }
    }

    private void confirmGroup(final List<JSONObject> group, double total) {
        new AlertDialog.Builder(act)
                .setTitle(group.size() > 1 ? "Confirmar todos?" : "Confirmar pagamento?")
                .setMessage("Confirme somente se o Pix de " + money(total)
                        + " e o comprovante estiverem corretos. "
                        + (group.size() > 1
                        ? group.size() + " empréstimos serão quitados de uma vez."
                        : "O empréstimo será encerrado."))
                .setNegativeButton("Cancelar", null)
                .setPositiveButton("Confirmar", (dialog, which) -> new Thread(() -> {
                    int ok = 0;
                    String error = null;
                    // Backend transacional quando disponível; senão confirma em
                    // sequência e relata qualquer falha sem esconder parcial.
                    try {
                        JSONArray ids = new JSONArray();
                        for (JSONObject item : group) ids.put(item.optString("id"));
                        JSONObject body = new JSONObject();
                        body.put("requestIds", ids);
                        body.put("decision", "approved");
                        body.put("note", "");
                        Api.Resp resp = Api.post("/functions/v1/admin-review-early-payment",
                                body, act.accessToken);
                        if (resp != null && resp.ok()) {
                            ok = group.size();
                        } else {
                            throw new Exception("group endpoint unavailable");
                        }
                    } catch (Exception groupError) {
                        for (JSONObject item : group) {
                            Api.Resp resp = Api.adminReviewEarlyPayment(act.accessToken,
                                    item.optString("id"), "approved", "");
                            if (resp != null && resp.ok()) {
                                ok++;
                            } else if (error == null) {
                                error = resp != null ? resp.errorMessage() : "erro de rede";
                            }
                        }
                    }
                    final int confirmed = ok;
                    final String failure = error;
                    act.runOnUiThread(() -> {
                        Toast.makeText(act, failure == null
                                        ? confirmed + " pagamento(s) confirmado(s)."
                                        : confirmed + " confirmado(s); falhou: " + failure,
                                Toast.LENGTH_LONG).show();
                        showPendingProofs();
                    });
                }).start())
                .show();
    }

    // ---------- itens 7 e 8: clientes, busca/filtro, detalhe/histórico ----------

    private void showClients() {
        LinearLayout page = page("CLIENTES", "Clientes",
                "Busque por nome, telefone ou e-mail e filtre por situação.");
        final EditText search = ui.input("Buscar por nome ou telefone", 0);
        page.addView(search);
        final String[] filter = {"todos"};
        LinearLayout chips = new LinearLayout(act);
        chips.setOrientation(LinearLayout.HORIZONTAL);
        page.addView(chips);
        final TextView status = ui.body(page, "Carregando clientes...");
        final LinearLayout list = new LinearLayout(act);
        list.setOrientation(LinearLayout.VERTICAL);
        page.addView(list);
        final JSONArray[] data = {new JSONArray()};
        final Runnable render = () -> renderClients(list, status, data[0],
                search.getText().toString(), filter[0]);
        for (String name : new String[]{"Todos", "Ativos", "Pendentes", "Atrasados"}) {
            Button chip = ui.outline(name, v -> {
                filter[0] = name.toLowerCase(PT);
                render.run();
            });
            chips.addView(chip);
        }
        search.addTextChangedListener(new TextWatcher() {
            public void beforeTextChanged(CharSequence s, int a, int b, int c) {}
            public void onTextChanged(CharSequence s, int a, int b, int c) { render.run(); }
            public void afterTextChanged(Editable s) {}
        });
        new Thread(() -> {
            try {
                JSONArray apps = getArray("/rest/v1/credit_applications?select=id,user_id,status,"
                        + "email,full_name,phone,approved_limit,created_at"
                        + "&order=created_at.desc&limit=500");
                JSONArray loans = getArray("/rest/v1/loans?select=id,user_id,total_amount,status,"
                        + "first_due_date&limit=1000");
                Map<String, double[]> byUser = new LinkedHashMap<>();
                for (int i = 0; i < loans.length(); i++) {
                    JSONObject loan = loans.getJSONObject(i);
                    String user = loan.optString("user_id");
                    double[] agg = byUser.containsKey(user) ? byUser.get(user) : new double[2];
                    String st = loan.optString("status");
                    if ("active".equals(st) || "late".equals(st)) agg[0] += loan.optDouble("total_amount", 0);
                    if ("late".equals(st)) agg[1] = 1;
                    byUser.put(user, agg);
                }
                for (int i = 0; i < apps.length(); i++) {
                    JSONObject app = apps.getJSONObject(i);
                    double[] agg = byUser.get(app.optString("user_id"));
                    app.put("_open", agg == null ? 0 : agg[0]);
                    app.put("_late", agg != null && agg[1] == 1);
                }
                data[0] = apps;
                act.runOnUiThread(render);
            } catch (Exception e) {
                act.runOnUiThread(() -> status.setText(
                        "Não foi possível carregar os clientes. Verifique a internet."));
            }
        }).start();
    }

    private void renderClients(LinearLayout list, TextView status, JSONArray apps,
                               String query, String filter) {
        list.removeAllViews();
        String q = query == null ? "" : query.trim().toLowerCase(PT);
        int shown = 0;
        double openTotal = 0;
        for (int i = 0; i < apps.length(); i++) {
            JSONObject app = apps.optJSONObject(i);
            if (app == null) continue;
            String name = app.optString("full_name", "Cliente");
            String phone = app.optString("phone");
            String email = app.optString("email");
            String st = app.optString("status");
            boolean late = app.optBoolean("_late");
            if (!q.isEmpty() && !(name + " " + phone + " " + email).toLowerCase(PT).contains(q)) continue;
            if ("ativos".equals(filter) && !"approved".equals(st) && !"active".equals(st)) continue;
            if ("pendentes".equals(filter) && ("approved".equals(st) || "active".equals(st))) continue;
            if ("atrasados".equals(filter) && !late) continue;
            shown++;
            openTotal += app.optDouble("_open", 0);
            LinearLayout card = ui.card();
            ui.cardTitle(card, name);
            ui.body(card, (phone.isEmpty() ? email : phone)
                    + "\nLimite: " + money(app.optDouble("approved_limit", 0))
                    + " · Em aberto: " + money(app.optDouble("_open", 0))
                    + "\nSituação: " + (late ? "Atrasado" : statusPt(st)));
            final JSONObject client = app;
            card.addView(ui.outline("Ver detalhe e histórico", v -> showClientDetail(client)));
            list.addView(card);
        }
        status.setText(shown == 0 ? "Nenhum cliente encontrado."
                : shown + " cliente(s) · " + money(openTotal) + " em aberto");
    }

    private void showClientDetail(JSONObject client) {
        String name = client.optString("full_name", "Cliente");
        LinearLayout page = page("CLIENTE", name,
                client.optString("phone") + " · " + client.optString("email"));
        LinearLayout card = ui.card();
        ui.cardTitle(card, "Resumo");
        ui.body(card, "Limite: " + money(client.optDouble("approved_limit", 0))
                + "\nEm aberto: " + money(client.optDouble("_open", 0))
                + "\nSituação: " + (client.optBoolean("_late") ? "Atrasado"
                : statusPt(client.optString("status"))));
        page.addView(card);
        final TextView status = ui.body(page, "Carregando histórico...");
        final LinearLayout list = new LinearLayout(act);
        list.setOrientation(LinearLayout.VERTICAL);
        page.addView(list);
        String userId = client.optString("user_id");
        new Thread(() -> {
            StringBuilder sb = new StringBuilder();
            try {
                JSONArray loans = getArray("/rest/v1/loans?select=id,principal,total_amount,status,"
                        + "requested_at,first_due_date&user_id=eq." + userId
                        + "&order=requested_at.desc&limit=100");
                sb.append("Empréstimos\n");
                if (loans.length() == 0) sb.append("Nenhum empréstimo.\n");
                for (int i = 0; i < loans.length(); i++) {
                    JSONObject loan = loans.getJSONObject(i);
                    sb.append("• ").append(dateTime(loan.optString("requested_at")))
                            .append(" · ").append(money(loan.optDouble("total_amount", 0)))
                            .append(" · ").append(statusPt(loan.optString("status")))
                            .append(" · vence ").append(dateOnly(loan.optString("first_due_date")))
                            .append("\n");
                }
                JSONArray payments = getArray("/rest/v1/early_payment_requests?select=payoff_amount,"
                        + "payment_type,status,submitted_at,created_at&user_id=eq." + userId
                        + "&order=created_at.desc&limit=100");
                sb.append("\nPagamentos antecipados\n");
                if (payments.length() == 0) sb.append("Nenhum pagamento antecipado.\n");
                for (int i = 0; i < payments.length(); i++) {
                    JSONObject pay = payments.getJSONObject(i);
                    sb.append("• ").append(dateTime(pay.optString("submitted_at",
                                    pay.optString("created_at"))))
                            .append(" · ").append(money(pay.optDouble("payoff_amount", 0)))
                            .append(" · ").append(statusPt(pay.optString("status"))).append("\n");
                }
            } catch (Exception e) {
                sb.append("Não foi possível carregar o histórico completo.");
            }
            final String text = sb.toString();
            act.runOnUiThread(() -> status.setText(text));
        }).start();
    }

    // ---------- item 10: crash reports ----------

    private void showCrashReports() {
        LinearLayout page = page("DIAGNÓSTICO", "Relatórios de erro do app",
                "Erros capturados no aparelho dos clientes, mais recentes primeiro.");
        final TextView status = ui.body(page, "Carregando relatórios...");
        final LinearLayout list = new LinearLayout(act);
        list.setOrientation(LinearLayout.VERTICAL);
        page.addView(list);
        new Thread(() -> {
            try {
                JSONArray reports = getArray("/rest/v1/app_crash_reports?select=app_version,"
                        + "build_code,exception_type,exception_message,created_at"
                        + "&order=created_at.desc&limit=100");
                act.runOnUiThread(() -> {
                    if (reports.length() == 0) {
                        status.setText("Nenhum erro registrado. Bom sinal.");
                        return;
                    }
                    status.setText(reports.length() + " relatório(s)");
                    for (int i = 0; i < reports.length(); i++) {
                        JSONObject report = reports.optJSONObject(i);
                        if (report == null) continue;
                        LinearLayout card = ui.card();
                        ui.cardTitle(card, "Versão " + report.optString("app_version")
                                + " · build " + report.optInt("build_code"));
                        ui.body(card, dateTime(report.optString("created_at")) + "\n"
                                + report.optString("exception_type") + "\n"
                                + report.optString("exception_message"));
                        list.addView(card);
                    }
                });
            } catch (Exception e) {
                act.runOnUiThread(() -> status.setText(
                        "Não foi possível carregar os relatórios de erro."));
            }
        }).start();
    }

    // ---------- item 11: exportar CSV ----------

    private void exportCsv() {
        Toast.makeText(act, "Gerando relatório...", Toast.LENGTH_SHORT).show();
        new Thread(() -> {
            try {
                JSONArray loans = getArray("/rest/v1/loans?select=id,user_id,principal,total_amount,"
                        + "status,requested_at,first_due_date&order=requested_at.desc&limit=1000");
                StringBuilder csv = new StringBuilder(
                        "emprestimo;cliente;principal;total;situacao;solicitado;vencimento\n");
                for (int i = 0; i < loans.length(); i++) {
                    JSONObject loan = loans.getJSONObject(i);
                    csv.append(csvCell(loan.optString("id"))).append(';')
                            .append(csvCell(loan.optString("user_id"))).append(';')
                            .append(String.format(Locale.US, "%.2f", loan.optDouble("principal", 0))).append(';')
                            .append(String.format(Locale.US, "%.2f", loan.optDouble("total_amount", 0))).append(';')
                            .append(csvCell(statusPt(loan.optString("status")))).append(';')
                            .append(dateTime(loan.optString("requested_at"))).append(';')
                            .append(dateOnly(loan.optString("first_due_date"))).append('\n');
                }
                Intent share = new Intent(Intent.ACTION_SEND);
                share.setType("text/csv");
                share.putExtra(Intent.EXTRA_SUBJECT, "CrediFlow - relatório de empréstimos");
                share.putExtra(Intent.EXTRA_TEXT, csv.toString());
                act.runOnUiThread(() -> act.startActivity(
                        Intent.createChooser(share, "Exportar relatório CSV")));
            } catch (Exception e) {
                act.runOnUiThread(() -> Toast.makeText(act,
                        "Não foi possível gerar o relatório.", Toast.LENGTH_LONG).show());
            }
        }).start();
    }

    // ---------- utilidades (item 9: pt-BR) ----------

    private LinearLayout page(String eyebrow, String title, String subtitle) {
        LinearLayout root = ui.page();
        ui.back(root, () -> {
            // Volta para o painel ADM recriando a home do admin pela activity.
            act.showHome();
        });
        ui.eyebrow(root, eyebrow);
        ui.title(root, title, 30);
        ui.body(root, subtitle);
        ScrollView scroll = new ScrollView(act);
        scroll.addView(root);
        scroll.setBackgroundColor(NAVY);
        act.setContentView(scroll);
        return root;
    }

    private JSONArray getArray(String path) throws Exception {
        Api.Resp resp = Api.get(path, act.accessToken);
        if (resp == null || !resp.ok() || resp.array() == null) {
            throw new Exception(resp != null ? resp.errorMessage() : "sem resposta");
        }
        return resp.array();
    }

    static String money(double value) {
        return NumberFormat.getCurrencyInstance(PT).format(value);
    }

    static String dateTime(String iso) {
        long time = parseDate(iso);
        if (time <= 0) return iso == null ? "" : iso;
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy HH:mm", PT);
        format.setTimeZone(TimeZone.getDefault());
        return format.format(new Date(time));
    }

    static String dateOnly(String iso) {
        long time = parseDate(iso);
        if (time <= 0) return iso == null ? "" : iso;
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy", PT);
        format.setTimeZone(TimeZone.getDefault());
        return format.format(new Date(time));
    }

    static long parseDate(String iso) {
        if (iso == null || iso.isEmpty()) return 0;
        String[] patterns = {"yyyy-MM-dd'T'HH:mm:ss.SSSXXX", "yyyy-MM-dd'T'HH:mm:ssXXX",
                "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", "yyyy-MM-dd'T'HH:mm:ss'Z'", "yyyy-MM-dd"};
        for (String pattern : patterns) {
            try {
                SimpleDateFormat format = new SimpleDateFormat(pattern, Locale.US);
                if (pattern.endsWith("'Z'")) format.setTimeZone(TimeZone.getTimeZone("UTC"));
                Date parsed = format.parse(iso);
                if (parsed != null) return parsed.getTime();
            } catch (Exception ignored) {
            }
        }
        return 0;
    }

    private static long startOfToday() {
        Calendar calendar = Calendar.getInstance();
        calendar.set(Calendar.HOUR_OF_DAY, 0);
        calendar.set(Calendar.MINUTE, 0);
        calendar.set(Calendar.SECOND, 0);
        calendar.set(Calendar.MILLISECOND, 0);
        return calendar.getTimeInMillis();
    }

    private static String waitText(String iso) {
        long time = parseDate(iso);
        if (time <= 0) return "agora";
        long minutes = Math.max(0, (System.currentTimeMillis() - time) / 60000);
        if (minutes < 1) return "agora";
        if (minutes < 60) return "há " + minutes + " min";
        long hours = minutes / 60;
        if (hours < 24) return "há " + hours + " h";
        return "há " + (hours / 24) + " dia(s)";
    }

    static String statusPt(String status) {
        if (status == null) return "";
        switch (status) {
            case "active": return "Ativo";
            case "late": return "Atrasado";
            case "pending": return "Pendente";
            case "approved": return "Aprovado";
            case "rejected": return "Rejeitado";
            case "paid": return "Pago";
            case "requested": return "Solicitado";
            case "under_review": return "Em análise";
            default: return status;
        }
    }

    private static String csvCell(String value) {
        if (value == null) return "";
        return "\"" + value.replace("\"", "\"\"") + "\"";
    }
}
