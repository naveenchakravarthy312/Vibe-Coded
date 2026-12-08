.class Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ay(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ay(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 170
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ay(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    .line 172
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ioy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 173
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->lqi(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm()V

    :cond_1
    return-void
.end method
