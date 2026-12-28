.class public final synthetic Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:D


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminCapital;Lorg/json/JSONObject;D)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda3;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda3;->f$1:Lorg/json/JSONObject;

    iput-wide p3, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda3;->f$2:D

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda3;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda3;->f$1:Lorg/json/JSONObject;

    iget-wide v2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda3;->f$2:D

    invoke-virtual {v0, v1, v2, v3}, Lbr/com/guerravpn/crediflow/AdminCapital;->lambda$saveClientLimit$15$br-com-guerravpn-crediflow-AdminCapital(Lorg/json/JSONObject;D)V

    return-void
.end method
