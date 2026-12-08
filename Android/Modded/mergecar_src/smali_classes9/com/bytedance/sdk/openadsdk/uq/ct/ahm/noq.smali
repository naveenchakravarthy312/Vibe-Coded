.class public Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/noq;
.super Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/rz;
.source "SourceFile"


# instance fields
.field private ahm:J

.field private final kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

.field private rz:J

.field private uq:I


# direct methods
.method public constructor <init>(Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/rz;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/noq;->uq:I

    .line 29
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/noq;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    return-void
.end method


# virtual methods
.method public ahm(J)V
    .locals 0

    .line 37
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/noq;->rz:J

    return-void
.end method

.method public kgy(I)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/noq;->uq:I

    return-void
.end method

.method public kgy(J)V
    .locals 0

    .line 33
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/noq;->ahm:J

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;)V
    .locals 5

    .line 63
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;)V

    .line 64
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/kgy;->uq()Lorg/json/JSONObject;

    move-result-object p1

    .line 67
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/noq;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->ct()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/noq;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;

    invoke-virtual {v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/rz;->xh()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 69
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 70
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/yo/uq;->kgy(Ljava/lang/String;)I

    move-result v0

    .line 72
    :try_start_0
    const-string v3, "level"

    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 73
    const-string v0, "level_cost_time"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v1

    invoke-virtual {p1, v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 74
    const-string v0, "WesrmhG5W8KQRcVJqQelJk8="

    const/16 v1, 0x4a

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE4kHpSZPoDucB7lmiY1F01iA"

    const-string v3, "fesokSyqbNWtRdNYgA=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public kgy(Lorg/json/JSONObject;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 51
    :cond_0
    :try_start_0
    const-string v0, "total_duration"

    iget-wide v1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/noq;->ahm:J

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 52
    const-string v0, "buffers_time"

    iget-wide v1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/noq;->rz:J

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 53
    const-string v0, "video_backup"

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/uq/ct/ahm/noq;->uq:I

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 56
    const-string v0, "WuopoQyWesiOZdVXiRK0"

    const/16 v1, 0x38

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE4kHpSZPoDucB7lmiY1F01iA"

    const-string v3, "fesokSyqbNWtRdNYgA=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 57
    const-string v0, "FeedOverModel"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
