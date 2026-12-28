.class public final synthetic Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:D

.field public final synthetic f$3:Z

.field public final synthetic f$4:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminCapital;Lorg/json/JSONObject;DZLandroid/widget/EditText;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;->f$1:Lorg/json/JSONObject;

    iput-wide p3, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;->f$2:D

    iput-boolean p5, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;->f$3:Z

    iput-object p6, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;->f$4:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;->f$1:Lorg/json/JSONObject;

    iget-wide v2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;->f$2:D

    iget-boolean v4, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;->f$3:Z

    iget-object v5, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda20;->f$4:Landroid/widget/EditText;

    invoke-virtual/range {v0 .. v5}, Lbr/com/guerravpn/crediflow/AdminCapital;->lambda$saveClientLimit$17$br-com-guerravpn-crediflow-AdminCapital(Lorg/json/JSONObject;DZLandroid/widget/EditText;)V

    return-void
.end method
