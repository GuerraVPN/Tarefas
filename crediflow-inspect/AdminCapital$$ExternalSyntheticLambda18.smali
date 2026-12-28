.class public final synthetic Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

.field public final synthetic f$1:Lorg/json/JSONArray;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lbr/com/guerravpn/crediflow/AdminCapital;Lorg/json/JSONArray;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda18;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda18;->f$1:Lorg/json/JSONArray;

    iput-object p3, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda18;->f$2:Landroid/widget/TextView;

    iput-object p4, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda18;->f$3:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda18;->f$0:Lbr/com/guerravpn/crediflow/AdminCapital;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda18;->f$1:Lorg/json/JSONArray;

    iget-object v2, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda18;->f$2:Landroid/widget/TextView;

    iget-object v3, p0, Lbr/com/guerravpn/crediflow/AdminCapital$$ExternalSyntheticLambda18;->f$3:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, v2, v3}, Lbr/com/guerravpn/crediflow/AdminCapital;->lambda$showCrashReports$18$br-com-guerravpn-crediflow-AdminCapital(Lorg/json/JSONArray;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    return-void
.end method
