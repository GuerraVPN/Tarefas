package br.com.guerravpn.crediflow;

import android.app.AlertDialog;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.text.InputType;
import android.view.View;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.text.NumberFormat;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;

/**
 * 2.0.1: segunda metade do painel ADM (ver AdminExtra): card de capital
 * total, salvar/limpar capital, alterar limite do cliente com verificação
 * do capital (RPCs admin_*), excesso em vermelho, WhatsApp do cliente,
 * detalhe/histórico do cliente, crash reports, exportar CSV e utilidades
 * pt-BR compartilhadas com AdminExtra. Separado só para cada .smali caber
 * no commit; comportamento idêntico ao da classe única original.
 *
 * Fonte compilada para smali (AdminCapital*.smali nesta pasta).
 * Não editar os .smali à mão.
 */
public class AdminCapital {
    private static final int RED_STRONG = Color.rgb(255, 70, 70);
    static final Locale PT = new Locale("pt", "BR");

    private final MainActivityV06 act;
    private final Ui ui;
    private final AdminExtra host;

    AdminCapital(MainActivityV06 act, Ui ui, AdminExtra host) {
        this.act = act;
        this.ui = ui;
        this.host = host;
    }

    // ---------- capital total / limites (RPCs admin_*) ----------

    void addCapitalCard(LinearLayout root) {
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

    static String moneyOrDash(JSONObject o, String key) {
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
    TextView excessView(LinearLayout parent, double limit, double committed) {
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

    static String whatsAppNumber(String phone) {
        if (phone == null) return "";
        String digits = phone.replaceAll("[^0-9]", "");
        if (digits.length() == 10 || digits.length() == 11) digits = "55" + digits;
        return digits.length() >= 12 ? digits : "";
    }

    void openWhatsApp(String phone, String message) {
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

    // ---------- detalhe/histórico do cliente e alterar limite ----------

    void showClientDetail(final JSONObject client) {
        String name = client.optString("full_name", "Cliente");
        LinearLayout page = host.page("CLIENTE", name,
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

    void showCrashReports() {
        LinearLayout page = host.page("DIAGNÓSTICO", "Relatórios de erro do app",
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

    void exportCsv() {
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

    // ---------- utilidades compartilhadas (item 9: pt-BR) ----------

    JSONArray getArray(String path) throws Exception {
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

    static String waitText(String iso) {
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

    static String dueText(double todayAmount, int todayCount,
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

    static long startOfToday() {
        Calendar calendar = Calendar.getInstance();
        calendar.set(Calendar.HOUR_OF_DAY, 0);
        calendar.set(Calendar.MINUTE, 0);
        calendar.set(Calendar.SECOND, 0);
        calendar.set(Calendar.MILLISECOND, 0);
        return calendar.getTimeInMillis();
    }
}
