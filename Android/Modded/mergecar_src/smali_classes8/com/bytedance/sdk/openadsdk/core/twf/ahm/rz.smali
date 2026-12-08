.class public Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;,
        Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;,
        Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;
    }
.end annotation


# static fields
.field private static final ahm:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final kgy:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private ct:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;

.field private noq:Z

.field private final rz:Ljava/lang/String;

.field private final uq:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 47
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy:Ljava/util/Map;

    .line 48
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->ahm:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 51
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$1;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$1;-><init>()V

    .line 58
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v1

    .line 51
    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/jpc;->kgy(Lcom/bytedance/sdk/component/utils/jpc$kgy;Landroid/content/Context;)V

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;Ljava/lang/Boolean;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->rz:Ljava/lang/String;

    .line 68
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->ct:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$rz;

    .line 69
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->uq:Z

    return-void
.end method

.method public static ahm(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm;",
            ">;"
        }
    .end annotation

    .line 282
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_1

    const/4 v1, 0x0

    .line 284
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 285
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 287
    const-string v3, "content"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 288
    const-string v4, "trackingFraction"

    const-wide/16 v5, 0x0

    invoke-virtual {v2, v4, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    double-to-float v2, v4

    .line 289
    new-instance v4, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;

    invoke-direct {v4, v3, v2}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;-><init>(Ljava/lang/String;F)V

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm$kgy;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/ahm/ahm;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy;JLjava/lang/String;Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy;",
            "J",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v7, p6

    .line 124
    invoke-static/range {v0 .. v7}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy;JLjava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;Ljava/lang/String;)Z

    return-void
.end method

.method private static ahm(ZLjava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;Ljava/lang/String;Z)V
    .locals 10

    if-eqz p3, :cond_2

    .line 203
    iget-object v0, p3, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_0

    goto :goto_1

    .line 206
    :cond_0
    iget-object v0, p3, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ug()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 207
    const-string v0, "dsp_track_link_result"

    goto :goto_0

    :cond_1
    const-string v0, "track_link_result"

    :goto_0
    move-object v1, v0

    .line 208
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$3;

    move-object v8, v1

    move v3, p0

    move-object v6, p1

    move-object v7, p2

    move-object v2, p3

    move-object v4, p4

    move v9, p5

    invoke-direct/range {v0 .. v9}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$3;-><init>(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;ZLjava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/component/gf/ahm/rz;)V

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic ct()Ljava/util/Map;
    .locals 1

    .line 45
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy:Ljava/util/Map;

    return-object v0
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy;JLjava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy;",
            "J",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 80
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 83
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 84
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;

    if-eqz v1, :cond_1

    .line 88
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->uq()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->rz()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 91
    :cond_2
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->ahm()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->p_()V

    goto :goto_0

    .line 94
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    return-object v0

    .line 98
    :cond_4
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/twf/rz/rz;

    invoke-direct {p1, v0, p0}, Lcom/bytedance/sdk/openadsdk/core/twf/rz/rz;-><init>(Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 99
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/twf/rz/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy;)Lcom/bytedance/sdk/openadsdk/core/twf/rz/rz;

    move-result-object p0

    .line 100
    invoke-virtual {p0, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/twf/rz/rz;->kgy(J)Lcom/bytedance/sdk/openadsdk/core/twf/rz/rz;

    move-result-object p0

    .line 101
    invoke-virtual {p0, p5}, Lcom/bytedance/sdk/openadsdk/core/twf/rz/rz;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/twf/rz/rz;

    move-result-object p0

    .line 102
    invoke-virtual {p0, p6}, Lcom/bytedance/sdk/openadsdk/core/twf/rz/rz;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/twf/rz/rz;

    move-result-object p0

    .line 103
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/twf/rz/rz;->kgy()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static kgy(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 265
    invoke-static {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy(Lorg/json/JSONArray;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static kgy(Lorg/json/JSONArray;Z)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Z)",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;",
            ">;"
        }
    .end annotation

    .line 269
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_1

    const/4 v1, 0x0

    .line 271
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 272
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    .line 273
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 274
    new-instance v3, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;

    invoke-direct {v3, v2}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;->kgy(Z)Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;Z)V
    .locals 2

    .line 137
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm()Lcom/bytedance/sdk/openadsdk/sx/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->rz()Lcom/bytedance/sdk/component/fi/kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/fi/kgy;->rz()Lcom/bytedance/sdk/component/fi/ahm/ahm;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 141
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->kgy(Z)V

    .line 142
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->rz(Ljava/lang/String;)V

    .line 146
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;

    invoke-direct {v1, p1, p2, p0}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->ahm(Lcom/bytedance/sdk/component/fi/kgy/kgy;)V

    return-void
.end method

.method public static kgy(Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 128
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 129
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 130
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 131
    invoke-static {v2, p1, v0}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;Z)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic kgy(ZLjava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;Ljava/lang/String;Z)V
    .locals 0

    .line 45
    invoke-static/range {p0 .. p5}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->ahm(ZLjava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;Ljava/lang/String;Z)V

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy;JLjava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;Ljava/lang/String;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;",
            ">;",
            "Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy;",
            "J",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p7

    .line 113
    invoke-static/range {v0 .. v6}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy;JLjava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 114
    invoke-static {p0, p6}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy(Ljava/util/List;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;)V

    .line 115
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic noq()V
    .locals 0

    .line 45
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->yo()V

    return-void
.end method

.method public static rz(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/kgy;",
            ">;"
        }
    .end annotation

    .line 297
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_1

    const/4 v1, 0x0

    .line 299
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 300
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 302
    const-string v3, "content"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 303
    const-string v4, "trackingMilliseconds"

    const-wide/16 v5, 0x0

    invoke-virtual {v2, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 304
    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/kgy$kgy;

    invoke-direct {v2, v3, v4, v5}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/kgy$kgy;-><init>(Ljava/lang/String;J)V

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/kgy$kgy;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/ahm/kgy;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static yo()V
    .locals 5

    .line 187
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->ahm:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 188
    new-instance v0, Ljava/util/HashSet;

    sget-object v3, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 189
    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 190
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    if-eqz v3, :cond_0

    .line 195
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

    invoke-static {v4, v3, v2}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;Z)V

    goto :goto_0

    .line 198
    :cond_1
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->ahm:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_2
    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->rz:Ljava/lang/String;

    return-object v0
.end method

.method public p_()V
    .locals 1

    const/4 v0, 0x1

    .line 320
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->noq:Z

    return-void
.end method

.method public rz()Z
    .locals 1

    .line 316
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->uq:Z

    return v0
.end method

.method public uq()Z
    .locals 1

    .line 324
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->noq:Z

    return v0
.end method
