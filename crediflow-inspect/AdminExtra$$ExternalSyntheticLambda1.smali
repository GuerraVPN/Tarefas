.class public final synthetic Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:D


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminExtra;Ljava/util/List;D)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda1;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    iput-wide p3, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda1;->f$2:D

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda1;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    iget-wide v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda1;->f$2:D

    invoke-virtual {v0, v1, v2, v3, p1}, Lbr/com/guerravpn/crediflow/AdminExtra;->lambda$renderPending$16$br-com-guerravpn-crediflow-AdminExtra(Ljava/util/List;DLandroid/view/View;)V

    return-void
.end method
