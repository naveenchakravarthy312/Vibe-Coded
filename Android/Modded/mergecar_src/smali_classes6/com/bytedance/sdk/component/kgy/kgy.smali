.class public abstract Lcom/bytedance/sdk/component/kgy/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field protected ahm:Lcom/bytedance/sdk/component/kgy/nu;

.field protected ct:Ljava/lang/String;

.field private final fi:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/component/kgy/noq;",
            ">;"
        }
    .end annotation
.end field

.field protected kgy:Landroid/content/Context;

.field protected volatile noq:Z

.field protected rz:Lcom/bytedance/sdk/component/kgy/yo;

.field protected uq:Landroid/os/Handler;

.field yo:Lcom/bytedance/sdk/component/kgy/noq;


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->uq:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->noq:Z

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->fi:Ljava/util/Map;

    return-void
.end method

.method private ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/kgy/noq;
    .locals 1

    .line 292
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->ct:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 295
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->fi:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/sdk/component/kgy/noq;

    return-object p1

    .line 293
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/component/kgy/kgy;->yo:Lcom/bytedance/sdk/component/kgy/noq;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/kgy/kgy;Lorg/json/JSONObject;)Lcom/bytedance/sdk/component/kgy/kus;
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/kgy/kgy;->kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/component/kgy/kus;

    move-result-object p0

    return-object p0
.end method

.method private kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/component/kgy/kus;
    .locals 10

    .line 239
    const-string v0, "params"

    const-string v1, "WPwolBe5SsaMRg=="

    const-string v2, "euw+gRG9atOiWN5ZixQ="

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE40VqjtZ"

    iget-boolean v4, p0, Lcom/bytedance/sdk/component/kgy/kgy;->noq:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    return-object v5

    .line 242
    :cond_0
    const-string v4, "__callback_id"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 243
    const-string v6, "func"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 244
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/kgy/kgy;->kgy()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_1

    return-object v5

    .line 252
    :cond_1
    :try_start_0
    const-string v5, "__msg_type"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 253
    const-string v7, ""
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 255
    :try_start_1
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 257
    instance-of v7, v8, Lorg/json/JSONObject;

    if-eqz v7, :cond_2

    .line 258
    check-cast v8, Lorg/json/JSONObject;

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 259
    :cond_2
    instance-of v7, v8, Ljava/lang/String;

    if-eqz v7, :cond_3

    .line 260
    move-object v7, v8

    check-cast v7, Ljava/lang/String;

    goto :goto_0

    .line 262
    :cond_3
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    :goto_0
    move-object v0, v7

    goto :goto_1

    :catchall_0
    move-exception v7

    const/16 v8, 0x109

    .line 265
    :try_start_2
    invoke-static {v7, v3, v2, v1, v8}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 266
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 268
    :goto_1
    const-string v7, "JSSDK"

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 269
    const-string v8, "namespace"

    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 270
    const-string v9, "__iframe_url"

    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 271
    invoke-static {}, Lcom/bytedance/sdk/component/kgy/kus;->kgy()Lcom/bytedance/sdk/component/kgy/kus$kgy;

    move-result-object v9

    .line 272
    invoke-virtual {v9, v7}, Lcom/bytedance/sdk/component/kgy/kus$kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/kgy/kus$kgy;

    move-result-object v7

    .line 273
    invoke-virtual {v7, v5}, Lcom/bytedance/sdk/component/kgy/kus$kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/kgy/kus$kgy;

    move-result-object v5

    .line 274
    invoke-virtual {v5, v6}, Lcom/bytedance/sdk/component/kgy/kus$kgy;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/component/kgy/kus$kgy;

    move-result-object v5

    .line 275
    invoke-virtual {v5, v0}, Lcom/bytedance/sdk/component/kgy/kus$kgy;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/component/kgy/kus$kgy;

    move-result-object v0

    .line 276
    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/component/kgy/kus$kgy;->ct(Ljava/lang/String;)Lcom/bytedance/sdk/component/kgy/kus$kgy;

    move-result-object v0

    .line 277
    invoke-virtual {v0, v8}, Lcom/bytedance/sdk/component/kgy/kus$kgy;->noq(Ljava/lang/String;)Lcom/bytedance/sdk/component/kgy/kus$kgy;

    move-result-object v0

    .line 278
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/kgy/kus$kgy;->yo(Ljava/lang/String;)Lcom/bytedance/sdk/component/kgy/kus$kgy;

    move-result-object p1

    .line 279
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/kgy/kus$kgy;->kgy()Lcom/bytedance/sdk/component/kgy/kus;

    move-result-object p1
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const/16 v0, 0x118

    .line 280
    invoke-static {p1, v3, v2, v1, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 p1, -0x1

    .line 285
    invoke-static {v4, p1}, Lcom/bytedance/sdk/component/kgy/kus;->kgy(Ljava/lang/String;I)Lcom/bytedance/sdk/component/kgy/kus;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method protected ahm()V
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->yo:Lcom/bytedance/sdk/component/kgy/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/kgy/noq;->kgy()V

    .line 97
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->fi:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/component/kgy/noq;

    .line 98
    invoke-virtual {v1}, Lcom/bytedance/sdk/component/kgy/noq;->kgy()V

    goto :goto_0

    .line 100
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->uq:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 101
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->noq:Z

    return-void
.end method

.method protected abstract ahm(Lcom/bytedance/sdk/component/kgy/gf;)V
.end method

.method final ahm(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/kus;)V
    .locals 4

    .line 178
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->noq:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 181
    :cond_0
    iget-object v0, p2, Lcom/bytedance/sdk/component/kgy/kus;->noq:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 185
    :cond_1
    const-string v0, "{"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 186
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Illegal callback data: "

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/sdk/component/kgy/fi;->kgy(Ljava/lang/RuntimeException;)V

    .line 188
    :cond_3
    iget-object v0, p2, Lcom/bytedance/sdk/component/kgy/kus;->noq:Ljava/lang/String;

    .line 192
    :try_start_0
    invoke-static {p1}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 193
    const-string v0, "XecjnBC0SsaMRg=="

    const/16 v1, 0xc1

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE40VqjtZ"

    const-string v3, "euw+gRG9atOiWN5ZixQ="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 194
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 196
    :goto_1
    invoke-static {}, Lcom/bytedance/sdk/component/kgy/twf;->kgy()Lcom/bytedance/sdk/component/kgy/twf;

    move-result-object p1

    const-string v1, "__msg_type"

    const-string v2, "callback"

    .line 197
    invoke-virtual {p1, v1, v2}, Lcom/bytedance/sdk/component/kgy/twf;->kgy(Ljava/lang/String;Ljava/lang/Object;)Lcom/bytedance/sdk/component/kgy/twf;

    move-result-object p1

    const-string v1, "__callback_id"

    iget-object v2, p2, Lcom/bytedance/sdk/component/kgy/kus;->noq:Ljava/lang/String;

    .line 198
    invoke-virtual {p1, v1, v2}, Lcom/bytedance/sdk/component/kgy/twf;->kgy(Ljava/lang/String;Ljava/lang/Object;)Lcom/bytedance/sdk/component/kgy/twf;

    move-result-object p1

    const-string v1, "__params"

    .line 199
    invoke-virtual {p1, v1, v0}, Lcom/bytedance/sdk/component/kgy/twf;->kgy(Ljava/lang/String;Ljava/lang/Object;)Lcom/bytedance/sdk/component/kgy/twf;

    move-result-object p1

    .line 200
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/kgy/twf;->ahm()Ljava/lang/String;

    move-result-object p1

    .line 202
    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/component/kgy/kgy;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/kus;)V

    return-void
