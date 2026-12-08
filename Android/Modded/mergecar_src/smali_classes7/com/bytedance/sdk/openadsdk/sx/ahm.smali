.class public Lcom/bytedance/sdk/openadsdk/sx/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/sx/ahm$kgy;
    }
.end annotation


# static fields
.field private static volatile kgy:Lcom/bytedance/sdk/openadsdk/sx/ahm;


# instance fields
.field private final ahm:Lcom/bytedance/sdk/component/fi/kgy;

.field private rz:Lcom/bytedance/sdk/openadsdk/sx/kgy/rz;

.field private final uq:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 4

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 285
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/sx/ahm;->uq:Ljava/util/Map;

    .line 102
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy()I

    move-result v0

    .line 103
    new-instance v1, Lcom/bytedance/sdk/component/fi/kgy$kgy;

    invoke-direct {v1}, Lcom/bytedance/sdk/component/fi/kgy$kgy;-><init>()V

    int-to-long v2, v0

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 104
    invoke-virtual {v1, v2, v3, v0}, Lcom/bytedance/sdk/component/fi/kgy$kgy;->kgy(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/fi/kgy$kgy;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 105
    invoke-virtual {v0, v2, v3, v1}, Lcom/bytedance/sdk/component/fi/kgy$kgy;->ahm(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/fi/kgy$kgy;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 106
    invoke-virtual {v0, v2, v3, v1}, Lcom/bytedance/sdk/component/fi/kgy$kgy;->rz(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/fi/kgy$kgy;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/sx/ahm$kgy;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/sx/ahm$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/sx/ahm;)V

    .line 107
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/fi/kgy$kgy;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/fi;)Lcom/bytedance/sdk/component/fi/kgy$kgy;

    move-result-object v0

    .line 108
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->kgy()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 110
    new-instance v1, Lcom/bytedance/sdk/openadsdk/sx/ahm$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/sx/ahm$1;-><init>(Lcom/bytedance/sdk/openadsdk/sx/ahm;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/fi/kgy$kgy;->kgy(Lcom/bytedance/sdk/component/fi/kgy$ahm;)Lcom/bytedance/sdk/component/fi/kgy$kgy;

    :cond_0
    const/4 v1, 0x1

    .line 131
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/fi/kgy$kgy;->kgy(Z)Lcom/bytedance/sdk/component/fi/kgy$kgy;

    move-result-object v0

    .line 132
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/fi/kgy$kgy;->kgy()Lcom/bytedance/sdk/component/fi/kgy;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm:Lcom/bytedance/sdk/component/fi/kgy;

    .line 133
    new-instance v1, Lcom/bytedance/sdk/openadsdk/sx/ahm$2;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/sx/ahm$2;-><init>(Lcom/bytedance/sdk/openadsdk/sx/ahm;)V

    invoke-static {v1}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ra;)V

    .line 147
    new-instance v1, Lcom/bytedance/sdk/openadsdk/sx/ahm$3;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/sx/ahm$3;-><init>(Lcom/bytedance/sdk/openadsdk/sx/ahm;)V

    invoke-static {v1}, Lcom/bytedance/sdk/component/fi/kgy;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ct;)V

    .line 154
    new-instance v1, Lcom/bytedance/sdk/openadsdk/sx/ahm$4;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/sx/ahm$4;-><init>(Lcom/bytedance/sdk/openadsdk/sx/ahm;)V

    invoke-static {v1}, Lcom/bytedance/sdk/component/fi/kgy;->kgy(Lcom/bytedance/sdk/component/fi/kgy$rz;)V

    .line 230
    invoke-static {}, Lcom/bytedance/sdk/component/fi/rz/rz;->kgy()Lcom/bytedance/sdk/component/fi/rz/rz;

    move-result-object v1

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->gf()Lcom/bytedance/sdk/component/fi/rz/ct;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/component/fi/rz/rz;->kgy(Lcom/bytedance/sdk/component/fi/rz/ct;)V

    .line 232
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/fi/kgy;->fi()Lcom/bytedance/sdk/component/ahm/kgy/nu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/nu;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/uq;

    move-result-object v0

    if-eqz v0, :cond_1

    const/16 v1, 0x20

    .line 234
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ahm/kgy/uq;->kgy(I)V

    :cond_1
    return-void
