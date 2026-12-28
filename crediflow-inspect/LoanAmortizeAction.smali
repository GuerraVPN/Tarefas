.class public final Lbr/com/guerravpn/crediflow/LoanAmortizeAction;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;

.field private final a:Lbr/com/guerravpn/crediflow/MainActivityV06;
.field private final b:Lorg/json/JSONObject;
.field private final c:Landroid/widget/EditText;
.field private final d:Landroid/widget/TextView;
.field private amount:D
.field private phase:I
.field private result:Ljava/lang/String;

.method public constructor <init>(Lbr/com/guerravpn/crediflow/MainActivityV06;Lorg/json/JSONObject;Landroid/widget/EditText;Landroid/widget/TextView;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->a:Lbr/com/guerravpn/crediflow/MainActivityV06;
    iput-object p2, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->b:Lorg/json/JSONObject;
    iput-object p3, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->c:Landroid/widget/EditText;
    iput-object p4, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->d:Landroid/widget/TextView;
    return-void
.end method

# 1.9.14: "Calcular saldo" só mostra quanto continua devendo após pagar o
# valor digitado antecipado hoje (quote do servidor, já com desconto dos
# juros dos dias restantes e taxa integral). Não abre a tela de pagamento;
# o valor fica guardado para o botão Pagar/Pagar antecipado usar como parcial.
.method public onClick(Landroid/view/View;)V
    .locals 8
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->a:Lbr/com/guerravpn/crediflow/MainActivityV06;
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->c:Landroid/widget/EditText;
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    const-string v2, ","
    const-string v3, "."
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v1

    :try_start
    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v2
    const-wide/16 v4, 0x0
    cmpg-double v6, v2, v4
    if-lez v6, :invalid
    iput-wide v2, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->amount:D
    const/4 v6, 0x0
    iput v6, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->phase:I
    iget-object v6, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->d:Landroid/widget/TextView;
    const-string v7, "Calculando saldo..."
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iget-object v6, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->io:Ljava/util/concurrent/ExecutorService;
    invoke-interface {v6, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void

:invalid
    const-string v1, "Digite um valor maior que zero."
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v2
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    return-void

    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch

:catch
    const-string v1, "Valor inválido."
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v2
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    return-void
.end method

.method public run()V
    .locals 12
    iget v0, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->phase:I
    if-eqz v0, :fetch
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->d:Landroid/widget/TextView;
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->result:Ljava/lang/String;
    if-eqz v1, :done
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
:done
    return-void

:fetch
    :try_start
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->a:Lbr/com/guerravpn/crediflow/MainActivityV06;
    iget-object v1, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->accessToken:Ljava/lang/String;
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->b:Lorg/json/JSONObject;
    const-string v3, "id"
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v1, v2}, Lbr/com/guerravpn/crediflow/Api;->clientEarlyPayoffInfo(Ljava/lang/String;Ljava/lang/String;)Lbr/com/guerravpn/crediflow/Api$Resp;
    move-result-object v1
    invoke-virtual {v1}, Lbr/com/guerravpn/crediflow/Api$Resp;->ok()Z
    move-result v2
    if-eqz v2, :fetch_error
    invoke-virtual {v1}, Lbr/com/guerravpn/crediflow/Api$Resp;->object()Lorg/json/JSONObject;
    move-result-object v1
    const-string v2, "payoffAmount"
    const-wide/16 v3, 0x0
    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D
    move-result-wide v3
    iget-wide v5, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->amount:D
    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(DD)D
    move-result-wide v7
    iput-wide v7, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->partialPaymentAmount:D
    cmpg-double v7, v5, v3
    if-gez v7, :settles
    sub-double v7, v3, v5
    const-wide/16 v9, 0x0
    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(DD)D
    move-result-wide v7
    invoke-static {v5, v6}, Lbr/com/guerravpn/crediflow/MainActivityV06;->money(D)Ljava/lang/String;
    move-result-object v1
    invoke-static {v7, v8}, Lbr/com/guerravpn/crediflow/MainActivityV06;->money(D)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Saldo restante após pagar "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " hoje: "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    iput-object v3, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->result:Ljava/lang/String;
    goto :post

:settles
    invoke-static {v3, v4}, Lbr/com/guerravpn/crediflow/MainActivityV06;->money(D)Ljava/lang/String;
    move-result-object v1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Esse valor quita o empréstimo hoje: "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    iput-object v3, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->result:Ljava/lang/String;
    goto :post

:fetch_error
    const-string v1, "Não foi possível calcular o saldo agora. Tente novamente."
    iput-object v1, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->result:Ljava/lang/String;

:post
    const/4 v1, 0x1
    iput v1, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->phase:I
    new-instance v1, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    invoke-virtual {v1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void

    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :catch

:catch
    const-string v1, "Não foi possível calcular o saldo agora. Tente novamente."
    iput-object v1, p0, Lbr/com/guerravpn/crediflow/LoanAmortizeAction;->result:Ljava/lang/String;
    goto :post
.end method
