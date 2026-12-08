.class final Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field final synthetic ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

.field final synthetic kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

.field final synthetic uq:J


# direct methods
.method constructor <init>(Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;JLcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

    iput-wide p4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->uq:J

    iput-object p6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

    if-eqz v0, :cond_0

    .line 146
    invoke-interface {v0, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V

    .line 149
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

    if-eqz p2, :cond_1

    .line 150
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-static {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;)V

    .line 152
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {p1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->xh()Ljava/lang/String;

    move-result-object p1

    const-string p2, "cancel: "

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V
    .locals 3

    .line 115
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

    if-eqz v0, :cond_0

    .line 116
    invoke-interface {v0, p1, p2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;I)V

    .line 119
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

    if-eqz p1, :cond_1

    .line 120
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->uq:J

    sub-long/2addr p1, v0

    .line 121
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;J)V

    :cond_1
    return-void
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;ILjava/lang/String;)V
    .locals 11

    .line 130
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;

    if-eqz v0, :cond_0

    .line 131
    invoke-interface {v0, p1, p2, p3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;ILjava/lang/String;)V

    .line 133
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

    if-eqz p1, :cond_1

    .line 134
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->uq:J

    sub-long v7, v0, v2

    .line 135
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->ct:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy$4;->rz:Lcom/bytedance/sdk/openadsdk/AdSlot;

    move v9, p2

    move-object v10, p3

    invoke-static/range {v4 .. v10}, Lcom/bytedance/sdk/openadsdk/core/kus/ct/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;JILjava/lang/String;)V

    :cond_1
    return-void
.end method
