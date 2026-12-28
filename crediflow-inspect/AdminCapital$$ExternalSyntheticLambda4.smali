.class public final synthetic Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminCapital;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminCapital;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda4;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda4;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    invoke-virtual {v0}, Lbr/com/guerravpn/crediflow/AdminCapital;->lambda$saveClientLimit$16$br-com-guerravpn-crediflow-AdminCapital()V

    return-void
.end method