.end method

.method protected invokeMethod(Ljava/lang/String;)V
    .locals 2

    .line 39
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->noq:Z

    if-eqz v0, :cond_0

    return-void

    .line 43
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->uq:Landroid/os/Handler;

    new-instance v1, Lcom/bytedance/sdk/component/kgy/kgy$1;

    invoke-direct {v1, p0, p1}, Lcom/bytedance/sdk/component/kgy/kgy$1;-><init>(Lcom/bytedance/sdk/component/kgy/kgy;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected abstract kgy(Lcom/bytedance/sdk/component/kgy/gf;)Landroid/content/Context;
.end method

.method protected abstract kgy()Ljava/lang/String;
.end method

.method protected final kgy(Lcom/bytedance/sdk/component/kgy/kus;)V
    .locals 5

    .line 106
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->noq:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 109
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/kgy/kgy;->kgy()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    .line 113
    :cond_1
    iget-object v1, p1, Lcom/bytedance/sdk/component/kgy/kus;->yo:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/bytedance/sdk/component/kgy/kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/kgy/noq;

    move-result-object v1

    if-nez v1, :cond_3

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received call with unknown namespace, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 116
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->ahm:Lcom/bytedance/sdk/component/kgy/nu;

    if-eqz v0, :cond_2

    .line 117
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/kgy/kgy;->kgy()Ljava/lang/String;

    .line 119
    :cond_2
    new-instance v0, Lcom/bytedance/sdk/component/kgy/dg;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Namespace "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/bytedance/sdk/component/kgy/kus;->yo:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " unknown."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x4

    invoke-direct {v0, v2, v1}, Lcom/bytedance/sdk/component/kgy/dg;-><init>(ILjava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/sdk/component/kgy/fpp;->kgy(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/sdk/component/kgy/kgy;->ahm(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/kus;)V

    return-void

    .line 124
    :cond_3
    new-instance v2, Lcom/bytedance/sdk/component/kgy/ct;

    invoke-direct {v2}, Lcom/bytedance/sdk/component/kgy/ct;-><init>()V

    .line 125
    iput-object v0, v2, Lcom/bytedance/sdk/component/kgy/ct;->ahm:Ljava/lang/String;

    .line 126
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->kgy:Landroid/content/Context;

    iput-object v0, v2, Lcom/bytedance/sdk/component/kgy/ct;->kgy:Landroid/content/Context;

    .line 127
    iput-object v1, v2, Lcom/bytedance/sdk/component/kgy/ct;->rz:Lcom/bytedance/sdk/component/kgy/noq;

    .line 129
    :try_start_0
    invoke-virtual {v1, p1, v2}, Lcom/bytedance/sdk/component/kgy/noq;->kgy(Lcom/bytedance/sdk/component/kgy/kus;Lcom/bytedance/sdk/component/kgy/ct;)Lcom/bytedance/sdk/component/kgy/noq$kgy;

    move-result-object v0

    if-nez v0, :cond_5

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received call but not registered, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 132
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->ahm:Lcom/bytedance/sdk/component/kgy/nu;

    if-eqz v0, :cond_4

    .line 133
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/kgy/kgy;->kgy()Ljava/lang/String;

    .line 135
    :cond_4
    new-instance v0, Lcom/bytedance/sdk/component/kgy/dg;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Function "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/bytedance/sdk/component/kgy/kus;->uq:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is not registered."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x2

    invoke-direct {v0, v2, v1}, Lcom/bytedance/sdk/component/kgy/dg;-><init>(ILjava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/sdk/component/kgy/fpp;->kgy(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/sdk/component/kgy/kgy;->ahm(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/kus;)V

    return-void

    .line 139
    :cond_5
    iget-boolean v1, v0, Lcom/bytedance/sdk/component/kgy/noq$kgy;->kgy:Z

    if-eqz v1, :cond_6

    .line 140
    iget-object v0, v0, Lcom/bytedance/sdk/component/kgy/noq$kgy;->ahm:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/sdk/component/kgy/kgy;->ahm(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/kus;)V

    .line 142
    :cond_6
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->ahm:Lcom/bytedance/sdk/component/kgy/nu;

    if-eqz v0, :cond_7

    .line 143
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/kgy/kgy;->kgy()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_7
    :goto_0
    return-void

    :catch_0
    move-exception v0

    .line 145
    const-string v1, "U+8jkQ+5SsaMRg=="

    const/16 v2, 0x91

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE40VqjtZ"

    const-string v4, "euw+gRG9atOiWN5ZixQ="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 146
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "call finished with error, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 147
    invoke-static {v0}, Lcom/bytedance/sdk/component/kgy/fpp;->kgy(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/sdk/component/kgy/kgy;->ahm(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/kus;)V

    return-void
.end method

.method protected abstract kgy(Ljava/lang/String;)V
.end method

.method protected kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/kus;)V
    .locals 0

    .line 92
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/component/kgy/kgy;->kgy(Ljava/lang/String;)V

    return-void
.end method

.method final rz(Lcom/bytedance/sdk/component/kgy/gf;)V
    .locals 1

    .line 152
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/component/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/kgy/gf;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->kgy:Landroid/content/Context;

    .line 153
    iget-object v0, p1, Lcom/bytedance/sdk/component/kgy/gf;->uq:Lcom/bytedance/sdk/component/kgy/yo;

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->rz:Lcom/bytedance/sdk/component/kgy/yo;

    .line 154
    iget-object v0, p1, Lcom/bytedance/sdk/component/kgy/gf;->fi:Lcom/bytedance/sdk/component/kgy/nu;

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->ahm:Lcom/bytedance/sdk/component/kgy/nu;

    .line 155
    new-instance v0, Lcom/bytedance/sdk/component/kgy/noq;

    invoke-direct {v0, p1, p0}, Lcom/bytedance/sdk/component/kgy/noq;-><init>(Lcom/bytedance/sdk/component/kgy/gf;Lcom/bytedance/sdk/component/kgy/kgy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->yo:Lcom/bytedance/sdk/component/kgy/noq;

    .line 156
    iget-object v0, p1, Lcom/bytedance/sdk/component/kgy/gf;->ra:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/kgy;->ct:Ljava/lang/String;

    .line 157
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/component/kgy/kgy;->ahm(Lcom/bytedance/sdk/component/kgy/gf;)V

    return-void
.end method
