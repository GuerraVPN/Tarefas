.class public final synthetic Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;->f$3:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda25;->f$3:Lorg/json/JSONArray;

    invoke-virtual {v0, v1, v2, v3}, Lbr/com/guerravpn/crediflow/AdminExtra;->lambda$showPendingProofs$12$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lorg/json/JSONArray;)V

    return-void
.end method
