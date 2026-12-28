package br.com.guerravpn.crediflow.app;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.InputType;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/** Sistema visual CrediFlow 2.1.0 — tokens das prints (telas-2.0.4/SPEC.md). */
public final class Ui {
    public static final int NAVY900 = 0xFF04142E, NAVY800 = 0xFF071E3F, NAVY700 = 0xFF0A2A52,
            NAVY600 = 0xFF0D3566, GREEN = 0xFF22C55E, GREEN2 = 0xFF16A34A,
            GREEN_TEXT = 0xFF15803D, GREEN_SOFTER = 0xFFECFDF3,
            MUTED_DARK = 0xFF9DB8D9,
            BORDER_DARK = 0xFF1E3A5F, AMBER = 0xFFB45309,
            RED = 0xFFDC2626, TEAL = 0xFF14B8A6, PURPLE = 0xFF8B5CF6,
            ORANGE = 0xFFF97316, BLUE = 0xFF2563EB, TAB_DARK = 0xFF061A38,
            GREEN_LT = 0xFF4ADE80, AMBER_LT = 0xFFFBBF24, RED_LT = 0xFFF87171;
    // Paleta das telas claras — trocada no modo escuro (applyTheme).
    public static int GREEN_SOFT = 0xFFDCFCE7, BG = 0xFFF4F7FB, CARD = 0xFFFFFFFF,
            MUTED = 0xFF5B6B7F, BORDER = 0xFFDCE6F2, AMBER_BG = 0xFFFEF3C7,
            RED_BG = 0xFFFEE2E2, TRACK = 0xFFE2E8F0, INACTIVE = 0xFF7C8DA6,
            CHIP_GRAY = 0xFFE8EEF6, NAVY_TEXT = 0xFF0B2A4A;
    public static boolean DARK_MODE = false;

    /** Modo escuro/claro: "auto" segue o celular; "light"/"dark" manual. */
    public static void applyTheme(Activity a) {
        String mode = a.getSharedPreferences("crediflow", Activity.MODE_PRIVATE)
                .getString("theme_mode", "auto");
        boolean systemDark = (a.getResources().getConfiguration().uiMode
                & android.content.res.Configuration.UI_MODE_NIGHT_MASK)
                == android.content.res.Configuration.UI_MODE_NIGHT_YES;
        DARK_MODE = "dark".equals(mode) || ("auto".equals(mode) && systemDark);
        if (DARK_MODE) {
            BG = 0xFF061A38; CARD = 0xFF0D3566; NAVY_TEXT = 0xFFFFFFFF;
            MUTED = 0xFF9DB8D9; BORDER = 0xFF1E3A5F; CHIP_GRAY = 0xFF1E3A5F;
            TRACK = 0xFF1E3A5F; INACTIVE = 0xFF7C8DA6;
            GREEN_SOFT = 0xFF14532D; AMBER_BG = 0xFF451A03; RED_BG = 0xFF450A0A;
        } else {
            BG = 0xFFF4F7FB; CARD = 0xFFFFFFFF; NAVY_TEXT = 0xFF0B2A4A;
            MUTED = 0xFF5B6B7F; BORDER = 0xFFDCE6F2; CHIP_GRAY = 0xFFE8EEF6;
            TRACK = 0xFFE2E8F0; INACTIVE = 0xFF7C8DA6;
            GREEN_SOFT = 0xFFDCFCE7; AMBER_BG = 0xFFFEF3C7; RED_BG = 0xFFFEE2E2;
        }
    }

    private final Activity a;
    public Ui(Activity a) { this.a = a; applyTheme(a); }

