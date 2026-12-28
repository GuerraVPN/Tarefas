.class public final synthetic Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/MainActivityV06;ZLjava/lang/String;Landroid/widget/LinearLayout;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda0;->f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iput-boolean p2, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda0;->f$1:Z

    iput-object p3, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda0;->f$3:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda0;->f$0:Lbr/com/guerravpn/crediflow/MainActivityV06;

    iget-boolean v1, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda0;->f$1:Z

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda0;->f$3:Landroid/widget/LinearLayout;

    invoke-static {v0, v1, v2, v3}, Lbr/com/guerravpn/crediflow/ClientExtra;->lambda$injectHome$4(Lbr/com/guerravpn/crediflow/MainActivityV06;ZLjava/lang/String;Landroid/widget/LinearLayout;)V

    return-void
.end method
