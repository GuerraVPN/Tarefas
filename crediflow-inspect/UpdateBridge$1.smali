.class Lbr/com/guerravpn/crediflow/UpdateBridge$1;
.super Ljava/lang/Object;
.source "UpdateBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/guerravpn/crediflow/UpdateBridge;->download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lbr/com/guerravpn/crediflow/UpdateBridge;


# direct methods
.method constructor <init>(Lbr/com/guerravpn/crediflow/UpdateBridge;)V
    .registers 2

    .line 63
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$1;->this$0:Lbr/com/guerravpn/crediflow/UpdateBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 66
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$1;->this$0:Lbr/com/guerravpn/crediflow/UpdateBridge;

    invoke-static {v0}, Lbr/com/guerravpn/crediflow/UpdateBridge;->access$000(Lbr/com/guerravpn/crediflow/UpdateBridge;)V

    .line 67
    return-void
.end method
