package br.com.guerravpn.crediflow;

import android.app.AlertDialog;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.text.InputType;
import android.view.Gravity;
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
    private static final int RED_STRONG = Color.rgb(255, 70, 70);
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

        addCapitalCard(root);

        LinearLayout actions = ui.card();
        ui.cardTitle(actions, "Clientes e conferência");
        actions.addView(ui.primary("Clientes", v -> showClients()));
        actions.addView(ui.outline("Comprovantes pendentes", v -> showPendingProofs()));
        actions.addView(ui.outline("Relatórios de erro do app", v -> showCrashReports()));
        actions.addView(ui.outline("Exportar relatório CSV", v -> exportCsv()));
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
        addCapitalCard(page);
        LinearLayout actions = ui.card();
        ui.cardTitle(actions, "Relatórios e conferência");
        actions.addView(ui.outline("Relatórios de erro do app", v -> showCrashReports()));
        actions.addView(ui.outline("Exportar relatório CSV", v -> exportCsv()));
        actions.addView(ui.outline("Comprovantes pendentes", v -> showPendingProofs()));
        actions.addView(ui.outline("Clientes", v -> showClients()));
        page.addView(actions);
    }

    // ---------- capital total / limites (RPCs admin_*) ----------

    private void addCapitalCard(LinearLayout root) {
        LinearLayout card = ui.card();
        ui.cardTitle(card, "Capital total");
        final TextView status = ui.body(card, "Carregando capital...");
        final EditText input = ui.input("Capital total para emprestar (R$)",
                InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        card.addView(input);
        card.addView(ui.primary("Salvar capital", v -> saveCapital(input, status, false)));
        card.addView(ui.outline("Limpar capital", v -> saveCapital(input, status, true)));
        root.addView(card);
        loadCapital(status, input);
    }

    private void loadCapital(final TextView status, final EditText input) {
        new Thread(() -> {
            try {
                JSONObject o = rpcObject("/rest/v1/rpc/admin_capital_status", new JSONObject());
                final String text = capitalText(o);
                final boolean hasCapital = o.has("capitalTotal") && !o.isNull("capitalTotal");
                final double capital = hasCapital ? o.optDouble("capitalTotal", 0) : 0;
                act.runOnUiThread(() -> {
                    status.setText(text);
                    if (hasCapital && input.getText().toString().trim().isEmpty()) {
                        input.setText(plainMoney(capital));
                    }
                });
            } catch (Exception e) {
                act.runOnUiThread(() -> status.setText(
                        "Não foi possível carregar o capital agora. "
                                + "Verifique a internet e tente de novo."));
            }
        }).start();
    }

    private String capitalText(JSONObject o) {
        StringBuilder sb = new StringBuilder();
        if (!o.has("capitalTotal") || o.isNull("capitalTotal")) {
            sb.append("Capital total ainda não definido. Defina abaixo quanto você "
                    + "tem para emprestar e o app avisa quando os limites passarem disso.\n");
        } else {
            sb.append("Capital total: ").append(money(o.optDouble("capitalTotal", 0))).append("\n");
            sb.append("Disponível para novos limites: ")
                    .append(moneyOrDash(o, "availableForLimits")).append("\n");
        }
        sb.append("Comprometido em limites: ").append(moneyOrDash(o, "committedLimits"));
        if (o.has("activeLimitCount") && !o.isNull("activeLimitCount")) {
            sb.append(" (").append(o.optInt("activeLimitCount", 0)).append(" cliente(s))");
        }
        sb.append("\nPrincipal em aberto: ").append(moneyOrDash(o, "openPrincipal"));
        return sb.toString();
    }

    private void saveCapital(final EditText input, final TextView status, final boolean clear) {
        final Double amount;
        if (clear) {
            amount = null;
        } else {
            try {
                amount = parseMoneyInput(input.getText().toString());
            } catch (Exception e) {
                Toast.makeText(act, "Digite o capital total, ex.: 5.000,00. "
                        + "Para apagar, use Limpar capital.", Toast.LENGTH_LONG).show();
                return;
            }
        }
        status.setText("Salvando capital...");
        new Thread(() -> {
            try {
                JSONObject body = new JSONObject();
                body.put("p_amount", amount == null ? JSONObject.NULL : amount);
                JSONObject o = rpcObject("/rest/v1/rpc/admin_set_capital_total", body);
                final String text = capitalText(o);
                act.runOnUiThread(() -> {
                    status.setText(text);
                    if (clear) input.setText("");
                    Toast.makeText(act, clear ? "Capital total limpo."
                            : "Capital total salvo.", Toast.LENGTH_SHORT).show();
                });
            } catch (Exception e) {
                act.runOnUiThread(() -> {
                    status.setText("Não foi possível salvar o capital agora. "
                            + "Verifique a internet e tente de novo.");
                    Toast.makeText(act, "Não foi possível salvar o capital.",
                            Toast.LENGTH_LONG).show();
                });
            }
        }).start();
    }

    private JSONObject rpcObject(String path, JSONObject body) throws Exception {
        Api.Resp resp = Api.post(path, body, act.accessToken);
        if (resp == null || !resp.ok()) {
            throw new Exception(resp != null ? resp.errorMessage() : "sem resposta");
        }
        JSONObject o = null;
        try {
            o = resp.object();
        } catch (Exception ignored) {
        }
        if (o == null) {
            JSONArray a = resp.array();
            if (a != null && a.length() > 0) o = a.optJSONObject(0);
        }
        if (o == null) throw new Exception("resposta vazia");
        return o;
    }

    private static String moneyOrDash(JSONObject o, String key) {
        return o.has(key) && !o.isNull(key) ? money(o.optDouble(key, 0)) : "—";
    }

    /** Aceita "5.000,00", "5000,00", "5000.00" e "R$ 5000". */
    static double parseMoneyInput(String raw) throws Exception {
        if (raw == null) throw new Exception("vazio");
        String t = raw.trim().replace("R$", "").replace(" ", "");
        if (t.isEmpty()) throw new Exception("vazio");
        if (t.contains(",")) {
            t = t.replace(".", "").replace(",", ".");
        } else if (t.matches("[0-9]{1,3}(\\.[0-9]{3})+")) {
            t = t.replace(".", ""); // "5.000" = cinco mil, sem centavos
        }
        double value = Double.parseDouble(t);
        if (value < 0 || Double.isNaN(value) || Double.isInfinite(value)) {
            throw new Exception("valor inválido");
        }
        return value;
    }

    private static String plainMoney(double value) {
        return String.format(PT, "%.2f", value);
    }

    /** Linha vermelha forte de excesso: comprometido (principal) acima do limite. */
    private TextView excessView(LinearLayout parent, double limit, double committed) {
        TextView view = new TextView(act);
        view.setTextColor(RED_STRONG);
        view.setTextSize(16);
        view.setTypeface(null, Typeface.BOLD);
        int pad = Math.round(6 * act.getResources().getDisplayMetrics().density);
        view.setPadding(0, pad, 0, pad);
        updateExcess(view, limit, committed);
        parent.addView(view);
        return view;
    }

    private void updateExcess(TextView view, double limit, double committed) {
        if (committed > limit + 0.005) {
            view.setText("Limite " + money(limit) + " · pegou "
                    + money(committed - limit) + " a mais (comprometido "
                    + money(committed) + ")");
            view.setVisibility(View.VISIBLE);
        } else {
            view.setText("");
            view.setVisibility(View.GONE);
        }
    }

    private static String whatsAppNumber(String phone) {
        if (phone == null) return "";
        String digits = phone.replaceAll("[^0-9]", "");
        if (digits.length() == 10 || digits.length() == 11) digits = "55" + digits;
        return digits.length() >= 12 ? digits : "";
    }

    private void openWhatsApp(String phone, String message) {
        String number = whatsAppNumber(phone);
        if (number.isEmpty()) {
            Toast.makeText(act, "Telefone do cliente não disponível.",
                    Toast.LENGTH_LONG).show();
            return;
        }
        try {
            String url = "https://wa.me/" + number
                    + (message == null || message.isEmpty() ? ""
                    : "?text=" + Uri.encode(message));
            act.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)));
        } catch (Exception e) {
            Toast.makeText(act, "Não foi possível abrir o WhatsApp.",
                    Toast.LENGTH_LONG).show();
        }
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
                        text += "\n" + dueText(o.optDouble("dueTodayAmount", 0),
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
                        text += "\nCapital total: " + money(o.optDouble("capitalTotal", 0))
                                + " · comprometido em limites: "
                                + moneyOrDash(o, "committedLimits")
                                + " · disponível: " + moneyOrDash(o, "availableForLimits");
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

    private String dueText(double todayAmount, int todayCount,
                           double tomorrowAmount, int tomorrowCount) {
        StringBuilder sb = new StringBuilder();
        if (todayCount > 0) {
            sb.append("⚠ Vencendo hoje: ").append(todayCount)
                    .append(" empréstimo(s) · ").append(money(todayAmount))
                    .append(" a receber hoje");
        } else {
            sb.append("Vencendo hoje: nenhum");
        }
        sb.append("\n");
        if (tomorrowCount > 0) {
            sb.append("Vencendo amanhã: ").append(tomorrowCount)
                    .append(" empréstimo(s) · ").append(money(tomorrowAmount));
        } else {
            sb.append("Vencendo amanhã: nenhum");
        }
        return sb.toString();
    }

    private String dueLocalText() throws Exception {
        JSONArray loans = getArray("/rest/v1/loans?select=total_amount,status,"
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
        return dueText(todayAmount, todayCount, tomorrowAmount, tomorrowCount);
    }

    private static String dateKey(int offsetDays) {
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DAY_OF_YEAR, offsetDays);
        return new SimpleDateFormat("yyyy-MM-dd", Locale.US).format(calendar.getTime());
    }

    private String summaryLocal() throws Exception {
        JSONArray loans = getArray("/rest/v1/loans?select=id,total_amount,principal,status,"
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
        return summaryText(receivable, due7, overdue, -1, early.length(), pendingAmount)
                + "\n" + dueText(todayAmount, todayCount, tomorrowAmount, tomorrowCount);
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
                    + "Total: " + money(groupTotal) + "\nEnviado " + waitText(oldest)
                    + " · " + dateTime(oldest));
            if (!whatsAppNumber(clientPhone).isEmpty()) {
                final String phone = clientPhone;
                card.addView(ui.outline("WhatsApp do cliente", v -> openWhatsApp(phone,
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
                JSONArray loans = getArray("/rest/v1/loans?select=id,user_id,principal,"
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
            double limit = app.optDouble("approved_limit", 0);
            double committed = app.optDouble("_principal", 0);
            boolean excess = committed > limit + 0.005;
            ui.body(card, (phone.isEmpty() ? email : phone)
                    + (excess ? "" : "\nLimite: " + money(limit))
                    + "\nEm aberto: " + money(app.optDouble("_open", 0))
                    + "\nSituação: " + (late ? "Atrasado" : statusPt(st)));
            if (excess) excessView(card, limit, committed);
            final JSONObject client = app;
            if (late && !whatsAppNumber(phone).isEmpty()) {
                final String clientPhone = phone;
                card.addView(ui.outline("WhatsApp do cliente", v -> openWhatsApp(clientPhone,
                        "Olá! Seu empréstimo no CrediFlow está vencido. "
                                + "Consegue regularizar hoje?")));
            }
            card.addView(ui.outline("Ver detalhe e histórico", v -> showClientDetail(client)));
            list.addView(card);
        }
        status.setText(shown == 0 ? "Nenhum cliente encontrado."
                : shown + " cliente(s) · " + money(openTotal) + " em aberto");
    }

    private void showClientDetail(final JSONObject client) {
        String name = client.optString("full_name", "Cliente");
        LinearLayout page = page("CLIENTE", name,
                client.optString("phone") + " · " + client.optString("email"), "Clientes");
        LinearLayout card = ui.card();
        ui.cardTitle(card, "Resumo");
        double limit = client.optDouble("approved_limit", 0);
        double committed = client.optDouble("_principal", 0);
        boolean excess = committed > limit + 0.005;
        ui.body(card, (excess ? "" : "Limite: " + money(limit) + "\n")
                + "Em aberto: " + money(client.optDouble("_open", 0))
                + "\nSituação: " + (client.optBoolean("_late") ? "Atrasado"
                : statusPt(client.optString("status"))));
        final TextView excessText = excessView(card, limit, committed);
        if (!whatsAppNumber(client.optString("phone")).isEmpty()) {
            final String phone = client.optString("phone");
            card.addView(ui.outline("WhatsApp do cliente",
                    v -> openWhatsApp(phone, "Olá! Aqui é do CrediFlow.")));
        }
        page.addView(card);

        LinearLayout limitCard = ui.card();
        ui.cardTitle(limitCard, "Alterar limite");
        ui.body(limitCard, "O app confere o capital total antes de salvar "
                + "e avisa se passar.");
        final EditText limitInput = ui.input("Novo limite (R$)",
                InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        limitInput.setText(plainMoney(limit));
        limitCard.addView(limitInput);
        limitCard.addView(ui.primary("Salvar limite",
                v -> saveClientLimit(client, limitInput, false)));
        page.addView(limitCard);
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
                double committedNow = 0;
                for (int i = 0; i < loans.length(); i++) {
                    JSONObject loan = loans.getJSONObject(i);
                    String st = loan.optString("status");
                    if ("active".equals(st) || "late".equals(st)) {
                        committedNow += loan.optDouble("principal", 0);
                    }
                }
                try {
                    client.put("_principal", committedNow);
                } catch (Exception ignored) {
                }
                final double committedFinal = committedNow;
                final double limitFinal = client.optDouble("approved_limit", 0);
                act.runOnUiThread(() -> updateExcess(excessText, limitFinal, committedFinal));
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

    private void saveClientLimit(final JSONObject client, final EditText input,
                                 final boolean force) {
        final double newLimit;
        try {
            newLimit = parseMoneyInput(input.getText().toString());
        } catch (Exception e) {
            Toast.makeText(act, "Digite o novo limite, ex.: 500,00.",
                    Toast.LENGTH_LONG).show();
            return;
        }
        Toast.makeText(act, "Salvando limite...", Toast.LENGTH_SHORT).show();
        new Thread(() -> {
            try {
                JSONObject body = new JSONObject();
                body.put("p_application_id", client.optString("id"));
                body.put("p_limit", newLimit);
                body.put("p_force", force);
                JSONObject o = rpcObject("/rest/v1/rpc/admin_set_client_limit", body);
                if (o.optBoolean("needsConfirmation", false) && !force) {
                    // NÃO salvou: passa do capital. Pergunta antes de forçar.
                    final String message = "Esse limite passa do capital total.\n\n"
                            + "Capital total: " + moneyOrDash(o, "capitalTotal") + "\n"
                            + "Já comprometido em limites: "
                            + moneyOrDash(o, "committedLimits") + "\n"
                            + "Disponível para novos limites: "
                            + moneyOrDash(o, "availableForLimits") + "\n"
                            + "Falta: " + moneyOrDash(o, "shortfall") + "\n\n"
                            + "Novo limite: " + money(o.optDouble("newLimit", newLimit))
                            + " (antes: " + moneyOrDash(o, "previousLimit") + ")\n\n"
                            + "Salvar mesmo assim?";
                    act.runOnUiThread(() -> new AlertDialog.Builder(act)
                            .setTitle("Passa do capital")
                            .setMessage(message)
                            .setNegativeButton("Cancelar", null)
                            .setPositiveButton("Salvar mesmo assim",
                                    (dialog, which) -> saveClientLimit(client, input, true))
                            .show());
                    return;
                }
                if (!o.optBoolean("ok", true)) {
                    throw new Exception("limite não salvo");
                }
                final double saved = o.has("newLimit") && !o.isNull("newLimit")
                        ? o.optDouble("newLimit", newLimit) : newLimit;
                act.runOnUiThread(() -> {
                    try {
                        client.put("approved_limit", saved);
                    } catch (Exception ignored) {
                    }
                    Toast.makeText(act, "Limite salvo: " + money(saved),
                            Toast.LENGTH_SHORT).show();
                    showClientDetail(client);
                });
            } catch (Exception e) {
                act.runOnUiThread(() -> Toast.makeText(act,
                        "Não foi possível salvar o limite agora. "
                                + "Verifique a internet e tente de novo.",
                        Toast.LENGTH_LONG).show());
            }
        }).start();
    }

    // ---------- item 10: crash reports ----------

    private void showCrashReports() {
        LinearLayout page = page("DIAGNÓSTICO", "Relatórios de erro do app",
                "Erros capturados no aparelho dos clientes, mais recentes primeiro.", "Mais");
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

    private LinearLayout page(String eyebrow, String title, String subtitle,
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
