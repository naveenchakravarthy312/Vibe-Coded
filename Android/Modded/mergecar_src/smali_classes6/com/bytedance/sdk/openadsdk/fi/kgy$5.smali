.class final Lcom/bytedance/sdk/openadsdk/fi/kgy$5;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/fi/kgy;->ct(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/InitConfig;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Landroid/content/Context;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/InitConfig;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/InitConfig;Landroid/content/Context;)V
    .locals 0

    .line 428
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->kgy:Lcom/bytedance/sdk/openadsdk/InitConfig;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->ahm:Landroid/content/Context;

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 431
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->kgy:Lcom/bytedance/sdk/openadsdk/InitConfig;

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/InitConfig;->getData()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/kus;->kgy(Ljava/lang/String;)V

    .line 432
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->ahm:Landroid/content/Context;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->kgy:Lcom/bytedance/sdk/openadsdk/InitConfig;

    invoke-interface {v1}, Lcom/bytedance/sdk/openadsdk/InitConfig;->getAppId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/lqi/uq;

    .line 433
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->ahm()V

    .line 435
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/um/rz;->kgy()Lcom/bytedance/sdk/openadsdk/um/kgy;

    .line 436
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/um/rz;->ahm()V

    .line 441
    new-instance v0, Lcom/bytedance/sdk/openadsdk/utils/xh;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/utils/xh;-><init>()V

    .line 442
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ay;->kgy()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    invoke-static {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/noq;->kgy(I)V

    .line 443
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->ahm:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/ahm;->kgy(Landroid/content/Context;)V

    .line 444
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/vs;->kgy()Lcom/bytedance/sdk/openadsdk/core/vs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/vs;->ahm()V

    .line 446
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/nu/rz;->kgy()V

    .line 447
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/at/uq;->kgy()V

    .line 453
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->ahm:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kgy(Landroid/content/Context;)I

    move-result v0

    sput v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ct:I

    .line 454
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->ahm:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->uq:Ljava/lang/String;

    .line 456
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/fpz/ahm/yo;->ahm()V

    .line 458
    const-string v0, "video_cache_config"

    sget-object v1, Lcom/bytedance/sdk/openadsdk/lqi/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/lqi/ahm$kgy;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/lqi/ahm$kgy;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy;->kgy(Lorg/json/JSONObject;)V

    .line 460
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/CacheDirFactory;->getICacheDir()Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy/ahm;

    move-result-object v0

    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/kgy/ahm;)V

    .line 463
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    .line 464
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->qdr()Z

    move-result v1

    if-nez v1, :cond_1

    .line 465
    monitor-enter v0

    .line 466
    :try_start_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->qdr()Z

    move-result v1

    if-nez v1, :cond_0

    .line 467
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->rz()V

    .line 469
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vrj()V

    .line 471
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 474
    :cond_1
    :goto_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->noq()V

    .line 477
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/DeviceUtils;->nu()V

    .line 479
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->ahm:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/fi/kgy;->kgy(Landroid/content/Context;)V

    .line 482
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->ahm:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/DeviceUtils;->kgy(Landroid/content/Context;)V

    .line 483
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->ahm:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/DeviceUtils;->nu(Landroid/content/Context;)V

    .line 484
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->ahm:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/DeviceUtils;->at(Landroid/content/Context;)V

    .line 486
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/dg/kgy;->kgy()V

    .line 488
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/uq;->kgy()V

    .line 489
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/dg/uq;->uq()V

    .line 490
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5;->ahm:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->fi(Landroid/content/Context;)V

    .line 491
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy()V

    .line 498
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/fi/kgy;->rz()V

    .line 499
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/nu/rz;->ahm()V

    .line 500
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/uq/kgy;->kgy()Lcom/bytedance/sdk/openadsdk/core/uq/kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/uq/kgy;->ahm()V

    .line 501
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ahm()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/component/gf/ahm/uq;->kgy(Landroid/os/Handler;)V

    .line 502
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/yo/kgy;->ct()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 503
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/common/um;->kgy()Lcom/bytedance/sdk/openadsdk/common/um;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/um;->uq()V

    .line 506
    :cond_2
    new-instance v0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/fi/kgy$5$1;-><init>(Lcom/bytedance/sdk/openadsdk/fi/kgy$5;)V

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/ahm;->kgy(Lcom/bytedance/sdk/component/utils/ahm$kgy;)V

    .line 524
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->rz()V

    .line 525
    new-instance v0, Lcom/bytedance/sdk/openadsdk/fi/kgy$5$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/fi/kgy$5$2;-><init>(Lcom/bytedance/sdk/openadsdk/fi/kgy$5;)V

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/ioy;->kgy(Lcom/bytedance/sdk/component/utils/ioy$ahm;)V

    .line 538
    const-string v0, "webview_reuse_config"

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/wy;->kgy(Ljava/lang/String;)V

    .line 539
    const-string v0, "video_play_config"

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy;->kgy(Ljava/lang/String;)V

    .line 540
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/dg/rz;->kgy()V

    .line 541
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/uq/kgy;->kgy()V

    .line 542
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/bmz;->kgy()Lcom/bytedance/sdk/openadsdk/utils/bmz;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/utils/bmz;->ahm()V

    return-void
.end method
