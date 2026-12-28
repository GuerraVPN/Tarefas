.class public final synthetic Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Lbr/com/guerravpn/crediflow/MainActivityV06;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Lbr/com/guerravpn/crediflow/MainActivityV06;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda10;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda10;->f$1:Lbr/com/guerravpn/crediflow/MainActivityV06;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda10;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/ClientExtra$$ExternalSyntheticLambda10;->f$1:Lbr/com/guerravpn/crediflow/MainActivityV06;

    invoke-static {v0, v1, p1}, Lbr/com/guerravpn/crediflow/ClientExtra;->lambda$injectLogin$2(Landroid/widget/TextView;Lbr/com/guerravpn/crediflow/MainActivityV06;Landroid/view/View;)V

    return-void
.end method
