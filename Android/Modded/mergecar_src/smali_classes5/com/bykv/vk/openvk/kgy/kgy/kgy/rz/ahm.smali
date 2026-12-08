.class public Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:I

.field private at:I

.field private ct:Ljava/lang/String;

.field private dg:I

.field private fi:Ljava/lang/String;

.field private fpp:I

.field private gf:Ljava/lang/String;

.field private kgy:I

.field private kus:F

.field private noq:Ljava/lang/String;

.field private nu:D

.field private ra:Ljava/lang/String;

.field private rz:J

.field private sx:I

.field private twf:I

.field private um:I

.field private uq:D

.field private vs:I

.field private xh:I

.field private yo:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    .line 47
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->kus:F

    const/4 v0, 0x0

    .line 49
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->vs:I

    .line 50
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->dg:I

    .line 54
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->xh:I

    .line 55
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->um:I

    const v0, 0x4b000

    .line 56
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fpp:I

    const/4 v0, 0x1

    .line 60
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->sx:I

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 77
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->kgy:I

    return v0
.end method

.method public ahm(I)V
    .locals 0

    .line 81
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->kgy:I

    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->noq:Ljava/lang/String;

    return-void
.end method

.method public at()Ljava/lang/String;
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fi:Ljava/lang/String;

    return-object v0
.end method

.method public ay()I
    .locals 1

    .line 312
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->sx:I

    return v0
.end method

.method public ct()J
    .locals 2

    .line 102
    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->rz:J

    return-wide v0
.end method

.method public ct(I)V
    .locals 0

    .line 211
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fpp:I

    return-void
.end method

.method public ct(Ljava/lang/String;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->gf:Ljava/lang/String;

    return-void
.end method

.method public dg()I
    .locals 1

    .line 216
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->xh:I

    return v0
.end method

.method public fi()F
    .locals 1

    .line 126
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->kus:F

    return v0
.end method

.method public fi(I)V
    .locals 0

    .line 267
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->vs:I

    return-void
.end method

.method public fpp()I
    .locals 1

    .line 263
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->vs:I

    return v0
.end method

.method public gf()Ljava/lang/String;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ct:Ljava/lang/String;

    return-object v0
.end method

.method public gf(I)V
    .locals 0

    .line 275
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->dg:I

    return-void
.end method

.method public gm()Z
    .locals 1

    .line 303
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->xh:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public kgy()I
    .locals 1

    .line 69
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->at:I

    return v0
.end method

.method public kgy(D)V
    .locals 0

    .line 114
    iput-wide p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->uq:D

    return-void
.end method

.method public kgy(I)V
    .locals 0

    .line 73
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->at:I

    return-void
.end method

.method public kgy(J)V
    .locals 0

    .line 106
    iput-wide p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->rz:J

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ct:Ljava/lang/String;

    return-void
.end method

.method public kus()Ljava/lang/String;
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 191
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->yo:Ljava/lang/String;

    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/yo/ahm;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra:Ljava/lang/String;

    .line 193
    :cond_0
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra:Ljava/lang/String;

    return-object v0
.end method

.method public noq()D
    .locals 2

    .line 110
    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->uq:D

    return-wide v0
.end method

.method public noq(I)V
    .locals 0

    .line 220
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->xh:I

    return-void
.end method

.method public noq(Ljava/lang/String;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra:Ljava/lang/String;

    return-void
.end method

.method public nu()Ljava/lang/String;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->yo:Ljava/lang/String;

    return-object v0
.end method

.method public ra()Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->noq:Ljava/lang/String;

    return-object v0
.end method

.method public ra(I)V
    .locals 1

    const/4 v0, 0x1

    .line 308
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 v0, 0x4

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->sx:I

    return-void
.end method

.method public rz()I
    .locals 1

    .line 85
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ahm:I

    return v0
.end method

.method public rz(I)V
    .locals 0

    .line 89
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ahm:I

    return-void
.end method

.method public rz(Ljava/lang/String;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->yo:Ljava/lang/String;

    return-void
.end method

.method public sx()I
    .locals 1

    .line 271
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->dg:I

    return v0
.end method

.method public twf()Ljava/lang/String;
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->gf:Ljava/lang/String;

    return-object v0
.end method

.method public um()Lorg/json/JSONObject;
    .locals 6

    .line 232
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 234
    :try_start_0
    const-string v1, "cover_height"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ahm()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 235
    const-string v1, "cover_url"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 236
    const-string v1, "cover_width"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->rz()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 237
    const-string v1, "endcard"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->at()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 238
    const-string v1, "file_hash"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->kus()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 239
    const-string v1, "resolution"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->gf()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 240
    const-string v1, "size"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ct()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 241
    const-string v1, "video_duration"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->noq()D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 242
    const-string v1, "video_url"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->nu()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 243
    const-string v1, "playable_download_url"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->twf()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 244
    const-string v1, "if_playable_loading_show"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fpp()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 245
    const-string v1, "remove_loading_page_type"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->sx()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 246
    const-string v1, "fallback_endcard_judge"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->kgy()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 247
    const-string v1, "video_preload_size"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->vs()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 248
    const-string v1, "reward_video_cached_type"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->dg()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 249
    const-string v1, "execute_cached_type"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->xh()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 250
    const-string v1, "endcard_render"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->uq()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 251
    const-string v1, "replay_time"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ay()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 252
    const-string v1, "play_speed_ratio"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fi()F

    move-result v2

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 253
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->yo()D

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmpl-double v1, v1, v3

    if-lez v1, :cond_0

    .line 254
    const-string v1, "start"

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->yo()D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 256
    const-string v2, "T+EHhgyyRsWK"

    const/16 v3, 0x100

    const-string v4, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOUE7Unyo9O0lE="

    const-string v5, "becpkAyVZ8GP"

    invoke-static {v1, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-object v0
.end method

.method public uq()I
    .locals 1

    .line 94
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->twf:I

    return v0
.end method

.method public uq(I)V
    .locals 0

    .line 98
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->twf:I

    return-void
.end method

.method public uq(Ljava/lang/String;)V
    .locals 0

    .line 178
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fi:Ljava/lang/String;

    return-void
.end method

.method public vs()I
    .locals 4

    .line 201
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fpp:I

    if-gez v0, :cond_0

    const v0, 0x4b000

    .line 202
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fpp:I

    .line 204
    :cond_0
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fpp:I

    int-to-long v0, v0

    iget-wide v2, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->rz:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    long-to-int v0, v2

    .line 205
    iput v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fpp:I

    .line 207
    :cond_1
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->fpp:I

    return v0
.end method

.method public xh()I
    .locals 1

    .line 224
    iget v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->um:I

    return v0
.end method

.method public yo()D
    .locals 2

    .line 118
    iget-wide v0, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->nu:D

    return-wide v0
.end method

.method public yo(I)V
    .locals 0

    .line 228
    iput p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->um:I

    return-void
.end method
