package br.com.guerravpn.crediflow;

import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.Gravity;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * 2.0.1: painel ADM no visual dos mockups aprovados (azul escuro/verde) e
 * itens 3, 5, 6, 7, 8, 9, 10 e 11 da auditoria do painel ADM:
 * resumo financeiro, fila de comprovantes só pendentes agrupada por
 * comprovante com "Confirmar todos", clientes com busca/filtros, detalhe e
 * histórico do cliente, crash reports, exportar CSV e datas/valores pt-BR.
 *
 * Dividido em duas classes no mesmo pacote, sem mudar comportamento, para
 * cada .smali caber no commit: AdminExtra (abas, resumo, comprovantes e
 * lista de clientes) e AdminCapital (capital total, limite do cliente,
 * excesso em vermelho, WhatsApp, detalhe/histórico do cliente, crash
 * reports, CSV e utilidades pt-BR compartilhadas).
 *
 * Fonte compilada para smali (AdminExtra*.smali e AdminCapital*.smali
 * nesta pasta); o patch copia os .smali para o APK e injeta inject() na
 * tela inicial do AdminUi. Não editar os .smali à mão.
 */
public class AdminExtra {
    private static final int NAVY = Color.rgb(6, 20, 38);
    private static final int GREEN = Color.rgb(88, 214, 141);
    private static final int MUTED = Color.rgb(169, 184, 205);

    private final MainActivityV06 act;
    private final Ui ui;
    private final AdminCapital capital;

    private AdminExtra(MainActivityV06 act) {
        this.act = act;
        this.ui = act.u != null ? act.u : new Ui(act);
        this.capital = new AdminCapital(act, ui, this);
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

        capital.addCapitalCard(root);

        LinearLayout actions = ui.card();
        ui.cardTitle(actions, "Clientes e conferência");
        actions.addView(ui.primary("Clientes", v -> showClients()));
        actions.addView(ui.outline("Comprovantes pendentes", v -> showPendingProofs()));
        actions.addView(ui.outline("Relatórios de erro do app", v -> capital.showCrashReports()));
        actions.addView(ui.outline("Exportar relatório CSV", v -> capital.exportCsv()));
        root.addView(actions);
        // Barra de abas no fim da home: post roda depois que o AdminUi
        // terminou de montar as seções dele abaixo do inject.
        root.post(() -> {
            try {
                root.addView(tabBar("Início"));
            } catch (Exception ignored) {
            }
        });
    }

    // ---------- barra de abas inferior do ADM ----------

    private void showAdminHome() {
        // showHome() é a home do CLIENTE ("Minha conta"); o painel ADM é
        // AdminUi.show() (mesmo caminho do login de admin). O "voltar" antigo
        // das páginas caía na home do cliente; agora volta ao painel ADM.
        try {
            new AdminUi(act).show();
        } catch (Exception e) {
            act.showHome();
        }
    }

