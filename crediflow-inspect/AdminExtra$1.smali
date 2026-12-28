.class Lbr/com/guerravpn/crediflow/AdminExtra$1;
.super Ljava/lang/Object;
.source "AdminExtra.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/guerravpn/crediflow/AdminExtra;->showClients()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lbr/com/guerravpn/crediflow/AdminExtra;

.field final synthetic val$render:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 306
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$1;->this$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$1;->val$render:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    .line 309
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 307
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 308
    iget-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$1;->val$render:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
