.class Lbr/com/guerravpn/crediflow/UpdateBridge$3;
.super Ljava/lang/Object;
.source "UpdateBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/guerravpn/crediflow/UpdateBridge;->js(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lbr/com/guerravpn/crediflow/UpdateBridge;

.field final synthetic val$script:Ljava/lang/String;


# direct methods
.method constructor <init>(Lbr/com/guerravpn/crediflow/UpdateBridge;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 304
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$3;->this$0:Lbr/com/guerravpn/crediflow/UpdateBridge;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$3;->val$script:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 308
    :try_start_0
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$3;->this$0:Lbr/com/guerravpn/crediflow/UpdateBridge;

    invoke-static {v0}, Lbr/com/guerravpn/crediflow/UpdateBridge;->access$200(Lbr/com/guerravpn/crediflow/UpdateBridge;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$3;->val$script:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    .line 310
    goto :goto_e

    .line 309
    :catch_d
    move-exception v0

    .line 311
    :goto_e
    return-void
.end method
