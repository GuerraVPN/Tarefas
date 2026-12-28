from pathlib import Path
import re

root = Path('/tmp/app')
main = next(root.rglob('MainActivityV06.smali'))
s = main.read_text(encoding='utf-8')

# CrediFlow 2.0.0 OFICIAL (build 205) — consolida 1.9.12–1.9.14: crashes corrigidos,
# amortização registrando, Pagar todos único, fórmula de quitação sem taxa duplicada
# com desconto de dias, Calcular saldo, botão Pagar verde no vencimento e tela de
# atualização lendo o manifesto publicado. Mesmo conteúdo da 1.9.14, versão oficial.
# Based on the 1.9.11 patch (patch_beta110.py) with the audit fixes:
# 1. Actually write Api.smali with the amount-aware submit overload.
# 2. Fix amortization onClick registers and the discarded comma replace.
# 3. Re-inject the amortization entry point (LoanPaymentUi.add) per loan,
#    as in the stable 1.9.6, and add the "Pagar todos" button on the home
#    screen below "Solicitar empréstimo" (LoanPaymentUi.addAll).
# 5. Fix the 1.9.12 VerifyError: :submit_done was a branch target landing on
#    the original move-result-object, rejecting the whole EarlyPaymentUi class.
# 4. Crash reporter: flush on a background thread, only delete after HTTP ok.

if '.field currentLoans:Lorg/json/JSONArray;' not in s:
    first_method = s.find('.method ')
    if first_method < 0:
        raise SystemExit('no method found in MainActivityV06')
    s = s[:first_method] + '.field currentLoans:Lorg/json/JSONArray;\n\n' + s[first_method:]

needle_field = '''    invoke-virtual {v12}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v8

    .local v8, "loa":Lorg/json/JSONArray;'''
replace_field = '''    invoke-virtual {v12}, Lbr/com/guerravpn/crediflow/Api$Resp;->array()Lorg/json/JSONArray;

    move-result-object v8

    .local v8, "loa":Lorg/json/JSONArray;
    iput-object v8, v10, Lbr/com/guerravpn/crediflow/MainActivityV06;->currentLoans:Lorg/json/JSONArray;'''
if s.count(needle_field) != 1:
    raise SystemExit(f'currentLoans insertion point count={s.count(needle_field)}')
s = s.replace(needle_field, replace_field, 1)

anchor_loan = '''    const-string v13, "Pagar antecipado"

    invoke-virtual {v3, v13, v12}, Lbr/com/guerravpn/crediflow/Ui;->outline(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V'''
insert_loan = '''    # 1.9.12+: restore the per-loan amortization entry point exactly where the
    # stable 1.9.6 injected it (v0=activity, v10=loan card layout, v8=loan JSON).
    invoke-static {v0, v10, v8}, Lbr/com/guerravpn/crediflow/LoanPaymentUi;->add(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    # 1.9.14: no vencimento/atraso o botão fica verde e só "Pagar"
    # (v12=listener original da tela de quitação).
    invoke-static {v0, v10, v8, v12}, Lbr/com/guerravpn/crediflow/LoanPaymentUi;->addPayButton(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;Lorg/json/JSONObject;Landroid/view/View$OnClickListener;)V'''
if s.count(anchor_loan) != 1:
    raise SystemExit('per-loan pay-button block count=%d' % s.count(anchor_loan))
s = s.replace(anchor_loan, insert_loan, 1)

loc = s.find('.method private synthetic lambda$showHome$34(')
if loc < 0:
    raise SystemExit('lambda$showHome$34 not found')
end_method = s.find('.end method', loc)
if end_method < 0:
    raise SystemExit('lambda$showHome$34 end not found')
method = s[loc:end_method]
method = re.sub(r'^\s*\.locals \d+', '    .locals 25', method, count=1, flags=re.M)
s = s[:loc] + method + s[end_method:]

# Field used only to pass a partial amount into the existing payment/proof UI.
if '.field partialPaymentAmount:D' not in s:
    first_method = s.find('.method ')
    s = s[:first_method] + '.field partialPaymentAmount:D\n\n' + s[first_method:]

main.write_text(s, encoding='utf-8')

