.class public final synthetic Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

.field public final synthetic f$1:D

.field public final synthetic f$2:D

.field public final synthetic f$3:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/MainActivityV06;DDLandroid/widget/LinearLayout;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;->f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iput-wide p2, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;->f$1:D

    iput-wide p4, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;->f$2:D

    iput-object p6, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;->f$3:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;->f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-wide v1, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;->f$1:D

    iget-wide v3, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;->f$2:D

    iget-object v5, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda8;->f$3:Landroid/widget/LinearLayout;

    invoke-static/range {v0 .. v5}, Lbr/com/guerravpn/crediflow/ClientExtra;->lambda$checkLimitExcess$6(Lbr/com/guerravpn/crediflow/MainActivityV06;DDLandroid/widget/LinearLayout;)V

    return-void
.end method
