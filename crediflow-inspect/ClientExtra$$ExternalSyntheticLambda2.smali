.class public final synthetic Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

.field public final synthetic f$1:D

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/MainActivityV06;DILandroid/widget/TextView;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda2;->f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iput-wide p2, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda2;->f$1:D

    iput p4, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda2;->f$2:I

    iput-object p5, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda2;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda2;->f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-wide v1, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda2;->f$1:D

    iget v3, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda2;->f$2:I

    iget-object v4, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda2;->f$3:Landroid/widget/TextView;

    invoke-static {v0, v1, v2, v3, v4}, Lbr/com/guerravpn/crediflow/ClientExtra;->lambda$showSimulate$11(Lbr/com/guerravpn/crediflow/MainActivityV06;DILandroid/widget/TextView;)V

    return-void
.end method