# Seed helper sources.
for name in ['LoanPaymentUi.smali', 'LoanAmortizeAction.smali', 'LoanPaymentAction.smali']:
    src = Path('crediflow-inspect') / name
    if not src.exists():
        raise SystemExit(name + ' source file not found')
    (main.parent / name).write_text(src.read_text(encoding='utf-8'), encoding='utf-8')

# 1.9.13: keep the bulk-payment helper; it renders the "Pagar todos" button.
helper = main.parent / 'LoanPaymentUi.smali'
h = helper.read_text(encoding='utf-8')
if '.method public static addAll(' not in h or '"Pagar todos"' not in h:
    raise SystemExit('Pagar todos helper (addAll) missing from LoanPaymentUi source')

# Inject "Pagar todos" on the home screen, right below "Solicitar empréstimo".
# In showHome, v0 is the page layout and p0 the activity at that point.
anchor_home = '''    const-string v6, "Solicitar empr\\u00e9stimo"

    invoke-virtual {v4, v6, v5}, Lbr/com/guerravpn/crediflow/Ui;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V'''
if s.count(anchor_home) != 1:
    raise SystemExit('showHome Solicitar emprestimo anchor count=%d' % s.count(anchor_home))
s = s.replace(anchor_home, anchor_home + '''

    # 1.9.13/1.9.14: Pagar todos, logo abaixo de Solicitar empréstimo.
    invoke-static {p0, v0}, Lbr/com/guerravpn/crediflow/LoanPaymentUi;->addAll(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V''', 1)
main.write_text(s, encoding='utf-8')

# 1.9.14: LoanAmortizeAction source is final (Calcular saldo só mostra o
# saldo restante após pagar o valor digitado hoje, via quote do servidor).
amort = main.parent / 'LoanAmortizeAction.smali'
a = amort.read_text(encoding='utf-8')
for needle in ['Saldo restante após pagar ', 'clientEarlyPayoffInfo', 'move-result-object v1']:
    if needle not in a:
        raise SystemExit('LoanAmortizeAction 1.9.14 marker missing: ' + needle)

# Carry the partial amount through the existing EarlyPaymentUi constructor and
# proof submission, but do NOT modify render(). The full-payment path remains unchanged.
early = next(root.rglob('EarlyPaymentUi.smali'))
e = early.read_text(encoding='utf-8')
if '.field private final requestedAmount:D' not in e:
    e = e.replace('.field private final loanId:Ljava/lang/String;\n',
                  '.field private final loanId:Ljava/lang/String;\n\n.field private final requestedAmount:D\n', 1)
    cs = e.find('.method constructor <init>(Lbr/com/guerravpn/crediflow/MainActivityV06;Ljava/lang/String;)V')
    ce = e.find('.end method', cs)
    if cs < 0 or ce < 0:
        raise SystemExit('EarlyPaymentUi constructor not found')
    ctor = e[cs:ce]
    ctor = re.sub(r'^\s*\.locals \d+', '    .locals 2', ctor, count=1, flags=re.M)
    loan_line = '    iput-object p2, p0, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;->loanId:Ljava/lang/String;'
    if loan_line not in ctor:
        raise SystemExit('loanId assignment not found')
    ctor = ctor.replace(loan_line, loan_line + '''
    iget-wide v0, p1, Lbr/com/guerravpn/crediflow/MainActivityV06;->partialPaymentAmount:D
    iput-wide v0, p0, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;->requestedAmount:D
    const-wide/16 v0, 0x0
    iput-wide v0, p1, Lbr/com/guerravpn/crediflow/MainActivityV06;->partialPaymentAmount:D''', 1)
    e = e[:cs] + ctor + e[ce:]