    public int dp(float v) {
        return Math.round(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v,
                a.getResources().getDisplayMetrics()));
    }

    public GradientDrawable bg(int color, float radius, int strokeColor, float strokeDp) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color); g.setCornerRadius(dp(radius));
        if (strokeDp > 0) g.setStroke(dp(strokeDp), strokeColor);
        return g;
    }
    public GradientDrawable grad(int c1, int c2, float radius) {
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                new int[]{c1, c2});
        g.setCornerRadius(dp(radius)); return g;
    }
    public GradientDrawable navyGrad(float radius) {
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TL_BR,
                new int[]{NAVY600, NAVY700, NAVY900});
        g.setCornerRadius(dp(radius)); return g;
    }
    public GradientDrawable darkBg() {
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,
                new int[]{NAVY800, NAVY900});
        return g;
    }
    /** Cabeçalho escuro com canto inferior direito arredondado 44dp. */
    public GradientDrawable headerBg() {
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.TL_BR,
                new int[]{NAVY600, NAVY700, NAVY900});
        float r = dp(44);
        g.setCornerRadii(new float[]{0,0, 0,0, r,r, 0,0});
        return g;
    }

    public LinearLayout col() {
        LinearLayout l = new LinearLayout(a);
        l.setOrientation(LinearLayout.VERTICAL);
        return l;
    }
    public LinearLayout row() {
        LinearLayout l = new LinearLayout(a);
        l.setOrientation(LinearLayout.HORIZONTAL);
        l.setGravity(Gravity.CENTER_VERTICAL);
        return l;
    }
    public LinearLayout.LayoutParams lp(int w, int h) {
        return new LinearLayout.LayoutParams(w, h);
    }
    public LinearLayout.LayoutParams lpM(int w, int h, int l, int t, int r, int b) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(w, h);
        p.setMargins(dp(l), dp(t), dp(r), dp(b)); return p;
    }
    public void pad(View v, int l, int t, int r, int b) {
        v.setPadding(dp(l), dp(t), dp(r), dp(b));
    }

    public TextView text(String s, float sp, int color, boolean bold) {
        TextView t = new TextView(a);
        t.setText(s); t.setTextSize(sp); t.setTextColor(color);
        t.setTypeface(Typeface.create("sans-serif", bold ? Typeface.BOLD : Typeface.NORMAL));
        t.setLineSpacing(0, 1.15f);
        return t;
    }
    public TextView title(String s, boolean dark) { return text(s, 27, dark ? Color.WHITE : NAVY_TEXT, true); }
    public TextView section(String s, boolean dark) {
        TextView t = text(s, 18, dark ? Color.WHITE : NAVY_TEXT, true);
        t.setLayoutParams(lpM(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, 0, 18, 0, 10));
        return t;
    }
    public TextView body(String s, boolean dark) { return text(s, 13.5f, dark ? MUTED_DARK : MUTED, false); }
    public TextView small(String s, boolean dark) { return text(s, 12.5f, dark ? MUTED_DARK : MUTED, false); }
    public TextView label(String s, boolean dark) {
        TextView t = text(s, 13, dark ? Color.WHITE : NAVY_TEXT, true);
        t.setLayoutParams(lpM(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, 0, 12, 0, 6));
        return t;
    }

    public LinearLayout card(boolean dark) {
        LinearLayout c = col();
        c.setBackground(dark ? navyGrad(20) : bg(CARD, 20, BORDER, 1));
        pad(c, 16, 16, 16, 16);
        c.setElevation(dp(2));
        c.setLayoutParams(lpM(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, 0, 0, 0, 12));
        return c;
    }

    public Button primary(String s) {
        Button b = new Button(a);
        b.setText(s); b.setTextSize(16); b.setTextColor(Color.WHITE);
        b.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        b.setBackground(grad(GREEN, GREEN2, 16));
        b.setAllCaps(false); b.setElevation(dp(3));
        b.setLayoutParams(lpM(ViewGroup.LayoutParams.MATCH_PARENT, dp(56), 0, 8, 0, 8));
        return b;
    }
    public Button outline(String s, boolean dark) {
        Button b = new Button(a);
        b.setText(s); b.setTextSize(15); b.setAllCaps(false);
        b.setTextColor(dark ? Color.WHITE : NAVY_TEXT);
        b.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        b.setBackground(bg(dark ? NAVY700 : CARD, 16, dark ? BORDER_DARK : BORDER, 1.5f));
        b.setLayoutParams(lpM(ViewGroup.LayoutParams.MATCH_PARENT, dp(52), 0, 6, 0, 6));
        return b;
    }
    public Button smallBtn(String s, int bgColor, int fg, boolean gradient) {
        Button b = new Button(a);
        b.setText(s); b.setTextSize(14.5f); b.setAllCaps(false); b.setTextColor(fg);
        b.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        b.setBackground(gradient ? grad(GREEN, GREEN2, 14) : bg(bgColor, 14, 0, 0));
        LinearLayout.LayoutParams p = lp(0, dp(48)); p.weight = 1;
        p.setMargins(dp(4), dp(4), dp(4), dp(4));
        b.setLayoutParams(p);
        return b;
    }
    public TextView link(String s, int color) {
        TextView t = text(s, 14, color, true);
        t.setGravity(Gravity.CENTER);
        pad(t, 8, 10, 8, 10);
        return t;
    }

    public EditText input(String hint, boolean dark, int inputType) {
        EditText e = new EditText(a);
        e.setHint(hint);
        e.setHintTextColor(dark ? 0xFF7E97B8 : 0xFF8CA0B8);
        e.setTextColor(dark ? Color.WHITE : NAVY_TEXT);
        e.setTextSize(15);
        e.setInputType(inputType);
        e.setSingleLine(true);
        e.setBackground(bg(dark ? 0x730D3566 : CARD, 14, dark ? BORDER_DARK : BORDER, 1.5f));
        pad(e, 14, 0, 14, 0);
        e.setLayoutParams(lpM(ViewGroup.LayoutParams.MATCH_PARENT, dp(56), 0, 0, 0, 4));
        return e;
    }
    public EditText emailInput(boolean dark) {
        return input("E-mail", dark, InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_EMAIL_ADDRESS);
    }
    public EditText passInput(boolean dark) {
        return input("Senha", dark, InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
    }
    public EditText moneyInput(String hint) {
        EditText e = input(hint, false, InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_FLAG_DECIMAL);
        e.setTextSize(20); e.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
        return e;
    }

    public TextView chip(String s, int bgColor, int fg) {
        TextView t = text(s, 11.5f, fg, true);
        t.setBackground(bg(bgColor, 999, 0, 0));
        pad(t, 10, 4, 10, 4);
        LinearLayout.LayoutParams p = lp(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        p.setMargins(0, 0, dp(6), dp(6));
        t.setLayoutParams(p);
        return t;
    }
    public TextView statusChip(String status, boolean dark) {
        String s = Fmt.statusPt(status);
        int bgC, fg;
        switch (status == null ? "" : status) {
            case "active": case "approved": case "paid": case "em dia":
                bgC = dark ? 0x2922C55E : GREEN_SOFT; fg = dark || DARK_MODE ? GREEN_LT : GREEN_TEXT; break;
            case "late": case "rejected": case "cancelled":
                bgC = dark ? 0x2EDC2626 : RED_BG; fg = dark || DARK_MODE ? RED_LT : RED; break;
            case "requested": case "pending": case "under_review": case "disbursing":
            case "activation_sent": case "correction_required":
                bgC = dark ? 0x29F59E0B : AMBER_BG; fg = dark || DARK_MODE ? AMBER_LT : AMBER; break;
            default:
                bgC = dark ? 0x2E94A3B8 : CHIP_GRAY; fg = dark ? 0xFFCBD5E1 : MUTED;
        }
        return chip(s, bgC, fg);
    }

    public TextView avatar(String name, float sizeDp) {
        TextView t = text(Fmt.initials(name), sizeDp * 0.36f, Color.WHITE, true);
        t.setGravity(Gravity.CENTER);
        int[][] grads = {{BLUE, TEAL}, {0xFFA855F7, 0xFFEC4899}, {0xFFF59E0B, ORANGE}, {0xFFEF4444, ORANGE}};
        int[] g = grads[Math.abs((name == null ? "" : name).hashCode()) % grads.length];
        GradientDrawable d = new GradientDrawable(GradientDrawable.Orientation.TL_BR, g);
        d.setShape(GradientDrawable.OVAL);
        t.setBackground(d);
        t.setLayoutParams(lp(dp(sizeDp), dp(sizeDp)));
        return t;
    }

    /** Barra de progresso fina (trilho + preenchimento). */
    public View progress(double fraction, int color, boolean dark) {
        LinearLayout track = row();
        track.setBackground(bg(dark ? 0x2EFFFFFF : TRACK, 999, 0, 0));
        track.setLayoutParams(lpM(ViewGroup.LayoutParams.MATCH_PARENT, dp(8), 0, 8, 0, 8));
        View fill = new View(a);
        fill.setBackground(grad(color, color, 999));
        double f = Math.max(0.02, Math.min(1, fraction));
        LinearLayout.LayoutParams p = lp(0, ViewGroup.LayoutParams.MATCH_PARENT);
        p.weight = (float) f;
        fill.setLayoutParams(p);
        View rest = new View(a);
        LinearLayout.LayoutParams p2 = lp(0, ViewGroup.LayoutParams.MATCH_PARENT);
        p2.weight = (float) (1 - f);
        rest.setLayoutParams(p2);
        track.addView(fill); track.addView(rest);
        return track;
    }

    public View spacer(int h) {
        View v = new View(a);
        v.setLayoutParams(lp(1, dp(h)));
        return v;
    }

    /** Logo oficial desenhada: quadrado gradiente, arco C e seta de crescimento. */
    public View logoMark(float sizeDp) {
        final int s = dp(sizeDp);
        View v = new View(a) {
            @Override protected void onDraw(android.graphics.Canvas cv) {
                android.graphics.Paint p = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
                p.setShader(new android.graphics.LinearGradient(0, 0, s, s,
                        0xFF0EA5E9, GREEN, android.graphics.Shader.TileMode.CLAMP));
                cv.drawRoundRect(0, 0, s, s, s * 0.28f, s * 0.28f, p);
                p.setShader(null);
                p.setStyle(android.graphics.Paint.Style.STROKE);
                p.setStrokeWidth(s * 0.13f);
                p.setStrokeCap(android.graphics.Paint.Cap.ROUND);
                p.setColor(Color.WHITE);
                android.graphics.RectF arc = new android.graphics.RectF(
                        s * 0.24f, s * 0.24f, s * 0.76f, s * 0.76f);
                cv.drawArc(arc, 55, 250, false, p);
                p.setStyle(android.graphics.Paint.Style.FILL);
                p.setColor(0xFFDCFCE7);
                android.graphics.Path arrow = new android.graphics.Path();
                arrow.moveTo(s * 0.62f, s * 0.16f);
                arrow.lineTo(s * 0.86f, s * 0.30f);
                arrow.lineTo(s * 0.60f, s * 0.40f);
                arrow.close();
                cv.drawPath(arrow, p);
            }
        };
        v.setLayoutParams(lp(s, s));
        return v;
    }
    public LinearLayout logo(boolean dark, float nameSp) {
        LinearLayout r = row();
        r.addView(logoMark(nameSp * 1.7f));
        LinearLayout col = col();
        col.setLayoutParams(lpM(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, 10, 0, 0, 0));
        col.addView(text("CrediFlow", nameSp, dark ? Color.WHITE : NAVY_TEXT, true));
        col.addView(text("CRÉDITO SIMPLES E RÁPIDO", 9.5f, dark ? MUTED_DARK : MUTED, true));
        r.addView(col);
        return r;
    }

    /** Gráfico de barras simples (relatório do mês). */
    public View barChart(String[] labels, double[] values, int[] colors) {
        final float density = a.getResources().getDisplayMetrics().density;
        View v = new View(a) {
            @Override protected void onDraw(android.graphics.Canvas cv) {
                int w = getWidth(), h = getHeight();
                double max = 0;
                for (double x : values) max = Math.max(max, Math.abs(x));
                if (max <= 0) max = 1;
                android.graphics.Paint p = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
                android.graphics.Paint tp = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
                tp.setTextAlign(android.graphics.Paint.Align.CENTER);
                tp.setTextSize(11 * density);
                float slot = (float) w / values.length;
                float base = h - 34 * density, top = 26 * density;
                p.setColor(BORDER);
                cv.drawRect(0, base, w, base + density, p);
                for (int i = 0; i < values.length; i++) {
                    float bh = (float) (Math.abs(values[i]) / max) * (base - top);
                    float x0 = i * slot + slot * 0.22f, x1 = (i + 1) * slot - slot * 0.22f;
                    p.setColor(colors[i % colors.length]);
                    cv.drawRoundRect(x0, base - bh, x1, base, 6 * density, 6 * density, p);
                    tp.setColor(NAVY_TEXT);
                    tp.setTypeface(Typeface.create("sans-serif", Typeface.BOLD));
                    tp.setTextSize(10.5f * density);
                    cv.drawText(Fmt.money(values[i]), i * slot + slot / 2, base - bh - 6 * density, tp);
                    tp.setTypeface(Typeface.create("sans-serif", Typeface.NORMAL));
                    tp.setColor(MUTED);
                    tp.setTextSize(11 * density);
                    cv.drawText(labels[i], i * slot + slot / 2, base + 18 * density, tp);
                }
            }
        };
        v.setLayoutParams(lpM(ViewGroup.LayoutParams.MATCH_PARENT, dp(190), 0, 8, 0, 8));
        return v;
    }

    public interface TabListener { void onTab(int index); }

    /** Barra de abas FIXA (fica fora do ScrollView, no rodapé do shell). */
    public LinearLayout tabBar(String[] labels, String[] icons, int active, boolean dark, TabListener cb) {
        LinearLayout bar = row();
        bar.setBackground(bg(dark ? TAB_DARK : CARD, 0, dark ? BORDER_DARK : BORDER, 0));
        bar.setElevation(dp(8));
        pad(bar, 8, 0, 8, 6);
        bar.setLayoutParams(lp(ViewGroup.LayoutParams.MATCH_PARENT, dp(68)));
        for (int i = 0; i < labels.length; i++) {
            final int idx = i;
            LinearLayout item = col();
            item.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams p = lp(0, ViewGroup.LayoutParams.MATCH_PARENT);
            p.weight = 1; item.setLayoutParams(p);
            View traco = new View(a);
            traco.setBackground(bg(i == active ? GREEN : Color.TRANSPARENT, 999, 0, 0));
            LinearLayout.LayoutParams tp = lp(dp(34), dp(3.5f));
            tp.setMargins(0, 0, 0, dp(4));
            traco.setLayoutParams(tp);
            item.addView(traco);
            int fg = i == active ? (dark ? GREEN : GREEN2) : INACTIVE;
            TextView ic = text(icons[i], 19, fg, false);
            ic.setGravity(Gravity.CENTER);
            item.addView(ic);
            TextView lb = text(labels[i], 11, fg, i == active);
            lb.setGravity(Gravity.CENTER);
            item.addView(lb);
            item.setOnClickListener(v -> cb.onTab(idx));
            bar.addView(item);
        }
        return bar;
    }

    /** Shell: conteúdo rolável + barra fixa embaixo (ou sem barra). */
    public LinearLayout shell(LinearLayout content, LinearLayout tabBar, boolean dark) {
        LinearLayout root = col();
        root.setBackground(dark || DARK_MODE ? darkBg() : bg(BG, 0, 0, 0));
        ScrollView sv = new ScrollView(a);
        sv.setFillViewport(true);
        LinearLayout.LayoutParams sp = lp(ViewGroup.LayoutParams.MATCH_PARENT, 0);
        sp.weight = 1; sv.setLayoutParams(sp);
        content.setLayoutParams(lp(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        sv.addView(content);
        root.addView(sv);
        if (tabBar != null) root.addView(tabBar);
        return root;
    }
}
