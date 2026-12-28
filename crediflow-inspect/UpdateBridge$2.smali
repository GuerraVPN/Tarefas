.class Lbr/com/guerravpn/crediflow/UpdateBridge$2;
.super Ljava/lang/Object;
.source "UpdateBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbr/com/guerravpn/crediflow/UpdateBridge;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lbr/com/guerravpn/crediflow/UpdateBridge;

.field final synthetic val$dm:Landroid/app/DownloadManager;

.field final synthetic val$id:J


# direct methods
.method constructor <init>(Lbr/com/guerravpn/crediflow/UpdateBridge;Landroid/app/DownloadManager;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 147
    iput-object p1, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$2;->this$0:Lbr/com/guerravpn/crediflow/UpdateBridge;

    iput-object p2, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$2;->val$dm:Landroid/app/DownloadManager;

    iput-wide p3, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$2;->val$id:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 150
    iget-object v0, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$2;->this$0:Lbr/com/guerravpn/crediflow/UpdateBridge;

    iget-object v1, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$2;->val$dm:Landroid/app/DownloadManager;

    iget-wide v2, p0, Lbr/com/guerravpn/crediflow/UpdateBridge$2;->val$id:J

    invoke-static {v0, v1, v2, v3}, Lbr/com/guerravpn/crediflow/UpdateBridge;->access$100(Lbr/com/guerravpn/crediflow/UpdateBridge;Landroid/app/DownloadManager;J)V

    .line 151
    return-void
.end method
