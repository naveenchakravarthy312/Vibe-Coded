.class Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;

.field final synthetic kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;


# direct methods
.method constructor <init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V
    .locals 0

    .line 581
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$5;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;

    iput-object p2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$5;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 585
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$5;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;

    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->ra(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)V

    .line 586
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$5;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;

    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)Lcom/bytedance/sdk/component/utils/ft;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 587
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$5;->ahm:Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;

    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;->fi(Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq;)Lcom/bytedance/sdk/component/utils/ft;

    move-result-object v0

    const/16 v1, 0x6b

    iget-object v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/rz/uq$5;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/component/utils/ft;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method