# Add an amount-aware submit overload without touching the original full-payment method.
api = next(root.rglob('Api.smali'))
ap = api.read_text(encoding='utf-8')
sig = 'clientEarlyPayoffSubmit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BD)'
if sig not in ap:
    anchor = '.method static clientEarlyPayoffSubmit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)'
    pos = ap.find(anchor)
    if pos < 0:
        raise SystemExit('Api full-payoff method not found')
    method = r'''.method static clientEarlyPayoffSubmit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BD)Lbr/com/guerravpn/crediflow/Api$Resp;
    .locals 3
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    const-string v1, "loanId"
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "fileName"
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "mimeType"
    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const/4 v1, 0x2
    invoke-static {p4, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object v1
    const-string v2, "base64"
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "amount"
    invoke-virtual {v0, v1, p5, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    const-string v1, "/functions/v1/client-early-payoff-submit"
    invoke-static {v1, v0, p0}, Lbr/com/guerravpn/crediflow/Api;->post(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;
    move-result-object v1
    return-object v1
.end method

'''
    ap = ap[:pos] + method + ap[pos:]
    api.write_text(ap, encoding='utf-8')

if '.method static clientEarlyPayoffSubmit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BD)' not in api.read_text(encoding='utf-8'):
    raise SystemExit('amount-aware Api overload was not written to Api.smali')

# 1.9.14: "Pagar todos" em um comprovante só — loanIds como array JSON.
ap = api.read_text(encoding='utf-8')
if 'clientEarlyPayoffSubmitAll' not in ap:
    anchor_all = '.method static clientEarlyPayoffSubmit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)'
    pos = ap.find(anchor_all)
    if pos < 0:
        raise SystemExit('Api full-payoff method not found for submitAll')
    method_all = r""".method static clientEarlyPayoffSubmitAll(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)Lbr/com/guerravpn/crediflow/Api$Resp;
    .locals 6
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    const-string v2, ","
    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v2
    array-length v3, v2
    const/4 v4, 0x0
:split_loop
    if-ge v4, v3, :split_done
    aget-object v5, v2, v4
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    add-int/lit8 v4, v4, 0x1
    goto :split_loop
:split_done
    const-string v2, "loanIds"
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "fileName"
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "mimeType"
    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const/4 v1, 0x2
    invoke-static {p4, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object v1
    const-string v2, "base64"
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "/functions/v1/client-early-payoff-submit"
    invoke-static {v1, v0, p0}, Lbr/com/guerravpn/crediflow/Api;->post(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;
    move-result-object v1
    return-object v1
.end method

"""
    ap = ap[:pos] + method_all + ap[pos:]
    api.write_text(ap, encoding='utf-8')
if '.method static clientEarlyPayoffSubmitAll(' not in api.read_text(encoding='utf-8'):
    raise SystemExit('submitAll Api method was not written to Api.smali')

# Pass the amount only when it is a real partial request; otherwise retain the original call.
us = e.find('.method private synthetic lambda$onProofSelected$7(Landroid/net/Uri;)V')
ue = e.find('.end method', us)
if us < 0 or ue < 0:
    raise SystemExit('proof handler not found')
upload = e[us:ue]
upload = upload.replace('    .locals 6', '    .locals 12', 1)
# 1.9.13 VerifyError fix: the replacement must also consume the original
# move-result-object v3 that followed the invoke. In 1.9.12 the :submit_done
# label sat immediately before that move-result while being a goto target,
# which ART rejects ("invalid use of move-result-object as branch target"),
# crashing every screen that loads EarlyPaymentUi. The response register is
# v3 (the original code reads v3 afterwards), not v0.
old = 'invoke-static {v3, v4, v1, v0, v2}, Lbr/com/guerravpn/crediflow/Api;->clientEarlyPayoffSubmit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)Lbr/com/guerravpn/crediflow/Api$Resp;\n\n    move-result-object v3'
if old not in upload:
    raise SystemExit('original proof submit call not found')
