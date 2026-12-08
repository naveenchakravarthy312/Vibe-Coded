.class public Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;
.super Lcom/bytedance/kgy/ahm;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/kgy/ahm<",
        "Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/bytedance/kgy/ahm;-><init>()V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;Lcom/bytedance/kgy/rz$ahm;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;->kgy(Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;Lcom/bytedance/kgy/rz$ahm;)V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;Lcom/bytedance/kgy/rz$ahm;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;",
            "Lcom/bytedance/kgy/rz$ahm<",
            "Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;",
            ">;)V"
        }
    .end annotation

    .line 89
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->nu()Ljava/lang/String;

    move-result-object v0

    .line 90
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->ra()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/kgy;->kgy(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    .line 92
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/uq;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/uq;-><init>()V

    .line 93
    const-string v1, "User-Agent"

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->uq()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/bytedance/sdk/component/yo/kgy/ct/rz;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const-string v1, "csj_client_source_from"

    const-string v2, "1"

    invoke-interface {v0, v1, v2}, Lcom/bytedance/sdk/component/yo/kgy/ct/rz;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    invoke-interface {v0, v4}, Lcom/bytedance/sdk/component/yo/kgy/ct/rz;->kgy(Ljava/lang/String;)V

    .line 96
    invoke-interface {v0}, Lcom/bytedance/sdk/component/yo/kgy/ct/rz;->kgy()Lcom/bytedance/sdk/component/yo/kgy/ct/uq;

    move-result-object v0

    .line 98
    new-instance v2, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->noq()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->ra()Z

    move-result v5

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->gf()I

    move-result v6

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->at()Ljava/lang/String;

    move-result-object v7

    invoke-direct/range {v2 .. v7}, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;)V

    const/4 v1, 0x1

    .line 99
    invoke-virtual {v2, v1}, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->ahm(Z)V

    .line 100
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->ct()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->kgy(I)V

    .line 101
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 102
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    const-string v4, "track_link_result"

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/bytedance/sdk/component/yo/kgy/ct/uq;->kgy()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 108
    invoke-interface {p2, v3, v1}, Lcom/bytedance/kgy/rz$ahm;->kgy(Ljava/util/ArrayList;Z)V

    .line 112
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/ra;->uq()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->fi()Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p1, v5, v5, v5, v6}, Lcom/bytedance/sdk/openadsdk/core/ahm;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/ft;Lcom/bytedance/sdk/openadsdk/core/model/kgy;I)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v9

    if-eqz v9, :cond_0

    .line 114
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v9}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct()Ljava/lang/String;

    move-result-object v10

    new-instance v12, Lcom/bytedance/sdk/openadsdk/uq/kgy/ra;

    invoke-direct {v12, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/ra;-><init>(ZLcom/bytedance/sdk/component/yo/kgy/noq/uq;)V

    const-string v11, "c2s_track_result"

    invoke-static/range {v7 .. v12}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(JLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/dg/ahm/ahm;)V

    return-void

    .line 117
    :cond_0
    new-instance p1, Lcom/bytedance/sdk/openadsdk/uq/kgy/nu;

    invoke-direct {p1, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/nu;-><init>(ZLcom/bytedance/sdk/component/yo/kgy/noq/uq;)V

    invoke-static {v4, v6, p1}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(Ljava/lang/String;ZLcom/bytedance/sdk/openadsdk/dg/ahm;)V

    return-void

    :cond_1
    if-eqz v0, :cond_2

    .line 126
    invoke-interface {v0}, Lcom/bytedance/sdk/component/yo/kgy/ct/uq;->ahm()I

    move-result v7

    invoke-virtual {v2, v7}, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->ahm(I)V

    .line 127
    invoke-interface {v0}, Lcom/bytedance/sdk/component/yo/kgy/ct/uq;->rz()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->rz(Ljava/lang/String;)V

    .line 132
    :cond_2
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->ct()I

    move-result v0

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->at()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;->kgy(Ljava/lang/String;)I

    move-result v7

    if-lt v0, v7, :cond_4

    .line 137
    invoke-interface {p2, v3, v1}, Lcom/bytedance/kgy/rz$ahm;->kgy(Ljava/util/ArrayList;Z)V

    .line 140
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/ra;->uq()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->fi()Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p1, v5, v5, v5, v6}, Lcom/bytedance/sdk/openadsdk/core/ahm;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/AdSlot;Lcom/bytedance/sdk/openadsdk/core/model/ft;Lcom/bytedance/sdk/openadsdk/core/model/kgy;I)Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    move-result-object v9

    if-eqz v9, :cond_3

    .line 142
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v9}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct()Ljava/lang/String;

    move-result-object v10

    new-instance v12, Lcom/bytedance/sdk/openadsdk/uq/kgy/ra;

    invoke-direct {v12, v6, v2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/ra;-><init>(ZLcom/bytedance/sdk/component/yo/kgy/noq/uq;)V

    const-string v11, "c2s_track_result"

    invoke-static/range {v7 .. v12}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(JLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/dg/ahm/ahm;)V

    return-void

    .line 145
    :cond_3
    new-instance p1, Lcom/bytedance/sdk/openadsdk/uq/kgy/nu;

    invoke-direct {p1, v6, v2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/nu;-><init>(ZLcom/bytedance/sdk/component/yo/kgy/noq/uq;)V

    invoke-static {v4, v6, p1}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(Ljava/lang/String;ZLcom/bytedance/sdk/openadsdk/dg/ahm;)V

    return-void

    .line 149
    :cond_4
    invoke-interface {p2, v3, v6}, Lcom/bytedance/kgy/rz$ahm;->kgy(Ljava/util/ArrayList;Z)V

    return-void
.end method


# virtual methods
.method public ahm()J
    .locals 2

    .line 163
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->kgy()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;->rz()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;

    move-result-object v0

    iget-wide v0, v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;->gf:J

    return-wide v0
.end method

.method public ahm(Ljava/lang/String;[BII)Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;
    .locals 4

    .line 180
    :try_start_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v2}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 181
    invoke-virtual {v0, p3}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->kgy(I)V

    .line 182
    invoke-virtual {v0, p4}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->ahm(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public ct()Ljava/lang/String;
    .locals 1

    .line 174
    const-string v0, "track_urls"

    return-object v0
.end method

.method public fi()Lcom/bytedance/kgy/rz$rz;
    .locals 1

    .line 208
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/ahm;->kgy()Lcom/bytedance/kgy/rz$rz;

    move-result-object v0

    return-object v0
.end method

.method public gf()I
    .locals 1

    .line 213
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->kgy()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;->rz()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;

    move-result-object v0

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;->noq:I

    return v0
.end method

.method public kgy(Ljava/lang/String;)I
    .locals 1

    .line 199
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->qjb()Lcom/bytedance/sdk/openadsdk/uq/kgy/at;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x3

    return p1

    .line 203
    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/uq/kgy/at;->kgy(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public kgy()J
    .locals 2

    .line 157
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->kgy()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;->rz()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;

    move-result-object v0

    iget-wide v0, v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;->kgy:J

    return-wide v0
.end method

.method public synthetic kgy(Ljava/lang/String;[BII)Lcom/bytedance/kgy/kgy;
    .locals 0

    .line 36
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;->ahm(Ljava/lang/String;[BII)Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Ljava/util/ArrayList;Lcom/bytedance/kgy/rz$ahm;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;",
            ">;",
            "Lcom/bytedance/kgy/rz$ahm<",
            "Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;",
            ">;)V"
        }
    .end annotation

    .line 42
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/um;->kgy(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 47
    invoke-interface {p2, p1, v0}, Lcom/bytedance/kgy/rz$ahm;->kgy(Ljava/util/ArrayList;Z)V

    return-void

    .line 51
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;

    .line 52
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->nu()Ljava/lang/String;

    move-result-object v1

    .line 53
    invoke-static {v1}, Lcom/bytedance/sdk/component/fi/rz/noq;->kgy(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 58
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 59
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 60
    invoke-interface {p2, v1, v2}, Lcom/bytedance/kgy/rz$ahm;->kgy(Ljava/util/ArrayList;Z)V

    goto :goto_0

    .line 64
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->ct()I

    move-result v1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;->at()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;->kgy(Ljava/lang/String;)I

    move-result v3

    if-le v1, v3, :cond_2

    .line 69
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 70
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    invoke-interface {p2, v1, v2}, Lcom/bytedance/kgy/rz$ahm;->kgy(Ljava/util/ArrayList;Z)V

    goto :goto_0

    .line 76
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus$1;

    invoke-direct {v2, p0, v0, p2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus$1;-><init>(Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/kus;Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/twf;Lcom/bytedance/kgy/rz$ahm;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_0

    :cond_3
    return-void
.end method

.method public noq()J
    .locals 2

    .line 195
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->kgy()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;->rz()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;

    move-result-object v0

    iget-wide v0, v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;->rz:J

    return-wide v0
.end method

.method public nu()J
    .locals 2

    .line 223
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->kgy()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;->rz()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;

    move-result-object v0

    iget-wide v0, v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;->fi:J

    return-wide v0
.end method

.method public ra()I
    .locals 1

    .line 218
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->kgy()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;->rz()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;

    move-result-object v0

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;->yo:I

    return v0
.end method

.method public rz()I
    .locals 1

    .line 169
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz;->kgy()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$kgy;->rz()Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;

    move-result-object v0

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/rz$ahm;->ahm:I

    return v0
.end method

.method public yo()Z
    .locals 1

    .line 228
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/kgy/kgy/ahm;->ahm()Z

    move-result v0

    return v0
.end method
