package br.com.guerravpn.crediflow;

import android.content.Intent;
import android.net.Uri;
import android.text.InputType;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.ScrollView;
import android.widget.Toast;

import org.json.JSONArray;

import java.text.NumberFormat;
import java.util.Locale;

import org.json.JSONObject;

/**
 * 2.0.1: telas do cliente no visual dos mockups e itens de login/versão.
 * - Perfil: botão "Suporte no WhatsApp" (mockup do perfil).
 * - Login: mostrar/ocultar senha e caminho de recuperação pelo suporte.
 * - Home: mensagem para clientes e versão mínima vindas do manifesto
 *   (item 12 da auditoria ADM), sem quebrar quem está atualizado.
 *
 * Fonte compilada para smali (ClientExtra*.smali nesta pasta); o patch copia
 * os .smali para o APK e injeta nas telas. Não editar os .smali à mão.
 */
public class ClientExtra {
    private static final int CURRENT_BUILD = 206;
    private static final String SUPPORT_URL = "https://wa.me/5555920028349";

    private ClientExtra() {
    }

    public static void injectProfile(final MainActivityV06 act, LinearLayout root) {
        try {
            Ui ui = act.u != null ? act.u : new Ui(act);
            root.addView(ui.outline("Suporte no WhatsApp", v -> openSupport(act)));
        } catch (Exception ignored) {
        }
    }

