.class Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;

.field final synthetic kgy:J


# direct methods
.method constructor <init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;J)V
    .locals 0

    .line 509
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$2;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;

    iput-wide p2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$2;->kgy:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 512
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$2;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;

    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)Lcom/bytedance/sdk/component/utils/ft;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 513
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$2;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;

    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)Lcom/bytedance/sdk/component/utils/ft;

    move-result-object v0

    iget-wide v1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$2;->kgy:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/16 v2, 0x6a

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/sdk/component/utils/ft;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method
