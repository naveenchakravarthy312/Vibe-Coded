.class public Lcom/bytedance/sdk/openadsdk/core/model/fpz;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/model/fpz$ahm;,
        Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;
    }
.end annotation


# instance fields
.field private ahm:I

.field private at:Lorg/json/JSONObject;

.field private ct:I

.field private dg:Ljava/lang/String;

.field private fi:I

.field private fpp:Lcom/bytedance/sdk/openadsdk/core/model/fpz$ahm;

.field private gf:Ljava/lang/String;

.field private kgy:I

.field private kus:I

.field private noq:I

.field private nu:Z

.field private ra:Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;

.field private rz:I

.field private twf:I

.field private um:Lcom/bytedance/sdk/openadsdk/core/model/ikw;

.field private uq:I

.field private vs:I

.field private xh:Ljava/lang/String;

.field private yo:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    .line 22
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->ahm:I

    const/4 v0, 0x1

    .line 46
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->fi:I

    .line 51
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;-><init>()V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->ra:Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;

    .line 65
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->vs:I

    .line 75
    const-string v0, "Next Ad"

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->dg:Ljava/lang/String;

    .line 76
    const-string v0, "Next ad in %1$ds"

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->xh:Ljava/lang/String;

    return-void
.end method

.method public static kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/model/fpz;
    .locals 5

    .line 82
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/core/model/fpz;-><init>()V

    .line 83
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 87
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 88
    const-string p0, "auto_switch"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->kgy:I

    .line 89
    const-string p0, "playable_preload_count"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->ahm:I

    .line 90
    const-string p0, "disable_on_interaction"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->rz:I

    .line 91
    const-string p0, "ceiling_type"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->uq:I

    .line 92
    const-string p0, "can_loop"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->ct:I

    .line 93
    const-string p0, "multi_skip_time"

    const/4 v2, -0x1

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->noq:I

    .line 94
    const-string p0, "load_more_strategy"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->fi:I

    .line 95
    const-string p0, "report_show_by_percent"

    const/4 v2, 0x1

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->vs:I

    .line 96
    const-string p0, "gesture_tpl_info"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    iput-object p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->yo:Lorg/json/JSONObject;

    if-eqz p0, :cond_3

    .line 98
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    move-result-object p0

    iput-object p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->um:Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    if-eqz p0, :cond_1

    .line 99
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->rz()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 100
    new-instance p0, Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;

    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;-><init>()V

    iget-object v2, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->um:Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    .line 101
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->kgy()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;

    move-result-object p0

    iget-object v2, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->um:Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    .line 102
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->ahm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;

    move-result-object p0

    iget-object v2, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->um:Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    .line 103
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->rz()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;

    move-result-object p0

    iget-object v2, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->um:Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    .line 104
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->uq()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;

    move-result-object p0

    .line 105
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;

    move-result-object v2

    const-string v3, "guide"

    invoke-virtual {v2, p0, v3}, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/fi/kgy;Ljava/lang/String;)V

    .line 108
    :cond_1
    iget-object p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->yo:Lorg/json/JSONObject;

    const-string v2, "delay_show_time"

    const/4 v3, 0x5

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->twf:I

    if-gez p0, :cond_2

    .line 110
    iput v3, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->twf:I

    .line 112
    :cond_2
    iget-object p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->yo:Lorg/json/JSONObject;

    const-string v2, "dismiss_after_idle_time"

    const/4 v3, 0x3

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->kus:I

    if-gtz p0, :cond_3

    .line 114
    iput v3, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->kus:I

    .line 117
    :cond_3
    const-string p0, "agg_endcard_url"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->gf:Ljava/lang/String;

    .line 118
    const-string p0, "has_more"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    iput-boolean p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->nu:Z

    .line 119
    const-string p0, "session_params"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    iput-object p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->at:Lorg/json/JSONObject;

    .line 120
    const-string p0, "layout_config"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;->kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;

    move-result-object p0

    iput-object p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->ra:Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;

    .line 121
    const-string p0, "progress_config"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/fpz$ahm;->kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/model/fpz$ahm;

    move-result-object p0

    iput-object p0, v0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->fpp:Lcom/bytedance/sdk/openadsdk/core/model/fpz$ahm;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 123
    const-string v1, "XfwimCmPRuk="

    const/16 v2, 0x7b

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4yKRBrA="

    const-string v4, "dvshgQqdbeSPRNFUiw=="

    invoke-static {p0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :goto_0
    return-object v0
.end method


# virtual methods
.method public ahm()Lorg/json/JSONObject;
    .locals 6

    .line 132
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->um:Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 136
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->uq()Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 138
    invoke-static {v0}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    return-object v2

    .line 140
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;

    move-result-object v0

    const-string v2, "guide"

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->um:Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    .line 141
    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->kgy()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->um:Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->ahm()Ljava/lang/String;

    move-result-object v4

    .line 140
    invoke-virtual {v0, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 142
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    .line 145
    :cond_2
    invoke-static {v0}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception v0

    .line 148
    const-string v2, "XOs5sha1bcK0T9pNgBC0LQ=="

    const/16 v3, 0x94

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4yKRBrA="

    const-string v5, "dvshgQqdbeSPRNFUiw=="

    invoke-static {v0, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v1
.end method

.method public at()Lorg/json/JSONObject;
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->at:Lorg/json/JSONObject;

    return-object v0
.end method

.method public ct()I
    .locals 1

    .line 165
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->kus:I

    return v0
.end method

.method public dg()I
    .locals 1

    .line 209
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->ahm:I

    return v0
.end method

.method public fi()I
    .locals 1

    .line 177
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->fi:I

    return v0
.end method

.method public gf()I
    .locals 1

    .line 181
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->noq:I

    return v0
.end method

.method public kgy()Z
    .locals 2

    .line 129
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->vs:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public kus()Z
    .locals 2

    .line 201
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->rz:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public noq()Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->ra:Lcom/bytedance/sdk/openadsdk/core/model/fpz$kgy;

    return-object v0
.end method

.method public nu()Z
    .locals 2

    .line 189
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->uq:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ra()Z
    .locals 2

    .line 185
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->ct:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public rz()Lorg/json/JSONObject;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->um:Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 158
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->ct()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public twf()Z
    .locals 1

    .line 197
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->nu:Z

    return v0
.end method

.method public uq()I
    .locals 1

    .line 161
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->twf:I

    return v0
.end method

.method public vs()Z
    .locals 2

    .line 205
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->kgy:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public xh()Lcom/bytedance/sdk/openadsdk/core/model/fpz$ahm;
    .locals 1

    .line 213
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->fpp:Lcom/bytedance/sdk/openadsdk/core/model/fpz$ahm;

    return-object v0
.end method

.method public yo()Ljava/lang/String;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpz;->gf:Ljava/lang/String;

    return-object v0
.end method
