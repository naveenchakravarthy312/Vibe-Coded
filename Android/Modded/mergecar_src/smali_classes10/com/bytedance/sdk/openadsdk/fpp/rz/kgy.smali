.class public Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy$kgy;
    }
.end annotation


# instance fields
.field public ahm:Z

.field public ct:J

.field public kgy:Z

.field public noq:J

.field public rz:Z

.field public uq:Z

.field public yo:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 81
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;-><init>()V

    .line 82
    const-string v1, "isCompleted"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->ahm(Z)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;

    .line 83
    const-string v1, "isFromVideoDetailPage"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->rz(Z)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;

    .line 84
    const-string v1, "isFromDetailPage"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->uq(Z)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;

    .line 85
    const-string v1, "duration"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->kgy(J)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;

    .line 86
    const-string v1, "totalPlayDuration"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->ahm(J)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;

    .line 87
    const-string v1, "currentPlayPosition"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->rz(J)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;

    .line 88
    const-string v1, "isAutoPlay"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->kgy(Z)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;

    return-object v0
.end method


# virtual methods
.method public ahm(J)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
    .locals 0

    .line 45
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->noq:J

    return-object p0
.end method

.method public ahm(Z)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
    .locals 0

    .line 25
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->kgy:Z

    return-object p0
.end method

.method public kgy(J)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
    .locals 0

    .line 40
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->ct:J

    return-object p0
.end method

.method public kgy(Z)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
    .locals 0

    .line 20
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->uq:Z

    return-object p0
.end method

.method public kgy()Lorg/json/JSONObject;
    .locals 6

    .line 62
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 64
    :try_start_0
    const-string v1, "isCompleted"

    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->kgy:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 65
    const-string v1, "isFromVideoDetailPage"

    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->ahm:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 66
    const-string v1, "isFromDetailPage"

    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->rz:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 67
    const-string v1, "duration"

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->ct:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 68
    const-string v1, "totalPlayDuration"

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->noq:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 69
    const-string v1, "currentPlayPosition"

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->yo:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 70
    const-string v1, "isAutoPlay"

    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->uq:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 71
    const-string v2, "T+EHhgyyRsWK"

    const/16 v3, 0x47

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE4EErDxS/j+aTbFmw4VG"

    const-string v5, "becpkAyfZsmUWNhRgBSyDFr6LLgMuGzL"

    invoke-static {v1, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method

.method public rz(J)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
    .locals 0

    .line 50
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->yo:J

    return-object p0
.end method

.method public rz(Z)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
    .locals 0

    .line 30
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->ahm:Z

    return-object p0
.end method

.method public uq(Z)Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;
    .locals 0

    .line 35
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/fpp/rz/kgy;->rz:Z

    return-object p0
.end method
