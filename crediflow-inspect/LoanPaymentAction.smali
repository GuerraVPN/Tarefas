.class public final Lbr/com/guerravpn/crediflow/LoanPaymentAction;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private final a:Lbr/com/guerravpn/crediflow/MainActivityV06;
.field private final b:Lorg/json/JSONObject;

.method constructor <init>(Lbr/com/guerravpn/crediflow/MainActivityV06;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/LoanPaymentAction;->a:Lbr/com/guerravpn/crediflow/MainActivityV06;
    const/4 v0, 0x0
    iput-object v0, p0, Lbr/com/guerravpn/crediflow/LoanPaymentAction;->b:Lorg/json/JSONObject;
    return-void
.end method

.method constructor <init>(Lbr/com/guerravpn/crediflow/MainActivityV06;Lorg/json/JSONObject;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/LoanPaymentAction;->a:Lbr/com/guerravpn/crediflow/MainActivityV06;
    iput-object p2, p0, Lbr/com/guerravpn/crediflow/LoanPaymentAction;->b:Lorg/json/JSONObject;
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/LoanPaymentAction;->a:Lbr/com/guerravpn/crediflow/MainActivityV06;
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/LoanPaymentAction;->b:Lorg/json/JSONObject;
    if-eqz v1, :done
    const-string v1, "id"
    iget-object v2, p0, Lbr/com/guerravpn/crediflow/LoanPaymentAction;->b:Lorg/json/JSONObject;
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;
    invoke-direct {v2, v0, v1}, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;Ljava/lang/String;)V
    iput-object v2, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->earlyPaymentUi:Lbr/com/guerravpn/crediflow/EarlyPaymentUi;
    invoke-virtual {v2}, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;->show()V
:done
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 12
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/LoanPaymentAction;->a:Lbr/com/guerravpn/crediflow/MainActivityV06;
    iget-object v1, p0, Lbr/com/guerravpn/crediflow/LoanPaymentAction;->b:Lorg/json/JSONObject;
    if-eqz v1, :bulk

    new-instance v2, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;
    const-string v3, "id"
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-direct {v2, v0, v3}, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;Ljava/lang/String;)V
    iput-object v2, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->earlyPaymentUi:Lbr/com/guerravpn/crediflow/EarlyPaymentUi;
    invoke-virtual {v2}, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;->show()V
    return-void

:bulk
    # 1.9.14: "Pagar todos" = um Pix e um comprovante só. Coleta os ids dos
    # empréstimos ativos/atrasados e abre a tela de quitação com a lista
    # (id1,id2,...); o servidor soma as quitações de hoje e vincula o mesmo
    # comprovante a cada empréstimo.
    iget-object v2, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->currentLoans:Lorg/json/JSONArray;
    if-eqz v2, :none
    const/4 v3, 0x0
    const/4 v4, 0x0
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, ""

:scan
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I
    move-result v7
    if-ge v4, v7, :scanned
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;
    move-result-object v7
    if-eqz v7, :next
    const-string v8, "status"
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v9, "active"
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-nez v9, :eligible
    const-string v9, "late"
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :next
:eligible
    const-string v8, "id"
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z
    move-result v9
    if-nez v9, :next
    if-eqz v3, :first
    const-string v9, ","
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    goto :append_id
:first
    move-object v6, v8
:append_id
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    add-int/lit8 v3, v3, 0x1
:next
    add-int/lit8 v4, v4, 0x1
    goto :scan

:scanned
    if-eqz v3, :none
    const-wide/16 v7, 0x0
    iput-wide v7, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->partialPaymentAmount:D
    const/4 v7, 0x1
    if-ne v3, v7, :many_ids
    move-object v5, v6
    goto :open
:many_ids
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
:open
    new-instance v2, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;
    invoke-direct {v2, v0, v5}, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;-><init>(Lbr/com/guerravpn/crediflow/MainActivityV06;Ljava/lang/String;)V
    iput-object v2, v0, Lbr/com/guerravpn/crediflow/MainActivityV06;->earlyPaymentUi:Lbr/com/guerravpn/crediflow/EarlyPaymentUi;
    invoke-virtual {v2}, Lbr/com/guerravpn/crediflow/EarlyPaymentUi;->show()V
    return-void

:none
    const-string v2, "Nenhum empréstimo ativo ou em atraso para quitar."
    const/4 v3, 0x0
    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v2
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    return-void
.end method