.end method

.method public static ahm()Lcom/bytedance/sdk/openadsdk/sx/ahm;
    .locals 2

    .line 91
    sget-object v0, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/sx/ahm;

    if-nez v0, :cond_1

    .line 92
    const-class v0, Lcom/bytedance/sdk/openadsdk/sx/ahm;

    monitor-enter v0

    .line 93
    :try_start_0
    sget-object v1, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/sx/ahm;

    if-nez v1, :cond_0

    .line 94
    new-instance v1, Lcom/bytedance/sdk/openadsdk/sx/ahm;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/sx/ahm;-><init>()V

    sput-object v1, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/sx/ahm;

    .line 96
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 98
    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/sx/ahm;

    return-object v0
.end method

.method private ct()V
    .locals 1

    .line 423
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/sx/ahm;->rz:Lcom/bytedance/sdk/openadsdk/sx/kgy/rz;

    if-nez v0, :cond_0

    .line 424
    new-instance v0, Lcom/bytedance/sdk/openadsdk/sx/kgy/rz;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/sx/kgy/rz;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/sx/ahm;->rz:Lcom/bytedance/sdk/openadsdk/sx/kgy/rz;

    :cond_0
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/sx/ahm;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private kgy(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6

    .line 288
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/sx/ahm;->uq:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    if-nez v0, :cond_0

    .line 290
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 292
    :try_start_0
    const-string v1, "ipv6"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 293
    const-string v2, "XOs5sA2/e96QXv5Nmkc="

    const/16 v3, 0x125

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE4IUtA=="

    const-string v5, "b9oDkBefZc6FRMM="

    invoke-static {v1, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 296
    :goto_0
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/lqi;

    sget-object v2, Lcom/bytedance/sdk/component/embedapplog/PangleEncryptConstant$CryptDataScene;->UNKNOWN:Lcom/bytedance/sdk/component/embedapplog/PangleEncryptConstant$CryptDataScene;

    invoke-direct {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/lqi;-><init>(Lcom/bytedance/sdk/component/embedapplog/PangleEncryptConstant$CryptDataScene;)V

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/embedapplog/PangleEncryptManager;->encryptType4(Lorg/json/JSONObject;Lcom/bytedance/sdk/component/embedapplog/IDefaultEncrypt;)Lorg/json/JSONObject;

    move-result-object v0

    .line 297
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/sx/ahm;->uq:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method


# virtual methods
.method public kgy()I
    .locals 6

    const/16 v0, 0x2710

    .line 84
    :try_start_0
    const-string v1, "net_time_out"

    invoke-static {v1, v0}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v1

    .line 85
    const-string v2, "XOs5uwaofsiSQeNUgRSPPU8="

    const/16 v3, 0x55

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE4IUtA=="

    const-string v5, "b9oDkBefZc6FRMM="

    invoke-static {v1, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return v0
.end method

.method public kgy(ILandroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 1

    if-eqz p3, :cond_0

    .line 323
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ay()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 326
    :cond_0
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ay()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ra/uq;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bytedance/sdk/component/noq/ra;->kgy(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bytedance/sdk/component/noq/ra;->ahm(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p1

    .line 327
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->noq(Landroid/content/Context;)I

    move-result v0

    invoke-interface {p1, v0}, Lcom/bytedance/sdk/component/noq/ra;->ct(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p1

    .line 328
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->uq(Landroid/content/Context;)I

    move-result v0

    invoke-interface {p1, v0}, Lcom/bytedance/sdk/component/noq/ra;->uq(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p1

    const/4 v0, 0x1

    .line 329
    invoke-interface {p1, v0}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p1

    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ay()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0, p2}, Lcom/bytedance/sdk/openadsdk/ra/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Landroid/widget/ImageView;)Lcom/bytedance/sdk/component/noq/dg;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/dg;)Lcom/bytedance/sdk/component/noq/gf;

    if-eqz p2, :cond_1

    .line 331
    new-instance p1, Lcom/bytedance/sdk/openadsdk/sx/ahm$5;

    invoke-direct {p1, p0, p2, p3}, Lcom/bytedance/sdk/openadsdk/sx/ahm$5;-><init>(Lcom/bytedance/sdk/openadsdk/sx/ahm;Landroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/um;Landroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 353
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p2, :cond_0

    .line 354
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/ra/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/um;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1, p2}, Lcom/bytedance/sdk/openadsdk/ra/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Landroid/widget/ImageView;)Lcom/bytedance/sdk/component/noq/dg;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/dg;)Lcom/bytedance/sdk/component/noq/gf;

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/um;Landroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/component/noq/dg;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 359
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p2, :cond_0

    .line 360
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/ra/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/um;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1, p2, p4}, Lcom/bytedance/sdk/openadsdk/ra/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Landroid/widget/ImageView;Lcom/bytedance/sdk/component/noq/dg;)Lcom/bytedance/sdk/component/noq/dg;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/dg;)Lcom/bytedance/sdk/component/noq/gf;

    :cond_0
    return-void
.end method

.method public kgy(Ljava/lang/String;IILandroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 1

    .line 315
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/ra/uq;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/bytedance/sdk/component/noq/ra;->kgy(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p2

    invoke-interface {p2, p3}, Lcom/bytedance/sdk/component/noq/ra;->ahm(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p2

    .line 316
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->noq(Landroid/content/Context;)I

    move-result p3

    invoke-interface {p2, p3}, Lcom/bytedance/sdk/component/noq/ra;->ct(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p2

    .line 317
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->uq(Landroid/content/Context;)I

    move-result p3

    invoke-interface {p2, p3}, Lcom/bytedance/sdk/component/noq/ra;->uq(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p2

    const/4 p3, 0x1

    .line 318
    invoke-interface {p2, p3}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p2

    invoke-static {p5, p1, p4}, Lcom/bytedance/sdk/openadsdk/ra/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Landroid/widget/ImageView;)Lcom/bytedance/sdk/component/noq/dg;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/dg;)Lcom/bytedance/sdk/component/noq/gf;

    return-void
.end method

.method public kgy(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    if-eqz p2, :cond_1

    .line 365
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 368
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 370
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/ra/uq;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p1

    const/4 p2, 0x2

    invoke-interface {p1, p2}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p1

    new-instance p2, Lcom/bytedance/sdk/openadsdk/sx/ahm$7;

    invoke-direct {p2, p0, v0}, Lcom/bytedance/sdk/openadsdk/sx/ahm$7;-><init>(Lcom/bytedance/sdk/openadsdk/sx/ahm;Ljava/lang/ref/WeakReference;)V

    invoke-interface {p1, p2}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/fi;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p1

    new-instance p2, Lcom/bytedance/sdk/openadsdk/sx/ahm$6;

    invoke-direct {p2, p0, v0}, Lcom/bytedance/sdk/openadsdk/sx/ahm$6;-><init>(Lcom/bytedance/sdk/openadsdk/sx/ahm;Ljava/lang/ref/WeakReference;)V

    .line 382
    invoke-interface {p1, p2}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/dg;)Lcom/bytedance/sdk/component/noq/gf;

    :cond_1
    :goto_0
    return-void
.end method

.method public rz()Lcom/bytedance/sdk/component/fi/kgy;
    .locals 1

    .line 304
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm:Lcom/bytedance/sdk/component/fi/kgy;

    return-object v0
.end method

.method public uq()Lcom/bytedance/sdk/openadsdk/sx/kgy/rz;
    .locals 1

    .line 309
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ct()V

    .line 310
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/sx/ahm;->rz:Lcom/bytedance/sdk/openadsdk/sx/kgy/rz;

    return-object v0
.end method
