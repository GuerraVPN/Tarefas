.class public final synthetic Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

.field public final synthetic f$1:[Lorg/json/JSONArray;

.field public final synthetic f$2:Ljava/lang/Runnable;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminExtra;[Lorg/json/JSONArray;Ljava/lang/Runnable;Landroid/widget/TextView;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;->f$1:[Lorg/json/JSONArray;

    iput-object p3, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;->f$2:Ljava/lang/Runnable;

    iput-object p4, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;->f$0:Lbr/com/guerravpn/crediflow/AdminExtra;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;->f$1:[Lorg/json/JSONArray;

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;->f$2:Ljava/lang/Runnable;

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminExtra$$ExternalSyntheticLambda11;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3}, Lbr/com/guerravpn/crediflow/AdminExtra;->lambda$showClients$31$br-com-guerravpn-crediflow-AdminExtra([Lorg/json/JSONArray;Ljava/lang/Runnable;Landroid/widget/TextView;)V

    return-void
.end method
