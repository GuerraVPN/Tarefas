.class public final synthetic Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminCapital;Ljava/lang/String;Lorg/json/JSONObject;Landroid/widget/EditText;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda2;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda2;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda2;->f$3:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda2;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda2;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda2;->f$3:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2, v3}, Lbr/com/guerravpn/crediflow/AdminCapital;->lambda$saveClientLimit$14$br-com-guerravpn-crediflow-AdminCapital(Ljava/lang/String;Lorg/json/JSONObject;Landroid/widget/EditText;)V

    return-void
.end method
