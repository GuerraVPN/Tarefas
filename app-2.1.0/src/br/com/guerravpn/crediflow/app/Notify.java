package br.com.guerravpn.crediflow.app;

import android.app.AlarmManager;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;

import org.json.JSONArray;
import org.json.JSONObject;

import java.time.LocalDate;
import java.util.HashSet;
import java.util.Set;

/**
 * Notificações locais (sem FCM): verificação periódica via AlarmManager
 * (de hora em hora, inexato) + ao abrir o app. Limite honesto: não é push
 * de servidor — depende do aparelho acordar a verificação; sem internet ou
 * com o app forçado a parar, o aviso só vem na próxima abertura.
 * Cada item notifica uma vez (ids guardados em prefs).
 */
public final class Notify {
    private Notify() {}
    static final String CHANNEL = "crediflow_avisos";
    public static final String EXTRA_OPEN = "open_screen";

    public static class Receiver extends BroadcastReceiver {
        @Override public void onReceive(Context ctx, Intent intent) {
            if (Intent.ACTION_BOOT_COMPLETED.equals(intent.getAction())) {
                schedule(ctx);
                return;
            }
            final PendingResult pr = goAsync();
            new Thread(() -> {
                try { check(ctx); } catch (Exception ignored) {}
                pr.finish();
            }).start();
        }
    }

    public static void schedule(Context ctx) {
        try {
            AlarmManager am = (AlarmManager) ctx.getSystemService(Context.ALARM_SERVICE);
            PendingIntent pi = PendingIntent.getBroadcast(ctx, 210,
                    new Intent(ctx, Receiver.class),
                    PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
            am.setInexactRepeating(AlarmManager.RTC_WAKEUP,
                    System.currentTimeMillis() + 15 * 60 * 1000L,
                    AlarmManager.INTERVAL_HOUR, pi);
        } catch (Exception ignored) {}
    }

    static void ensureChannel(Context ctx) {
        if (Build.VERSION.SDK_INT < 26) return;
        NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm.getNotificationChannel(CHANNEL) == null) {
            NotificationChannel ch = new NotificationChannel(CHANNEL, "Avisos do CrediFlow",
                    NotificationManager.IMPORTANCE_DEFAULT);
            ch.setDescription("Solicitações, comprovantes e vencimentos");
            nm.createNotificationChannel(ch);
        }
    }

    private static Set<String> seen(SharedPreferences p) {
        return new HashSet<>(p.getStringSet("notified_ids", new HashSet<>()));
    }
    private static boolean fresh(SharedPreferences p, Set<String> s, String id) {
        if (s.contains(id)) return false;
        s.add(id);
        if (s.size() > 400) { // poda simples
            Set<String> keep = new HashSet<>();
            int i = 0;
            for (String x : s) if (++i > s.size() - 200) keep.add(x);
            s.clear(); s.addAll(keep);
        }
        p.edit().putStringSet("notified_ids", new HashSet<>(s)).apply();
        return true;
    }

    private static void notify(Context ctx, String id, String title, String text, String open) {
        ensureChannel(ctx);
        Intent i = new Intent(ctx, MainActivity.class);
        i.putExtra(EXTRA_OPEN, open);
        i.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
        PendingIntent pi = PendingIntent.getActivity(ctx, id.hashCode(), i,
                PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);
        android.app.Notification.Builder b = Build.VERSION.SDK_INT >= 26
                ? new android.app.Notification.Builder(ctx, CHANNEL)
                : new android.app.Notification.Builder(ctx);
        b.setSmallIcon(android.R.drawable.ic_dialog_info)
                .setContentTitle(title).setContentText(text)
                .setStyle(new android.app.Notification.BigTextStyle().bigText(text))
                .setContentIntent(pi).setAutoCancel(true);
        NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
        nm.notify(id.hashCode(), b.build());
    }

