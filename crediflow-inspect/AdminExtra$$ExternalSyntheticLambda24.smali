.class public final synthetic Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminExtra;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda24;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda24;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda24;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda24;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda24;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda24;->f$2:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Lbr/com/guerravpn/crediflow/AdminExtra;->lambda$showPendingProofs$14$br-com-guerravpn-crediflow-AdminExtra(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-void
.end method
