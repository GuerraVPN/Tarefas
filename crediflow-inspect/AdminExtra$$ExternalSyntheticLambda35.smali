.class public final synthetic Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminExtra;Lorg/json/JSONObject;Landroid/widget/EditText;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda35;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda35;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda35;->f$2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda35;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda35;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda35;->f$2:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2, p1, p2}, Lbr/com/guerravpn/crediflow/AdminExtra;->lambda$saveClientLimit$39$br-com-guerravpn-crediflow-AdminExtra(Lorg/json/JSONObject;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method