repl = '''iget-object v5, p0, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;->loanId:Ljava/lang/String;
    const-string v6, ","
    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v5
    if-eqz v5, :single_submit
    invoke-static {v3, v4, v1, v0, v2}, Lbr/com/guerravpn/crediflow/Api;->clientEarlyPayoffSubmitAll(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)Lbr/com/guerravpn/crediflow/Api$Resp;
    move-result-object v3
    goto :submit_done
:single_submit
    iget-wide v5, p0, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;->requestedAmount:D
    const-wide/16 v7, 0x0
    cmpl-double v9, v5, v7
    if-lez v9, :full_submit

    move-object v7, v3
    move-object v8, v4
    move-object v9, v1
    move-object v10, v0
    move-object v11, v2
    move-object v0, v7
    move-object v1, v8
    move-object v2, v9
    move-object v3, v10
    move-object v4, v11
    invoke-static/range {v0 .. v6}, Lbr/com/guerravpn/crediflow/Api;->clientEarlyPayoffSubmit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BD)Lbr/com/guerravpn/crediflow/Api$Resp;
    move-result-object v3
    goto :submit_done
:full_submit
    invoke-static {v3, v4, v1, v0, v2}, Lbr/com/guerravpn/crediflow/Api;->clientEarlyPayoffSubmit(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)Lbr/com/guerravpn/crediflow/Api$Resp;
    move-result-object v3
:submit_done'''
upload=upload.replace(old,repl,1)
e=e[:us]+upload+e[ue:]
early.write_text(e, encoding='utf-8')

# Version metadata.
apktool = root / 'apktool.yml'
t = apktool.read_text(encoding='utf-8')
t = re.sub(r'versionCode: .*', 'versionCode: 205', t)
t = re.sub(r'versionName: .*', 'versionName: 2.0.0', t)
apktool.write_text(t, encoding='utf-8')

up = next(root.rglob('UpdateActivity.smali'))
u = up.read_text(encoding='utf-8')
for old_code in ('195', '200', '201', '202', '203', '204'):
    u = u.replace('current=' + old_code, 'current=205').replace('CURRENT=' + old_code, 'CURRENT=205')
for old_label in ('CrediFlow 1.9.5 Beta · build 195', 'CrediFlow 1.9.10 Beta · build 200', 'CrediFlow 1.9.11 Beta · build 201', 'CrediFlow 1.9.12 Beta · build 202', 'CrediFlow 1.9.13 Beta · build 203', 'CrediFlow 1.9.14 Beta · build 204'):
    u = u.replace(old_label, 'CrediFlow 2.0.0 Oficial · build 205')
# 1.9.14: o rótulo "Instalada:" dentro do HTML do updater estava preso em
# 1.9.5/build 195 (a tela de atualização "de 1900 e lá vai pedrada").
u = u.replace('Instalada: <b>1.9.5 Beta · build 195</b>', 'Instalada: <b>2.0.0 Oficial · build 205</b>')
u = u.replace('Instalada: <b>1.9.14 Beta · build 204</b>', 'Instalada: <b>2.0.0 Oficial · build 205</b>')
if 'current=205' not in u and 'CURRENT=205' not in u:
    raise SystemExit('updater CURRENT was not updated to 205')
up.write_text(u, encoding='utf-8')

print('CrediFlow 2.0.0 Oficial: payoff formula + pay-all single proof + green Pagar button')



