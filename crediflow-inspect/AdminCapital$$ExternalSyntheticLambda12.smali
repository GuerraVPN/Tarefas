.class public final synthetic Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

.field public final synthetic f$1:Ljava/lang/Double;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminCapital;Ljava/lang/Double;Landroid/widget/TextView;ZLandroid/widget/EditText;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;->f$1:Ljava/lang/Double;

    iput-object p3, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;->f$2:Landroid/widget/TextView;

    iput-boolean p4, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;->f$3:Z

    iput-object p5, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;->f$4:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;->f$1:Ljava/lang/Double;

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;->f$2:Landroid/widget/TextView;

    iget-boolean v3, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;->f$3:Z

    iget-object v4, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda12;->f$4:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2, v3, v4}, Lbr/com/guerravpn/crediflow/AdminCapital;->lambda$saveCapital$7$br-com-guerravpn-crediflow-AdminCapital(Ljava/lang/Double;Landroid/widget/TextView;ZLandroid/widget/EditText;)V

    return-void
.end method