    private LinearLayout tabBar(final String current) {
        LinearLayout bar = new LinearLayout(act);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setBackgroundColor(Color.rgb(10, 30, 54));
        int pad = Math.round(10 * act.getResources().getDisplayMetrics().density);
        bar.setPadding(pad, pad, pad, pad);
        String[][] tabs = {{"⌂", "Início"}, {"✓", "Comprovantes"},
                {"☰", "Clientes"}, {"⋯", "Mais"}};
        for (String[] tab : tabs) {
            final String label = tab[1];
            TextView item = new TextView(act);
            item.setText(tab[0] + "\n" + label);
            item.setGravity(Gravity.CENTER);
            item.setTextSize(13);
            boolean selected = label.equals(current);
            item.setTextColor(selected ? GREEN : MUTED);
            if (selected) item.setTypeface(null, Typeface.BOLD);
            item.setLayoutParams(new LinearLayout.LayoutParams(
                    0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
            item.setOnClickListener(v -> {
                if (label.equals(current)) return;
                if ("Início".equals(label)) showAdminHome();
                else if ("Comprovantes".equals(label)) showPendingProofs();
                else if ("Clientes".equals(label)) showClients();
                else showMore();
            });
            bar.addView(item);
        }
        return bar;
    }

    private void showMore() {
        LinearLayout page = page("ADMINISTRAÇÃO", "Mais",
                "Capital total, relatórios e exportação.", "Mais");
        capital.addCapitalCard(page);
        LinearLayout actions = ui.card();
        ui.cardTitle(actions, "Relatórios e conferência");
        actions.addView(ui.outline("Relatórios de erro do app", v -> capital.showCrashReports()));
        actions.addView(ui.outline("Exportar relatório CSV", v -> capital.exportCsv()));
        actions.addView(ui.outline("Comprovantes pendentes", v -> showPendingProofs()));
        actions.addView(ui.outline("Clientes", v -> showClients()));
        page.addView(actions);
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
                    if (o.has("dueTodayAmount") || o.has("dueTomorrowAmount")) {
                        text += "\n" + AdminCapital.dueText(o.optDouble("dueTodayAmount", 0),
                                o.optInt("dueTodayCount", 0),
                                o.optDouble("dueTomorrowAmount", 0),
                                o.optInt("dueTomorrowCount", 0));
                    } else {
                        // admin-summary antigo, sem os campos novos.
                        try {
                            text += "\n" + dueLocalText();
                        } catch (Exception ignored) {
                        }
                    }
                    if (o.has("capitalTotal") && !o.isNull("capitalTotal")) {
                        text += "\nCapital total: " + AdminCapital.money(o.optDouble("capitalTotal", 0))
                                + " · comprometido em limites: "
                                + AdminCapital.moneyOrDash(o, "committedLimits")
                                + " · disponível: " + AdminCapital.moneyOrDash(o, "availableForLimits");
                    }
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
        if (receivable >= 0) sb.append("A receber: ").append(AdminCapital.money(receivable)).append("\n");
        if (due7 >= 0) sb.append("Vencendo em 7 dias: ").append(AdminCapital.money(due7)).append("\n");
        if (overdue >= 0) sb.append("Atrasado: ").append(AdminCapital.money(overdue)).append("\n");
        if (receivedMonth >= 0) sb.append("Recebido no mês: ").append(AdminCapital.money(receivedMonth)).append("\n");
        if (pendingCount >= 0) {
            sb.append("Comprovantes pendentes: ").append(pendingCount);
            if (pendingAmount >= 0) sb.append(" · ").append(AdminCapital.money(pendingAmount));
        }
        return sb.toString().trim();
    }

    private String dueLocalText() throws Exception {
        JSONArray loans = capital.getArray("/rest/v1/loans?select=total_amount,status,"
                + "first_due_date&limit=1000");
        String today = dateKey(0);
        String tomorrow = dateKey(1);
        double todayAmount = 0;
        double tomorrowAmount = 0;
        int todayCount = 0;
        int tomorrowCount = 0;
        for (int i = 0; i < loans.length(); i++) {
            JSONObject loan = loans.getJSONObject(i);
            String status = loan.optString("status");
            if (!"active".equals(status) && !"late".equals(status)) continue;
            String due = loan.optString("first_due_date");
            if (due.length() > 10) due = due.substring(0, 10);
            if (today.equals(due)) {
                todayAmount += loan.optDouble("total_amount", 0);
                todayCount++;
            } else if (tomorrow.equals(due)) {
                tomorrowAmount += loan.optDouble("total_amount", 0);
                tomorrowCount++;
            }
        }
        return AdminCapital.dueText(todayAmount, todayCount, tomorrowAmount, tomorrowCount);
    }

    private static String dateKey(int offsetDays) {
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DAY_OF_YEAR, offsetDays);
        return new SimpleDateFormat("yyyy-MM-dd", Locale.US).format(calendar.getTime());
    }

    private String summaryLocal() throws Exception {
        JSONArray loans = capital.getArray("/rest/v1/loans?select=id,total_amount,principal,status,"
                + "first_due_date,settlement_amount&limit=1000");
        double receivable = 0;
        double due7 = 0;
        double overdue = 0;
        double todayAmount = 0;
        double tomorrowAmount = 0;
        int todayCount = 0;
        int tomorrowCount = 0;
        String todayKey = dateKey(0);
        String tomorrowKey = dateKey(1);
        long now = System.currentTimeMillis();
        long week = now + 7L * 24 * 3600 * 1000;
        for (int i = 0; i < loans.length(); i++) {
            JSONObject loan = loans.getJSONObject(i);
            String status = loan.optString("status");
            if (!"active".equals(status) && !"late".equals(status)) continue;
            double total = loan.optDouble("total_amount", 0);
            receivable += total;
            String dueKey = loan.optString("first_due_date");
            if (dueKey.length() > 10) dueKey = dueKey.substring(0, 10);
            if (todayKey.equals(dueKey)) {
                todayAmount += total;
                todayCount++;
            } else if (tomorrowKey.equals(dueKey)) {
                tomorrowAmount += total;
                tomorrowCount++;
            }
            long due = AdminCapital.parseDate(loan.optString("first_due_date"));
            if ("late".equals(status) || (due > 0 && due < AdminCapital.startOfToday())) {
                overdue += total;
            } else if (due > 0 && due <= week) {
                due7 += total;
            }
        }
        JSONArray early = capital.getArray("/rest/v1/early_payment_requests?select=payoff_amount,status"
                + "&status=eq.pending&limit=500");
        double pendingAmount = 0;
        for (int i = 0; i < early.length(); i++) {
            pendingAmount += early.getJSONObject(i).optDouble("payoff_amount", 0);
        }
        return summaryText(receivable, due7, overdue, -1, early.length(), pendingAmount)
                + "\n" + AdminCapital.dueText(todayAmount, todayCount, tomorrowAmount, tomorrowCount);
    }

    // ---------- itens 3 e 6: comprovantes pendentes agrupados ----------

    private void showPendingProofs() {
        LinearLayout page = page("CONFERÊNCIA", "Comprovantes pendentes",
                "Só pendentes, agrupados por comprovante. Confirme somente depois de conferir o Pix.",
                "Comprovantes");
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
                    items = capital.getArray("/rest/v1/early_payment_requests?select=id,loan_id,user_id,"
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
        status.setText(count + " comprovante(s) pendente(s) · total " + AdminCapital.money(total));
        for (List<JSONObject> group : groups.values()) {
            double groupTotal = 0;
            String oldest = "";
            for (JSONObject item : group) {
                groupTotal += item.optDouble("payoff_amount", 0);
                String when = item.optString("submitted_at", item.optString("created_at"));
                if (oldest.isEmpty() || when.compareTo(oldest) < 0) oldest = when;
            }
            JSONObject first = group.get(0);
            JSONObject profile = first.optJSONObject("profile");
            String clientName = profile != null ? profile.optString("full_name")
                    : first.optString("full_name");
            String clientPhone = profile != null ? profile.optString("phone")
                    : first.optString("phone");
            LinearLayout card = ui.card();
            ui.cardTitle(card, group.size() > 1
                    ? "Pagar todos · " + group.size() + " empréstimos"
                    : "Comprovante pendente");
            ui.body(card, (clientName.isEmpty() ? "" : clientName + "\n")
                    + "Total: " + AdminCapital.money(groupTotal) + "\nEnviado " + AdminCapital.waitText(oldest)
                    + " · " + AdminCapital.dateTime(oldest));
            if (!AdminCapital.whatsAppNumber(clientPhone).isEmpty()) {
                final String phone = clientPhone;
                card.addView(ui.outline("WhatsApp do cliente", v -> capital.openWhatsApp(phone,
                        "Olá! Recebi seu comprovante no CrediFlow e já vou conferir.")));
            }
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
                .setMessage("Confirme somente se o Pix de " + AdminCapital.money(total)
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

    // ---------- itens 7 e 8: clientes, busca/filtro (detalhe em AdminCapital) ----------

    private void showClients() {
        LinearLayout page = page("CLIENTES", "Clientes",
                "Busque por nome, telefone ou e-mail e filtre por situação.", "Clientes");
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
                filter[0] = name.toLowerCase(AdminCapital.PT);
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
                JSONArray apps = capital.getArray("/rest/v1/credit_applications?select=id,user_id,status,"
                        + "email,full_name,phone,approved_limit,created_at"
                        + "&order=created_at.desc&limit=500");
                JSONArray loans = capital.getArray("/rest/v1/loans?select=id,user_id,principal,"
                        + "total_amount,status,first_due_date&limit=1000");
                Map<String, double[]> byUser = new LinkedHashMap<>();
                for (int i = 0; i < loans.length(); i++) {
                    JSONObject loan = loans.getJSONObject(i);
                    String user = loan.optString("user_id");
                    double[] agg = byUser.containsKey(user) ? byUser.get(user) : new double[3];
                    String st = loan.optString("status");
                    if ("active".equals(st) || "late".equals(st)) {
                        agg[0] += loan.optDouble("total_amount", 0);
                        // Comprometido = principal (sem juros), para o excesso.
                        agg[2] += loan.optDouble("principal", 0);
                    }
                    if ("late".equals(st)) agg[1] = 1;
                    byUser.put(user, agg);
                }
                for (int i = 0; i < apps.length(); i++) {
                    JSONObject app = apps.getJSONObject(i);
                    double[] agg = byUser.get(app.optString("user_id"));
                    app.put("_open", agg == null ? 0 : agg[0]);
                    app.put("_late", agg != null && agg[1] == 1);
                    app.put("_principal", agg == null ? 0 : agg[2]);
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
        String q = query == null ? "" : query.trim().toLowerCase(AdminCapital.PT);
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
            if (!q.isEmpty() && !(name + " " + phone + " " + email).toLowerCase(AdminCapital.PT).contains(q)) continue;
            if ("ativos".equals(filter) && !"approved".equals(st) && !"active".equals(st)) continue;
            if ("pendentes".equals(filter) && ("approved".equals(st) || "active".equals(st))) continue;
            if ("atrasados".equals(filter) && !late) continue;
            shown++;
            openTotal += app.optDouble("_open", 0);
            LinearLayout card = ui.card();
            ui.cardTitle(card, name);
            double limit = app.optDouble("approved_limit", 0);
            double committed = app.optDouble("_principal", 0);
            boolean excess = committed > limit + 0.005;
            ui.body(card, (phone.isEmpty() ? email : phone)
                    + (excess ? "" : "\nLimite: " + AdminCapital.money(limit))
                    + "\nEm aberto: " + AdminCapital.money(app.optDouble("_open", 0))
                    + "\nSituação: " + (late ? "Atrasado" : AdminCapital.statusPt(st)));
            if (excess) capital.excessView(card, limit, committed);
            final JSONObject client = app;
            if (late && !AdminCapital.whatsAppNumber(phone).isEmpty()) {
                final String clientPhone = phone;
                card.addView(ui.outline("WhatsApp do cliente", v -> capital.openWhatsApp(clientPhone,
                        "Olá! Seu empréstimo no CrediFlow está vencido. "
                                + "Consegue regularizar hoje?")));
            }
            card.addView(ui.outline("Ver detalhe e histórico", v -> capital.showClientDetail(client)));
            list.addView(card);
        }
        status.setText(shown == 0 ? "Nenhum cliente encontrado."
                : shown + " cliente(s) · " + AdminCapital.money(openTotal) + " em aberto");
    }

    // ---------- utilidades (item 9: pt-BR) ----------

    LinearLayout page(String eyebrow, String title, String subtitle,
                              final String currentTab) {
        final LinearLayout root = ui.page();
        ui.back(root, () -> showAdminHome());
        ui.eyebrow(root, eyebrow);
        ui.title(root, title, 30);
        ui.body(root, subtitle);
        ScrollView scroll = new ScrollView(act);
        scroll.addView(root);
        scroll.setBackgroundColor(NAVY);
        act.setContentView(scroll);
        // Barra no fim da página (post: conteúdo é adicionado depois daqui;
        // listas assíncronas entram nos containers acima da barra).
        root.post(() -> {
            try {
                root.addView(tabBar(currentTab));
            } catch (Exception ignored) {
            }
        });
        return root;
    }
}
