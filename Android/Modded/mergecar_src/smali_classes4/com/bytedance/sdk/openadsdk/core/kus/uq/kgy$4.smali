.class Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ahm(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:J

.field final synthetic kgy:J

.field final synthetic rz:I

.field final synthetic uq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;JJI)V
    .locals 0

    .line 999
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->uq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    iput-wide p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->kgy:J

    iput-wide p4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->ahm:J

    iput p6, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->rz:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1002
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->uq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ti(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->kgy:J

    iget-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->ahm:J

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(JJ)V

    .line 1003
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->uq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->ce(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->rz:I

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/ahm/ct;->kgy(I)V

    .line 1005
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->uq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->em(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1006
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->uq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->al(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    move-result-object v0

    iget-wide v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->kgy:J

    iget-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->ahm:J

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;->kgy(JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 1008
    const-string v1, "Sfsj"

    const/16 v2, 0x3f0

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+CSRBrMn1YVd1k+IB6ksXuE="

    const-string v4, "ee8+kDW1bcKPadhTmAOvJFfrP9FX"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1009
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy$4;->uq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;->wzd(Lcom/bytedance/sdk/openadsdk/core/kus/uq/kgy;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "onProgressUpdate error: "

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