    public static void injectLogin(final MainActivityV06 act, LinearLayout root,
                                   final EditText email, final EditText password,
                                   final TextView error) {
        try {
            Ui ui = act.u != null ? act.u : new Ui(act);
            email.setImeOptions(EditorInfo.IME_ACTION_NEXT);
            email.setAutofillHints(View.AUTOFILL_HINT_EMAIL_ADDRESS);
            password.setImeOptions(EditorInfo.IME_ACTION_DONE);
            password.setAutofillHints(View.AUTOFILL_HINT_PASSWORD);
            final boolean[] visible = {false};
            Button toggle = ui.outline("Mostrar senha", v -> {
                visible[0] = !visible[0];
                password.setInputType(visible[0]
                        ? InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD
                        : InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
                password.setSelection(password.getText().length());
                ((Button) v).setText(visible[0] ? "Ocultar senha" : "Mostrar senha");
            });
            root.addView(toggle);
            root.addView(ui.outline("Esqueci minha senha", v -> {
                if (error != null) {
                    error.setText("Para recuperar o acesso, fale com o suporte no WhatsApp. "
                            + "Nunca compartilhe sua senha.");
                }
                openSupport(act);
            }));
            ui.caption(root, "Use o e-mail aprovado no cadastro. "
                    + "Se a sessão expirar, entre novamente com e-mail e senha.");
        } catch (Exception ignored) {
        }
    }

    /** Item 12: mensagem/versão mínima do manifesto, checado fora da UI. */
    public static void injectHome(final MainActivityV06 act, final LinearLayout root) {
        checkLimitExcess(act, root);
        new Thread(() -> {
            try {
                Api.Resp resp = Api.get("/functions/v1/crediflow-center?manifest=1"
                        + "&channel=beta&current=" + CURRENT_BUILD, act.accessToken);
                if (resp == null || !resp.ok() || resp.object() == null) return;
                JSONObject manifest = resp.object();
                final String message = manifest.optString("clientMessage",
                        manifest.optString("message", ""));
                final int minimum = manifest.optInt("minimumSupportedVersionCode", 0);
                final boolean outdated = minimum > CURRENT_BUILD;
                if (!outdated && message.trim().isEmpty()) return;
                act.runOnUiThread(() -> {
                    try {
                        Ui ui = act.u != null ? act.u : new Ui(act);
                        LinearLayout card = ui.card();
                        ui.cardTitle(card, outdated ? "Atualização necessária" : "Aviso");
                        ui.body(card, outdated
                                ? "Esta versão não é mais suportada. Atualize o CrediFlow "
                                + "em Meu perfil > Atualizações para continuar."
                                : message);
                        if (outdated) {
                            card.addView(ui.primary("Atualizar agora", v -> {
                                try {
                                    act.startActivity(new Intent(act, UpdateActivity.class));
                                } catch (Exception e) {
                                    Toast.makeText(act,
                                            "Abra Meu perfil > Atualizações.",
                                            Toast.LENGTH_LONG).show();
                                }
                            }));
                        }
                        root.addView(card, Math.min(2, root.getChildCount()));
                    } catch (Exception ignored) {
                    }
                });
            } catch (Exception ignored) {
                // Sem internet/manifesto: home segue normal, sem travar o cliente.
            }
        }).start();
    }


    /**
     * Excesso em vermelho na home do cliente: o limite está em
     * credit_limits.limit_amount (mesma fonte da home) e o comprometido é a
     * soma do principal dos empréstimos active/late. Sem limite conhecido ou
     * sem excesso, nada aparece.
     */
    private static void checkLimitExcess(final MainActivityV06 act,
                                         final LinearLayout root) {
        new Thread(() -> {
            try {
                if (act.userId == null || act.userId.isEmpty()) return;
                Api.Resp limitResp = Api.get("/rest/v1/credit_limits?select=limit_amount"
                        + "&user_id=eq." + act.userId + "&active=eq.true&limit=1",
                        act.accessToken);
                if (limitResp == null || !limitResp.ok() || limitResp.array() == null
                        || limitResp.array().length() == 0) return;
                JSONObject limitRow = limitResp.array().optJSONObject(0);
                if (limitRow == null || limitRow.isNull("limit_amount")) return;
                final double limit = limitRow.optDouble("limit_amount", 0);
                if (limit <= 0) return;
                Api.Resp loansResp = Api.get("/rest/v1/loans?select=principal,status"
                        + "&user_id=eq." + act.userId + "&limit=200", act.accessToken);
                if (loansResp == null || !loansResp.ok() || loansResp.array() == null) return;
                double committed = 0;
                JSONArray loans = loansResp.array();
                for (int i = 0; i < loans.length(); i++) {
                    JSONObject loan = loans.optJSONObject(i);
                    if (loan == null) continue;
                    String status = loan.optString("status");
                    if ("active".equals(status) || "late".equals(status)) {
                        committed += loan.optDouble("principal", 0);
                    }
                }
                if (committed <= limit + 0.005) return;
                final double committedFinal = committed;
                act.runOnUiThread(() -> {
                    try {
                        Ui ui = act.u != null ? act.u : new Ui(act);
                        LinearLayout card = ui.card();
                        ui.cardTitle(card, "Acima do limite");
                        TextView warning = new TextView(act);
                        warning.setText("Limite " + money(limit) + " · pegou "
                                + money(committedFinal - limit)
                                + " a mais (comprometido " + money(committedFinal) + ")");
                        warning.setTextColor(android.graphics.Color.rgb(255, 70, 70));
                        warning.setTextSize(16);
                        warning.setTypeface(null, android.graphics.Typeface.BOLD);
                        card.addView(warning);
                        ui.body(card, "Você está acima do limite aprovado. "
                                + "Novos empréstimos podem ficar bloqueados até "
                                + "regularizar.");
                        root.addView(card, Math.min(2, root.getChildCount()));
                    } catch (Exception ignored) {
                    }
                });
            } catch (Exception ignored) {
                // Sem internet/limite: home segue normal.
            }
        }).start();
    }

    // ---------- barra de abas inferior (mockup: Início/Empréstimos/Simular/Perfil) ----------

    public static void injectBottomNav(final MainActivityV06 act, LinearLayout root,
                                       final String current) {
        try {
            LinearLayout bar = new LinearLayout(act);
            bar.setOrientation(LinearLayout.HORIZONTAL);
            bar.setBackgroundColor(android.graphics.Color.rgb(10, 30, 54));
            int pad = Math.round(10 * act.getResources().getDisplayMetrics().density);
            bar.setPadding(pad, pad, pad, pad);
            String[][] tabs = {{"⌂", "Início"}, {"☰", "Empréstimos"},
                    {"%", "Simular"}, {"👤", "Perfil"}};
            for (String[] tab : tabs) {
                final String label = tab[1];
                TextView item = new TextView(act);
                item.setText(tab[0] + "\n" + label);
                item.setGravity(android.view.Gravity.CENTER);
                item.setTextSize(13);
                boolean selected = label.equals(current);
                item.setTextColor(selected
                        ? android.graphics.Color.rgb(88, 214, 141)
                        : android.graphics.Color.rgb(169, 184, 205));
                if (selected) item.setTypeface(null, android.graphics.Typeface.BOLD);
                item.setLayoutParams(new LinearLayout.LayoutParams(
                        0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
                item.setOnClickListener(v -> {
                    if (label.equals(current)) return;
                    if ("Início".equals(label)) act.showHome();
                    else if ("Perfil".equals(label)) act.showProfile();
                    else if ("Empréstimos".equals(label)) showLoans(act);
                    else showSimulate(act);
                });
                bar.addView(item);
            }
            root.addView(bar);
        } catch (Exception ignored) {
        }
    }

    private static LinearLayout clientPage(MainActivityV06 act, String title, String subtitle) {
        Ui ui = act.u != null ? act.u : new Ui(act);
        LinearLayout root = ui.page();
        ui.title(root, title, 30);
        ui.body(root, subtitle);
        ScrollView scroll = new ScrollView(act);
        scroll.addView(root);
        act.setContentView(scroll);
        return root;
    }

    private static void showLoans(final MainActivityV06 act) {
        Ui ui = act.u != null ? act.u : new Ui(act);
        LinearLayout root = clientPage(act, "Meus empréstimos",
                "Acompanhe seus empréstimos e vencimentos.");
        JSONArray loans = act.currentLoans;
        if (loans == null || loans.length() == 0) {
            ui.body(root, "Nenhum empréstimo ativo no momento.");
        } else {
            for (int i = 0; i < loans.length(); i++) {
                org.json.JSONObject loan = loans.optJSONObject(i);
                if (loan == null) continue;
                LinearLayout card = ui.card();
                ui.cardTitle(card, "Empréstimo pessoal");
                ui.body(card, "Total: " + money(loan.optDouble("total_amount", 0))
                        + "\nSituação: " + loan.optString("status")
                        + "\nVencimento: " + loan.optString("first_due_date"));
                root.addView(card);
            }
        }
        root.addView(ui.primary("Solicitar empréstimo", v -> act.showHome()));
        injectBottomNav(act, root, "Empréstimos");
    }

    private static void showSimulate(final MainActivityV06 act) {
        Ui ui = act.u != null ? act.u : new Ui(act);
        LinearLayout root = clientPage(act, "Simular",
                "Informe o valor e o número de parcelas para ver a simulação.");
        final EditText amount = ui.input("Valor (ex.: 500,00)",
                android.text.InputType.TYPE_CLASS_NUMBER
                        | android.text.InputType.TYPE_NUMBER_FLAG_DECIMAL);
        final EditText installments = ui.input("Parcelas (ex.: 5)",
                android.text.InputType.TYPE_CLASS_NUMBER);
        root.addView(amount);
        root.addView(installments);
        final TextView result = ui.body(root, "");
        root.addView(ui.primary("Simular", v -> {
            final double value;
            final int count;
            try {
                value = Double.parseDouble(amount.getText().toString()
                        .trim().replace(".", "").replace(",", "."));
                count = Integer.parseInt(installments.getText().toString().trim());
                if (value <= 0 || count <= 0) throw new NumberFormatException();
            } catch (Exception e) {
                result.setText("Confira o valor e o número de parcelas.");
                return;
            }
            result.setText("Simulando...");
            new Thread(() -> {
                String text;
                try {
                    Api.Resp resp = Api.clientLoanPreview(act.accessToken, value, count, null);
                    if (resp != null && resp.ok() && resp.object() != null) {
                        org.json.JSONObject o = resp.object();
                        text = "Total: " + money(o.optDouble("totalAmount",
                                o.optDouble("total_amount", 0)))
                                + "\nParcela: " + money(o.optDouble("installmentAmount",
                                o.optDouble("installment_amount", 0)));
                    } else {
                        text = "Não foi possível simular agora. Tente novamente.";
                    }
                } catch (Exception e) {
                    text = "Não foi possível simular agora. Verifique a internet.";
                }
                final String shown = text;
                act.runOnUiThread(() -> result.setText(shown));
            }).start();
        }));
        injectBottomNav(act, root, "Simular");
    }

    private static String money(double value) {
        return NumberFormat.getCurrencyInstance(new Locale("pt", "BR")).format(value);
    }

    private static void openSupport(MainActivityV06 act) {
        try {
            act.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(SUPPORT_URL)));
        } catch (Exception e) {
            Toast.makeText(act, "Suporte no WhatsApp: (055) 9 2002-8349",
                    Toast.LENGTH_LONG).show();
        }
    }
}
