.class public Lcom/bytedance/sdk/openadsdk/core/settings/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ahm:I

.field public at:I

.field public ay:I

.field public bmz:I

.field public ct:I

.field public dg:I

.field public fi:I

.field public fpp:I

.field public fpz:I

.field public ft:I

.field public gf:I

.field public gm:Z

.field public ikw:Lorg/json/JSONObject;

.field public ioy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public jpc:I

.field public kgy:Ljava/lang/String;

.field public kus:I

.field public lqi:I

.field public noq:I

.field public nu:I

.field public ra:I

.field public rz:I

.field public sx:I

.field public twf:I

.field public uf:Z

.field public um:I

.field public uq:I

.field public vg:Z

.field public vs:I

.field public wy:Z

.field public xh:I

.field public yo:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 4

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 55
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ahm:I

    .line 56
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->rz:I

    const/4 v1, 0x2

    .line 57
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->uq:I

    .line 58
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ct:I

    const/16 v2, 0x64

    .line 59
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->noq:I

    const/4 v2, 0x0

    .line 60
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->yo:I

    .line 61
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fi:I

    .line 62
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->gf:I

    const/4 v3, 0x3

    .line 63
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ra:I

    const/16 v3, 0x1e

    .line 64
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->nu:I

    .line 68
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->at:I

    .line 69
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->twf:I

    .line 70
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->kus:I

    .line 71
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->vs:I

    const/16 v3, 0x1388

    .line 72
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->dg:I

    .line 73
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->xh:I

    const/16 v3, 0xdac

    .line 74
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->um:I

    .line 75
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fpp:I

    const/4 v3, 0x5

    .line 76
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->sx:I

    .line 77
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->gm:Z

    .line 78
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ay:I

    .line 80
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->lqi:I

    .line 81
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fpz:I

    .line 82
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->jpc:I

    .line 83
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ft:I

    .line 84
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->wy:Z

    .line 85
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->uf:Z

    .line 86
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->vg:Z

    const/4 v0, -0x1

    .line 88
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->bmz:I

    .line 89
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ikw:Lorg/json/JSONObject;

    .line 163
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->kgy:Ljava/lang/String;

    .line 164
    iput p2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->rz:I

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 11

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 55
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ahm:I

    .line 56
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->rz:I

    const/4 v1, 0x2

    .line 57
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->uq:I

    .line 58
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ct:I

    const/16 v2, 0x64

    .line 59
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->noq:I

    const/4 v3, 0x0

    .line 60
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->yo:I

    .line 61
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fi:I

    .line 62
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->gf:I

    const/4 v4, 0x3

    .line 63
    iput v4, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ra:I

    const/16 v5, 0x1e

    .line 64
    iput v5, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->nu:I

    .line 68
    iput v5, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->at:I

    .line 69
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->twf:I

    .line 70
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->kus:I

    .line 71
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->vs:I

    const/16 v6, 0x1388

    .line 72
    iput v6, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->dg:I

    .line 73
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->xh:I

    const/16 v7, 0xdac

    .line 74
    iput v7, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->um:I

    .line 75
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fpp:I

    const/4 v7, 0x5

    .line 76
    iput v7, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->sx:I

    .line 77
    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->gm:Z

    .line 78
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ay:I

    .line 80
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->lqi:I

    .line 81
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fpz:I

    .line 82
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->jpc:I

    .line 83
    iput v7, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ft:I

    .line 84
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->wy:Z

    .line 85
    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->uf:Z

    .line 86
    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->vg:Z

    const/4 v8, -0x1

    .line 88
    iput v8, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->bmz:I

    .line 89
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 107
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ikw:Lorg/json/JSONObject;

    if-nez p1, :cond_0

    return-void

    .line 111
    :cond_0
    const-string v9, "code_id"

    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->kgy:Ljava/lang/String;

    .line 112
    const-string v9, "auto_play"

    invoke-virtual {p1, v9, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ahm:I

    .line 113
    const-string v9, "endcard_close_time"

    invoke-virtual {p1, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->bmz:I

    .line 114
    const-string v9, "voice_control"

    invoke-virtual {p1, v9, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    iput v10, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->rz:I

    .line 115
    const-string v10, "rv_preload"

    invoke-virtual {p1, v10, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    iput v10, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->uq:I

    .line 116
    const-string v10, "nv_preload"

    invoke-virtual {p1, v10, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    iput v10, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ct:I

    .line 117
    const-string v10, "proportion_watching"

    invoke-virtual {p1, v10, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v2, v10}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->noq:I

    .line 118
    const-string v2, "skip_time_displayed"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->yo:I

    .line 119
    const-string v2, "video_skip_result"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fi:I

    .line 120
    const-string v2, "reg_creative_control"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->gf:I

    .line 121
    const-string v2, "play_bar_show_time"

    invoke-virtual {p1, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ra:I

    .line 122
    const-string v2, "rv_skip_time"

    invoke-virtual {p1, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->nu:I

    if-gez v2, :cond_1

    .line 124
    iput v5, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->nu:I

    .line 126
    :cond_1
    invoke-virtual {p1, v9, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->twf:I

    .line 127
    const-string v2, "if_show_win"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->kus:I

    .line 128
    const-string v2, "sp_preload"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->vs:I

    .line 129
    const-string v2, "stop_time"

    invoke-virtual {p1, v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->dg:I

    .line 130
    const-string v2, "native_playable_delay"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->xh:I

    .line 131
    const-string v2, "time_out_control"

    invoke-virtual {p1, v2, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->um:I

    .line 132
    const-string v2, "playable_reward_type"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fpp:I

    .line 133
    const-string v2, "reward_is_callback"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ay:I

    .line 134
    const-string v2, "iv_skip_time"

    invoke-virtual {p1, v2, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->sx:I

    if-gez v2, :cond_2

    .line 136
    iput v7, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->sx:I

    .line 139
    :cond_2
    const-string v2, "parent_tpl_ids"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->kgy(Lorg/json/JSONArray;)V

    .line 140
    const-string v2, "slot_type"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->lqi:I

    .line 141
    const-string v1, "close_on_click"

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->gm:Z

    .line 142
    const-string v1, "allow_system_back"

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fpz:I

    .line 143
    const-string v1, "splash_skip_time"

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->jpc:I

    .line 144
    const-string v1, "splash_image_count_down_time"

    invoke-virtual {p1, v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ft:I

    .line 145
    const-string v1, "splash_count_down_time_off"

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->uf:Z

    .line 146
    const-string v1, "splash_close_on_click"

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->vg:Z

    .line 149
    const-string v1, "allow_mediaview_click"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->wy:Z

    .line 151
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->rz:I

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->kgy(I)Z

    move-result v1

    if-nez v1, :cond_3

    .line 152
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->rz:I

    .line 154
    :cond_3
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->twf:I

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->kgy(I)Z

    move-result v1

    if-nez v1, :cond_4

    .line 155
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->twf:I

    .line 159
    :cond_4
    const-string v0, "multi_rv_skip_time"

    invoke-virtual {p1, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->at:I

    return-void
.end method

.method private static kgy(I)Z
    .locals 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v1, 0x2

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    return v0
.end method


# virtual methods
.method public kgy(Lorg/json/JSONArray;)V
    .locals 4

    if-eqz p1, :cond_1

    .line 168
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 171
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ioy:Ljava/util/List;

    const/4 v0, 0x0

    .line 173
    :goto_0
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 174
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ioy:Ljava/util/List;

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 176
    const-string v0, "SOs5pQKubMmUfsdRpRWz"

    const/16 v1, 0xb0

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V/SiBF7VnwJM="

    const-string v3, "euoemQyoWsKUXtJP"

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_1
    :goto_1
    return-void
.end method
