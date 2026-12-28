.class public final synthetic Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

.field public final synthetic f$1:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda11;->f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda11;->f$1:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda11;->f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda11;->f$1:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lbr/com/guerravpn/crediflow/ClientExtra;->lambda$checkLimitExcess$7(Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/widget/LinearLayout;)V

    return-void
.end method
