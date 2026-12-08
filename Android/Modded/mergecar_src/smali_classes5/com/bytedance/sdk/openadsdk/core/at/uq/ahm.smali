.class public Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ugeno/core/dg;
.implements Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy$kgy;


# static fields
.field protected static kgy:I = 0x8


# instance fields
.field private ahm:Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy;

.field private at:Ljava/lang/String;

.field private final ct:Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;

.field private dg:F

.field private fi:Ljava/lang/String;

.field private fpp:J

.field private gf:Lorg/json/JSONObject;

.field private kus:F

.field private noq:Ljava/lang/String;

.field private nu:Lcom/bytedance/sdk/openadsdk/core/at/yo/kgy;

.field private final ra:Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;

.field private final rz:Landroid/app/Activity;

.field private sx:Z

.field private twf:Landroid/view/View;

.field private um:J

.field private final uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private vs:F

.field private xh:F

.field private yo:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;)V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->sx:Z

    .line 58
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    .line 59
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->at:Ljava/lang/String;

    .line 60
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 61
    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ra:Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;

    .line 62
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;)Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ra:Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;

    return-object p0
.end method

.method private ahm()V
    .locals 10

    .line 160
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x4

    const/4 v3, 0x3

    if-eq v0, v1, :cond_2

    if-eq v0, v3, :cond_2

    if-eq v0, v2, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->xhh()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Landroid/content/Context;Ljava/lang/String;)Z

    return-void

    .line 163
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->at:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/uq;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void

    :cond_2
    if-ne v0, v3, :cond_4

    .line 173
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wn()Ljava/lang/String;

    move-result-object v4

    .line 174
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "play.google.com/store"

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 175
    const-string v0, "?id="

    invoke-virtual {v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/2addr v0, v2

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 176
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->at:Ljava/lang/String;

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/ahm;->kgy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;I)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    .line 181
    :cond_4
    :goto_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->at:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result v3

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->at:Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    .line 182
    invoke-static {v0, v6}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/uq;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 181
    invoke-static/range {v1 .. v9}, Lcom/bytedance/sdk/openadsdk/core/vrj;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ILcom/bytedance/sdk/openadsdk/api/nativeAd/PAGNativeAd;Lcom/bytedance/sdk/openadsdk/core/rz/kgy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;ZI)Z

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;)Lorg/json/JSONObject;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->gf:Lorg/json/JSONObject;

    return-object p0
.end method

