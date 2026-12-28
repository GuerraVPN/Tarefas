package br.com.guerravpn.crediflow.app;

import java.text.NumberFormat;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

/** Formatação pt-BR: moeda, datas dd/MM/yyyy, status, parse de valor. */
public final class Fmt {
    public static final Locale PT = new Locale("pt", "BR");

    public static String money(double v) {
        NumberFormat nf = NumberFormat.getCurrencyInstance(PT);
        return nf.format(v);
    }
    public static String pct(double frac) {
        return String.format(PT, "%.2f%%", frac * 100);
    }
    /** "1.234,56" / "1234.56" / "21,90" -> double. NaN se inválido. */
    public static double parseMoney(String s) {
        if (s == null) return Double.NaN;
        String t = s.trim().replace("R$", "").trim();
        if (t.isEmpty()) return Double.NaN;
        if (t.contains(",")) t = t.replace(".", "").replace(",", ".");
        try { return Double.parseDouble(t); } catch (Exception e) { return Double.NaN; }
    }
    public static int parseInt(String s, int def) {
        try { return Integer.parseInt(s.trim()); } catch (Exception e) { return def; }
    }
    /** yyyy-MM-dd ou ISO completo -> dd/MM/yyyy. */
    public static String date(String iso) {
        if (iso == null || iso.isEmpty() || "null".equals(iso)) return "-";
        try {
            if (iso.length() >= 10 && iso.charAt(4) == '-')
                return LocalDate.parse(iso.substring(0, 10))
                        .format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
        } catch (Exception ignored) {}
        return iso;
    }
    public static String dateTime(String iso) {
        if (iso == null || iso.isEmpty() || "null".equals(iso)) return "-";
        try {
            OffsetDateTime odt = OffsetDateTime.parse(iso.replace(" ", "T"));
            return odt.atZoneSameInstant(java.time.ZoneId.of("America/Sao_Paulo"))
                    .format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm"));
        } catch (Exception e) { return date(iso); }
    }
    public static boolean dueTodayOrPast(String firstDueDate) {
        try {
            return !LocalDate.parse(firstDueDate.substring(0, 10)).isAfter(LocalDate.now());
        } catch (Exception e) { return false; }
    }
    public static String initials(String name) {
        if (name == null || name.trim().isEmpty()) return "?";
        String[] p = name.trim().split("\\s+");
        String s = p[0].substring(0, 1).toUpperCase(PT);
        if (p.length > 1) s += p[p.length - 1].substring(0, 1).toUpperCase(PT);
        return s;
    }
    public static String statusPt(String s) {
        if (s == null) return "-";
        switch (s) {
            case "active": return "Ativo";
            case "approved": return "Aprovado";
            case "paid": return "Pago";
            case "late": return "Atrasado";
            case "requested": return "Solicitado";
            case "pending": return "Pendente";
            case "under_review": return "Em análise";
            case "disbursing": return "Liberando";
            case "activation_sent": return "Ativação enviada";
            case "correction_required": return "Correção pedida";
            case "rejected": return "Recusado";
            case "cancelled": return "Cancelado";
            default: return s;
        }
    }
    /** Tempo de espera amigável a partir de ISO. */
    public static String waiting(String iso) {
        try {
            OffsetDateTime t = OffsetDateTime.parse(iso.replace(" ", "T"));
            long min = java.time.Duration.between(t.toInstant(), java.time.Instant.now()).toMinutes();
            if (min < 1) return "agora";
            if (min < 60) return "há " + min + " min";
            long h = min / 60;
            if (h < 24) return "há " + h + " h";
            return "há " + (h / 24) + " d";
        } catch (Exception e) { return ""; }
    }
}
