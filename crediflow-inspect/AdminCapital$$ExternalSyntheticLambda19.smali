.class public final synthetic Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda19;->f$0:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda19;->f$0:Landroid/widget/TextView;

    invoke-static {v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->lambda$showCrashReports$19(Landroid/widget/TextView;)V

    return-void
.end method