.method private kgy(Lcom/bytedance/adsdk/ugeno/core/twf;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 13

    .line 188
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 190
    :try_start_0
    const-string v1, "down_x"

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kus:F

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 191
    const-string v1, "down_y"

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->vs:F

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 192
    const-string v1, "down_time"

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->um:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 193
    const-string v1, "up_x"

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->dg:F

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 194
    const-string v1, "up_y"

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->xh:F

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 195
    const-string v1, "up_time"

    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->fpp:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 196
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->kgy()Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->nu()Landroid/view/View;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 197
    const-string v2, "height"

    const-string v3, "width"

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-eqz v1, :cond_0

    .line 198
    :try_start_1
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 199
    new-array v8, v6, [I

    .line 201
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v9

    int-to-float v9, v9

    .line 202
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v10

    int-to-float v10, v10

    .line 203
    invoke-virtual {v1, v8}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 204
    aget v1, v8, v4

    int-to-float v1, v1

    .line 205
    aget v8, v8, v5

    int-to-float v8, v8

    float-to-double v11, v9

    .line 206
    invoke-virtual {v7, v3, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    float-to-double v9, v10

    .line 207
    invoke-virtual {v7, v2, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 208
    const-string v9, "left"

    float-to-double v10, v1

    invoke-virtual {v7, v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 209
    const-string v1, "top"

    float-to-double v8, v8

    invoke-virtual {v7, v1, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 210
    const-string v1, "rectInfo"

    invoke-virtual {v0, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 212
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->twf:Landroid/view/View;

    if-eqz v1, :cond_1

    .line 213
    new-array v7, v6, [I

    .line 214
    invoke-virtual {v1, v7}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 215
    const-string v1, "button_x"

    aget v8, v7, v4

    invoke-virtual {v0, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 216
    const-string v1, "button_y"

    aget v7, v7, v5

    invoke-virtual {v0, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 217
    const-string v1, "button_width"

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->twf:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v7

    invoke-virtual {v0, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 218
    const-string v1, "button_height"

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->twf:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v7

    invoke-virtual {v0, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 220
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    const v7, 0x1020002

    invoke-virtual {v1, v7}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 222
    new-array v7, v6, [I

    .line 223
    invoke-virtual {v1, v7}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 224
    const-string v8, "ad_x"

    aget v4, v7, v4

    invoke-virtual {v0, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 225
    const-string v4, "ad_y"

    aget v7, v7, v5

    invoke-virtual {v0, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 226
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 227
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 229
    :cond_2
    const-string v1, "click_area_type"

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->kgy()Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->muf()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 230
    const-string v1, "brick_id"

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->kgy()Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->uxe()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 231
    const-string p1, "endcard_id"

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->noq:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 232
    const-string p1, "click_scence"

    invoke-virtual {v0, p1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 233
    const-string p1, "user_behavior_type"

    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->sx:Z

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    move v5, v6

    :goto_0
    invoke-virtual {v0, p1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 234
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->nu:Lcom/bytedance/sdk/openadsdk/core/at/yo/kgy;

    if-eqz p1, :cond_4

    .line 235
    const-string v1, "endcard_type"

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/core/at/yo/kgy;->kgy()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 237
    :cond_4
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->at:Ljava/lang/String;

    const-string v1, "click"

    invoke-static {p2, p1, v1, v0}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 238
    const-string p2, "SOsjkSCwYMSLb8FYggU="

    const/16 v0, 0xee

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+yqQDfJsyYRJ1k+I"

    const-string v2, "bskomyaybcSBWNN0ghesKU/rPw=="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kgy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method

.method private kgy(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 2

    .line 103
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy;

    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy$kgy;)V

    .line 104
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy;

    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy;->kgy(Lcom/bytedance/adsdk/ugeno/core/dg;)V

    .line 105
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ra:Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;->kgy()V

    .line 106
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm$2;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;)V

    invoke-virtual {v0, p1, p2, v1}, Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy;->kgy(Lorg/json/JSONObject;Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/at/yo/uq;)V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 9

    .line 66
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const-string v1, "net"

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 67
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ra:Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;

    const-string v3, "material is null"

    invoke-interface {v0, v2, v3, v1}, Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;->kgy(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 70
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;

    if-nez v0, :cond_1

    .line 71
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ra:Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;

    const-string v3, "material ugen template is null"

    invoke-interface {v0, v2, v3, v1}, Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;->kgy(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 74
    :cond_1
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/uq/kgy;

    .line 75
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;->rz()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->fi:Ljava/lang/String;

    .line 76
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;->kgy()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->noq:Ljava/lang/String;

    .line 77
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ct:Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;->ahm()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->yo:Ljava/lang/String;

    .line 78
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->twf(Z)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->gf:Lorg/json/JSONObject;

    .line 79
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ra:Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;

    const-string v1, "endcard"

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/at/yo/ahm;->kgy(Ljava/lang/String;)V

    .line 81
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;

    move-result-object v2

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->fi:Ljava/lang/String;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->noq:Ljava/lang/String;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->yo:Ljava/lang/String;

    new-instance v8, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm$1;

    invoke-direct {v8, p0}, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;)V

    const-string v3, "endcard"

    const-string v7, ""

    invoke-virtual/range {v2 .. v8}, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$kgy;)V

    return-void
.end method

.method public kgy(Landroid/view/View;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->twf:Landroid/view/View;

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/ahm/rz;Landroid/view/MotionEvent;)V
    .locals 3

    .line 244
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_6

    const/4 v1, 0x0

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 252
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kus:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sget v0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kgy:I

    int-to-float v0, v0

    cmpl-float p1, p1, v0

    if-gez p1, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->vs:F

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sget p2, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kgy:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    .line 253
    :cond_2
    :goto_1
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->sx:Z

    return-void

    .line 257
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->dg:F

    .line 258
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->xh:F

    .line 259
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->dg:F

    iget p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kus:F

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sget p2, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kgy:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-gez p1, :cond_4

    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->xh:F

    iget p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->vs:F

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sget p2, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kgy:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_5

    .line 260
    :cond_4
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->sx:Z

    .line 262
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->fpp:J

    return-void

    .line 246
    :cond_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->um:J

    .line 247
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kus:F

    .line 248
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->vs:F

    .line 249
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->sx:Z

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/core/twf;)V
    .locals 3

    .line 126
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->rz()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 127
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "creative"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_1
    const-string v1, "close"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_2
    const-string v1, "privacy"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    goto :goto_1

    .line 141
    :pswitch_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_3

    goto :goto_1

    .line 144
    :cond_3
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->ahm()V

    .line 145
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    if-eqz v1, :cond_4

    .line 146
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->qdr()V

    .line 149
    :cond_4
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {p0, p1, v0}, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->kgy(Lcom/bytedance/adsdk/ugeno/core/twf;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void

    .line 152
    :pswitch_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->nu:Lcom/bytedance/sdk/openadsdk/core/at/yo/kgy;

    if-eqz p1, :cond_7

    .line 153
    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/core/at/yo/kgy;->ahm()V

    return-void

    .line 129
    :pswitch_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    if-eqz p1, :cond_7

    .line 130
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->gbb()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_1

    .line 133
    :cond_5
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->ct()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->uf()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 134
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->at:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/IABLandingPageActivity;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    return-void

    .line 136
    :cond_6
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->rz:Landroid/app/Activity;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->at:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->ahm(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    :cond_7
    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x12bedc78 -> :sswitch_2
        0x5a5ddf8 -> :sswitch_1
        0x6c816faf -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/at/yo/kgy;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/uq/ahm;->nu:Lcom/bytedance/sdk/openadsdk/core/at/yo/kgy;

    return-void
.end method