# Crash reporter (since 1.9.11, fixed in 1.9.12, version bumped in 2.0.0).
# Persist the exception before process termination and upload it on the next
# successful Activity start through the authenticated Supabase Edge Function.
crash = main.parent / 'CrashReporter.smali'
crash.write_text(r'''.class public Lbr/com/guerravpn/crediflow/CrashReporter;
.super Ljava/lang/Object;
.implements Ljava/lang/Thread$UncaughtExceptionHandler;
.implements Ljava/lang/Runnable;

.field private final context:Landroid/content/Context;
.field private final previous:Ljava/lang/Thread$UncaughtExceptionHandler;
.field private flushActivity:Lbr/com/guerravpn/crediflow/MainActivityV06;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/CrashReporter;->context:Landroid/content/Context;
    iput-object p2, p0, Lbr/com/guerravpn/crediflow/CrashReporter;->previous:Ljava/lang/Thread$UncaughtExceptionHandler;
    return-void
.end method

.method public static install(Landroid/content/Context;)V
    .locals 2
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    move-result-object v0
    new-instance v1, Lbr/com/guerravpn/crediflow/CrashReporter;
    invoke-direct {v1, p0, v0}, Lbr/com/guerravpn/crediflow/CrashReporter;-><init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    return-void
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 5
    :try_start
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/CrashReporter;->context:Landroid/content/Context;
    const-string v1, "crediflow"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V
    const-string v2, "app_version"
    const-string v3, "2.0.0"
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "build_code"
    const/16 v3, 0xcd
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    const-string v2, "device_model"
    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "android_version"
    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "thread_name"
    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "exception_type"
    invoke-virtual {p2}, Ljava/lang/Throwable;->getClass()Ljava/lang/Class;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "exception_message"
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    new-instance v2, Ljava/io/StringWriter;
    invoke-direct {v2}, Ljava/io/StringWriter;-><init>()V
    new-instance v3, Ljava/io/PrintWriter;
    invoke-direct {v3, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    invoke-virtual {p2, v3}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
    invoke-virtual {v2}, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object v3
    const-string v4, "stack_trace"
    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v2, "pending_crash_report"
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    invoke-interface {v4, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch_store
:catch_store
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/CrashReporter;->previous:Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz v0, :done
    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
:done
    return-void
.end method

.method public static flush(Lbr/com/guerravpn/crediflow/MainActivityV06;)V
    .locals 3
    # 1.9.12/1.9.13: never do network on the main thread and never race the login.
    # The worker below waits for the access token, posts in background and
    # only deletes the stored report after an HTTP ok response.
    new-instance v0, Lbr/com/guerravpn/crediflow/CrashReporter;
    const/4 v1, 0x0
    invoke-direct {v0, p0, v1}, Lbr/com/guerravpn/crediflow/CrashReporter;-><init>(Landroid/content/Context;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    iput-object p0, v0, Lbr/com/guerravpn/crediflow/CrashReporter;->flushActivity:Lbr/com/guerravpn/crediflow/MainActivityV06;
    new-instance v1, Ljava/lang/Thread;
    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    return-void
.end method

.method public run()V
    .locals 8
    const/4 v7, 0x0
:retry
    :try_start
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/CrashReporter;->flushActivity:Lbr/com/guerravpn/crediflow/MainActivityV06;
    if-eqz v0, :done
    const-string v1, "crediflow"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Lbr/com/guerravpn/crediflow/MainActivityV06;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "pending_crash_report"
    const/4 v2, 0x0
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :done
    iget-object v3, p0, Lbr/com/guerravpn/crediflow/CrashReporter;->flushActivity:Lbr/com/guerravpn/crediflow/MainActivityV06;
    iget-object v3, v3, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;
    if-eqz v3, :wait_token
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z
    move-result v4
    if-nez v4, :wait_token
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v4, "/functions/v1/client-crash-report"
    invoke-static {v4, v2, v3}, Lbr/com/guerravpn/crediflow/Api;->post(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;
    move-result-object v4
    if-eqz v4, :done
    invoke-virtual {v4}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z
    move-result v5
    if-eqz v5, :done
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v5
    const-string v6, "pending_crash_report"
    invoke-interface {v5, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v5
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V
    goto :done
:wait_token
    add-int/lit8 v7, v7, 0x1
    const/16 v4, 0xf
    if-ge v7, v4, :done
    const-wide/16 v4, 0x7d0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    goto :retry
:done
    return-void
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch_flush
:catch_flush
    return-void
.end method
''', encoding='utf-8')

# Install before the rest of Activity initialization and flush a report from the previous run.
oc = s.find('.method protected onCreate(Landroid/os/Bundle;)V')
oe = s.find('.end method', oc)
if oc < 0 or oe < 0:
    raise SystemExit('onCreate not found for crash reporter')
oncreate = s[oc:oe]
anchor = '    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V'
if anchor not in oncreate:
    raise SystemExit('onCreate super call not found')
if 'CrashReporter;->install' not in oncreate:
    oncreate = oncreate.replace(anchor, anchor + '''
    invoke-static {p0}, Lbr/com/guerravpn/crediflow/CrashReporter;->install(Landroid/content/Context;)V
    invoke-static {p0}, Lbr/com/guerravpn/crediflow/CrashReporter;->flush(Lbr/com/guerravpn/crediflow/MainActivityV06;)V''', 1)
s = s[:oc] + oncreate + s[oe:]
main.write_text(s, encoding='utf-8')
print('CrediFlow 2.0.0 Oficial: crash capture + background upload, delete only after HTTP ok')
