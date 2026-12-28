package br.com.guerravpn.crediflow.app;

import android.content.Intent;
import android.graphics.Color;
import android.net.Uri;
import android.text.InputType;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/** Painel ADM 2.1.0 — abas Início/Comprovantes/Clientes/Mais, fixas embaixo. */
public final class AdminScreens {
    private AdminScreens() {}

    static LinearLayout bar(MainActivity a, int active) {
        return a.ui.tabBar(new String[]{"Início", "Comprovantes", "Clientes", "Mais"},
                new String[]{"⌂", "▤", "◉", "▦"}, active, true, i -> show(a, i));
    }
    static void show(MainActivity a, int tab) {
        if (tab == 0) resumo(a);
        else if (tab == 1) comprovantes(a);
        else if (tab == 2) clientes(a, "");
        else mais(a);
    }
    static LinearLayout head(MainActivity a, String title, String sub) {
        LinearLayout h = a.ui.col();
        h.setBackground(a.ui.headerBg());
        a.ui.pad(h, 16, 20, 16, 26);
        h.addView(a.ui.logo(true, 20));
        TextView t = a.ui.text(title, 30, Color.WHITE, true);
        t.setLayoutParams(a.ui.lpM(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, 0, 16, 0, 2));
        h.addView(t);
        if (sub != null) h.addView(a.ui.body(sub, true));
        return h;
    }
    static LinearLayout metric(MainActivity a, String k, String v, String sub) {
        LinearLayout c = a.ui.card(true);
        LinearLayout.LayoutParams p = a.ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT);
        p.weight = 1; p.setMargins(a.ui.dp(4), 0, a.ui.dp(4), a.ui.dp(12));
        c.setLayoutParams(p);
        c.addView(a.ui.small(k, true));
        c.addView(a.ui.text(v, 21, Color.WHITE, true));
        if (sub != null) c.addView(a.ui.small(sub, true));
        return c;
    }

    // ---------- resumo ----------
    static void resumo(MainActivity a) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Painel ADM", "Resumo financeiro do CrediFlow"));
        LinearLayout c = a.page(true, 16);
        c.addView(a.ui.body("Carregando…", true));
        root.addView(c);
        a.setScreen(root, bar(a, 0), true);
        a.bg(() -> {
            Api.Resp r = Api.get("/functions/v1/admin-summary", true);
            JSONObject s = r.ok() ? r.object() : null;
            a.uiRun(() -> renderResumo(a, s));
        });
    }
    static void renderResumo(MainActivity a, JSONObject s) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Painel ADM", "Resumo financeiro do CrediFlow"));
        LinearLayout c = a.page(true, 16);
        if (s == null) {
            c.addView(a.ui.body("Não foi possível carregar o resumo agora.", true));
            Button retry = a.ui.primary("Tentar de novo");
            retry.setOnClickListener(v -> resumo(a));
            c.addView(retry);
            root.addView(c); a.setScreen(root, bar(a, 0), true); return;
        }
        LinearLayout r1 = a.ui.row();
        r1.addView(metric(a, "A receber", Fmt.money(s.optDouble("receivableAmount", 0)), null));
        JSONObject pp = s.optJSONObject("pendingProofs");
        r1.addView(metric(a, "Comprovantes pendentes",
                String.valueOf(pp != null ? pp.optInt("count", 0) : 0),
                pp != null ? Fmt.money(pp.optDouble("amount", 0)) : null));
        c.addView(r1);
        LinearLayout r2 = a.ui.row();
        r2.addView(metric(a, "Vencendo em 7 dias", Fmt.money(s.optDouble("dueNext7DaysAmount", 0)),
                s.optInt("dueNext7DaysCount", 0) + " parcelas"));
        r2.addView(metric(a, "Atrasado", Fmt.money(s.optDouble("overdueAmount", 0)),
                s.optInt("overdueCount", 0) + " parcelas"));
        c.addView(r2);
        LinearLayout r3 = a.ui.row();
        r3.addView(metric(a, "Recebido no mês", Fmt.money(s.optDouble("receivedThisMonthAmount", 0)), null));
        r3.addView(metric(a, "Empréstimos ativos", String.valueOf(s.optInt("activeLoans", 0)), null));
        c.addView(r3);
        // vencendo hoje/amanhã
        LinearLayout due = a.ui.card(true);
        due.setBackground(a.ui.bg(0x33F59E0B, 20, 0xFFF59E0B, 1));
        due.addView(a.ui.text("⚠ Vencendo hoje: " + Fmt.money(s.optDouble("dueTodayAmount", 0))
                + " (" + s.optInt("dueTodayCount", 0) + ")", 15, Ui.AMBER_LT, true));
        due.addView(a.ui.text("Amanhã: " + Fmt.money(s.optDouble("dueTomorrowAmount", 0))
                + " (" + s.optInt("dueTomorrowCount", 0) + ")", 15, Color.WHITE, true));
        c.addView(due);
        // capital
        LinearLayout cap = a.ui.card(true);
        cap.addView(a.ui.text("Capital total", 17, Color.WHITE, true));
        if (s.isNull("capitalTotal")) {
            cap.addView(a.ui.body("Nenhum capital definido. Defina em Mais → Capital total para verificar limites.", true));
        } else {
            double capital = s.optDouble("capitalTotal", 0);
            double committed = s.optDouble("committedLimits", 0);
            cap.addView(a.ui.text(Fmt.money(capital), 26, Color.WHITE, true));
            cap.addView(a.ui.progress(capital > 0 ? committed / capital : 0, Ui.GREEN, true));
            cap.addView(a.kv("Comprometido em limites", Fmt.money(committed), true));
            cap.addView(a.kv("Disponível p/ novos limites", Fmt.money(s.optDouble("availableForLimits", 0)), true));
        }
        Button capBtn = a.ui.smallBtn("Gerenciar capital", Ui.NAVY700, Color.WHITE, false);
        capBtn.setOnClickListener(v -> capital(a));
        LinearLayout cr = a.ui.row(); cr.addView(capBtn); cap.addView(cr);
        c.addView(cap);
        c.addView(a.ui.section("Acesso rápido", true));
        String[][] quick = {{"Empréstimos ativos", "a"}, {"Quem cobrar (vencendo/atrasado)", "q"},
                {"Relatório do mês", "m"}, {"Comprovantes pendentes", "1"}, {"Clientes", "2"},
                {"Solicitações de empréstimo", "s"}, {"Cadastros em análise", "c"}};
        for (String[] q : quick) {
            LinearLayout item = a.ui.card(true);
            LinearLayout rr = a.ui.row();
            TextView t = a.ui.text(q[0], 15, Color.WHITE, true);
            LinearLayout.LayoutParams p = a.ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT); p.weight = 1;
            t.setLayoutParams(p); rr.addView(t);
            rr.addView(a.ui.text("›", 20, Ui.MUTED_DARK, true));
            item.addView(rr);
            item.setOnClickListener(v -> {
                if (q[1].equals("a")) emprestimosAtivos(a, "");
                else if (q[1].equals("q")) quemCobrar(a);
                else if (q[1].equals("m")) relatorioMes(a, java.time.YearMonth.now());
                else if (q[1].equals("s")) solicitacoes(a);
                else if (q[1].equals("c")) cadastros(a);
                else show(a, Integer.parseInt(q[1]));
            });
            c.addView(item);
        }
        root.addView(c);
        a.setScreen(root, bar(a, 0), true);
    }

    // ---------- comprovantes ----------
    static void comprovantes(MainActivity a) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Comprovantes", "Somente pendentes, agrupados por pagamento"));
        LinearLayout c = a.page(false, 16);
        c.addView(a.ui.body("Carregando…", false));
        root.addView(c);
        a.setScreen(root, bar(a, 1), false);
        a.bg(() -> {
            Api.Resp r = Api.get("/functions/v1/admin-early-payments", true);
            JSONArray items = r.ok() ? r.object().optJSONArray("items") : null;
            a.uiRun(() -> renderComprovantes(a, items));
        });
    }
    static void renderComprovantes(MainActivity a, JSONArray items) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Comprovantes", "Somente pendentes, agrupados por pagamento"));
        LinearLayout c = a.page(false, 16);
        if (items == null) {
            c.addView(a.ui.body("Não foi possível carregar os comprovantes.", false));
            root.addView(c); a.setScreen(root, bar(a, 1), false); return;
        }
        Map<String, List<JSONObject>> groups = new LinkedHashMap<>();
        for (int i = 0; i < items.length(); i++) {
            JSONObject it = items.optJSONObject(i);
            if (!"pending".equals(it.optString("status", ""))) continue;
            String key = it.optString("proof_path", "");
            if (key.isEmpty() || "null".equals(key))
                key = it.optString("user_id", "") + "|" + it.optString("submitted_at", "");
            groups.computeIfAbsent(key, k -> new ArrayList<>()).add(it);
        }
        if (groups.isEmpty()) c.addView(a.ui.body("Nenhum comprovante pendente. 🎉", false));
        for (List<JSONObject> g : groups.values()) {
            JSONObject first = g.get(0);
            JSONObject prof = first.optJSONObject("profile");
            String name = prof != null ? prof.optString("full_name", "Cliente") : "Cliente";
            String phone = prof != null ? prof.optString("phone", "") : "";
            double total = 0;
            for (JSONObject it : g) total += it.optDouble("payoff_amount", 0);
            LinearLayout card = a.ui.card(false);
            LinearLayout top = a.ui.row();
            top.addView(a.ui.avatar(name, 44));
            LinearLayout mid = a.ui.col();
            mid.setLayoutParams(a.ui.lpM(0, ViewGroup.LayoutParams.WRAP_CONTENT, 10, 0, 0, 0));
            ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;
            mid.addView(a.ui.text(name, 16, Ui.NAVY_TEXT, true));
            mid.addView(a.ui.small(g.size() + (g.size() > 1 ? " empréstimos · " : " empréstimo · ")
                    + Fmt.waiting(first.optString("submitted_at", "")), false));
            top.addView(mid);
            top.addView(a.ui.chip("Aguardando", Ui.AMBER_BG, Ui.AMBER));
            card.addView(top);
            boolean anyPartial = false;
            for (JSONObject it : g) if ("partial".equals(it.optString("payment_type", ""))) anyPartial = true;
            if (anyPartial) {
                LinearLayout warn = a.ui.card(false);
                warn.setBackground(a.ui.bg(Ui.AMBER_BG, 20, 0xFFF59E0B, 1));
                warn.addView(a.ui.text("⚠ Pagamento adiantado parcial", 15, Ui.AMBER, true));
                warn.addView(a.ui.body("O cliente pagou parte do valor antes do vencimento. Confira o valor pago e quanto falta antes de confirmar.", false));
                card.addView(warn);
            }
            card.addView(a.kv(anyPartial ? "Valor pago (parcial)" : "Total do pagamento", Fmt.money(total), false));
            final double fTotal = total;
            for (JSONObject it : g) {
                JSONObject loan = it.optJSONObject("loan");
                boolean partial = "partial".equals(it.optString("payment_type", ""));
                double paid = it.optDouble("payoff_amount", 0);
                double loanTotal = loan != null ? loan.optDouble("total_amount", 0) : 0;
                card.addView(a.ui.small("• " + (partial ? "Parcial adiantado: pagou " : "Quitação: ")
                        + Fmt.money(paid)
                        + (loan != null ? " · principal " + Fmt.money(loan.optDouble("principal", 0))
                        + " · total do empréstimo " + Fmt.money(loanTotal)
                        + " · vence " + Fmt.date(loan.optString("first_due_date", "")) : ""), false));
                if (partial && loanTotal > 0)
                    card.addView(a.kv("Falta depois (aprox.)", Fmt.money(Math.max(0, loanTotal - paid)), false));
            }
            LinearLayout rr = a.ui.row();
            String proofUrl = first.optString("proofUrl", "");
            if (!proofUrl.isEmpty() && !"null".equals(proofUrl)) {
                Button ver = a.ui.smallBtn("Ver comprovante", Ui.CHIP_GRAY, Ui.NAVY_TEXT, false);
                ver.setOnClickListener(v -> {
                    try { a.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(proofUrl))); }
                    catch (Exception e) { a.toast("Não foi possível abrir o comprovante."); }
                });
                rr.addView(ver);
            }
            if (!phone.isEmpty() && !"null".equals(phone)) {
                Button whats = a.ui.smallBtn("WhatsApp", Ui.GREEN_SOFT, Ui.GREEN_TEXT, false);
                whats.setOnClickListener(v -> a.openWhatsNumber(phone,
                        "Olá " + name + ", sobre seu pagamento no CrediFlow de " + Fmt.money(fTotal) + ":"));
                rr.addView(whats);
            }
            card.addView(rr);
            LinearLayout rr2 = a.ui.row();
            Button devolver = a.ui.smallBtn("Devolver", Ui.RED_BG, Ui.RED, false);
            devolver.setOnClickListener(v -> devolver(a, g));
            rr2.addView(devolver);
            Button confirmar = a.ui.smallBtn(g.size() > 1 ? "✓ Confirmar todos" : "✓ Confirmar",
                    0, Color.WHITE, true);
            confirmar.setOnClickListener(v -> a.confirm("Confirmar pagamento",
                    "Confirmar " + Fmt.money(fTotal) + " de " + name + "?", () -> confirmarGrupo(a, g)));
            rr2.addView(confirmar);
            card.addView(rr2);
            c.addView(card);
        }
        root.addView(c);
        a.setScreen(root, bar(a, 1), false);
    }
    static void confirmarGrupo(MainActivity a, List<JSONObject> g) {
        a.bg(() -> {
            Api.Resp r;
            if (g.size() > 1) {
                JSONArray ids = new JSONArray();
                for (JSONObject it : g) ids.put(it.optString("id"));
                r = Api.post("/functions/v1/admin-review-early-payment",
                        new JSONObject().put("requestIds", ids).put("decision", "approved").put("note", ""), true);
                if (!r.ok()) { // fallback um a um
                    int fails = 0;
                    for (JSONObject it : g) {
                        Api.Resp one = Api.post("/functions/v1/admin-review-early-payment",
                                new JSONObject().put("requestId", it.optString("id"))
                                        .put("decision", "approved").put("note", ""), true);
                        if (!one.ok()) fails++;
                    }
                    final int f = fails;
                    a.uiRun(() -> { a.toast(f == 0 ? "Pagamentos confirmados." : f + " falharam ao confirmar.");
                            comprovantes(a); });
                    return;
                }
            } else {
                r = Api.post("/functions/v1/admin-review-early-payment",
                        new JSONObject().put("requestId", g.get(0).optString("id"))
                                .put("decision", "approved").put("note", ""), true);
            }
            final Api.Resp fr = r;
            a.uiRun(() -> { a.toast(fr.ok() ? "Pagamento confirmado." : Api.friendly(fr.errorMessage()));
                    comprovantes(a); });
        });
    }
    static void devolver(MainActivity a, List<JSONObject> g) {
        EditText note = new EditText(a);
        note.setHint("Motivo da devolução");
        new android.app.AlertDialog.Builder(a).setTitle("Devolver comprovante").setView(note)
                .setNegativeButton("Cancelar", null)
                .setPositiveButton("Devolver", (d, w) -> {
                    String motivo = note.getText().toString().trim();
                    if (motivo.length() < 3) { a.toast("Escreva o motivo."); return; }
                    a.bg(() -> {
                        int fails = 0;
                        for (JSONObject it : g) {
                            Api.Resp r = Api.post("/functions/v1/admin-review-early-payment",
                                    new JSONObject().put("requestId", it.optString("id"))
                                            .put("decision", "rejected").put("note", motivo), true);
                            if (!r.ok()) fails++;
                        }
                        final int f = fails;
                        a.uiRun(() -> { a.toast(f == 0 ? "Comprovante devolvido." : "Falha ao devolver.");
                                comprovantes(a); });
                    });
                }).show();
    }


    // ---------- empréstimos ativos (ADM) ----------
    static void emprestimosAtivos(MainActivity a, String query) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Empréstimos ativos", "Todos os empréstimos em aberto"));
        LinearLayout c = a.page(false, 16);
        c.addView(a.ui.body("Carregando…", false));
        root.addView(c);
        a.setScreen(root, bar(a, 3), false);
        a.bg(() -> {
            Api.Resp rl = Api.get("/rest/v1/loans?select=id,user_id,principal,total_amount,installments_count,status,first_due_date,requested_at&status=in.(active,late)&order=first_due_date.asc&limit=1000", true);
            Api.Resp rp = Api.get("/rest/v1/profiles?select=user_id,full_name,phone&limit=500", true);
            Api.Resp ra = Api.get("/rest/v1/credit_applications?select=id,user_id:activated_user_id,status,email,full_name,phone,approved_limit,created_at&limit=500", true);
            JSONArray loans = rl.ok() ? rl.array() : new JSONArray();
            JSONArray profs = rp.ok() ? rp.array() : new JSONArray();
            JSONArray apps = ra.ok() ? ra.array() : new JSONArray();
            String erro = rl.ok() ? "" : Api.friendly(rl.errorMessage());
            a.uiRun(() -> renderAtivos(a, loans, profs, apps, query, erro));
        });
    }
    static void renderAtivos(MainActivity a, JSONArray loans, JSONArray profs, JSONArray apps, String query, String erro) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Empréstimos ativos", loans.length() + " em aberto"));
        LinearLayout c = a.page(false, 16);
        EditText search = a.ui.input("Buscar por cliente", false, InputType.TYPE_CLASS_TEXT);
        search.setText(query);
        c.addView(search);
        Button buscar = a.ui.smallBtn("Buscar", Ui.NAVY700, Color.WHITE, false);
        buscar.setOnClickListener(v -> renderAtivos(a, loans, profs, apps, search.getText().toString(), erro));
        LinearLayout br = a.ui.row(); br.addView(buscar); c.addView(br);
        double totalOpen = 0; int shown = 0;
        for (int i = 0; i < loans.length(); i++) {
            JSONObject l = loans.optJSONObject(i);
            String uid = l.optString("user_id", "");
            String name = "Cliente"; String phone = "";
            for (int j = 0; j < profs.length(); j++) {
                JSONObject p = profs.optJSONObject(j);
                if (uid.equals(p.optString("user_id", ""))) {
                    name = p.optString("full_name", "Cliente"); phone = p.optString("phone", ""); break;
                }
            }
            if (!query.isEmpty() && !name.toLowerCase().contains(query.toLowerCase())) continue;
            shown++;
            totalOpen += l.optDouble("total_amount", 0);
            boolean late = "late".equals(l.optString("status", ""))
                    || Fmt.dueTodayOrPast(l.optString("first_due_date", ""));
            LinearLayout card = a.ui.card(false);
            LinearLayout top = a.ui.row();
            top.addView(a.ui.avatar(name, 44));
            LinearLayout mid = a.ui.col();
            mid.setLayoutParams(a.ui.lpM(0, ViewGroup.LayoutParams.WRAP_CONTENT, 10, 0, 0, 0));
            ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;
            mid.addView(a.ui.text(name, 15.5f, Ui.NAVY_TEXT, true));
            mid.addView(a.ui.small("Principal " + Fmt.money(l.optDouble("principal", 0))
                    + " · " + l.optInt("installments_count", 1) + "x", false));
            top.addView(mid);
            top.addView(a.ui.statusChip(l.optString("status", ""), false));
            card.addView(top);
            card.addView(a.kv("Total a pagar", Fmt.money(l.optDouble("total_amount", 0)), false));
            card.addView(a.kv("Vencimento", Fmt.date(l.optString("first_due_date", ""))
                    + (late ? " · vencido/hoje" : ""), false));
            final String fUid = uid, fName = name, fPhone = phone;
            card.setOnClickListener(v -> {
                for (int j = 0; j < apps.length(); j++) {
                    JSONObject app = apps.optJSONObject(j);
                    if (fUid.equals(app.optString("user_id", ""))) { detalhe(a, app, 0, 0); return; }
                }
                a.toast(fName + (fPhone.isEmpty() ? "" : " · " + fPhone));
            });
            c.addView(card);
        }
        if (shown > 0) {
            LinearLayout tot = a.ui.card(true);
            tot.addView(a.kv("Total em aberto (mostrados)", Fmt.money(totalOpen), true));
            c.addView(tot);
        } else {
            c.addView(a.ui.body(erro.isEmpty() ? "Nenhum empréstimo ativo encontrado."
                    : "Não foi possível carregar: " + erro, false));
            Button atualizar = a.ui.primary("Atualizar");
            atualizar.setOnClickListener(v -> emprestimosAtivos(a, query));
            c.addView(atualizar);
        }
        root.addView(c);
        a.setScreen(root, bar(a, 3), false);
    }

    // ---------- clientes ----------
    static void clientes(MainActivity a, String filter) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Clientes", "Busque, filtre e abra o detalhe"));
        LinearLayout c = a.page(true, 16);
        c.addView(a.ui.body("Carregando…", true));
        root.addView(c);
        a.setScreen(root, bar(a, 2), true);
        a.bg(() -> {
            Api.Resp ra = Api.get("/rest/v1/credit_applications?select=id,user_id:activated_user_id,status,email,full_name,phone,approved_limit,created_at&order=created_at.desc&limit=500", true);
            Api.Resp rl = Api.get("/rest/v1/loans?select=id,user_id,principal,total_amount,status,first_due_date&limit=1000", true);
            JSONArray apps = ra.ok() ? ra.array() : new JSONArray();
            JSONArray loans = rl.ok() ? rl.array() : new JSONArray();
            String erro = ra.ok() ? "" : Api.friendly(ra.errorMessage());
            a.uiRun(() -> renderClientes(a, apps, loans, filter, "", erro));
        });
    }
    static void renderClientes(MainActivity a, JSONArray apps, JSONArray loans, String filter, String query, String erro) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Clientes", "Busque, filtre e abra o detalhe"));
        LinearLayout c = a.page(true, 16);
        EditText search = a.ui.input("Buscar por nome ou telefone", true, InputType.TYPE_CLASS_TEXT);
        search.setText(query);
        c.addView(search);
        String[] filters = {"Todos", "Ativos", "Pendentes", "Atrasados"};
        LinearLayout chips = a.ui.row();
        for (String f : filters) {
            boolean sel = f.equals(filter) || (filter.isEmpty() && f.equals("Todos"));
            TextView ch = a.ui.chip(f, sel ? Ui.GREEN : Ui.NAVY700, sel ? Color.WHITE : Ui.MUTED_DARK);
            ch.setOnClickListener(v -> renderClientes(a, apps, loans, f, search.getText().toString(), erro));
            chips.addView(ch);
        }
        c.addView(chips);
        Button buscar = a.ui.smallBtn("Buscar", Ui.NAVY700, Color.WHITE, false);
        buscar.setOnClickListener(v -> renderClientes(a, apps, loans, filter, search.getText().toString(), erro));
        LinearLayout br = a.ui.row(); br.addView(buscar); c.addView(br);
        int shown = 0;
        for (int i = 0; i < apps.length(); i++) {
            JSONObject app = apps.optJSONObject(i);
            String name = app.optString("full_name", "Cliente");
            String phone = app.optString("phone", "");
            String status = app.optString("status", "");
            String uid = app.optString("user_id", "");
            double open = 0, committed = 0; boolean late = false;
            for (int j = 0; j < loans.length(); j++) {
                JSONObject l = loans.optJSONObject(j);
                if (!uid.equals(l.optString("user_id", ""))) continue;
                String st = l.optString("status", "");
                if (st.equals("active") || st.equals("late")) {
                    open += l.optDouble("total_amount", 0);
                    committed += l.optDouble("principal", 0);
                    if (st.equals("late")) late = true;
                }
            }
            if (!query.isEmpty()) {
                String q = query.toLowerCase();
                if (!name.toLowerCase().contains(q) && !phone.contains(q)) continue;
            }
            if (filter.equals("Ativos") && !(status.equals("approved") || status.equals("active"))) continue;
            if (filter.equals("Pendentes") && !(status.equals("under_review") || status.equals("correction_required"))) continue;
            if (filter.equals("Atrasados") && !late) continue;
            shown++;
            double limit = app.optDouble("approved_limit", 0);
            LinearLayout card = a.ui.card(true);
            LinearLayout top = a.ui.row();
            top.addView(a.ui.avatar(name, 44));
            LinearLayout mid = a.ui.col();
            mid.setLayoutParams(a.ui.lpM(0, ViewGroup.LayoutParams.WRAP_CONTENT, 10, 0, 0, 0));
            ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;
            mid.addView(a.ui.text(name, 15.5f, Color.WHITE, true));
            mid.addView(a.ui.small(phone + " · limite " + Fmt.money(limit), true));
            top.addView(mid);
            top.addView(a.ui.statusChip(late ? "late" : status, true));
            card.addView(top);
            card.addView(a.kv("Em aberto", Fmt.money(open), true));
            if (limit > 0 && committed > limit + 0.005)
                card.addView(a.ui.text("⚠ Limite " + Fmt.money(limit) + " · pegou "
                        + Fmt.money(committed - limit) + " a mais", 14, Ui.RED_LT, true));
            final double fOpen = open, fCommitted = committed;
            card.setOnClickListener(v -> detalhe(a, app, fOpen, fCommitted));
            c.addView(card);
        }
        if (shown == 0) {
            c.addView(a.ui.body(erro.isEmpty() ? "Nenhum cliente neste filtro."
                    : "Não foi possível carregar os clientes: " + erro, true));
            Button atualizar = a.ui.primary("Atualizar");
            atualizar.setOnClickListener(v -> clientes(a, filter));
            c.addView(atualizar);
        }
        root.addView(c);
        a.setScreen(root, bar(a, 2), true);
    }

    static void detalhe(MainActivity a, JSONObject app, double open, double committed) {
        String name = app.optString("full_name", "Cliente");
        String uid = app.optString("user_id", "");
        double limit = app.optDouble("approved_limit", 0);
        LinearLayout root = a.ui.col();
        root.addView(head(a, name, app.optString("email", "")));
        LinearLayout c = a.page(false, 16);
        LinearLayout card = a.ui.card(false);
        LinearLayout top = a.ui.row();
        top.addView(a.ui.avatar(name, 56));
        LinearLayout mid = a.ui.col();
        mid.setLayoutParams(a.ui.lpM(0, ViewGroup.LayoutParams.WRAP_CONTENT, 12, 0, 0, 0));
        ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;
        mid.addView(a.ui.text(name, 19, Ui.NAVY_TEXT, true));
        mid.addView(a.ui.small(app.optString("phone", ""), false));
        top.addView(mid);
        top.addView(a.ui.statusChip(app.optString("status", ""), false));
        card.addView(top);
        card.addView(a.kv("Limite", Fmt.money(limit), false));
        card.addView(a.kv("Em aberto", Fmt.money(open), false));
        card.addView(a.kv("Comprometido", Fmt.money(committed), false));
        if (limit > 0 && committed > limit + 0.005)
            card.addView(a.ui.text("⚠ Pegou " + Fmt.money(committed - limit) + " a mais que o limite",
                    14.5f, Ui.RED, true));
        c.addView(card);
        c.addView(a.ui.section("Ações", false));
        LinearLayout r1 = a.ui.row();
        Button altLimite = a.ui.smallBtn("Alterar limite", Ui.GREEN_SOFT, Ui.GREEN_TEXT, false);
        altLimite.setOnClickListener(v -> alterarLimite(a, app));
        r1.addView(altLimite);
        Button codigo = a.ui.smallBtn("Enviar código de ativação", Ui.CHIP_GRAY, Ui.NAVY_TEXT, false);
        codigo.setOnClickListener(v -> a.confirm("Enviar código",
                "Enviar código de ativação para " + name + "?", () -> a.bg(() -> {
                    Api.Resp r = Api.post("/functions/v1/admin-send-activation",
                            new JSONObject().put("applicationId", app.optString("id")), true);
                    a.uiRun(() -> a.toast(r.ok() ? "Código enviado por e-mail." : Api.friendly(r.errorMessage())));
                })));
        r1.addView(codigo);
        c.addView(r1);
        LinearLayout r2 = a.ui.row();
        Button whats = a.ui.smallBtn("Cobrar pelo WhatsApp", 0, Color.WHITE, true);
        whats.setOnClickListener(v -> a.openWhatsNumber(app.optString("phone", ""),
                "Olá " + name + ", aqui é a equipe CrediFlow. Seu saldo em aberto é "
                        + Fmt.money(open) + ". Podemos ajudar com o pagamento?"));
        r2.addView(whats);
        Button voltar = a.ui.smallBtn("Voltar", Ui.CHIP_GRAY, Ui.NAVY_TEXT, false);
        voltar.setOnClickListener(v -> clientes(a, ""));
        r2.addView(voltar);
        c.addView(r2);
        LinearLayout hist = a.ui.col();
        hist.addView(a.ui.section("Histórico", false));
        hist.addView(a.ui.body("Carregando…", false));
        c.addView(hist);
        root.addView(c);
        a.setScreen(root, bar(a, 2), false);
        if (uid.isEmpty() || "null".equals(uid)) {
            hist.removeAllViews();
            hist.addView(a.ui.section("Histórico", false));
            hist.addView(a.ui.body("Cliente ainda sem conta ativada.", false));
            return;
        }
        a.bg(() -> {
            Api.Resp rl = Api.get("/rest/v1/loans?select=id,principal,total_amount,status,requested_at,first_due_date&user_id=eq."
                    + uid + "&order=requested_at.desc&limit=100", true);
            Api.Resp rp = Api.get("/rest/v1/early_payment_requests?select=payoff_amount,payment_type,status,submitted_at,created_at&user_id=eq."
                    + uid + "&order=created_at.desc&limit=100", true);
            JSONArray ls = rl.ok() ? rl.array() : new JSONArray();
            JSONArray ps = rp.ok() ? rp.array() : new JSONArray();
            a.uiRun(() -> {
                hist.removeAllViews();
                hist.addView(a.ui.section("Empréstimos", false));
                if (ls.length() == 0) hist.addView(a.ui.body("Nenhum empréstimo.", false));
                for (int i = 0; i < ls.length(); i++) {
                    JSONObject l = ls.optJSONObject(i);
                    LinearLayout lc = a.ui.card(false);
                    LinearLayout top2 = a.ui.row();
                    TextView t = a.ui.text(Fmt.money(l.optDouble("principal", 0)) + " → "
                            + Fmt.money(l.optDouble("total_amount", 0)), 15, Ui.NAVY_TEXT, true);
                    LinearLayout.LayoutParams p = a.ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT); p.weight = 1;
                    t.setLayoutParams(p); top2.addView(t);
                    top2.addView(a.ui.statusChip(l.optString("status", ""), false));
                    lc.addView(top2);
                    lc.addView(a.ui.small("Solicitado " + Fmt.dateTime(l.optString("requested_at", ""))
                            + " · vence " + Fmt.date(l.optString("first_due_date", "")), false));
                    hist.addView(lc);
                }
                hist.addView(a.ui.section("Pagamentos antecipados", false));
                if (ps.length() == 0) hist.addView(a.ui.body("Nenhum pagamento antecipado.", false));
                for (int i = 0; i < ps.length(); i++) {
                    JSONObject pmt = ps.optJSONObject(i);
                    LinearLayout lc = a.ui.card(false);
                    lc.addView(a.ui.text(Fmt.money(pmt.optDouble("payoff_amount", 0)), 15, Ui.NAVY_TEXT, true));
                    String when = pmt.optString("submitted_at", "");
                    if (when.isEmpty() || "null".equals(when)) when = pmt.optString("created_at", "");
                    lc.addView(a.ui.small(Fmt.dateTime(when) + " · " + Fmt.statusPt(pmt.optString("status", "")), false));
                    hist.addView(lc);
                }
            });
        });
    }

    static void alterarLimite(MainActivity a, JSONObject app) {
        EditText input = new EditText(a);
        input.setHint("Novo limite (R$)");
        input.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        input.setText(String.format(Fmt.PT, "%.2f", app.optDouble("approved_limit", 0)));
        new android.app.AlertDialog.Builder(a).setTitle("Alterar limite").setView(input)
                .setNegativeButton("Cancelar", null)
                .setPositiveButton("Salvar", (d, w) -> {
                    double v = Fmt.parseMoney(input.getText().toString());
                    if (Double.isNaN(v) || v < 0) { a.toast("Valor inválido."); return; }
                    salvarLimite(a, app, v, false);
                }).show();
    }
    static void salvarLimite(MainActivity a, JSONObject app, double v, boolean force) {
        a.bg(() -> {
            Api.Resp r = Api.post("/rest/v1/rpc/admin_set_client_limit",
                    new JSONObject().put("p_application_id", app.optString("id"))
                            .put("p_limit", v).put("p_force", force), true);
            JSONObject o = r.object();
            if (r.ok() && o.optBoolean("needsConfirmation", false) && !force) {
                a.uiRun(() -> new android.app.AlertDialog.Builder(a)
                        .setTitle("Passa do capital")
                        .setMessage("Capital: " + Fmt.money(o.optDouble("capitalTotal", 0))
                                + "\nJá comprometido: " + Fmt.money(o.optDouble("committedLimits", 0))
                                + "\nDisponível: " + Fmt.money(o.optDouble("availableForLimits", 0))
                                + "\nFalta: " + Fmt.money(o.optDouble("shortfall", 0))
                                + "\nNovo limite: " + Fmt.money(v))
                        .setNegativeButton("Cancelar", null)
                        .setPositiveButton("Salvar mesmo assim", (d, w) -> salvarLimite(a, app, v, true))
                        .show());
                return;
            }
            a.uiRun(() -> {
                if (r.ok() && o.optBoolean("ok", false)) {
                    a.toast("Limite atualizado para " + Fmt.money(v) + ".");
                    try { app.put("approved_limit", v); } catch (Exception ignored) {}
                    clientes(a, "");
                } else a.toast(Api.friendly(r.errorMessage()));
            });
        });
    }

    // ---------- mais ----------
    static void mais(MainActivity a) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Mais", "Ferramentas do painel"));
        LinearLayout c = a.page(true, 16);
        String[][] items = {
                {"Empréstimos ativos", "Todos os empréstimos em aberto"},
                {"Quem cobrar", "Vencendo amanhã, hoje e atrasados"},
                {"Relatório do mês", "Emprestado, recebido, juros e gráfico"},
                {"Capital total", "Definir o valor inteiro para emprestar"},
                {"Solicitações de empréstimo", "Confirmar liberação ou recusar"},
                {"Cadastros em análise", "Aprovar, rejeitar e enviar ativação"},
                {"Relatórios de erro", "Crashes recebidos do app"},
                {"Exportar relatório (CSV)", "Empréstimos para conferir com o banco"},
                {"Versão mínima e mensagem", "Aviso para os clientes"},
                {"Atualizações do app", "Versão instalada " + Api.VERSION_NAME},
        };
        for (int i = 0; i < items.length; i++) {
            final int idx = i;
            LinearLayout card = a.ui.card(true);
            LinearLayout rr = a.ui.row();
            LinearLayout mid = a.ui.col();
            mid.setLayoutParams(a.ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT));
            ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;
            mid.addView(a.ui.text(items[i][0], 15.5f, Color.WHITE, true));
            mid.addView(a.ui.small(items[i][1], true));
            rr.addView(mid);
            rr.addView(a.ui.text("›", 20, Ui.MUTED_DARK, true));
            card.addView(rr);
            card.setOnClickListener(v -> {
                switch (idx) {
                    case 0: emprestimosAtivos(a, ""); break;
                    case 1: quemCobrar(a); break;
                    case 2: relatorioMes(a, java.time.YearMonth.now()); break;
                    case 3: capital(a); break;
                    case 4: solicitacoes(a); break;
                    case 5: cadastros(a); break;
                    case 6: crashReports(a); break;
                    case 7: exportCsv(a); break;
                    case 8: appConfig(a); break;
                    case 9: a.showUpdate(); break;
                }
            });
            c.addView(card);
        }
        Button sair = a.ui.smallBtn("Sair", 0x2EDC2626, Ui.RED_LT, false);
        sair.setOnClickListener(v -> a.confirm("Sair", "Deseja sair do painel?", () -> {
            Api.logout(); a.showWelcome();
        }));
        LinearLayout rr = a.ui.row(); rr.addView(sair); c.addView(rr);
        root.addView(c);
        a.setScreen(root, bar(a, 3), true);
    }

    static void capital(MainActivity a) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Capital total", "Valor inteiro disponível para emprestar"));
        LinearLayout c = a.page(true, 16);
        TextView info = a.ui.body("Carregando…", true);
        c.addView(info);
        EditText input = a.ui.input("Capital total (R$)", true,
                InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        c.addView(input);
        Button salvar = a.ui.primary("Salvar capital");
        c.addView(salvar);
        Button limpar = a.ui.outline("Limpar (sem teto)", true);
        c.addView(limpar);
        root.addView(c);
        a.setScreen(root, bar(a, 3), true);
        Runnable load = () -> a.bg(() -> {
            Api.Resp r = Api.post("/rest/v1/rpc/admin_capital_status", new JSONObject(), true);
            JSONObject o = r.object();
            a.uiRun(() -> {
                if (!r.ok()) { info.setText(Api.friendly(r.errorMessage())); return; }
                if (o.isNull("capitalTotal")) info.setText("Nenhum capital definido (sem teto).\n"
                        + "Comprometido em limites: " + Fmt.money(o.optDouble("committedLimits", 0))
                        + "\nPrincipal em aberto: " + Fmt.money(o.optDouble("openPrincipal", 0)));
                else info.setText("Capital: " + Fmt.money(o.optDouble("capitalTotal", 0))
                        + "\nComprometido em limites: " + Fmt.money(o.optDouble("committedLimits", 0))
                        + " (" + o.optInt("activeLimitCount", 0) + " clientes)"
                        + "\nDisponível p/ novos limites: " + Fmt.money(o.optDouble("availableForLimits", 0))
                        + "\nPrincipal em aberto: " + Fmt.money(o.optDouble("openPrincipal", 0)));
            });
        });
        load.run();
        salvar.setOnClickListener(v -> {
            double val = Fmt.parseMoney(input.getText().toString());
            if (Double.isNaN(val) || val < 0) { a.toast("Valor inválido."); return; }
            a.bg(() -> {
                Api.Resp r = Api.post("/rest/v1/rpc/admin_set_capital_total",
                        new JSONObject().put("p_amount", val), true);
                a.uiRun(() -> { a.toast(r.ok() ? "Capital salvo." : Api.friendly(r.errorMessage())); load.run(); });
            });
        });
        limpar.setOnClickListener(v -> a.bg(() -> {
            Api.Resp r = Api.post("/rest/v1/rpc/admin_set_capital_total",
                    new JSONObject().put("p_amount", JSONObject.NULL), true);
            a.uiRun(() -> { a.toast(r.ok() ? "Capital limpo." : Api.friendly(r.errorMessage())); load.run(); });
        }));
    }

    static void solicitacoes(MainActivity a) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Solicitações", "Empréstimos aguardando liberação"));
        LinearLayout c = a.page(false, 16);
        c.addView(a.ui.body("Carregando…", false));
        root.addView(c);
        a.setScreen(root, bar(a, 3), false);
        a.bg(() -> {
            Api.Resp r = Api.get("/functions/v1/admin-loan-requests", true);
            JSONArray items = r.ok() ? r.object().optJSONArray("items") : null;
            a.uiRun(() -> {
                LinearLayout root2 = a.ui.col();
                root2.addView(head(a, "Solicitações", "Empréstimos aguardando liberação"));
                LinearLayout c2 = a.page(false, 16);
                if (items == null) c2.addView(a.ui.body("Não foi possível carregar.", false));
                else {
                    int shown = 0;
                    for (int i = 0; i < items.length(); i++) {
                        JSONObject it = items.optJSONObject(i);
                        if (!"requested".equals(it.optString("status", ""))) continue;
                        shown++;
                        JSONObject prof = it.optJSONObject("profile");
                        JSONObject pix = it.optJSONObject("pix");
                        String name = prof != null ? prof.optString("full_name", "Cliente") : "Cliente";
                        LinearLayout card = a.ui.card(false);
                        LinearLayout top = a.ui.row();
                        top.addView(a.ui.avatar(name, 44));
                        LinearLayout mid = a.ui.col();
                        mid.setLayoutParams(a.ui.lpM(0, ViewGroup.LayoutParams.WRAP_CONTENT, 10, 0, 0, 0));
                        ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;
                        mid.addView(a.ui.text(name, 16, Ui.NAVY_TEXT, true));
                        mid.addView(a.ui.small(prof != null ? prof.optString("phone", "") : "", false));
                        top.addView(mid);
                        top.addView(a.ui.statusChip("requested", false));
                        card.addView(top);
                        card.addView(a.kv("Valor", Fmt.money(it.optDouble("principal", 0)), false));
                        card.addView(a.kv("Total", Fmt.money(it.optDouble("total_amount", 0)), false));
                        card.addView(a.kv("Parcelas", String.valueOf(it.optInt("installments_count", 1)), false));
                        card.addView(a.kv("Vencimento", Fmt.date(it.optString("first_due_date", "")), false));
                        if (pix != null) card.addView(a.kv("Pix do cliente",
                                pix.optString("key_value", pix.optString("key_masked", "-")), false));
                        LinearLayout rr = a.ui.row();
                        Button recusar = a.ui.smallBtn("Recusar", Ui.RED_BG, Ui.RED, false);
                        recusar.setOnClickListener(v -> a.confirm("Recusar solicitação",
                                "Recusar o empréstimo de " + name + "?", () -> a.bg(() -> {
                                    Api.Resp rr2 = Api.post("/functions/v1/admin-reject-loan-request",
                                            new JSONObject().put("loanId", it.optString("id")).put("note", ""), true);
                                    a.uiRun(() -> { a.toast(rr2.ok() ? "Solicitação recusada." : Api.friendly(rr2.errorMessage()));
                                            solicitacoes(a); });
                                })));
                        rr.addView(recusar);
                        Button confirmar = a.ui.smallBtn("Confirmar Pix enviado", 0, Color.WHITE, true);
                        confirmar.setOnClickListener(v -> a.confirm("Confirmar liberação",
                                "Você já enviou o Pix de " + Fmt.money(it.optDouble("principal", 0))
                                        + " para " + name + "?", () -> a.bg(() -> {
                                    Api.Resp rr2 = Api.post("/functions/v1/admin-confirm-disbursement",
                                            new JSONObject().put("loanId", it.optString("id")).put("note", ""), true);
                                    a.uiRun(() -> { a.toast(rr2.ok() ? "Empréstimo ativado." : Api.friendly(rr2.errorMessage()));
                                            solicitacoes(a); });
                                })));
                        rr.addView(confirmar);
                        card.addView(rr);
                        c2.addView(card);
                    }
                    if (shown == 0) c2.addView(a.ui.body("Nenhuma solicitação aguardando.", false));
                }
                root2.addView(c2);
                a.setScreen(root2, bar(a, 3), false);
            });
        });
    }

    static void cadastros(MainActivity a) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Cadastros", "Análise de novos clientes"));
        LinearLayout c = a.page(false, 16);
        c.addView(a.ui.body("Carregando…", false));
        root.addView(c);
        a.setScreen(root, bar(a, 3), false);
        a.bg(() -> {
            Api.Resp r = Api.get("/rest/v1/credit_applications?select=id,status,email,full_name,phone,monthly_income,approved_limit,approved_risk_tier,approved_monthly_rate,approved_max_installments,approved_late_interest_daily_rate,approved_late_fee_rate,created_at&order=created_at.desc&limit=500", true);
            JSONArray apps = r.ok() ? r.array() : null;
            a.uiRun(() -> {
                LinearLayout root2 = a.ui.col();
                root2.addView(head(a, "Cadastros", "Análise de novos clientes"));
                LinearLayout c2 = a.page(false, 16);
                if (apps == null) c2.addView(a.ui.body("Não foi possível carregar.", false));
                else {
                    int shown = 0;
                    for (int i = 0; i < apps.length(); i++) {
                        JSONObject app = apps.optJSONObject(i);
                        String st = app.optString("status", "");
                        if (!(st.equals("under_review") || st.equals("correction_required")
                                || st.equals("approved") || st.equals("activation_sent"))) continue;
                        shown++;
                        String name = app.optString("full_name", "Cliente");
                        LinearLayout card = a.ui.card(false);
                        LinearLayout top = a.ui.row();
                        top.addView(a.ui.avatar(name, 44));
                        LinearLayout mid = a.ui.col();
                        mid.setLayoutParams(a.ui.lpM(0, ViewGroup.LayoutParams.WRAP_CONTENT, 10, 0, 0, 0));
                        ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;
                        mid.addView(a.ui.text(name, 16, Ui.NAVY_TEXT, true));
                        mid.addView(a.ui.small(app.optString("email", "") + " · " + app.optString("phone", ""), false));
                        top.addView(mid);
                        top.addView(a.ui.statusChip(st, false));
                        card.addView(top);
                        card.addView(a.kv("Renda mensal", Fmt.money(app.optDouble("monthly_income", 0)), false));
                        card.addView(a.kv("Cadastro", Fmt.dateTime(app.optString("created_at", "")), false));
                        card.setOnClickListener(v -> cadastroDetalhe(a, app));
                        c2.addView(card);
                    }
                    if (shown == 0) c2.addView(a.ui.body("Nenhum cadastro em análise.", false));
                }
                root2.addView(c2);
                a.setScreen(root2, bar(a, 3), false);
            });
        });
    }
    static void cadastroDetalhe(MainActivity a, JSONObject app) {
        String name = app.optString("full_name", "Cliente");
        LinearLayout root = a.ui.col();
        root.addView(head(a, name, app.optString("email", "")));
        LinearLayout c = a.page(false, 16);
        LinearLayout card = a.ui.card(false);
        card.addView(a.kv("Telefone", app.optString("phone", "-"), false));
        card.addView(a.kv("Renda mensal", Fmt.money(app.optDouble("monthly_income", 0)), false));
        card.addView(a.kv("Situação", Fmt.statusPt(app.optString("status", "")), false));
        c.addView(card);
        c.addView(a.ui.section("Condições aprovadas", false));
        EditText limite = a.field(c, "Limite (R$)", "0,00", InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        limite.setText(String.format(Fmt.PT, "%.2f", app.optDouble("approved_limit", 0)));
        EditText risco = a.field(c, "Perfil de risco", "baixo", InputType.TYPE_CLASS_TEXT);
        risco.setText(app.optString("approved_risk_tier", "baixo"));
        EditText taxa = a.field(c, "Taxa mensal (%)", "22,8", InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        taxa.setText(String.format(Fmt.PT, "%.2f", app.optDouble("approved_monthly_rate", 0.228) * 100));
        EditText parc = a.field(c, "Máx. parcelas", "1", InputType.TYPE_CLASS_NUMBER);
        parc.setText(String.valueOf(app.optInt("approved_max_installments", 1)));
        EditText mora = a.field(c, "Juros de atraso (% ao dia)", "0,00", InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        mora.setText(String.format(Fmt.PT, "%.4f", app.optDouble("approved_late_interest_daily_rate", 0) * 100));
        EditText multa = a.field(c, "Multa de atraso (%)", "0,00", InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        multa.setText(String.format(Fmt.PT, "%.2f", app.optDouble("approved_late_fee_rate", 0) * 100));
        EditText notas = a.field(c, "Observações", "", InputType.TYPE_CLASS_TEXT);
        Button aprovar = a.ui.primary("Aprovar com essas condições");
        aprovar.setOnClickListener(v -> {
            double lim = Fmt.parseMoney(limite.getText().toString());
            if (Double.isNaN(lim) || lim <= 0) { a.toast("Limite inválido."); return; }
            a.bg(() -> {
                JSONObject body = new JSONObject()
                        .put("applicationId", app.optString("id")).put("decision", "approved")
                        .put("approvedLimit", lim).put("riskTier", risco.getText().toString().trim())
                        .put("monthlyRate", Fmt.parseMoney(taxa.getText().toString()) / 100)
                        .put("maxInstallments", Fmt.parseInt(parc.getText().toString(), 1))
                        .put("lateInterestDailyRate", Fmt.parseMoney(mora.getText().toString()) / 100)
                        .put("lateFeeRate", Fmt.parseMoney(multa.getText().toString()) / 100)
                        .put("notes", notas.getText().toString().trim());
                Api.Resp r = Api.post("/functions/v1/admin-record-review", body, true);
                a.uiRun(() -> { a.toast(r.ok() ? "Cadastro aprovado." : Api.friendly(r.errorMessage()));
                        if (r.ok()) cadastros(a); });
            });
        });
        c.addView(aprovar);
        LinearLayout rr = a.ui.row();
        Button rejeitar = a.ui.smallBtn("Rejeitar", Ui.RED_BG, Ui.RED, false);
        rejeitar.setOnClickListener(v -> a.confirm("Rejeitar cadastro", "Rejeitar " + name + "?", () -> a.bg(() -> {
            Api.Resp r = Api.post("/functions/v1/admin-record-review",
                    new JSONObject().put("applicationId", app.optString("id"))
                            .put("decision", "rejected").put("notes", notas.getText().toString().trim()), true);
            a.uiRun(() -> { a.toast(r.ok() ? "Cadastro rejeitado." : Api.friendly(r.errorMessage()));
                    if (r.ok()) cadastros(a); });
        })));
        rr.addView(rejeitar);
        Button codigo = a.ui.smallBtn("Enviar código de ativação", Ui.GREEN_SOFT, Ui.GREEN_TEXT, false);
        codigo.setOnClickListener(v -> a.bg(() -> {
            Api.Resp r = Api.post("/functions/v1/admin-send-activation",
                    new JSONObject().put("applicationId", app.optString("id")), true);
            a.uiRun(() -> a.toast(r.ok() ? "Código enviado por e-mail." : Api.friendly(r.errorMessage())));
        }));
        rr.addView(codigo);
        c.addView(rr);
        root.addView(c);
        a.setScreen(root, bar(a, 3), false);
    }

    static void crashReports(MainActivity a) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Relatórios de erro", "Crashes recebidos do app"));
        LinearLayout c = a.page(false, 16);
        c.addView(a.ui.body("Carregando…", false));
        root.addView(c);
        a.setScreen(root, bar(a, 3), false);
        a.bg(() -> {
            Api.Resp r = Api.get("/rest/v1/app_crash_reports?select=app_version,build_code,exception_type,exception_message,created_at&order=created_at.desc&limit=100", true);
            JSONArray items = r.ok() ? r.array() : null;
            a.uiRun(() -> {
                LinearLayout root2 = a.ui.col();
                root2.addView(head(a, "Relatórios de erro", "Crashes recebidos do app"));
                LinearLayout c2 = a.page(false, 16);
                if (items == null || items.length() == 0)
                    c2.addView(a.ui.body(items == null ? "Não foi possível carregar." : "Nenhum erro registrado. 🎉", false));
                else for (int i = 0; i < items.length(); i++) {
                    JSONObject it = items.optJSONObject(i);
                    LinearLayout card = a.ui.card(false);
                    card.addView(a.ui.text(it.optString("exception_type", "Erro"), 14.5f, Ui.RED, true));
                    card.addView(a.ui.small(it.optString("exception_message", ""), false));
                    card.addView(a.ui.small("Versão " + it.optString("app_version", "?")
                            + " · build " + it.optInt("build_code", 0)
                            + " · " + Fmt.dateTime(it.optString("created_at", "")), false));
                    c2.addView(card);
                }
                root2.addView(c2);
                a.setScreen(root2, bar(a, 3), false);
            });
        });
    }

    static void exportCsv(MainActivity a) {
        a.toast("Gerando relatório…");
        a.bg(() -> {
            Api.Resp r = Api.get("/rest/v1/loans?select=id,user_id,principal,total_amount,status,requested_at,first_due_date&order=requested_at.desc&limit=1000", true);
            if (!r.ok()) { a.toast(Api.friendly(r.errorMessage())); return; }
            StringBuilder sb = new StringBuilder("emprestimo;cliente;principal;total;situacao;solicitado;vencimento\n");
            JSONArray ls = r.array();
            for (int i = 0; i < ls.length(); i++) {
                JSONObject l = ls.optJSONObject(i);
                sb.append('"').append(l.optString("id").replace("\"", "\"\"")).append("\";")
                        .append('"').append(l.optString("user_id").replace("\"", "\"\"")).append("\";")
                        .append(String.format(java.util.Locale.US, "%.2f", l.optDouble("principal", 0))).append(';')
                        .append(String.format(java.util.Locale.US, "%.2f", l.optDouble("total_amount", 0))).append(';')
                        .append(Fmt.statusPt(l.optString("status", ""))).append(';')
                        .append(Fmt.dateTime(l.optString("requested_at", ""))).append(';')
                        .append(Fmt.date(l.optString("first_due_date", ""))).append('\n');
            }
            a.uiRun(() -> {
                Intent i = new Intent(Intent.ACTION_SEND);
                i.setType("text/csv");
                i.putExtra(Intent.EXTRA_SUBJECT, "CrediFlow - relatório de empréstimos");
                i.putExtra(Intent.EXTRA_TEXT, sb.toString());
                a.startActivity(Intent.createChooser(i, "Exportar relatório"));
            });
        });
    }

    static void appConfig(MainActivity a) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Versão mínima e mensagem", "Aviso exibido para os clientes"));
        LinearLayout c = a.page(true, 16);
        TextView info = a.ui.body("Carregando…", true);
        c.addView(info);
        c.addView(a.ui.label("Versão mínima (build)", true));
        EditText minV = a.ui.input("190", true, InputType.TYPE_CLASS_NUMBER);
        c.addView(minV);
        c.addView(a.ui.label("Mensagem para clientes", true));
        EditText msg = a.ui.input("Mensagem (vazio = sem aviso)", true, InputType.TYPE_CLASS_TEXT);
        c.addView(msg);
        Button salvar = a.ui.primary("Salvar");
        c.addView(salvar);
        root.addView(c);
        a.setScreen(root, bar(a, 3), true);
        a.bg(() -> {
            Api.Resp r = Api.get("/functions/v1/crediflow-center?manifest=1&channel=beta&current=" + Api.VERSION_CODE, true);
            JSONObject m = r.ok() ? r.object() : new JSONObject();
            a.uiRun(() -> {
                info.setText("Atual: versão mínima build " + m.optInt("minimumSupportedVersionCode", 0)
                        + (m.optString("message", "").isEmpty() || "null".equals(m.optString("message", ""))
                           ? " · sem mensagem" : " · “" + m.optString("message", "") + "”"));
                minV.setText(String.valueOf(m.optInt("minimumSupportedVersionCode", 190)));
                String cur = m.optString("message", "");
                if (!"null".equals(cur)) msg.setText(cur);
            });
        });
        salvar.setOnClickListener(v -> {
            int mv = Fmt.parseInt(minV.getText().toString(), -1);
            if (mv < 0) { a.toast("Build inválido."); return; }
            a.bg(() -> {
                JSONObject body = new JSONObject().put("minimum_version_code", mv);
                String text = msg.getText().toString().trim();
                body.put("client_message", text.isEmpty() ? JSONObject.NULL : text);
                Api.Resp r = Api.patch("/rest/v1/app_config?id=eq.true", body);
                a.uiRun(() -> a.toast(r.ok() ? "Salvo. Clientes veem na próxima abertura."
                        : "Não foi possível salvar (" + r.errorMessage() + ")."));
            });
        });
    }

    // ---------- quem cobrar (cobrança dentro do app) ----------
    static void quemCobrar(MainActivity a) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Quem cobrar", "Vencendo amanhã, hoje e atrasados"));
        LinearLayout c = a.page(false, 16);
        c.addView(a.ui.body("Carregando…", false));
        root.addView(c);
        a.setScreen(root, bar(a, 3), false);
        a.bg(() -> {
            String tomorrow = java.time.LocalDate.now().plusDays(1).toString();
            Api.Resp ri = a2get("/rest/v1/installments?select=id,loan_id,installment_number,due_date,amount_due,amount_paid,status"
                    + "&due_date=lte." + tomorrow + "&order=due_date.asc&limit=1000");
            Api.Resp rl = a2get("/rest/v1/loans?select=id,user_id,principal,total_amount,status&limit=1000");
            Api.Resp rp = a2get("/rest/v1/profiles?select=user_id,full_name,phone&limit=500");
            a.uiRun(() -> renderQuemCobrar(a, ri, rl, rp));
        });
    }
    private static Api.Resp a2get(String path) throws Exception { return Api.get(path, true); }
    static void renderQuemCobrar(MainActivity a, Api.Resp ri, Api.Resp rl, Api.Resp rp) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Quem cobrar", "Vencendo amanhã, hoje e atrasados"));
        LinearLayout c = a.page(false, 16);
        if (!ri.ok()) {
            c.addView(a.ui.body("Não foi possível carregar: " + Api.friendly(ri.errorMessage()), false));
            root.addView(c); a.setScreen(root, bar(a, 3), false); return;
        }
        Map<String, JSONObject> loanById = new java.util.HashMap<>();
        if (rl.ok()) for (int i = 0; i < rl.array().length(); i++) {
            JSONObject l = rl.array().optJSONObject(i);
            loanById.put(l.optString("id"), l);
        }
        Map<String, JSONObject> profById = new java.util.HashMap<>();
        if (rp.ok()) for (int i = 0; i < rp.array().length(); i++) {
            JSONObject pr = rp.array().optJSONObject(i);
            profById.put(pr.optString("user_id"), pr);
        }
        java.time.LocalDate today = java.time.LocalDate.now();
        // agrupa por cliente
        Map<String, List<JSONObject>> byUser = new LinkedHashMap<>();
        JSONArray inst = ri.array();
        for (int i = 0; i < inst.length(); i++) {
            JSONObject it = inst.optJSONObject(i);
            String st = it.optString("status", "");
            if (st.equals("paid") || st.equals("cancelled")) continue;
            double rest = it.optDouble("amount_due", 0) - it.optDouble("amount_paid", 0);
            if (rest <= 0.005) continue;
            JSONObject loan = loanById.get(it.optString("loan_id"));
            if (loan == null) continue;
            String lst = loan.optString("status", "");
            if (!lst.equals("active") && !lst.equals("late")) continue;
            byUser.computeIfAbsent(loan.optString("user_id"), k -> new ArrayList<>()).add(it);
        }
        if (byUser.isEmpty())
            c.addView(a.ui.body("Ninguém vencendo amanhã nem atrasado. 🎉", false));
        for (Map.Entry<String, List<JSONObject>> e : byUser.entrySet()) {
            JSONObject prof = profById.get(e.getKey());
            String name = prof != null ? prof.optString("full_name", "Cliente") : "Cliente";
            String phone = prof != null ? prof.optString("phone", "") : "";
            double total = 0; boolean anyLate = false, anyToday = false;
            StringBuilder lines = new StringBuilder();
            for (JSONObject it : e.getValue()) {
                double rest = it.optDouble("amount_due", 0) - it.optDouble("amount_paid", 0);
                total += rest;
                java.time.LocalDate due = null;
                try { due = java.time.LocalDate.parse(it.optString("due_date", "").substring(0, 10)); }
                catch (Exception ignored) {}
                String quando = due == null ? "" : due.isBefore(today) ? "atrasada desde "
                        + Fmt.date(it.optString("due_date", ""))
                        : due.equals(today) ? "vence hoje" : "vence amanhã";
                if (due != null && due.isBefore(today)) anyLate = true;
                if (due != null && due.equals(today)) anyToday = true;
                lines.append("• ").append(Fmt.money(rest)).append(" · ").append(quando).append("\n");
            }
            LinearLayout card = a.ui.card(false);
            LinearLayout top = a.ui.row();
            top.addView(a.ui.avatar(name, 44));
            LinearLayout mid = a.ui.col();
            mid.setLayoutParams(a.ui.lpM(0, ViewGroup.LayoutParams.WRAP_CONTENT, 10, 0, 0, 0));
            ((LinearLayout.LayoutParams) mid.getLayoutParams()).weight = 1;
            mid.addView(a.ui.text(name, 16, Ui.NAVY_TEXT, true));
            mid.addView(a.ui.small("Total a cobrar: " + Fmt.money(total), false));
            top.addView(mid);
            top.addView(a.ui.chip(anyLate ? "Atrasado" : anyToday ? "Vence hoje" : "Vence amanhã",
                    anyLate ? Ui.RED_BG : Ui.AMBER_BG, anyLate ? Ui.RED : Ui.AMBER));
            card.addView(top);
            card.addView(a.ui.body(lines.toString().trim(), false));
            if (!phone.isEmpty() && !"null".equals(phone)) {
                final double fTotal = total;
                Button whats = a.ui.smallBtn("Cobrar no WhatsApp", 0, Color.WHITE, true);
                whats.setOnClickListener(v -> a.confirm("Cobrar " + name,
                        "Abrir o WhatsApp com a mensagem de cobrança pronta ("
                                + Fmt.money(fTotal) + ")? Nada é enviado sem você apertar enviar lá.",
                        () -> a.openWhatsNumber(phone,
                                "Olá " + name + ", tudo bem? Passando para lembrar do seu pagamento "
                                + "no CrediFlow de " + Fmt.money(fTotal) + ". "
                                + "Você pode pagar pelo app e enviar o comprovante por lá. "
                                + "Qualquer dúvida, é só chamar. — Equipe CrediFlow")));
                LinearLayout rr = a.ui.row(); rr.addView(whats); card.addView(rr);
            } else {
                card.addView(a.ui.small("Sem telefone cadastrado.", false));
            }
            c.addView(card);
        }
        root.addView(c);
        a.setScreen(root, bar(a, 3), false);
    }

    // ---------- relatório do mês ----------
    static void relatorioMes(MainActivity a, java.time.YearMonth ym) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Relatório do mês", "Emprestado, recebido e juros"));
        LinearLayout c = a.page(false, 16);
        c.addView(a.ui.body("Carregando…", false));
        root.addView(c);
        a.setScreen(root, bar(a, 3), false);
        a.bg(() -> {
            Api.Resp rl = Api.get("/rest/v1/loans?select=id,principal,total_amount,interest_amount,status,requested_at,disbursed_at,closed_at,settlement_amount&limit=1000", true);
            Api.Resp rg = Api.get("/rest/v1/ledger_entries?select=direction,entry_type,amount,status,created_at&limit=2000", true);
            Api.Resp ri = Api.get("/rest/v1/installments?select=amount_paid,paid_at&amount_paid=gt.0&limit=2000", true);
            a.uiRun(() -> renderRelatorioMes(a, ym, rl, rg, ri));
        });
    }
    private static boolean inMonth(String iso, java.time.YearMonth ym) {
        if (iso == null || iso.length() < 7) return false;
        try { return java.time.YearMonth.parse(iso.substring(0, 7)).equals(ym); }
        catch (Exception e) { return false; }
    }
    static void renderRelatorioMes(MainActivity a, java.time.YearMonth ym,
                                   Api.Resp rl, Api.Resp rg, Api.Resp ri) {
        LinearLayout root = a.ui.col();
        root.addView(head(a, "Relatório do mês", "Emprestado, recebido e juros"));
        LinearLayout c = a.page(false, 16);
        String[] meses = {"janeiro","fevereiro","março","abril","maio","junho","julho",
                "agosto","setembro","outubro","novembro","dezembro"};
        LinearLayout nav = a.ui.row();
        Button prev = a.ui.smallBtn("‹", Ui.CHIP_GRAY, Ui.NAVY_TEXT, false);
        prev.setOnClickListener(v -> relatorioMes(a, ym.minusMonths(1)));
        TextView label = a.ui.text(meses[ym.getMonthValue() - 1] + " de " + ym.getYear(),
                17, Ui.NAVY_TEXT, true);
        label.setGravity(android.view.Gravity.CENTER);
        LinearLayout.LayoutParams lp = a.ui.lp(0, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.weight = 2; label.setLayoutParams(lp);
        Button next = a.ui.smallBtn("›", Ui.CHIP_GRAY, Ui.NAVY_TEXT, false);
        next.setEnabled(ym.isBefore(java.time.YearMonth.now()));
        next.setOnClickListener(v -> relatorioMes(a, ym.plusMonths(1)));
        nav.addView(prev); nav.addView(label); nav.addView(next);
        c.addView(nav);
        if (!rl.ok()) {
            c.addView(a.ui.body("Não foi possível carregar: " + Api.friendly(rl.errorMessage()), false));
            root.addView(c); a.setScreen(root, bar(a, 3), false); return;
        }
        double emprestado = 0, jurosContratados = 0, emAberto = 0, jurosRecebidos = 0;
        int qtd = 0;
        JSONArray loans = rl.array();
        for (int i = 0; i < loans.length(); i++) {
            JSONObject l = loans.optJSONObject(i);
            String st = l.optString("status", "");
            String when = l.optString("disbursed_at", "");
            if (when.isEmpty() || "null".equals(when)) when = l.optString("requested_at", "");
            if ((st.equals("active") || st.equals("late") || st.equals("paid")) && inMonth(when, ym)) {
                emprestado += l.optDouble("principal", 0);
                jurosContratados += l.optDouble("interest_amount", 0);
                qtd++;
            }
            if (st.equals("active") || st.equals("late"))
                emAberto += l.optDouble("total_amount", 0);
            if (st.equals("paid") && inMonth(l.optString("closed_at", ""), ym)) {
                double settle = l.optDouble("settlement_amount", 0);
                double base = settle > 0 ? settle : l.optDouble("total_amount", 0);
                jurosRecebidos += Math.max(0, base - l.optDouble("principal", 0));
            }
        }
        double recebido = 0;
        if (rg.ok()) {
            JSONArray g = rg.array();
            for (int i = 0; i < g.length(); i++) {
                JSONObject e = g.optJSONObject(i);
                if ("inflow".equals(e.optString("direction", ""))
                        && inMonth(e.optString("created_at", ""), ym))
                    recebido += e.optDouble("amount", 0);
            }
        }
        if (recebido <= 0 && ri.ok()) { // fallback: parcelas pagas no mês
            JSONArray inst = ri.array();
            for (int i = 0; i < inst.length(); i++) {
                JSONObject it = inst.optJSONObject(i);
                if (inMonth(it.optString("paid_at", ""), ym))
                    recebido += it.optDouble("amount_paid", 0);
            }
        }
        LinearLayout card = a.ui.card(false);
        card.addView(a.ui.barChart(
                new String[]{"Emprestado", "Recebido", "Juros", "Em aberto"},
                new double[]{emprestado, recebido, jurosRecebidos, emAberto},
                new int[]{Ui.BLUE, Ui.GREEN, Ui.ORANGE, Ui.PURPLE}));
        c.addView(card);
        LinearLayout det = a.ui.card(false);
        det.addView(a.kv("Emprestado no mês (" + qtd + ")", Fmt.money(emprestado), false));
        det.addView(a.kv("Recebido no mês", Fmt.money(recebido), false));
        det.addView(a.kv("Juros recebidos (quitados no mês)", Fmt.money(jurosRecebidos), false));
        det.addView(a.kv("Juros contratados no mês", Fmt.money(jurosContratados), false));
        det.addView(a.kv("Em aberto hoje (total)", Fmt.money(emAberto), false));
        det.addView(a.ui.small("Recebido vem do histórico financeiro (ledger); "
                + "juros recebidos = quitações do mês menos o principal. "
                + "Em aberto é a foto de hoje, não do mês escolhido.", false));
        c.addView(det);
        final double fEmp = emprestado, fRec = recebido, fJur = jurosRecebidos, fAberto = emAberto;
        Button csv = a.ui.outline("Exportar este mês (CSV)", false);
        csv.setOnClickListener(v -> {
            String text = "mes;emprestado;recebido;juros_recebidos;em_aberto\n"
                    + ym + ";" + String.format(java.util.Locale.US, "%.2f", fEmp) + ";"
                    + String.format(java.util.Locale.US, "%.2f", fRec) + ";"
                    + String.format(java.util.Locale.US, "%.2f", fJur) + ";"
                    + String.format(java.util.Locale.US, "%.2f", fAberto) + "\n";
            Intent i = new Intent(Intent.ACTION_SEND);
            i.setType("text/csv");
            i.putExtra(Intent.EXTRA_SUBJECT, "CrediFlow - relatório " + ym);
            i.putExtra(Intent.EXTRA_TEXT, text);
            a.startActivity(Intent.createChooser(i, "Exportar relatório do mês"));
        });
        c.addView(csv);
        root.addView(c);
        a.setScreen(root, bar(a, 3), false);
    }
}
