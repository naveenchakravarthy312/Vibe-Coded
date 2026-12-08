.class public Lcom/bytedance/sdk/openadsdk/core/model/uf;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:I

.field private at:I

.field private ct:Ljava/lang/String;

.field private dg:Ljava/lang/String;

.field private fi:I

.field private gf:I

.field private kgy:I

.field private kus:I

.field private noq:Ljava/lang/String;

.field private nu:I

.field private ra:Z

.field private rz:Z

.field private twf:I

.field private um:Ljava/lang/String;

.field private uq:I

.field private vs:I

.field private xh:Ljava/lang/String;

.field private yo:I


# direct methods
.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 6

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    .line 97
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->at:I

    .line 98
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->twf:I

    const/16 v1, 0xa

    .line 99
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->kus:I

    const/16 v2, 0x14

    .line 100
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->vs:I

    .line 114
    const-string v3, "Next Ad"

    iput-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->dg:Ljava/lang/String;

    .line 115
    const-string v3, "Next ad in %1$ds"

    iput-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->xh:Ljava/lang/String;

    .line 116
    const-string v3, "Play Now"

    iput-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->um:Ljava/lang/String;

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 122
    :cond_0
    const-string v3, "is_playable"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz:Z

    .line 123
    const-string v3, "playable_type"

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->uq:I

    .line 124
    const-string v3, "playable_style"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ct:Ljava/lang/String;

    .line 125
    const-string v3, "playable"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 127
    const-string v3, "playable_url"

    const-string v5, ""

    invoke-virtual {p1, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->noq:Ljava/lang/String;

    .line 128
    const-string v3, "playable_orientation"

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->yo:I

    .line 129
    const-string v3, "new_style"

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm:I

    .line 130
    const-string v3, "close_2_app"

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->kgy:I

    .line 131
    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->uq:I

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->kgy(I)I

    move-result v3

    .line 132
    const-string v5, "playable_webview_timeout"

    invoke-virtual {p1, v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->fi:I

    .line 133
    const-string v5, "playable_js_timeout"

    invoke-virtual {p1, v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->gf:I

    .line 134
    const-string v3, "playable_backup_enable"

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_1

    move v3, v5

    goto :goto_0

    :cond_1
    move v3, v4

    :goto_0
    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ra:Z

    .line 136
    const-string v3, "wait_tips_time"

    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->at:I

    .line 137
    const-string v3, "auto_to_next_time"

    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->twf:I

    .line 138
    const-string v0, "next_ad_tips_show_time"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->kus:I

    .line 139
    const-string v0, "max_show_time"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->vs:I

    .line 140
    const-string v0, "next_ad_in_xs"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->xh:Ljava/lang/String;

    .line 141
    const-string v0, "next_ad_text"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->dg:Ljava/lang/String;

    .line 142
    const-string v0, "play_now_text"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->um:Ljava/lang/String;

    .line 144
    const-string v0, "countdown_show_type"

    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->nu:I

    if-eqz p1, :cond_2

    if-eq p1, v5, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    .line 147
    iput v4, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->nu:I

    :cond_2
    :goto_1
    return-void
.end method

.method public static ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 2

    .line 216
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 220
    :cond_0
    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz:Z

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->at(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public static at(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 323
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->zjw()Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 324
    iget-boolean v2, v1, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz:Z

    if-eqz v2, :cond_1

    .line 325
    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/core/model/uf;->noq:Ljava/lang/String;

    .line 326
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 331
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p0

    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->at()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    return-object v0
.end method

.method public static ay(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;
    .locals 0

    .line 452
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 456
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ct()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 3

    .line 237
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 238
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->sdl()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 241
    :cond_0
    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz:Z

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->at(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v1
.end method

.method public static dg(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static fi(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 2

    .line 265
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->zjw()Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 266
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->sdl()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    .line 269
    :cond_0
    iget-boolean p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz:Z

    if-eqz p0, :cond_1

    iget p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    return v0

    :cond_1
    :goto_0
    return v1
.end method

.method public static fpp(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)J
    .locals 2

    .line 426
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const-wide/16 v0, 0x5

    return-wide v0

    .line 430
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->gf()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public static fpz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I
    .locals 0

    .line 484
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 488
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm()I

    move-result p0

    return p0
.end method

.method public static ft(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I
    .locals 0

    .line 498
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 502
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->uq()I

    move-result p0

    return p0
.end method

.method public static gf(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I
    .locals 0

    .line 284
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 288
    :cond_0
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->nu:I

    return p0
.end method

.method public static gm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I
    .locals 0

    .line 444
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 448
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->kgy()I

    move-result p0

    return p0
.end method

.method public static ioy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;
    .locals 0

    .line 460
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 464
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->yo()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static jpc(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I
    .locals 0

    .line 491
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 495
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz()I

    move-result p0

    return p0
.end method

.method private static kgy(I)I
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const/16 p0, 0xa

    return p0

    :cond_0
    const/4 p0, 0x5

    return p0
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I
    .locals 2

    .line 153
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->zjw()Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 158
    :cond_0
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->kgy:I

    if-ltz p0, :cond_2

    const/16 v1, 0x64

    if-le p0, v1, :cond_1

    goto :goto_0

    :cond_1
    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method public static kus(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 2

    .line 363
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 367
    :cond_0
    invoke-virtual {p0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->sx()I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    return v1

    :cond_1
    return v0
.end method

.method public static lqi(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;
    .locals 0

    .line 467
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 471
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->noq()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 1

    .line 245
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->uf(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static nu(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;
    .locals 0

    .line 307
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 311
    :cond_0
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->noq:Ljava/lang/String;

    return-object p0
.end method

.method public static ra(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;
    .locals 0

    .line 295
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 299
    :cond_0
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ct:Ljava/lang/String;

    return-object p0
.end method

.method public static rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 1

    .line 224
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->uf(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static sx(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 0

    .line 434
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 435
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ra()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static twf(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method private static uf(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I
    .locals 0

    .line 276
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 280
    :cond_0
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->uq:I

    return p0
.end method

.method public static um(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)J
    .locals 2

    .line 417
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const-wide/16 v0, 0x5

    return-wide v0

    .line 421
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->fi()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public static uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 1

    .line 233
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static vs(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I
    .locals 0

    .line 375
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 379
    :cond_0
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->yo:I

    return p0
.end method

.method private static wy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/uf;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 212
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->zjw()Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    return-object p0
.end method

.method public static xh(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)J
    .locals 4

    .line 412
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->um(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)J

    move-result-wide v0

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->fpp(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 2

    .line 257
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->zjw()Lcom/bytedance/sdk/openadsdk/core/model/uf;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 261
    :cond_0
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz:Z

    if-eqz v1, :cond_1

    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm:I

    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    return v1

    :cond_1
    return v0
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 85
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->twf:I

    return v0
.end method

.method public ct()Ljava/lang/String;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->dg:Ljava/lang/String;

    return-object v0
.end method

.method public fi()I
    .locals 1

    .line 389
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->fi:I

    return v0
.end method

.method public gf()I
    .locals 1

    .line 393
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->gf:I

    return v0
.end method

.method public kgy()I
    .locals 1

    .line 81
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->at:I

    return v0
.end method

.method public noq()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->xh:Ljava/lang/String;

    return-object v0
.end method

.method public ra()Z
    .locals 1

    .line 397
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ra:Z

    return v0
.end method

.method public rz()I
    .locals 1

    .line 89
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->kus:I

    return v0
.end method

.method public uq()I
    .locals 1

    .line 93
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->vs:I

    return v0
.end method

.method public yo()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/uf;->um:Ljava/lang/String;

    return-object v0
.end method
