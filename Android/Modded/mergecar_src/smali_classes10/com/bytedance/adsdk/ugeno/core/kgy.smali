.class public Lcom/bytedance/adsdk/ugeno/core/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ugeno/core/kgy$kgy;
    }
.end annotation


# instance fields
.field private ahm:F

.field private ct:J

.field private kgy:Ljava/lang/String;

.field private noq:Ljava/lang/String;

.field private rz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ugeno/core/kgy$kgy;",
            ">;"
        }
    .end annotation
.end field

.field private uq:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static kgy(Ljava/lang/Object;Lorg/json/JSONObject;)D
    .locals 3

    .line 299
    instance-of v0, p0, Ljava/lang/String;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_0

    .line 300
    check-cast p0, Ljava/lang/String;

    .line 301
    invoke-static {p0, p1}, Lcom/bytedance/adsdk/ugeno/uq/ahm;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1, v2}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;D)D

    move-result-wide p0

    return-wide p0

    .line 302
    :cond_0
    instance-of p1, p0, Ljava/lang/Double;

    if-eqz p1, :cond_1

    .line 303
    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    return-wide p0

    .line 304
    :cond_1
    instance-of p1, p0, Ljava/lang/Long;

    if-eqz p1, :cond_2

    .line 305
    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    return-wide p0

    .line 306
    :cond_2
    instance-of p1, p0, Ljava/lang/Integer;

    if-eqz p1, :cond_3

    .line 307
    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    return-wide p0

    :cond_3
    return-wide v1
.end method

.method public static kgy(Ljava/lang/String;Lcom/bytedance/adsdk/ugeno/ahm/rz;)Lcom/bytedance/adsdk/ugeno/core/kgy;
    .locals 2

    .line 80
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 84
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 85
    invoke-static {v0, p1}, Lcom/bytedance/adsdk/ugeno/core/kgy;->kgy(Lorg/json/JSONObject;Lcom/bytedance/adsdk/ugeno/ahm/rz;)Lcom/bytedance/adsdk/ugeno/core/kgy;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v1
.end method

.method public static kgy(Lorg/json/JSONObject;Lcom/bytedance/adsdk/ugeno/ahm/rz;)Lcom/bytedance/adsdk/ugeno/core/kgy;
    .locals 1

    const/4 v0, 0x0

    .line 94
    invoke-static {p0, v0, p1}, Lcom/bytedance/adsdk/ugeno/core/kgy;->kgy(Lorg/json/JSONObject;Lorg/json/JSONObject;Lcom/bytedance/adsdk/ugeno/ahm/rz;)Lcom/bytedance/adsdk/ugeno/core/kgy;

    move-result-object p0

    return-object p0
.end method

.method public static kgy(Lorg/json/JSONObject;Lorg/json/JSONObject;Lcom/bytedance/adsdk/ugeno/ahm/rz;)Lcom/bytedance/adsdk/ugeno/core/kgy;
    .locals 6

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 101
    :cond_0
    new-instance v0, Lcom/bytedance/adsdk/ugeno/core/kgy;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ugeno/core/kgy;-><init>()V

    .line 102
    const-string v1, "ordering"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/core/kgy;->kgy(Ljava/lang/String;)V

    .line 103
    const-string v1, "loop"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 104
    const-string v2, "infinite"

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/high16 v1, -0x40800000    # -1.0f

    .line 105
    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/core/kgy;->kgy(F)V

    goto :goto_0

    .line 108
    :cond_1
    :try_start_0
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/core/kgy;->kgy(F)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    .line 110
    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/core/kgy;->kgy(F)V

    .line 113
    :goto_0
    const-string v1, "duration"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lcom/bytedance/adsdk/ugeno/core/kgy;->kgy(J)V

    .line 114
    const-string v1, "startDelay"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->at()Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/bytedance/adsdk/ugeno/uq/ahm;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 115
    invoke-static {v1, v2, v3}, Lcom/bytedance/adsdk/ugeno/fi/rz;->kgy(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/adsdk/ugeno/core/kgy;->ahm(J)V

    .line 116
    const-string v1, "loopMode"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/core/kgy;->ahm(Ljava/lang/String;)V

    .line 117
    const-string v1, "animators"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 119
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 120
    :goto_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 121
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz p1, :cond_2

    .line 123
    invoke-static {p1, v3}, Lcom/bytedance/adsdk/ugeno/fi/ahm;->kgy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    .line 125
    :cond_2
    invoke-static {v3, p2}, Lcom/bytedance/adsdk/ugeno/core/kgy$kgy;->kgy(Lorg/json/JSONObject;Lcom/bytedance/adsdk/ugeno/ahm/rz;)Lcom/bytedance/adsdk/ugeno/core/kgy$kgy;

    move-result-object v3

    .line 126
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 128
    :cond_3
    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/core/kgy;->kgy(Ljava/util/List;)V

    :cond_4
    return-object v0
.end method


# virtual methods
.method public ahm()F
    .locals 1

    .line 44
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->ahm:F

    return v0
.end method

.method public ahm(J)V
    .locals 0

    .line 68
    iput-wide p1, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->ct:J

    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->noq:Ljava/lang/String;

    return-void
.end method

.method public ct()J
    .locals 2

    .line 64
    iget-wide v0, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->ct:J

    return-wide v0
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public kgy(F)V
    .locals 0

    .line 40
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->ahm:F

    return-void
.end method

.method public kgy(J)V
    .locals 0

    .line 60
    iput-wide p1, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->uq:J

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->kgy:Ljava/lang/String;

    return-void
.end method

.method public kgy(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ugeno/core/kgy$kgy;",
            ">;)V"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->rz:Ljava/util/List;

    return-void
.end method

.method public noq()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->noq:Ljava/lang/String;

    return-object v0
.end method

.method public rz()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ugeno/core/kgy$kgy;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->rz:Ljava/util/List;

    return-object v0
.end method

.method public uq()J
    .locals 2

    .line 56
    iget-wide v0, p0, Lcom/bytedance/adsdk/ugeno/core/kgy;->uq:J

    return-wide v0
.end method
