.class public final synthetic Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:D


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Ljava/lang/String;ZLandroid/widget/EditText;D)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;->f$2:Z

    iput-object p4, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;->f$3:Landroid/widget/EditText;

    iput-wide p5, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;->f$4:D

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;->f$1:Ljava/lang/String;

    iget-boolean v2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;->f$2:Z

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;->f$3:Landroid/widget/EditText;

    iget-wide v4, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda16;->f$4:D

    invoke-static/range {v0 .. v5}, Lbr/com/guerravpn/crediflow/AdminCapital;->lambda$loadCapital$2(Landroid/widget/TextView;Ljava/lang/String;ZLandroid/widget/EditText;D)V

    return-void
.end method
