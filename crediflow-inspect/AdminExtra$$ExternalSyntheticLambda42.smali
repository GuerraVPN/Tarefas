.class public final synthetic Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/lang/String;Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda42;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda42;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda42;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda42;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda42;->f$4:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda42;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda42;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda42;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda42;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda42;->f$4:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3, v4}, Lbr/com/guerravpn/crediflow/AdminExtra;->lambda$showClientDetail$38$br-com-guerravpn-crediflow-AdminExtra(Ljava/lang/String;Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-void
.end method
