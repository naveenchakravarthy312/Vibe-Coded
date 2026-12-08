.class Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

.field final synthetic kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 188
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;->kgy()I

    move-result v0

    .line 189
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;

    invoke-virtual {v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/kgy;->ahm()I

    move-result v1

    .line 190
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ft()Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, -0x3ec

    if-eq v1, v2, :cond_0

    goto/16 :goto_0

    .line 195
    :cond_0
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;II)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 196
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->wy(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/String;

    .line 197
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vg(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v3, v3, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uf(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/ref/WeakReference;Z)V

    .line 198
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ahm(Z)V

    .line 199
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ct()V

    .line 202
    :cond_1
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->bmz(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 203
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ikw(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->ahm()V

    .line 205
    :cond_2
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->uxe(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 206
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->mca(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v3, v3, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->muf(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)J

    move-result-wide v3

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v5, v5, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v5}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->vrj(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)J

    move-result-wide v5

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v7, v7, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v7}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->mw(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/uq/kgy;->kgy(JJ)I

    move-result v5

    invoke-interface {v2, v3, v4, v5}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;->ahm(JI)V

    .line 209
    :cond_3
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ay(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/ref/WeakReference;

    move-result-object v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ay(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 210
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ft()Z

    move-result v2

    if-nez v2, :cond_4

    .line 211
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz$1;->kgy:Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;->ay(Lcom/bytedance/sdk/openadsdk/core/kus/ahm/rz;)Ljava/lang/ref/WeakReference;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$uq;

    invoke-interface {v2, v0, v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$uq;->kgy(II)V

    :cond_4
    :goto_0
    return-void
.end method