    /** Verificação (rede) — chamar fora da thread principal. */
    public static void check(Context ctx) {
        Api.init(ctx);
        if (!Api.loggedIn()) return;
        SharedPreferences p = ctx.getSharedPreferences("crediflow", Context.MODE_PRIVATE);
        if (!p.getBoolean("notify_enabled", true)) return;
        Set<String> s = seen(p);
        LocalDate today = LocalDate.now();
        String tomorrow = today.plusDays(1).toString();
        try {
            if (Api.isAdmin()) {
                Api.Resp r = Api.get("/rest/v1/loans?select=id,principal,requested_at&status=eq.requested&order=requested_at.desc&limit=20", true);
                if (r.ok()) {
                    JSONArray a = r.array();
                    for (int i = 0; i < a.length(); i++) {
                        JSONObject l = a.optJSONObject(i);
                        if (fresh(p, s, "req:" + l.optString("id")))
                            notify(ctx, "req:" + l.optString("id"), "Nova solicitação de empréstimo",
                                    "Pedido de " + Fmt.money(l.optDouble("principal", 0))
                                            + " aguardando sua análise.", "admin_solicitacoes");
                    }
                }
                Api.Resp rp = Api.get("/rest/v1/early_payment_requests?select=id,payoff_amount,payment_type&status=eq.pending&order=created_at.desc&limit=20", true);
                if (rp.ok()) {
                    JSONArray a = rp.array();
                    for (int i = 0; i < a.length(); i++) {
                        JSONObject it = a.optJSONObject(i);
                        if (fresh(p, s, "proof:" + it.optString("id")))
                            notify(ctx, "proof:" + it.optString("id"), "Novo comprovante para conferir",
                                    ("partial".equals(it.optString("payment_type", ""))
                                            ? "Pagamento adiantado parcial de " : "Pagamento de ")
                                            + Fmt.money(it.optDouble("payoff_amount", 0)) + ".",
                                    "admin_comprovantes");
                    }
                }
                dueCheck(ctx, p, s, null, tomorrow, today, true);
            } else {
                dueCheck(ctx, p, s, Api.userId, tomorrow, today, false);
            }
        } catch (Exception ignored) {}
    }

    private static void dueCheck(Context ctx, SharedPreferences p, Set<String> s,
                                 String userId, String tomorrow, LocalDate today,
                                 boolean admin) throws Exception {
        // parcelas vencendo amanhã (e atrasadas do cliente)
        String path = "/rest/v1/installments?select=id,loan_id,due_date,amount_due,amount_paid,status"
                + "&due_date=lte." + tomorrow + "&order=due_date.asc&limit=200";
        Api.Resp r = Api.get(path, true);
        if (!r.ok()) return;
        JSONArray a = r.array();
        // para o cliente, filtra pelos empréstimos dele
        Set<String> myLoans = null;
        if (!admin) {
            myLoans = new HashSet<>();
            Api.Resp rl = Api.get("/rest/v1/loans?select=id&user_id=eq." + userId + "&limit=200", true);
            if (rl.ok()) for (int i = 0; i < rl.array().length(); i++)
                myLoans.add(rl.array().optJSONObject(i).optString("id"));
        }
        int dueTomorrow = 0, overdue = 0;
        double dueAmt = 0, overAmt = 0;
        String firstId = "";
        for (int i = 0; i < a.length(); i++) {
            JSONObject it = a.optJSONObject(i);
            String st = it.optString("status", "");
            if (st.equals("paid") || st.equals("cancelled")) continue;
            double rest = it.optDouble("amount_due", 0) - it.optDouble("amount_paid", 0);
            if (rest <= 0.005) continue;
            if (myLoans != null && !myLoans.contains(it.optString("loan_id"))) continue;
            LocalDate due;
            try { due = LocalDate.parse(it.optString("due_date", "").substring(0, 10)); }
            catch (Exception e) { continue; }
            if (firstId.isEmpty()) firstId = it.optString("id");
            if (due.equals(today.plusDays(1))) { dueTomorrow++; dueAmt += rest; }
            else if (due.isBefore(today)) { overdue++; overAmt += rest; }
        }
        String day = today.toString();
        if (dueTomorrow > 0 && fresh(p, s, "due:" + day + ":" + (admin ? "adm" : "cli"))) {
            notify(ctx, "due:" + day, admin ? "Vencimentos amanhã" : "Seu vencimento é amanhã",
                    admin ? dueTomorrow + " parcela(s) vencendo amanhã, total " + Fmt.money(dueAmt) + "."
                          : "Você tem " + Fmt.money(dueAmt) + " vencendo amanhã. Pague pelo app para evitar juros.",
                    admin ? "admin_cobrar" : "client_home");
        }
        if (!admin && overdue > 0 && fresh(p, s, "late:" + day)) {
            notify(ctx, "late:" + day, "Parcela em atraso",
                    "Você tem " + Fmt.money(overAmt) + " em atraso. Abra o app para regularizar.",
                    "client_home");
        }
    }
}
