.class Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)V
    .locals 0

    .line 597
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 600
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->aan(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 601
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->dg()V

    .line 602
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$3;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->yu(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    move-result-object v0

    invoke-interface {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;->kgy()V

    :cond_0
    return-void
.end method
