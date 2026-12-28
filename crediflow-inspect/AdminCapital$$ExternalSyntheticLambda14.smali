.class public final synthetic Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:D

.field public final synthetic f$3:D


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminCapital;Landroid/widget/TextView;DD)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda14;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda14;->f$1:Landroid/widget/TextView;

    iput-wide p3, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda14;->f$2:D

    iput-wide p5, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda14;->f$3:D

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda14;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda14;->f$1:Landroid/widget/TextView;

    iget-wide v2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda14;->f$2:D

    iget-wide v4, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda14;->f$3:D

    invoke-virtual/range {v0 .. v5}, Lbr/com/guerravpn/crediflow/AdminCapital;->lambda$showClientDetail$10$br-com-guerravpn-crediflow-AdminCapital(Landroid/widget/TextView;DD)V

    return-void
.end method
