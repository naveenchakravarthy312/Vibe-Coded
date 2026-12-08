.class public final Lcom/inmobi/media/cp;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/b70;

.field public final b:I

.field public c:Lcom/inmobi/media/am;


# direct methods
.method public constructor <init>(ILcom/inmobi/media/b70;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 3
    iput p1, p0, Lcom/inmobi/media/cp;->b:I

    return-void
.end method

.method public static final a(Lcom/inmobi/media/cp;Lcom/inmobi/media/dy;)Lkotlin/Unit;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 392
    invoke-static {p1}, Lcom/inmobi/media/qg0;->a(Lcom/inmobi/media/dy;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 393
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_1

    sget-object p1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p0, Lcom/inmobi/media/bm;

    const-string v0, "asyncPing Successful"

    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 395
    :cond_0
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_1

    sget-object p1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p0, Lcom/inmobi/media/bm;

    const-string v0, "asyncPing Failed"

    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    :cond_1
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/cp;Lcom/inmobi/media/yz;Lcom/inmobi/media/b70;)Lkotlin/Unit;
    .locals 1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 374
    iget-boolean v0, p2, Lcom/inmobi/media/b70;->R0:Z

    if-eqz v0, :cond_1

    .line 375
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_0

    sget-object p1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p0, Lcom/inmobi/media/bm;

    const-string p2, "setOrientationProperties called on unloaded ad"

    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 378
    :cond_1
    invoke-virtual {p2, p1}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/yz;)V

    .line 379
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(ZLcom/inmobi/media/b70;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 405
    invoke-virtual {p1, p0}, Lcom/inmobi/media/b70;->setDisableBackButton(Z)V

    .line 406
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/b70;Lcom/inmobi/media/cp;Ljava/lang/String;)V
    .locals 3

    .line 380
    :try_start_0
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->p()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 382
    iget-object v0, p1, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v1, "Unexpected error"

    const-string v2, "close"

    invoke-virtual {v0, p2, v1, v2}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    const-string p2, "InMobi"

    const-string v0, "Failed to close ad; SDK encountered an unexpected error"

    const/4 v1, 0x1

    invoke-static {v1, p2, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 388
    iget-object p1, p1, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    .line 389
    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 390
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SDK encountered an expected error in handling the close() request from creative; "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 391
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, p2, p0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static final a(Lcom/inmobi/media/cp;)V
    .locals 2

    .line 363
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getEmbeddedBrowserJsCallbacks()Lcom/inmobi/media/re;

    move-result-object v0

    if-nez v0, :cond_0

    .line 364
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_1

    .line 365
    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 366
    check-cast p0, Lcom/inmobi/media/bm;

    const-string v1, "Found a null instance of EmbeddedBrowserJSCallback instance to closeCustomExpand"

    invoke-virtual {p0, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 372
    :cond_0
    iget-object p0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p0}, Lcom/inmobi/media/b70;->getEmbeddedBrowserJsCallbacks()Lcom/inmobi/media/re;

    move-result-object p0

    if-eqz p0, :cond_1

    check-cast p0, Lcom/inmobi/media/vk;

    .line 373
    iget-object p0, p0, Lcom/inmobi/media/vk;->a:Lcom/inmobi/media/xk;

    invoke-static {p0}, Lcom/inmobi/media/xk;->a(Lcom/inmobi/media/xk;)V

    :cond_1
    return-void
.end method

.method public static final a(Lcom/inmobi/media/cp;I)V
    .locals 0

    .line 407
    iget-object p0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p0, p1}, Landroid/webkit/WebView;->setInitialScale(I)V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/cp;Lcom/inmobi/media/gq;Lkotlin/jvm/internal/Ref$ObjectRef;ILjava/lang/String;FZ)V
    .locals 14

    move-object/from16 v0, p2

    const-string v10, "customExpand"

    const-string v8, "processCustomExpandRequest: "

    const-string v2, "Custom expand called. Url: "

    .line 183
    :try_start_0
    iget-object v3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v3}, Lcom/inmobi/media/b70;->getEmbeddedBrowserJsCallbacks()Lcom/inmobi/media/re;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 196
    iget-object v4, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-nez v3, :cond_1

    if-eqz v4, :cond_0

    .line 197
    :try_start_1
    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 198
    const-string v2, "Found a null instance of EmbeddedBrowserJSCallback instance to customExpand"

    .line 199
    check-cast v4, Lcom/inmobi/media/bm;

    invoke-virtual {v4, v0, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    .line 204
    sget-object v2, Lcom/inmobi/media/up;->e:Lcom/inmobi/media/up;

    const/16 v3, 0x1f42

    .line 206
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 207
    invoke-virtual {v0, v2, p1, v3}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    return-void

    :cond_1
    if-eqz v4, :cond_2

    .line 215
    sget-object v3, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    iget-object v5, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v4, Lcom/inmobi/media/bm;

    invoke-virtual {v4, v3, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    :cond_2
    invoke-static {}, Lcom/inmobi/media/qe;->values()[Lcom/inmobi/media/qe;

    move-result-object v2

    aget-object v11, v2, p3

    .line 217
    sget-object v2, Lcom/inmobi/media/qe;->a:Lcom/inmobi/media/qe;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 250
    iget-object v3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const/4 v12, 0x0

    if-ne v11, v2, :cond_6

    .line 251
    :try_start_2
    invoke-virtual {v3}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v2

    .line 252
    const-string v3, "customExpand"

    .line 254
    iget-object v4, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v5, v4

    check-cast v5, Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const/4 v7, 0x0

    move-object v6, p1

    move-object/from16 v4, p4

    .line 255
    :try_start_3
    invoke-virtual/range {v2 .. v7}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Lcom/inmobi/media/i8;)I

    move-result v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object v13, v4

    .line 262
    :try_start_4
    iget-object v3, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v3, :cond_3

    sget-object v4, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v3, Lcom/inmobi/media/bm;

    invoke-virtual {v3, v4, v5}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 283
    :cond_3
    iget-object v3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const/4 v4, 0x3

    if-ne v2, v4, :cond_5

    .line 284
    :try_start_5
    invoke-virtual {v3}, Lcom/inmobi/media/b70;->getEmbeddedBrowserJsCallbacks()Lcom/inmobi/media/re;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 285
    iget-object v3, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 289
    iget-object v4, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v4}, Lcom/inmobi/media/b70;->getViewTouchTimestamp()J

    move-result-wide v7

    .line 290
    check-cast v2, Lcom/inmobi/media/vk;

    move-object v9, p1

    move/from16 v5, p5

    move/from16 v6, p6

    move-object v4, v11

    invoke-virtual/range {v2 .. v9}, Lcom/inmobi/media/vk;->a(Ljava/lang/String;Lcom/inmobi/media/qe;FZJLcom/inmobi/media/gq;)V

    .line 298
    :cond_4
    iget-object v2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v2}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v2

    .line 299
    sget-object v3, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 300
    invoke-virtual {v2, v3, p1, v12}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 301
    iget-object v2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v2}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v2

    .line 302
    iget-object v2, v2, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz v2, :cond_8

    .line 305
    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 306
    invoke-interface {v2, v10, v13, v0}, Lcom/inmobi/media/tp;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 313
    :cond_5
    invoke-virtual {v3}, Lcom/inmobi/media/b70;->getEmbeddedBrowserJsCallbacks()Lcom/inmobi/media/re;

    move-result-object v0

    if-eqz v0, :cond_8

    check-cast v0, Lcom/inmobi/media/vk;

    .line 314
    iget-object v0, v0, Lcom/inmobi/media/vk;->a:Lcom/inmobi/media/xk;

    invoke-static {v0}, Lcom/inmobi/media/xk;->a(Lcom/inmobi/media/xk;)V

    return-void

    :catch_0
    move-exception v0

    move-object v13, v4

    goto :goto_0

    :cond_6
    move-object/from16 v13, p4

    move-object v4, v11

    .line 315
    invoke-virtual {v3}, Lcom/inmobi/media/b70;->getEmbeddedBrowserJsCallbacks()Lcom/inmobi/media/re;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 316
    iget-object v3, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 320
    iget-object v5, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5}, Lcom/inmobi/media/b70;->getViewTouchTimestamp()J

    move-result-wide v7

    .line 321
    check-cast v2, Lcom/inmobi/media/vk;

    move-object v9, p1

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-virtual/range {v2 .. v9}, Lcom/inmobi/media/vk;->a(Ljava/lang/String;Lcom/inmobi/media/qe;FZJLcom/inmobi/media/gq;)V

    .line 329
    :cond_7
    iget-object v2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v2}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v2

    .line 330
    sget-object v3, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 331
    invoke-virtual {v2, v3, p1, v12}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 332
    iget-object v2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v2}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v2

    .line 333
    iget-object v2, v2, Lcom/inmobi/media/cq;->d:Lcom/inmobi/media/tp;

    if-eqz v2, :cond_8

    .line 336
    iget-object v0, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 337
    invoke-interface {v2, v10, v13, v0}, Lcom/inmobi/media/tp;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    return-void

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    move-object/from16 v13, p4

    .line 344
    :goto_0
    iget-object v2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v3, "Unexpected error"

    invoke-virtual {v2, v13, v3, v10}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    iget-object v2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v2}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v2

    .line 346
    sget-object v3, Lcom/inmobi/media/up;->e:Lcom/inmobi/media/up;

    const/16 v4, 0x9

    .line 348
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 349
    invoke-virtual {v2, v3, p1, v4}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 354
    const-string v2, "InMobi"

    const-string v3, "Failed to custom expand ad; SDK encountered an unexpected error"

    const/4 v4, 0x1

    invoke-static {v4, v2, v3}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 359
    iget-object v1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v1, :cond_8

    .line 360
    sget-object v2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 361
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SDK encountered unexpected error in handling customExpand() request; "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 362
    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    return-void
.end method

.method public static final a(Lcom/inmobi/media/cp;Ljava/lang/String;)V
    .locals 3

    .line 427
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getSiblingWebviewManager()Lcom/inmobi/media/e90;

    move-result-object v0

    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object v1

    .line 428
    iget-object v1, v1, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 429
    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/e90;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 431
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const/16 v2, 0x137

    .line 432
    invoke-static {p1, v2}, Lcom/inmobi/media/s70;->a(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    .line 433
    const-string v2, "destroyWebView"

    invoke-virtual {v1, p1, v2}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 437
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_0

    .line 438
    sget-object p1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 439
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SDK encountered unexpected error in handling destroyWebView() request from creative; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 440
    check-cast p0, Lcom/inmobi/media/bm;

    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static final a(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 408
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getSiblingWebviewManager()Lcom/inmobi/media/e90;

    move-result-object v0

    .line 409
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object v1

    .line 410
    iget-object v1, v1, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 411
    invoke-virtual {v0, v1, p1, p2}, Lcom/inmobi/media/e90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 417
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const/16 v1, 0x134

    .line 418
    invoke-static {p1, v1}, Lcom/inmobi/media/s70;->a(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    .line 419
    const-string v1, "loadWebView"

    invoke-virtual {v0, p1, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 423
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_0

    .line 424
    sget-object p1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 425
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SDK encountered unexpected error in handling loadWebView() request from creative; "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 426
    check-cast p0, Lcom/inmobi/media/bm;

    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static final a(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;FZ)V
    .locals 9

    .line 139
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    .line 140
    iget-object v2, v0, Lcom/inmobi/media/cq;->f:Lcom/inmobi/media/hq;

    if-eqz v2, :cond_0

    .line 141
    new-instance v1, Lcom/inmobi/media/gq;

    .line 143
    invoke-static {p2}, Lcom/inmobi/media/xp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 144
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    .line 145
    iget v4, v0, Lcom/inmobi/media/cq;->i:I

    add-int/lit8 v4, v4, 0x1

    .line 146
    iput v4, v0, Lcom/inmobi/media/cq;->i:I

    .line 147
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 148
    invoke-direct/range {v1 .. v6}, Lcom/inmobi/media/gq;-><init>(Lcom/inmobi/media/hq;Ljava/lang/String;IJ)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move-object v6, v1

    if-eqz v6, :cond_1

    .line 149
    const-string v0, "IN_NATIVE"

    iput-object v0, v6, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 150
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    .line 151
    sget-object v1, Lcom/inmobi/media/up;->d:Lcom/inmobi/media/up;

    const/16 v2, 0x1f4a

    .line 153
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 154
    invoke-virtual {v0, v1, v6, v2}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 160
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v2

    .line 165
    new-instance v7, Lcom/inmobi/media/i8;

    invoke-direct {v7, p3, p4}, Lcom/inmobi/media/i8;-><init>(FZ)V

    .line 166
    const-string v3, "customExpandInNative"

    move-object v4, p1

    move-object v5, p2

    invoke-virtual/range {v2 .. v7}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;Lcom/inmobi/media/i8;)I

    move-result p1

    move-object v3, v4

    move-object v4, v5

    .line 173
    iget-object p2, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p2, :cond_2

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "customExpandInNativeRequest: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p2, Lcom/inmobi/media/bm;

    invoke-virtual {p2, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 p2, 0x3

    if-ne p1, p2, :cond_3

    .line 178
    sget-object p1, Lcom/inmobi/media/qe;->a:Lcom/inmobi/media/qe;

    xor-int/lit8 v7, p4, 0x1

    const/4 v5, 0x0

    move-object v2, p0

    move-object v8, v6

    move v6, p3

    .line 179
    invoke-virtual/range {v2 .. v8}, Lcom/inmobi/media/cp;->a(Ljava/lang/String;Ljava/lang/String;IFZLcom/inmobi/media/gq;)V

    :cond_3
    return-void
.end method

.method public static final a(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 125
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    .line 126
    iget-object v2, v0, Lcom/inmobi/media/cq;->f:Lcom/inmobi/media/hq;

    const/4 v0, 0x0

    if-eqz v2, :cond_0

    .line 127
    new-instance v1, Lcom/inmobi/media/gq;

    .line 129
    invoke-static {p2}, Lcom/inmobi/media/xp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 130
    iget-object v4, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v4}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v4

    .line 131
    iget v5, v4, Lcom/inmobi/media/cq;->i:I

    add-int/lit8 v5, v5, 0x1

    .line 132
    iput v5, v4, Lcom/inmobi/media/cq;->i:I

    move v4, v5

    .line 133
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 134
    invoke-direct/range {v1 .. v6}, Lcom/inmobi/media/gq;-><init>(Lcom/inmobi/media/hq;Ljava/lang/String;IJ)V

    move-object v7, v1

    goto :goto_0

    :cond_0
    move-object v7, v0

    .line 135
    :goto_0
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v1

    .line 136
    sget-object v2, Lcom/inmobi/media/up;->d:Lcom/inmobi/media/up;

    .line 137
    invoke-virtual {v1, v2, v7, v0}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 138
    iget-object p0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v2

    const-string v3, "openInlineInstaller"

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-virtual/range {v2 .. v7}, Lcom/inmobi/media/cq;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)Lcom/inmobi/media/bq;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/cp;ZLjava/lang/String;)V
    .locals 3

    .line 398
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/b70;->e(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 400
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v1, "Unexpected error"

    const-string v2, "disableCloseRegion"

    invoke-virtual {v0, p2, v1, v2}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_0

    .line 402
    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 403
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SDK encountered unexpected error in handling disableCloseRegion() request from creative; "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 404
    check-cast p0, Lcom/inmobi/media/bm;

    invoke-virtual {p0, p2, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TEMPLATE_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Lcom/inmobi/media/cp;)V
    .locals 4

    .line 3
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->J()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 5
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_0

    .line 6
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 7
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in getting/setting current position; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8
    check-cast p0, Lcom/inmobi/media/bm;

    invoke-virtual {p0, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static final b(Lcom/inmobi/media/cp;Ljava/lang/String;)V
    .locals 5

    const-string v0, "right"

    .line 9
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getOrientationProperties()Lcom/inmobi/media/yz;

    move-result-object v1

    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    new-instance v2, Lcom/inmobi/media/yz;

    invoke-direct {v2}, Lcom/inmobi/media/yz;-><init>()V

    .line 24
    iput-object p1, v2, Lcom/inmobi/media/yz;->d:Ljava/lang/String;

    .line 25
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 28
    const-string p1, "forceOrientation"

    .line 29
    iget-object v4, v1, Lcom/inmobi/media/yz;->b:Ljava/lang/String;

    .line 30
    invoke-virtual {v3, p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    iput-object p1, v2, Lcom/inmobi/media/yz;->b:Ljava/lang/String;

    .line 32
    const-string p1, "allowOrientationChange"

    .line 33
    iget-boolean v4, v1, Lcom/inmobi/media/yz;->a:Z

    .line 34
    invoke-virtual {v3, p1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 35
    iput-boolean p1, v2, Lcom/inmobi/media/yz;->a:Z

    .line 36
    const-string p1, "direction"

    .line 37
    iget-object v1, v1, Lcom/inmobi/media/yz;->c:Ljava/lang/String;

    .line 38
    invoke-virtual {v3, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    iput-object p1, v2, Lcom/inmobi/media/yz;->c:Ljava/lang/String;

    .line 40
    iget-object p1, v2, Lcom/inmobi/media/yz;->b:Ljava/lang/String;

    .line 41
    const-string v1, "portrait"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 42
    iget-object p1, v2, Lcom/inmobi/media/yz;->b:Ljava/lang/String;

    .line 43
    const-string v1, "landscape"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 44
    const-string p1, "none"

    .line 45
    iput-object p1, v2, Lcom/inmobi/media/yz;->b:Ljava/lang/String;

    .line 46
    :cond_0
    iget-object p1, v2, Lcom/inmobi/media/yz;->c:Ljava/lang/String;

    .line 47
    const-string v1, "left"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 48
    iget-object p1, v2, Lcom/inmobi/media/yz;->c:Ljava/lang/String;

    .line 49
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 51
    iput-object v0, v2, Lcom/inmobi/media/yz;->c:Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    if-eqz v2, :cond_2

    .line 52
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getWebViewFactory()Lcom/inmobi/media/vm0;

    move-result-object p1

    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, v2}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/yz;)V

    invoke-virtual {p1, v0}, Lcom/inmobi/media/vm0;->a(Lkotlin/jvm/functions/Function1;)V

    :cond_2
    return-void
.end method

.method public static final b(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    const/4 v4, 0x0

    const/16 v5, 0x18

    const-string v1, "open"

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v0 .. v5}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/cq;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;I)Lcom/inmobi/media/bq;

    return-void
.end method

.method public static final b(Lcom/inmobi/media/cp;ZLjava/lang/String;)V
    .locals 3

    .line 53
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/b70;->f(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 55
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v1, "Unexpected error"

    const-string v2, "useCustomClose"

    invoke-virtual {v0, p2, v1, v2}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_0

    .line 57
    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 58
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SDK encountered internal error in handling useCustomClose() request from creative; "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 59
    check-cast p0, Lcom/inmobi/media/bm;

    invoke-virtual {p0, p2, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static final c(Lcom/inmobi/media/cp;)V
    .locals 4

    .line 32
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->K()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 34
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_0

    .line 35
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 36
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in getting/setting default position; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 37
    check-cast p0, Lcom/inmobi/media/bm;

    invoke-virtual {p0, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static final c(Lcom/inmobi/media/cp;Ljava/lang/String;)V
    .locals 3

    .line 38
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getSiblingWebviewManager()Lcom/inmobi/media/e90;

    move-result-object v0

    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object v1

    .line 39
    iget-object v1, v1, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 40
    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/e90;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 42
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const/16 v2, 0x135

    .line 43
    invoke-static {p1, v2}, Lcom/inmobi/media/s70;->a(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    .line 44
    const-string v2, "showWebView"

    invoke-virtual {v1, p1, v2}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 48
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_0

    .line 49
    sget-object p1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 50
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SDK encountered unexpected error in handling showEndCard() request from creative; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 51
    check-cast p0, Lcom/inmobi/media/bm;

    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static final c(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    const-string v1, "openEmbedded"

    const/4 v2, 0x1

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    .line 2
    iget-object v4, v0, Lcom/inmobi/media/cq;->f:Lcom/inmobi/media/hq;

    if-eqz v4, :cond_0

    .line 3
    new-instance v3, Lcom/inmobi/media/gq;

    .line 5
    invoke-static {p2}, Lcom/inmobi/media/xp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    .line 7
    iget v6, v0, Lcom/inmobi/media/cq;->i:I

    add-int/2addr v6, v2

    .line 8
    iput v6, v0, Lcom/inmobi/media/cq;->i:I

    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 10
    invoke-direct/range {v3 .. v8}, Lcom/inmobi/media/gq;-><init>(Lcom/inmobi/media/hq;Ljava/lang/String;IJ)V

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_1

    .line 11
    const-string v0, "IN_NATIVE"

    .line 12
    iput-object v0, v3, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 13
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    .line 15
    invoke-virtual {v0, v1, p1, p2, v3}, Lcom/inmobi/media/cq;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p2, v0

    .line 22
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v3, "Unexpected error"

    invoke-virtual {v0, p1, v3, v1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    const-string p1, "InMobi"

    const-string v0, "Failed to open URL; SDK encountered unexpected error"

    invoke-static {v2, p1, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 28
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_2

    .line 29
    sget-object p1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 30
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SDK encountered unexpected error in handling openEmbedded() request from creative; "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 31
    check-cast p0, Lcom/inmobi/media/bm;

    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static final d(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    const/4 v4, 0x0

    const/16 v5, 0x8

    const-string v1, "openWithoutTracker"

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v0 .. v5}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/cq;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;I)Lcom/inmobi/media/bq;

    return-void
.end method

.method public static final e(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/4 v0, 0x1

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 1385
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v0

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-gt v4, v2, :cond_5

    if-nez v5, :cond_0

    move v6, v4

    goto :goto_1

    :cond_0
    move v6, v2

    .line 1390
    :goto_1
    invoke-virtual {p2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x20

    .line 1391
    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v6

    if-gtz v6, :cond_1

    move v6, v0

    goto :goto_2

    :cond_1
    move v6, v3

    :goto_2
    if-nez v5, :cond_3

    if-nez v6, :cond_2

    move v5, v0

    goto :goto_0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-nez v6, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_5
    :goto_3
    add-int/2addr v2, v0

    .line 2795
    invoke-virtual {p2, v4, v2}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p2

    .line 2796
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2797
    invoke-virtual {v1, p1, p2}, Lcom/inmobi/media/b70;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 2799
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    const-string v3, "playVideo"

    invoke-virtual {v1, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2800
    const-string p1, "InMobi"

    const-string v1, "Error playing video; SDK encountered an unexpected error"

    invoke-static {v0, p1, v1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 2805
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_6

    .line 2806
    sget-object p1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 2807
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SDK encountered unexpected error in handling playVideo() request from creative; "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2808
    check-cast p0, Lcom/inmobi/media/bm;

    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method public static final f(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getSiblingWebviewManager()Lcom/inmobi/media/e90;

    move-result-object v0

    .line 2
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object v1

    .line 3
    iget-object v1, v1, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 4
    invoke-virtual {v0, v1, p1, p2}, Lcom/inmobi/media/e90;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 10
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const/16 v1, 0x136

    .line 11
    invoke-static {p1, v1}, Lcom/inmobi/media/s70;->a(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    .line 12
    const-string v1, "sendMessage"

    invoke-virtual {v0, p1, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 16
    iget-object p0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p0, :cond_0

    .line 17
    sget-object p1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 18
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SDK encountered unexpected error in handling sendMessage() request from creative; "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 19
    check-cast p0, Lcom/inmobi/media/bm;

    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lcom/inmobi/media/ak0;
    .locals 4

    .line 1
    :try_start_0
    sget-object v0, Lcom/inmobi/media/ak0;->c:Lkotlin/enums/EnumEntries;

    .line 2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/inmobi/media/ak0;

    .line 3
    iget-object v2, v2, Lcom/inmobi/media/ak0;->a:Ljava/lang/String;

    .line 4
    invoke-static {v2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 115
    check-cast v1, Lcom/inmobi/media/ak0;

    return-object v1

    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Collection contains no element matching the predicate."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 116
    :catch_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "No matching action found for - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a()Lcom/inmobi/media/b70;
    .locals 3

    .line 117
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object v0

    .line 118
    iget-object v0, v0, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 119
    const-string v1, "default"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 122
    iget-object v2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez v0, :cond_0

    .line 123
    invoke-virtual {v2}, Lcom/inmobi/media/b70;->getWebViewFactory()Lcom/inmobi/media/vm0;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    iget-object v0, v0, Lcom/inmobi/media/vm0;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/b70;

    return-object v0

    :cond_0
    return-object v2
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;IFZLcom/inmobi/media/gq;)V
    .locals 8

    .line 180
    new-instance v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v3}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    iput-object p2, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    if-eqz p6, :cond_0

    .line 181
    const-string p2, "IN_CUSTOM"

    iput-object p2, p6, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 182
    :cond_0
    new-instance p2, Landroid/os/Handler;

    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda2;

    move-object v1, p0

    move-object v5, p1

    move v4, p3

    move v6, p4

    move v7, p5

    move-object v2, p6

    invoke-direct/range {v0 .. v7}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda2;-><init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/gq;Lkotlin/jvm/internal/Ref$ObjectRef;ILjava/lang/String;FZ)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final asyncPing(Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "asyncPing called: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-static {p2}, Landroid/webkit/URLUtil;->isValidUrl(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "asyncPing"

    if-nez v0, :cond_1

    .line 3
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v0, "Invalid url"

    invoke-virtual {p2, p1, v0, v1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 7
    :cond_1
    :try_start_0
    new-instance v2, Lcom/inmobi/media/yx;

    const/4 v8, 0x0

    const/16 v9, 0x3e

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p2

    invoke-direct/range {v2 .. v9}, Lcom/inmobi/media/yx;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Ljava/util/Map;Lcom/inmobi/media/z70;ZI)V

    .line 8
    sget-object p2, Lcom/inmobi/media/wx;->c:Lkotlin/Lazy;

    invoke-interface {p2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/hm;

    .line 9
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    sget-object v3, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 11
    new-instance v6, Lcom/inmobi/media/gm;

    const/4 v0, 0x0

    invoke-direct {v6, p2, v2, v0}, Lcom/inmobi/media/gm;-><init>(Lcom/inmobi/media/hm;Lcom/inmobi/media/cy;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object p2

    .line 12
    new-instance v2, Lcom/inmobi/media/cp$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda21;-><init>(Lcom/inmobi/media/cp;)V

    .line 13
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 397
    new-instance v6, Lcom/inmobi/media/w9;

    invoke-direct {v6, p2, v2, v0}, Lcom/inmobi/media/w9;-><init>(Lkotlinx/coroutines/Deferred;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p2, v0

    .line 398
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    invoke-virtual {v0, p1, v2, v1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    .line 400
    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 401
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SDK encountered internal error in handling asyncPing() request from creative; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 402
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final cancelSaveContent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cancelSaveContent called. mediaId:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final close(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "close called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object v0

    if-nez v0, :cond_1

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "webview not present cannot be closed"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 4
    :cond_1
    iget-boolean v1, v0, Lcom/inmobi/media/b70;->R0:Z

    if-eqz v1, :cond_3

    .line 5
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "close called on unloaded ad"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void

    .line 8
    :cond_3
    sget-object v1, Lcom/inmobi/media/pf;->a:Lkotlin/Lazy;

    .line 9
    sget-object v1, Lcom/inmobi/media/pf;->e:Lkotlin/Lazy;

    invoke-interface {v1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/inmobi/media/hs;

    .line 10
    new-instance v2, Lcom/inmobi/media/cp$$ExternalSyntheticLambda15;

    invoke-direct {v2, v0, p0, p1}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda15;-><init>(Lcom/inmobi/media/b70;Lcom/inmobi/media/cp;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 52
    iget-object p1, v1, Lcom/inmobi/media/hs;->a:Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final closeAll(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "closeAll is called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_2

    .line 6
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Found a null instance of ad render view!"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    .line 10
    :cond_2
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->j()V

    return-void
.end method

.method public final closeCustomExpand(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "closeCustomExpand called."

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget p1, p0, Lcom/inmobi/media/cp;->b:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "closeCustomExpand called in incorrect Ad type: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    .line 11
    :cond_2
    new-instance p1, Landroid/os/Handler;

    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda18;-><init>(Lcom/inmobi/media/cp;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final createVideoPlayer(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createVideoPlayer is called with config - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    sget-object p1, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    .line 4
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 5
    const-string v0, "errorMsg"

    const-string v1, "Invalid config"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 6
    const-string v0, "command"

    const-string v1, "createVideoPlayer"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 7
    const-string v0, "params"

    const-string v1, "null"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "VideoCommandError"

    if-eqz p2, :cond_4

    const/4 v2, 0x0

    .line 8
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-class p2, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    .line 9
    invoke-static {v0, p2, v2, v2}, Lcom/inmobi/media/to;->a(Lorg/json/JSONObject;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 10
    check-cast p2, Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;

    if-eqz p2, :cond_2

    .line 11
    sget-object v3, Lcom/inmobi/media/nm;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 12
    new-instance v6, Lcom/inmobi/media/wo;

    invoke-direct {v6, p0, p2, v2}, Lcom/inmobi/media/wo;-><init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/videoPlayer/model/HtmlVideoPlayerRequest;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    move-object v2, p2

    goto :goto_1

    .line 16
    :cond_2
    :goto_0
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 18
    sget-object v0, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 20
    invoke-virtual {p2, p1, v1}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 21
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p2, v0

    .line 28
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 30
    sget-object v3, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 31
    invoke-virtual {v0, p1, v1}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 35
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_3

    sget-object v2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v3, "Error while creating config Json."

    invoke-virtual {v0, v2, v3, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_3
    :goto_1
    if-nez v2, :cond_5

    .line 38
    :cond_4
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 40
    sget-object v0, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 41
    invoke-virtual {p2, p1, v1}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 42
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_5
    return-void
.end method

.method public final customExpand(Ljava/lang/String;Ljava/lang/String;IFZZ)V
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "InMobi|SafeDK: Execution> Lcom/inmobi/media/cp;->customExpand(Ljava/lang/String;Ljava/lang/String;IFZZ)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.inmobi"

    invoke-virtual/range {p0 .. p6}, Lcom/inmobi/media/cp;->safedk_cp_customExpand_0f2bd5796d3c64c5eaae97cdba38d0a0(Ljava/lang/String;Ljava/lang/String;IFZZ)V

    const-string v0, "com.inmobi"

    iget-object v4, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string p0, "imraid.customExpand"

    invoke-static {v0, p1, p2, v4, p0}, Lcom/safedk/android/analytics/brandsafety/BrandSafetyUtils;->onMraidExpand(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public final customExpandInNative(Ljava/lang/String;Ljava/lang/String;FZ)V
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "customExpandInNative called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 3
    iget-boolean v1, v0, Lcom/inmobi/media/b70;->R0:Z

    if-eqz v1, :cond_1

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p3, "customExpandInNative called on unloaded ad"

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 7
    :cond_1
    iget v1, p0, Lcom/inmobi/media/cp;->b:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    .line 8
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "customExpandInNative called in incorrect Ad type: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void

    :cond_3
    const/4 v1, 0x0

    cmpg-float v1, p3, v1

    if-ltz v1, :cond_5

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p3, v1

    if-lez v1, :cond_4

    goto :goto_0

    .line 20
    :cond_4
    new-instance v2, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;-><init>(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;FZ)V

    invoke-static {v2}, Lcom/inmobi/media/wd0;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_5
    :goto_0
    move-object v4, p1

    .line 21
    const-string p1, "Invalid screenPercentage"

    const-string p2, "customExpandInNative"

    invoke-virtual {v0, v4, p1, p2}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final destroyVideoPlayer(Ljava/lang/String;)V
    .locals 6
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    sget-object v0, Lcom/inmobi/media/nm;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 2
    new-instance v3, Lcom/inmobi/media/xo;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lcom/inmobi/media/xo;-><init>(Lcom/inmobi/media/cp;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final destroyWebView(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "destroyWebView called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    const-string v0, ""

    const-string v1, "destroyWebView"

    const-string v2, "errorCode"

    const-string v3, "id"

    if-eqz p1, :cond_3

    .line 3
    iget-boolean p1, p1, Lcom/inmobi/media/b70;->R0:Z

    const/4 v4, 0x1

    if-ne p1, v4, :cond_3

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object v4, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v5, "destroyWebView called on unloaded ad"

    invoke-virtual {p1, v4, v5}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez p2, :cond_2

    move-object p2, v0

    .line 6
    :cond_2
    sget-object v0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 v0, 0x6c

    .line 7
    invoke-static {v3, p2, v2, v0}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 1841
    invoke-virtual {p1, p2, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    :cond_3
    if-eqz p2, :cond_5

    .line 1847
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 1848
    :cond_4
    sget-object p1, Lcom/inmobi/media/pf;->e:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/hs;

    .line 1849
    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda20;-><init>(Lcom/inmobi/media/cp;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1891
    iget-object p1, p1, Lcom/inmobi/media/hs;->a:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1892
    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez p2, :cond_6

    move-object p2, v0

    .line 1893
    :cond_6
    sget-object v0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 v0, 0x12e

    .line 1894
    invoke-static {v3, p2, v2, v0}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 3735
    invoke-virtual {p1, p2, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method public final disableBackButton(Ljava/lang/String;Z)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "disableBackButton called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getWebViewFactory()Lcom/inmobi/media/vm0;

    move-result-object p1

    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda17;

    invoke-direct {v0, p2}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda17;-><init>(Z)V

    invoke-virtual {p1, v0}, Lcom/inmobi/media/vm0;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final disableCloseRegion(Ljava/lang/String;Z)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "disableCloseRegion called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    sget-object v0, Lcom/inmobi/media/pf;->a:Lkotlin/Lazy;

    .line 3
    sget-object v0, Lcom/inmobi/media/pf;->e:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/hs;

    .line 4
    new-instance v1, Lcom/inmobi/media/cp$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p2, p1}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda11;-><init>(Lcom/inmobi/media/cp;ZLjava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    iget-object p1, v0, Lcom/inmobi/media/hs;->a:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final enableNativeGestures(Ljava/lang/String;Z)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "enableNativeGestures called with enabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/b70;->setEnableNativeGestures(Z)V

    return-void
.end method

.method public final enableTouchBeginCallback(Ljava/lang/String;Z)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "enableTouchBeginCallback called with enabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/b70;->setEnableTouchBeginCallback(Z)V

    return-void
.end method

.method public final enableTouchEndCallback(Ljava/lang/String;Z)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "enableTouchEndCallback called with enabled: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/b70;->setEnableTouchEndCallback(Z)V

    return-void
.end method

.method public final executeVideoPlayerActions(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string p1, "VideoCommandError"

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "executeVideoPlayerActions is called with action - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 3
    const-string v1, "videoCommand"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 4
    const-string v1, "config"

    invoke-virtual {v0, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 7
    sget-object p3, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    .line 8
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    .line 9
    const-string v1, "errorMsg"

    const-string v2, "Invalid action"

    invoke-virtual {p3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 10
    const-string v1, "command"

    const-string v2, "executeVideoPlayerActions"

    invoke-virtual {p3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 11
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "params"

    invoke-virtual {p3, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 12
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/inmobi/media/cp;->a(Ljava/lang/String;)Lcom/inmobi/media/ak0;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 13
    sget-object v1, Lcom/inmobi/media/nm;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 14
    new-instance v4, Lcom/inmobi/media/yo;

    const/4 v2, 0x0

    invoke-direct {v4, p0, p2, v0, v2}, Lcom/inmobi/media/yo;-><init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/ak0;Lorg/json/JSONObject;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p2

    if-nez p2, :cond_2

    .line 18
    :cond_1
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 20
    sget-object v0, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 22
    invoke-virtual {p2, p3, p1}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 23
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p2, v0

    .line 30
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 32
    sget-object v1, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 33
    invoke-virtual {v0, p3, p1}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 37
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object p3, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Error while creating action Json."

    invoke-virtual {p1, p3, v0, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    :cond_2
    return-void
.end method

.method public final fireAdFailed(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lcom/inmobi/media/cp;->fireAdFailed(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final fireAdFailed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "fireAdFailed called with ec "

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    :try_start_0
    iget-object v1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v1, :cond_0

    sget-object v2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, v2, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p2, "3100"

    .line 4
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-static {p2}, Lcom/inmobi/media/cp;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/inmobi/media/b70;->d(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v1, "Unexpected error"

    const-string v2, "fireAdFailed"

    invoke-virtual {v0, p1, v1, v2}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    .line 8
    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 9
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SDK encountered unexpected error in handling fireAdFailed() signal from creative; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 10
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final fireAdReady(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    const-string v2, "fireAdReady called."

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->s()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 4
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    const-string v3, "fireAdReady"

    invoke-virtual {v1, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    .line 7
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 8
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in handling fireAdReady() signal from creative; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 9
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final fireComplete(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "fireComplete is called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 6
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->k()V

    return-void
.end method

.method public final fireSkip(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "fireSkip is called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 5
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->R()V

    return-void
.end method

.method public final getAdContext(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "getAdContext is called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_2

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "Found a null instance of ad render view!"

    invoke-virtual {p1, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object v0

    .line 6
    :cond_2
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getAdPodHandler()Lcom/inmobi/media/c2;

    move-result-object p1

    if-eqz p1, :cond_3

    check-cast p1, Lcom/inmobi/media/r3;

    invoke-virtual {p1}, Lcom/inmobi/media/r3;->v()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    return-object v0
.end method

.method public final getBlob(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "getBlob is called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 3
    iget-object v1, v0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v1, :cond_1

    .line 4
    sget-object v2, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v3, "getBlob"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 6
    iget-object v1, v0, Lcom/inmobi/media/b70;->l0:Lcom/inmobi/media/x7;

    if-eqz v1, :cond_2

    .line 10
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getImpressionId()Ljava/lang/String;

    move-result-object v2

    .line 11
    check-cast v1, Lcom/inmobi/media/r3;

    invoke-virtual {v1, p1, p2, v0, v2}, Lcom/inmobi/media/r3;->a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/y7;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final getCurrentPosition(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "getCurrentPosition called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 6
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getCurrentPositionMonitor()Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 7
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const/4 v1, 0x1

    .line 8
    iput-boolean v1, v0, Lcom/inmobi/media/b70;->H:Z

    .line 9
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/inmobi/media/cp$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda10;-><init>(Lcom/inmobi/media/cp;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 19
    :catch_0
    :goto_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 20
    iget-boolean v1, v0, Lcom/inmobi/media/b70;->H:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 21
    :try_start_1
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getCurrentPositionMonitor()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 26
    :cond_1
    :try_start_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 27
    monitor-exit p1

    .line 47
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getCurrentPosition()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception v0

    .line 48
    monitor-exit p1

    throw v0
.end method

.method public final getCurrentRenderingIndex(Ljava/lang/String;)I
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "getCurrentRenderingIndex is called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_2

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Found a null instance of ad render view!"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 p1, 0x0

    return p1

    .line 6
    :cond_2
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getCurrentRenderingPodAdIndex()I

    move-result p1

    return p1
.end method

.method public final getDefaultPosition(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "getDefaultPosition called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getDefaultPositionMonitor()Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 3
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const/4 v1, 0x1

    .line 4
    iput-boolean v1, v0, Lcom/inmobi/media/b70;->G:Z

    .line 5
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/inmobi/media/cp$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda16;-><init>(Lcom/inmobi/media/cp;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 15
    :catch_0
    :goto_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 16
    iget-boolean v1, v0, Lcom/inmobi/media/b70;->G:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 17
    :try_start_1
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getDefaultPositionMonitor()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 22
    :cond_1
    :try_start_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 23
    monitor-exit p1

    .line 43
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getDefaultPosition()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception v0

    .line 44
    monitor-exit p1

    throw v0
.end method

.method public final getDeviceVolume(Ljava/lang/String;)I
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "getDeviceVolume called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 7
    :try_start_0
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getMediaProcessor()Lcom/inmobi/media/jt;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 8
    invoke-virtual {v0}, Lcom/inmobi/media/jt;->a()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception v0

    .line 11
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    const-string v3, "getDeviceVolume"

    invoke-virtual {v1, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    .line 13
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 14
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in handling getDeviceVolume() request from creative; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 15
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public final getMaxDeviceVolume(Ljava/lang/String;)I
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "getMaxDeviceVolume called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 3
    :try_start_0
    sget-object v1, Lcom/inmobi/media/ud;->a:Lcom/inmobi/media/ud;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    sget-object v2, Lcom/inmobi/media/ud;->f:Lcom/inmobi/media/x5;

    sget-object v3, Lcom/inmobi/media/ud;->b:[Lkotlin/reflect/KProperty;

    aget-object v3, v3, v0

    invoke-virtual {v2, v1, v3}, Lcom/inmobi/media/x5;->getValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception v1

    .line 5
    iget-object v2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v3, "Unexpected error"

    const-string v4, "getMaxDeviceVolume"

    invoke-virtual {v2, p1, v3, v4}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    .line 7
    sget-object v2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 8
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SDK encountered unexpected error in handling getMaxDeviceVolume() request from creative; "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 9
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return v0
.end method

.method public final getMaxSize(Ljava/lang/String;)Ljava/lang/String;
    .locals 13
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v1, "getMaxSize called:"

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v3, "getMaxSize called"

    invoke-virtual {v0, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 8
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v0

    const/4 v3, 0x0

    if-nez v0, :cond_3

    .line 10
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v0

    instance-of v4, v0, Landroid/app/Activity;

    if-eqz v4, :cond_1

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_1
    move-object v0, v3

    :goto_0
    if-nez v0, :cond_2

    invoke-virtual {p0, p1}, Lcom/inmobi/media/cp;->getScreenSize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 13
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Landroid/app/Activity;

    :cond_3
    const v4, 0x1020002

    .line 15
    invoke-virtual {v0, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 16
    new-instance v4, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v4}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    .line 17
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v6

    div-float/2addr v5, v6

    invoke-static {v5}, Lcom/inmobi/media/ba;->b(F)I

    move-result v5

    .line 18
    iput v5, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 19
    new-instance v5, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    .line 20
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result v7

    div-float/2addr v6, v7

    invoke-static {v6}, Lcom/inmobi/media/ba;->b(F)I

    move-result v6

    .line 21
    iput v6, v5, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 26
    iget-object v6, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v6}, Lcom/inmobi/media/b70;->getFullScreenActivity()Landroid/app/Activity;

    move-result-object v6

    if-eqz v6, :cond_5

    iget v6, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-eqz v6, :cond_4

    iget v6, v5, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-nez v6, :cond_5

    .line 27
    :cond_4
    new-instance v6, Lcom/inmobi/media/vo;

    iget-object v7, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    invoke-direct {v6, v0, v7}, Lcom/inmobi/media/vo;-><init>(Landroid/widget/FrameLayout;Lcom/inmobi/media/am;)V

    .line 28
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 29
    sget-object v7, Lcom/inmobi/media/nm;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 30
    new-instance v10, Lcom/inmobi/media/zo;

    invoke-direct {v10, v6, v4, v5, v3}, Lcom/inmobi/media/zo;-><init>(Lcom/inmobi/media/vo;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 37
    :cond_5
    :try_start_1
    const-string v0, "width"

    iget v3, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 38
    const-string v0, "height"

    iget v3, v5, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_0
    move-exception v0

    .line 40
    :try_start_2
    iget-object v3, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v3, :cond_6

    sget-object v4, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    const-string v5, "Error while creating max size Json."

    check-cast v3, Lcom/inmobi/media/bm;

    invoke-virtual {v3, v4, v5, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 42
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_7

    sget-object v3, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v3, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 44
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v3, "Unexpected error"

    const-string v4, "getMaxSize"

    invoke-virtual {v1, p1, v3, v4}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_7

    .line 46
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 47
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SDK encountered unexpected error in handling getMaxSize() request from creative; "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 48
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    :cond_7
    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p1
.end method

.method public final getOrientation(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "getOrientation called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-static {}, Lcom/inmobi/media/ie;->g()B

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 3
    const-string p1, "0"

    return-object p1

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    const-string p1, "90"

    return-object p1

    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    const-string p1, "180"

    return-object p1

    :cond_3
    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    const-string p1, "270"

    return-object p1

    :cond_4
    const-string p1, "-1"

    return-object p1
.end method

.method public final getOrientationProperties(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 2
    :cond_0
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getOrientationProperties()Lcom/inmobi/media/yz;

    move-result-object p1

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/yz;->d:Ljava/lang/String;

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getOrientationProperties called: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p1
.end method

.method public final getPlacementType(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "getPlacementType called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget p1, p0, Lcom/inmobi/media/cp;->b:I

    const/4 v0, 0x1

    if-ne v0, p1, :cond_1

    const-string p1, "interstitial"

    return-object p1

    :cond_1
    const-string p1, "inline"

    return-object p1
.end method

.method public final getPlatform(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "getPlatform. Platform:android"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    const-string p1, "android"

    return-object p1
.end method

.method public final getPlatformVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getPlatformVersion. Version:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object p1
.end method

.method public final getPlaybackState(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 2
    new-instance v0, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 3
    sget-object v1, Lcom/inmobi/media/nm;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 4
    new-instance v4, Lcom/inmobi/media/ap;

    const/4 v7, 0x0

    invoke-direct {v4, p0, v0, p1, v7}, Lcom/inmobi/media/ap;-><init>(Lcom/inmobi/media/cp;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/concurrent/CountDownLatch;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 14
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1

    invoke-virtual {p1, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 16
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v2, "getPlaybackState timed out waiting on main thread"

    invoke-virtual {p1, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    :cond_0
    iget-object p1, v0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Lorg/json/JSONObject;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v7
.end method

.method public final getRenderableAdIndexes(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "getRenderableAdIndexes is called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_2

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Found a null instance of ad render view!"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_1
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p1

    .line 6
    :cond_2
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getRenderableAdIndexes()Lorg/json/JSONArray;

    move-result-object p1

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_3

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "renderableAdIndexes called:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_3
    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p1
.end method

.method public final getSafeArea(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getSafeArea()Lorg/json/JSONObject;

    move-result-object p1

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getSafeArea called:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 3
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getScreenSize(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "Message:Width x Height : "

    .line 1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 3
    :try_start_0
    const-string v2, "width"

    invoke-static {}, Lcom/inmobi/media/ie;->h()Lcom/inmobi/media/ke;

    move-result-object v3

    .line 4
    iget v3, v3, Lcom/inmobi/media/ke;->a:I

    .line 5
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 6
    const-string v2, "height"

    invoke-static {}, Lcom/inmobi/media/ie;->h()Lcom/inmobi/media/ke;

    move-result-object v3

    .line 7
    iget v3, v3, Lcom/inmobi/media/ke;->b:I

    .line 8
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 9
    iget-object v2, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v2, :cond_0

    .line 10
    sget-object v3, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 11
    invoke-static {}, Lcom/inmobi/media/ie;->h()Lcom/inmobi/media/ke;

    move-result-object v4

    .line 12
    iget v4, v4, Lcom/inmobi/media/ke;->a:I

    .line 13
    invoke-static {}, Lcom/inmobi/media/ie;->h()Lcom/inmobi/media/ke;

    move-result-object v5

    .line 14
    iget v5, v5, Lcom/inmobi/media/ke;->b:I

    .line 15
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "x"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 16
    check-cast v2, Lcom/inmobi/media/bm;

    invoke-virtual {v2, v3, v0}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 23
    iget-object v2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v3, "Unexpected error"

    const-string v4, "getScreenSize"

    invoke-virtual {v2, p1, v3, v4}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    .line 25
    sget-object v2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 26
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SDK encountered unexpected error while getting screen dimensions; "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 27
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    :catch_1
    :cond_0
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getScreenSize called:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object p1
.end method

.method public final getSdkVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "getSdkVersion called. Version:11.5.0"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    const-string p1, "11.5.0"

    return-object p1
.end method

.method public final getShowTimeStamp(Ljava/lang/String;)J
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "getShowTimeStamp is called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_2

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Found a null instance of ad render view!"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0

    .line 6
    :cond_2
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getShowTimeStamp()J

    move-result-wide v0

    .line 7
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    sget-object v2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getShowTimeStamp is "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-wide v0
.end method

.method public final getState(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getViewState()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getState called:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object p1
.end method

.method public final getVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "getVersion called. Version:2.0"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    const-string p1, "2.0"

    return-object p1
.end method

.method public final impressionFired(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "impressionFired is called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->E()V

    return-void
.end method

.method public final incentCompleted(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "incentCompleted called. IncentData:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->x()V

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getRenderViewTelemetry()Lcom/inmobi/media/l70;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4
    invoke-virtual {v0}, Lcom/inmobi/media/l70;->a()Ljava/util/Map;

    move-result-object v1

    .line 5
    const-string v2, "RewardReceived"

    invoke-static {v2, v1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    :cond_1
    const-string v1, "SDK encountered unexpected error in handling onUserInteraction() signal from creative; "

    const/16 v2, 0x97b

    const-string v3, "incentCompleted"

    const-string v4, "Unexpected error"

    if-nez p2, :cond_3

    .line 6
    :try_start_0
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p2}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object p2

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p2, v5, v0}, Lcom/inmobi/media/d70;->a(Ljava/util/HashMap;Lcom/inmobi/media/l70;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 8
    iget-object v5, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5, p1, v4, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_2

    .line 9
    invoke-virtual {v0, v2}, Lcom/inmobi/media/l70;->a(S)V

    .line 12
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_7

    .line 13
    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 14
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 15
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 24
    :cond_3
    :try_start_1
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 25
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 26
    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    .line 28
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v7, Ljava/lang/String;

    .line 29
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 30
    invoke-virtual {p2, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    .line 33
    :cond_4
    :try_start_2
    iget-object v5, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v5

    invoke-virtual {v5, p2, v0}, Lcom/inmobi/media/d70;->a(Ljava/util/HashMap;Lcom/inmobi/media/l70;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-void

    :catch_1
    move-exception p2

    .line 35
    :try_start_3
    iget-object v5, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5, p1, v4, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_5

    .line 36
    invoke-virtual {v0, v2}, Lcom/inmobi/media/l70;->a(S)V

    .line 39
    :cond_5
    iget-object v5, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v5, :cond_7

    .line 40
    sget-object v6, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 41
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 42
    check-cast v5, Lcom/inmobi/media/bm;

    invoke-virtual {v5, v6, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    .line 49
    :catch_2
    :try_start_4
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p2}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object p2

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p2, v5, v0}, Lcom/inmobi/media/d70;->a(Ljava/util/HashMap;Lcom/inmobi/media/l70;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_1

    :catch_3
    move-exception p2

    .line 51
    iget-object v5, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v5, p1, v4, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_6

    .line 52
    invoke-virtual {v0, v2}, Lcom/inmobi/media/l70;->a(S)V

    .line 55
    :cond_6
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_7

    .line 56
    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 57
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 58
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_7
    :goto_1
    return-void
.end method

.method public final isBackButtonDisabled(Ljava/lang/String;)Z
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "isBackButtonDisabled called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 3
    :cond_1
    iget-boolean p1, p1, Lcom/inmobi/media/b70;->M:Z

    return p1
.end method

.method public final isDeviceMuted(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "isDeviceMuted called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "JavaScript called: isDeviceMuted()"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 p1, 0x0

    .line 9
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getMediaProcessor()Lcom/inmobi/media/jt;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    iget-object v0, v0, Lcom/inmobi/media/jt;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    .line 11
    const-string v1, "MraidMediaProcessor"

    const-string v2, "isVolumeMuted"

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    :cond_2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v0, :cond_3

    goto :goto_0

    .line 13
    :cond_3
    const-string v1, "audio"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    .line 143
    :try_start_1
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/media/AudioManager;

    if-nez v1, :cond_4

    move-object v0, v2

    :cond_4
    check-cast v0, Landroid/media/AudioManager;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v2, v0

    :catchall_0
    if-eqz v2, :cond_5

    .line 144
    :try_start_2
    invoke-virtual {v2}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v1, 0x2

    if-eq v1, v0, :cond_5

    const/4 p1, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 145
    iget-object v1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v1, :cond_5

    .line 146
    sget-object v2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 147
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SDK encountered unexpected error in checking if device is muted; "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 148
    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    :cond_5
    :goto_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final isHeadphonePlugged(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "isHeadphonePlugged called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "JavaScript called: isHeadphonePlugged()"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_1
    :try_start_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getMediaProcessor()Lcom/inmobi/media/jt;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/inmobi/media/jt;->b()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 11
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    .line 12
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 13
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in checking if headphones are plugged-in; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 14
    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 p1, 0x0

    .line 19
    :goto_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final isViewable(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 2
    iget-object p1, p1, Lcom/inmobi/media/b70;->K:Lcom/inmobi/media/sl0;

    sget-object v0, Lcom/inmobi/media/sl0;->c:Lcom/inmobi/media/sl0;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final loadAd(Ljava/lang/String;I)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "loadAd is called with index - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_2

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Found a null instance of ad render view!"

    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    .line 6
    :cond_2
    invoke-virtual {p1, p2}, Lcom/inmobi/media/b70;->b(I)V

    return-void
.end method

.method public final loadWebView(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "loadWebView called with html: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    const/4 v0, 0x1

    const-string v1, ""

    const-string v2, "loadWebView"

    const-string v3, "errorCode"

    const-string v4, "id"

    if-eqz p1, :cond_3

    .line 3
    iget-boolean p1, p1, Lcom/inmobi/media/b70;->R0:Z

    if-ne p1, v0, :cond_3

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object p3, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "loadWebView called on unloaded ad"

    invoke-virtual {p1, p3, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez p2, :cond_2

    move-object p2, v1

    .line 6
    :cond_2
    sget-object p3, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 p3, 0x6c

    .line 7
    invoke-static {v4, p2, v3, p3}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 1690
    invoke-virtual {p1, p2, v2}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 1696
    :cond_3
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getPlacementType()B

    move-result p1

    if-ne p1, v0, :cond_8

    if-eqz p2, :cond_7

    .line 1704
    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_1

    :cond_4
    if-eqz p3, :cond_6

    .line 1711
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    .line 1712
    :cond_5
    sget-object p1, Lcom/inmobi/media/pf;->e:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/hs;

    .line 1713
    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p3}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1755
    iget-object p1, p1, Lcom/inmobi/media/hs;->a:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1756
    :cond_6
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 1757
    sget-object p3, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 p3, 0x12d

    .line 1758
    invoke-static {v4, p2, v3, p3}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 3463
    invoke-virtual {p1, p2, v2}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 3464
    :cond_7
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 3465
    sget-object p2, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 p2, 0x12e

    .line 3466
    invoke-static {v4, v1, v3, p2}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 5164
    invoke-virtual {p1, p2, v2}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 5165
    :cond_8
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_9

    sget-object p3, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "sibling creation not allowed for inline placement type"

    invoke-virtual {p1, p3, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 5166
    :cond_9
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez p2, :cond_a

    move-object p2, v1

    .line 5167
    :cond_a
    sget-object p3, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 p3, 0x138

    .line 5168
    invoke-static {v4, p2, v3, p3}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 6859
    invoke-virtual {p1, p2, v2}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method public final log(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Log called. Message:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 3
    sget-object v0, Lcom/inmobi/media/b70;->i1:Lcom/inmobi/media/h60;

    .line 4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    sget-object v1, Lcom/inmobi/media/b70;->l1:Lcom/inmobi/media/x5;

    .line 6
    sget-object v2, Lcom/inmobi/media/h60;->a:[Lkotlin/reflect/KProperty;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v1, v0, v2}, Lcom/inmobi/media/x5;->getValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/inmobi/media/d70;->a(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final logTelemetryEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-nez p2, :cond_0

    if-eqz p1, :cond_2

    .line 2
    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p3, "eventType is null"

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 5
    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "logTelemetryEvent is called: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 7
    iget-object p1, p1, Lcom/inmobi/media/b70;->f0:Lcom/inmobi/media/l70;

    if-eqz p1, :cond_2

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/l70;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final onAudioStateChanged(Ljava/lang/String;I)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAudioStateChanged is called: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    sget-object p1, Lcom/inmobi/media/k6;->b:Lcom/inmobi/media/j6;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    sget-object p1, Lcom/inmobi/media/k6;->c:Landroid/util/SparseArray;

    .line 4
    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/k6;

    if-nez p1, :cond_1

    sget-object p1, Lcom/inmobi/media/k6;->d:Lcom/inmobi/media/k6;

    .line 5
    :cond_1
    sget-object p2, Lcom/inmobi/media/k6;->d:Lcom/inmobi/media/k6;

    if-eq p1, p2, :cond_2

    .line 6
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p2}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/inmobi/media/d70;->a(Lcom/inmobi/media/k6;)V

    :cond_2
    return-void
.end method

.method public final onOrientationChange(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, ">>> onOrientationChange() >>> This API is deprecated!"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final onUserAudioMuteInteraction(Ljava/lang/String;Z)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAudioMuteInteraction is called: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/inmobi/media/d70;->a(Z)V

    return-void
.end method

.method public final onUserInteraction(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "onUserInteraction called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->a()Z

    move-result v0

    const-string v1, "onUserInteraction"

    if-nez v0, :cond_1

    .line 3
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1, v1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;)V

    return-void

    .line 6
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    sget-object v2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onUserInteraction called. Params:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-string v0, "SDK encountered unexpected error in handling onUserInteraction() signal from creative; "

    const-string v2, "Unexpected error"

    if-nez p2, :cond_3

    .line 9
    :try_start_0
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p2, v3}, Lcom/inmobi/media/b70;->a(Ljava/util/HashMap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 11
    iget-object v3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v3, p1, v2, v1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_5

    .line 13
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 14
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 15
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 23
    :cond_3
    :try_start_1
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 24
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 25
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 27
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v5, Ljava/lang/String;

    .line 28
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 29
    invoke-virtual {p2, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_0

    .line 32
    :cond_4
    :try_start_2
    iget-object v3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v3, p2}, Lcom/inmobi/media/b70;->a(Ljava/util/HashMap;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-void

    :catch_1
    move-exception p2

    .line 34
    :try_start_3
    iget-object v3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v3, p1, v2, v1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    iget-object v3, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v3, :cond_5

    .line 36
    sget-object v4, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 37
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 38
    check-cast v3, Lcom/inmobi/media/bm;

    invoke-virtual {v3, v4, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    .line 45
    :catch_2
    :try_start_4
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p2, v3}, Lcom/inmobi/media/b70;->a(Ljava/util/HashMap;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_1

    :catch_3
    move-exception p2

    .line 47
    iget-object v3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v3, p1, v2, v1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_5

    .line 49
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 50
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 51
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_5
    :goto_1
    return-void
.end method

.method public final open(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "InMobi|SafeDK: Execution> Lcom/inmobi/media/cp;->open(Ljava/lang/String;Ljava/lang/String;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.inmobi"

    invoke-virtual/range {p0 .. p2}, Lcom/inmobi/media/cp;->safedk_cp_open_60b52bf2930f7fa025455b03bbe48b5c(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.inmobi"

    iget-object v4, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string p0, "mraid.open"

    invoke-static {v0, p1, p2, v4, p0}, Lcom/safedk/android/analytics/brandsafety/BrandSafetyUtils;->onMraidOpen(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public final openEmbedded(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "InMobi|SafeDK: Execution> Lcom/inmobi/media/cp;->openEmbedded(Ljava/lang/String;Ljava/lang/String;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.inmobi"

    invoke-virtual/range {p0 .. p2}, Lcom/inmobi/media/cp;->safedk_cp_openEmbedded_0ffcb36abec5e107aed3d1ca86085d75(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.inmobi"

    iget-object v4, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string p0, "imraid.openEmbedded"

    invoke-static {v0, p1, p2, v4, p0}, Lcom/safedk/android/analytics/brandsafety/BrandSafetyUtils;->onMraidOpen(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public final openExternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "InMobi|SafeDK: Execution> Lcom/inmobi/media/cp;->openExternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.inmobi"

    invoke-virtual/range {p0 .. p3}, Lcom/inmobi/media/cp;->safedk_cp_openExternal_0189210b7fcefc9f33839b661debf333(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.inmobi"

    iget-object v4, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string p0, "imraid.openExternal"

    invoke-static {v0, p1, p2, v4, p0}, Lcom/safedk/android/analytics/brandsafety/BrandSafetyUtils;->onMraidOpen(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public final openInlineInstaller(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "openInlineInstaller called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 3
    iget-boolean v1, v0, Lcom/inmobi/media/b70;->R0:Z

    if-eqz v1, :cond_2

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p3, "openInlineInstaller called on unloaded ad"

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    :cond_2
    if-nez p3, :cond_3

    .line 7
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->a()Z

    move-result p3

    if-nez p3, :cond_3

    .line 8
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string p2, "openInlineInstaller"

    invoke-virtual {p1, p2}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;)V

    return-void

    .line 11
    :cond_3
    iget-object p3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p3}, Lcom/inmobi/media/b70;->u()V

    .line 13
    new-instance p3, Lcom/inmobi/media/cp$$ExternalSyntheticLambda12;

    invoke-direct {p3, p0, p1, p4, p2}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda12;-><init>(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p3}, Lcom/inmobi/media/wd0;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final openWithoutTracker(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "InMobi|SafeDK: Execution> Lcom/inmobi/media/cp;->openWithoutTracker(Ljava/lang/String;Ljava/lang/String;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.inmobi"

    invoke-virtual/range {p0 .. p2}, Lcom/inmobi/media/cp;->safedk_cp_openWithoutTracker_0c0881bb31e2c03f6007a1b7b5fd4c56(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "com.inmobi"

    iget-object v4, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string p0, "imraid.openWithoutTracker"

    invoke-static {v0, p1, p2, v4, p0}, Lcom/safedk/android/analytics/brandsafety/BrandSafetyUtils;->onMraidOpen(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public final ping(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "ping called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string v0, "ping"

    if-eqz p2, :cond_b

    .line 1816
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-gt v4, v1, :cond_6

    if-nez v5, :cond_1

    move v6, v4

    goto :goto_1

    :cond_1
    move v6, v1

    .line 1821
    :goto_1
    invoke-virtual {p2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x20

    .line 1822
    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v6

    if-gtz v6, :cond_2

    move v6, v2

    goto :goto_2

    :cond_2
    move v6, v3

    :goto_2
    if-nez v5, :cond_4

    if-nez v6, :cond_3

    move v5, v2

    goto :goto_0

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    if-nez v6, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_6
    :goto_3
    add-int/2addr v1, v2

    .line 3652
    invoke-virtual {p2, v4, v1}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    .line 3653
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3654
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_7

    goto :goto_4

    :cond_7
    invoke-static {p2}, Landroid/webkit/URLUtil;->isValidUrl(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_4

    .line 3658
    :cond_8
    iget-object v1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v1, :cond_9

    sget-object v3, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "JavaScript called ping() URL: >>> "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " <<<"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3660
    :cond_9
    :try_start_0
    sget-object v1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    iget-object v1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    .line 3661
    invoke-static {p2, p3, v1}, Lcom/inmobi/media/s9;->a(Ljava/lang/String;ZLcom/inmobi/media/am;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 3662
    iget-object p3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v1, "Unexpected error"

    invoke-virtual {p3, p1, v1, v0}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3663
    const-string p1, "InMobi"

    const-string p3, "Failed to fire ping; SDK encountered unexpected error"

    invoke-static {v2, p1, p3}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 3668
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_a

    .line 3669
    sget-object p3, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 3670
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SDK encountered unexpected error in handling ping() request from creative; "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 3671
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, p3, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    return-void

    .line 3672
    :cond_b
    :goto_4
    iget-object p3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid URL:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p1, p2, v0}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final pingInWebView(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "openInWebView called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const-string v0, "pingInWebView"

    if-eqz p2, :cond_b

    .line 1811
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-gt v4, v1, :cond_6

    if-nez v5, :cond_1

    move v6, v4

    goto :goto_1

    :cond_1
    move v6, v1

    .line 1816
    :goto_1
    invoke-virtual {p2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x20

    .line 1817
    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v6

    if-gtz v6, :cond_2

    move v6, v2

    goto :goto_2

    :cond_2
    move v6, v3

    :goto_2
    if-nez v5, :cond_4

    if-nez v6, :cond_3

    move v5, v2

    goto :goto_0

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    if-nez v6, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_6
    :goto_3
    add-int/2addr v1, v2

    .line 3646
    invoke-virtual {p2, v4, v1}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    .line 3647
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3648
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_7

    goto :goto_4

    :cond_7
    invoke-static {p2}, Landroid/webkit/URLUtil;->isValidUrl(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_4

    .line 3652
    :cond_8
    iget-object v1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v1, :cond_9

    sget-object v3, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "JavaScript called pingInWebView() URL: >>> "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " <<<"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3654
    :cond_9
    :try_start_0
    sget-object v1, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    iget-object v1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    .line 3655
    sget-object v3, Lcom/inmobi/media/h20;->b:Lcom/inmobi/media/h20;

    new-instance v4, Lcom/inmobi/media/l9;

    const/4 v5, 0x0

    invoke-direct {v4, p2, p3, v1, v5}, Lcom/inmobi/media/l9;-><init>(Ljava/lang/String;ZLcom/inmobi/media/am;Lkotlin/coroutines/Continuation;)V

    invoke-static {v3, v4}, Lcom/inmobi/media/k20;->a(Lcom/inmobi/media/h20;Lkotlin/jvm/functions/Function1;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 3656
    iget-object p3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v1, "Unexpected error"

    invoke-virtual {p3, p1, v1, v0}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3657
    const-string p1, "InMobi"

    const-string p3, "Failed to fire ping; SDK encountered unexpected error"

    invoke-static {v2, p1, p3}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 3662
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_a

    .line 3663
    sget-object p3, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 3664
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SDK encountered unexpected error in handling pingInWebView() request from creative; "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 3665
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, p3, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    return-void

    .line 3666
    :cond_b
    :goto_4
    iget-object p3, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid URL:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p1, p2, v0}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final pingV2(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "pingV2 called with JSON: >>> "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " <<<"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0, p2}, Lcom/inmobi/media/b70;->g(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 5
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v1, "Unexpected error"

    const-string v2, "ping"

    invoke-virtual {v0, p1, v1, v2}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/b70;->a(Ljava/lang/Exception;)V

    .line 7
    const-string p1, "InMobi"

    const-string v0, "Failed to fire ping; SDK encountered unexpected error"

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 12
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    .line 13
    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 14
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SDK encountered unexpected error in handling ping() request from creative; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 15
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final playVideo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p2, :cond_9

    .line 1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-gt v3, v0, :cond_5

    if-nez v4, :cond_0

    move v5, v3

    goto :goto_1

    :cond_0
    move v5, v0

    .line 6
    :goto_1
    invoke-virtual {p2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x20

    .line 7
    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v5

    if-gtz v5, :cond_1

    move v5, v1

    goto :goto_2

    :cond_1
    move v5, v2

    :goto_2
    if-nez v4, :cond_3

    if-nez v5, :cond_2

    move v4, v1

    goto :goto_0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    if-nez v5, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_5
    :goto_3
    add-int/2addr v0, v1

    .line 1403
    invoke-virtual {p2, v3, v0}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    .line 1404
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1405
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_6

    goto :goto_4

    :cond_6
    const-string v0, "http"

    const/4 v1, 0x2

    const/4 v3, 0x0

    invoke-static {p2, v0, v2, v1, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1406
    const-string v0, "mp4"

    invoke-static {p2, v0, v2, v1, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "avi"

    invoke-static {p2, v0, v2, v1, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "m4v"

    invoke-static {p2, v0, v2, v1, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_4

    .line 1418
    :cond_7
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_8

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "JavaScript called: playVideo ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 1419
    :cond_8
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/inmobi/media/cp$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1, p2}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda7;-><init>(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1420
    :cond_9
    :goto_4
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v0, "Null or empty or invalid media playback URL supplied"

    const-string v1, "playVideo"

    invoke-virtual {p2, p1, v0, v1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final registerBackButtonPressedEventListener(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "registerBackButtonPressedEventListener called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 7
    :try_start_0
    invoke-virtual {v0, p1}, Lcom/inmobi/media/b70;->l(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 9
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    const-string v3, "registerBackButtonPressedEventListener"

    invoke-virtual {v1, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    .line 15
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 16
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in handling registerBackButtonPressedEventListener() request from creative; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 17
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final registerDeviceMuteEventListener(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "registerDeviceMuteEventListener called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-eqz p1, :cond_1

    .line 8
    :try_start_0
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getMediaProcessor()Lcom/inmobi/media/jt;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 9
    iget-object v1, v0, Lcom/inmobi/media/jt;->d:Lcom/inmobi/media/ms;

    if-nez v1, :cond_1

    .line 11
    new-instance v1, Lcom/inmobi/media/ms;

    new-instance v2, Lcom/inmobi/media/et;

    invoke-direct {v2, v0, p1}, Lcom/inmobi/media/et;-><init>(Lcom/inmobi/media/jt;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lcom/inmobi/media/ms;-><init>(Lcom/inmobi/media/ls;)V

    .line 12
    iput-object v1, v0, Lcom/inmobi/media/jt;->d:Lcom/inmobi/media/ms;

    .line 14
    invoke-virtual {v1}, Lcom/inmobi/media/ms;->b()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 15
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    const-string v3, "registerDeviceMuteEventListener"

    invoke-virtual {v1, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    .line 21
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 22
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in handling registerDeviceMuteEventListener() request from creative; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 23
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final registerDeviceVolumeChangeEventListener(Ljava/lang/String;)V
    .locals 6
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "registerDeviceVolumeChangeEventListener called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-eqz p1, :cond_2

    .line 8
    :try_start_0
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getMediaProcessor()Lcom/inmobi/media/jt;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 9
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_1

    goto :goto_0

    .line 10
    :cond_1
    iget-object v2, v0, Lcom/inmobi/media/jt;->e:Lcom/inmobi/media/ms;

    if-nez v2, :cond_2

    .line 11
    new-instance v2, Lcom/inmobi/media/ms;

    .line 12
    new-instance v3, Lcom/inmobi/media/gt;

    .line 15
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 16
    invoke-direct {v3, v0, p1, v1, v4}, Lcom/inmobi/media/gt;-><init>(Lcom/inmobi/media/jt;Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;)V

    .line 17
    invoke-direct {v2, v3}, Lcom/inmobi/media/ms;-><init>(Lcom/inmobi/media/ls;)V

    iput-object v2, v0, Lcom/inmobi/media/jt;->e:Lcom/inmobi/media/ms;

    .line 24
    invoke-virtual {v2}, Lcom/inmobi/media/ms;->b()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 25
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    const-string v3, "registerDeviceVolumeChangeEventListener"

    invoke-virtual {v1, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    .line 31
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 32
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in handling registerDeviceVolumeChangeEventListener() request from creative; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 33
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final registerHeadphonePluggedEventListener(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "registerHeadphonePluggedEventListener called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-eqz p1, :cond_1

    .line 8
    :try_start_0
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getMediaProcessor()Lcom/inmobi/media/jt;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 9
    iget-object v1, v0, Lcom/inmobi/media/jt;->f:Lcom/inmobi/media/ms;

    if-nez v1, :cond_1

    .line 11
    new-instance v1, Lcom/inmobi/media/ms;

    new-instance v2, Lcom/inmobi/media/dt;

    invoke-direct {v2, v0, p1}, Lcom/inmobi/media/dt;-><init>(Lcom/inmobi/media/jt;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Lcom/inmobi/media/ms;-><init>(Lcom/inmobi/media/ls;)V

    .line 12
    iput-object v1, v0, Lcom/inmobi/media/jt;->f:Lcom/inmobi/media/ms;

    .line 14
    invoke-virtual {v1}, Lcom/inmobi/media/ms;->b()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 15
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    const-string v3, "registerHeadphonePluggedEventListener"

    invoke-virtual {v1, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    .line 21
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 22
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in handling registerHeadphonePluggedEventListener() request from creative; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 23
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public safedk_cp_customExpand_0f2bd5796d3c64c5eaae97cdba38d0a0(Ljava/lang/String;Ljava/lang/String;IFZZ)V
    .locals 9
    .param p1, "p0"    # Ljava/lang/String;
    .param p2, "p1"    # Ljava/lang/String;
    .param p3, "p2"    # I
    .param p4, "p3"    # F
    .param p5, "p4"    # Z
    .param p6, "p5"    # Z
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p5, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p5, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p5, Lcom/inmobi/media/bm;

    const-string v1, "customExpand called"

    invoke-virtual {p5, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p5, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 3
    iget-boolean p5, p5, Lcom/inmobi/media/b70;->R0:Z

    if-eqz p5, :cond_1

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p3, "customExpand called on unloaded ad"

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 8
    :cond_1
    iget p5, p0, Lcom/inmobi/media/cp;->b:I

    const/4 v0, 0x1

    if-eq p5, v0, :cond_3

    .line 9
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "customExpand called in incorrect Ad type: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void

    :cond_3
    const-string p5, "customExpand"

    if-eqz p2, :cond_11

    .line 1503
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-gt v3, v1, :cond_9

    if-nez v4, :cond_4

    move v5, v3

    goto :goto_1

    :cond_4
    move v5, v1

    .line 1508
    :goto_1
    invoke-virtual {p2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x20

    .line 1509
    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v5

    if-gtz v5, :cond_5

    move v5, v0

    goto :goto_2

    :cond_5
    move v5, v2

    :goto_2
    if-nez v4, :cond_7

    if-nez v5, :cond_6

    move v4, v0

    goto :goto_0

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_7
    if-nez v5, :cond_8

    goto :goto_3

    :cond_8
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_9
    :goto_3
    add-int/2addr v1, v0

    .line 3020
    invoke-virtual {p2, v3, v1}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    .line 3021
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3022
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    goto/16 :goto_7

    :cond_a
    if-ltz p3, :cond_10

    .line 3026
    invoke-static {}, Lcom/inmobi/media/qe;->values()[Lcom/inmobi/media/qe;

    move-result-object v1

    array-length v1, v1

    if-lt p3, v1, :cond_b

    goto :goto_6

    :cond_b
    const/4 v1, 0x0

    cmpg-float v1, p4, v1

    if-ltz v1, :cond_f

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p4, v1

    if-lez v1, :cond_c

    goto :goto_5

    .line 3036
    :cond_c
    iget-object p5, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p5}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object p5

    .line 3037
    iget-object v2, p5, Lcom/inmobi/media/cq;->f:Lcom/inmobi/media/hq;

    if-eqz v2, :cond_d

    .line 3038
    new-instance v1, Lcom/inmobi/media/gq;

    .line 3040
    invoke-static {p2}, Lcom/inmobi/media/xp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 3041
    iget-object p5, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p5}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object p5

    .line 3042
    iget v4, p5, Lcom/inmobi/media/cq;->i:I

    add-int/2addr v4, v0

    .line 3043
    iput v4, p5, Lcom/inmobi/media/cq;->i:I

    .line 3044
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 3045
    invoke-direct/range {v1 .. v6}, Lcom/inmobi/media/gq;-><init>(Lcom/inmobi/media/hq;Ljava/lang/String;IJ)V

    goto :goto_4

    :cond_d
    const/4 v1, 0x0

    :goto_4
    move-object v8, v1

    if-eqz v8, :cond_e

    .line 3046
    const-string p5, "IN_CUSTOM"

    iput-object p5, v8, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 3047
    :cond_e
    iget-object p5, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p5}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object p5

    .line 3048
    sget-object v0, Lcom/inmobi/media/up;->d:Lcom/inmobi/media/up;

    const/16 v1, 0x1f48

    .line 3050
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 3051
    invoke-virtual {p5, v0, v8, v1}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move v7, p6

    .line 3057
    invoke-virtual/range {v2 .. v8}, Lcom/inmobi/media/cp;->a(Ljava/lang/String;Ljava/lang/String;IFZLcom/inmobi/media/gq;)V

    return-void

    :cond_f
    :goto_5
    move-object v2, p0

    move-object v3, p1

    .line 3058
    iget-object p1, v2, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string p2, "Invalid screenPercentage"

    invoke-virtual {p1, v3, p2, p5}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    :goto_6
    move-object v2, p0

    move-object v3, p1

    .line 3059
    iget-object p1, v2, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string p2, "Invalid inputType"

    invoke-virtual {p1, v3, p2, p5}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_11
    :goto_7
    move-object v2, p0

    move-object v3, p1

    move v5, p3

    .line 3060
    iget-object p1, v2, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Invalid "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v3, p2, p5}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public safedk_cp_openEmbedded_0ffcb36abec5e107aed3d1ca86085d75(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "p0"    # Ljava/lang/String;
    .param p2, "p1"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "openEmbedded called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->a()Z

    move-result v0

    .line 6
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez v0, :cond_1

    .line 7
    const-string p1, "openEmbedded"

    invoke-virtual {v1, p1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;)V

    return-void

    .line 8
    :cond_1
    iget-boolean v0, v1, Lcom/inmobi/media/b70;->R0:Z

    if-eqz v0, :cond_3

    .line 9
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "openEmbedded called on unloaded ad"

    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void

    .line 12
    :cond_3
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->u()V

    .line 13
    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p2}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda3;-><init>(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/inmobi/media/wd0;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public safedk_cp_openExternal_0189210b7fcefc9f33839b661debf333(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p1, "p0"    # Ljava/lang/String;
    .param p2, "p1"    # Ljava/lang/String;
    .param p3, "p2"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "open External"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 3
    iget-boolean v1, v0, Lcom/inmobi/media/b70;->R0:Z

    if-eqz v1, :cond_2

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p3, "open called on unloaded ad"

    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    .line 7
    :cond_2
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->a()Z

    move-result v0

    .line 11
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez v0, :cond_3

    .line 12
    const-string p1, "openExternal"

    invoke-virtual {v1, p1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;)V

    return-void

    .line 15
    :cond_3
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->u()V

    .line 16
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_4

    .line 17
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 18
    invoke-static {p2}, Lcom/inmobi/media/xp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "openExternal called with url: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " , schema: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", fallback - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 19
    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    :cond_4
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    .line 26
    iget-object v2, v0, Lcom/inmobi/media/cq;->f:Lcom/inmobi/media/hq;

    const/4 v0, 0x0

    if-eqz v2, :cond_5

    .line 27
    new-instance v1, Lcom/inmobi/media/gq;

    .line 29
    invoke-static {p2}, Lcom/inmobi/media/xp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 30
    iget-object v4, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v4}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v4

    .line 31
    iget v5, v4, Lcom/inmobi/media/cq;->i:I

    add-int/lit8 v5, v5, 0x1

    .line 32
    iput v5, v4, Lcom/inmobi/media/cq;->i:I

    move v4, v5

    .line 33
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 34
    invoke-direct/range {v1 .. v6}, Lcom/inmobi/media/gq;-><init>(Lcom/inmobi/media/hq;Ljava/lang/String;IJ)V

    goto :goto_0

    :cond_5
    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_6

    .line 35
    const-string v2, "EX_NATIVE"

    iput-object v2, v1, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    .line 36
    :cond_6
    iget-object v2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v2}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v2

    .line 37
    sget-object v3, Lcom/inmobi/media/up;->d:Lcom/inmobi/media/up;

    .line 38
    invoke-virtual {v2, v3, v1, v0}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;)V

    .line 39
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/r7;->getLandingPageHandler()Lcom/inmobi/media/cq;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/inmobi/media/cq;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)V

    return-void
.end method

.method public safedk_cp_openWithoutTracker_0c0881bb31e2c03f6007a1b7b5fd4c56(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "p0"    # Ljava/lang/String;
    .param p2, "p1"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "openWithoutTracker called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->a()Z

    move-result v0

    .line 6
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez v0, :cond_1

    .line 7
    const-string p1, "openWithoutTracker"

    invoke-virtual {v1, p1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;)V

    return-void

    .line 8
    :cond_1
    iget-boolean v0, v1, Lcom/inmobi/media/b70;->R0:Z

    if-eqz v0, :cond_3

    .line 9
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "openWithoutTracker called on unloaded ad"

    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void

    .line 12
    :cond_3
    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p1, p2}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda14;-><init>(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/inmobi/media/wd0;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public safedk_cp_open_60b52bf2930f7fa025455b03bbe48b5c(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "p0"    # Ljava/lang/String;
    .param p2, "p1"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "open called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->a()Z

    move-result v0

    .line 6
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez v0, :cond_1

    .line 7
    const-string p1, "open"

    invoke-virtual {v1, p1}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;)V

    return-void

    .line 8
    :cond_1
    iget-boolean v0, v1, Lcom/inmobi/media/b70;->R0:Z

    if-eqz v0, :cond_3

    .line 9
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "open called on unloaded ad"

    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void

    .line 12
    :cond_3
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->u()V

    .line 13
    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0, p1, p2}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda19;-><init>(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/inmobi/media/wd0;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final saveBlob(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "saveBlob is called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 3
    iget-object v0, p1, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    .line 4
    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "saveBlob"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz p2, :cond_2

    .line 6
    iget-object v0, p1, Lcom/inmobi/media/b70;->l0:Lcom/inmobi/media/x7;

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getImpressionId()Ljava/lang/String;

    move-result-object p1

    check-cast v0, Lcom/inmobi/media/r3;

    invoke-virtual {v0, p2, p1}, Lcom/inmobi/media/r3;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final sendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendMessage called with message: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    const-string v0, ""

    const-string v1, "sendMessage"

    const-string v2, "errorCode"

    const-string v3, "id"

    if-eqz p1, :cond_3

    .line 3
    iget-boolean p1, p1, Lcom/inmobi/media/b70;->R0:Z

    const/4 v4, 0x1

    if-ne p1, v4, :cond_3

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object p3, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v4, "sendMessage called on unloaded ad"

    invoke-virtual {p1, p3, v4}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez p2, :cond_2

    move-object p2, v0

    .line 6
    :cond_2
    sget-object p3, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 p3, 0x6c

    .line 7
    invoke-static {v3, p2, v2, p3}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 1796
    invoke-virtual {p1, p2, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    :cond_3
    if-eqz p2, :cond_7

    .line 1802
    invoke-static {p2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_1

    :cond_4
    if-eqz p3, :cond_6

    .line 1809
    invoke-static {p3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_0

    .line 1810
    :cond_5
    sget-object p1, Lcom/inmobi/media/pf;->e:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/hs;

    .line 1811
    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, p2, p3}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda13;-><init>(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1853
    iget-object p1, p1, Lcom/inmobi/media/hs;->a:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1854
    :cond_6
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 1855
    sget-object p3, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 p3, 0x12d

    .line 1856
    invoke-static {v3, p2, v2, p3}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 3659
    invoke-virtual {p1, p2, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 3660
    :cond_7
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez p2, :cond_8

    move-object p2, v0

    .line 3661
    :cond_8
    sget-object p3, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 p3, 0x12e

    .line 3662
    invoke-static {v3, p2, v2, p3}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 5458
    invoke-virtual {p1, p2, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method public final setAdContext(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setAdContext is called "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_1

    .line 5
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Found a null instance of ad render view!"

    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 8
    :cond_1
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->getAdPodHandler()Lcom/inmobi/media/c2;

    move-result-object p1

    if-eqz p1, :cond_2

    check-cast p1, Lcom/inmobi/media/r3;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/r3;->d(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final setOrientationProperties(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setOrientationProperties called: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    sget-object p1, Lcom/inmobi/media/pf;->a:Lkotlin/Lazy;

    .line 3
    sget-object p1, Lcom/inmobi/media/pf;->e:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/hs;

    .line 4
    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda9;-><init>(Lcom/inmobi/media/cp;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    iget-object p1, p1, Lcom/inmobi/media/hs;->a:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final showAd(Ljava/lang/String;I)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "showAd is called with index "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_2

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Found a null instance of ad render view!"

    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void

    .line 6
    :cond_2
    invoke-virtual {p1, p2}, Lcom/inmobi/media/b70;->c(I)V

    return-void
.end method

.method public final showAlert(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "showAlert: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final showWebView(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "showEndCard called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    const-string v0, ""

    const-string v1, "showWebView"

    const-string v2, "errorCode"

    const-string v3, "id"

    if-eqz p1, :cond_3

    .line 3
    iget-boolean p1, p1, Lcom/inmobi/media/b70;->R0:Z

    const/4 v4, 0x1

    if-ne p1, v4, :cond_3

    .line 4
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object v4, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v5, "showWebView called on unloaded ad"

    invoke-virtual {p1, v4, v5}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez p2, :cond_2

    move-object p2, v0

    .line 6
    :cond_2
    sget-object v0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 v0, 0x6c

    .line 7
    invoke-static {v3, p2, v2, v0}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 1744
    invoke-virtual {p1, p2, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    :cond_3
    if-eqz p2, :cond_5

    .line 1750
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 1751
    :cond_4
    sget-object p1, Lcom/inmobi/media/pf;->e:Lkotlin/Lazy;

    invoke-interface {p1}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/hs;

    .line 1752
    new-instance v0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda5;-><init>(Lcom/inmobi/media/cp;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1794
    iget-object p1, p1, Lcom/inmobi/media/hs;->a:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1795
    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    if-nez p2, :cond_6

    move-object p2, v0

    .line 1796
    :cond_6
    sget-object v0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 v0, 0x12e

    .line 1797
    invoke-static {v3, p2, v2, v0}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 3541
    invoke-virtual {p1, p2, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method public final storePicture(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object p2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "storePicture is deprecated and no-op. "

    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final submitAdReport(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "submitAdReport called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v0, "1"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    invoke-virtual {p1, p2, p4, p3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public final supports(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Checking support for: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/b70;->n(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Message:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " support: "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, p2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object p1
.end method

.method public final timeSinceShow(Ljava/lang/String;)J
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "timeSinceShow is called"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_2

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Found a null instance of ad render view!"

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-wide/16 v0, 0x0

    return-wide v0

    .line 6
    :cond_2
    invoke-virtual {p1}, Lcom/inmobi/media/b70;->W()J

    move-result-wide v0

    return-wide v0
.end method

.method public final unload(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "unload called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/cp;->a()Lcom/inmobi/media/b70;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 4
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->G()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 6
    const-string v2, "Unexpected error"

    const-string v3, "unload"

    invoke-virtual {v0, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    const-string p1, "InMobi"

    const-string v0, "Failed to unload ad; SDK encountered an unexpected error"

    const/4 v2, 0x1

    invoke-static {v2, p1, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 12
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    .line 13
    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 14
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered an expected error in handling the unload() request from creative; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 15
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public final unregisterBackButtonPressedEventListener(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "unregisterBackButtonPressedEventListener called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 7
    :try_start_0
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->Y()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 9
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    const-string v3, "unregisterBackButtonPressedEventListener"

    invoke-virtual {v1, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    .line 15
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 16
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in handling unregisterBackButtonPressedEventListener() request from creative; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 17
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final unregisterDeviceMuteEventListener(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "unregisterDeviceMuteEventListener called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "Unregister device mute event listener ..."

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getMediaProcessor()Lcom/inmobi/media/jt;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 9
    iget-object v1, v0, Lcom/inmobi/media/jt;->d:Lcom/inmobi/media/ms;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/inmobi/media/ms;->a()V

    :cond_2
    const/4 v1, 0x0

    .line 10
    iput-object v1, v0, Lcom/inmobi/media/jt;->d:Lcom/inmobi/media/ms;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 11
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    const-string v3, "unRegisterDeviceMuteEventListener"

    invoke-virtual {v1, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    .line 17
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 18
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in handling unregisterDeviceMuteEventListener() request from creative; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 19
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final unregisterDeviceVolumeChangeEventListener(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "unregisterDeviceVolumeChangeEventListener called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "Unregister device volume change listener ..."

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getMediaProcessor()Lcom/inmobi/media/jt;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 9
    iget-object v1, v0, Lcom/inmobi/media/jt;->e:Lcom/inmobi/media/ms;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/inmobi/media/ms;->a()V

    :cond_2
    const/4 v1, 0x0

    .line 10
    iput-object v1, v0, Lcom/inmobi/media/jt;->e:Lcom/inmobi/media/ms;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 11
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    const-string v3, "unregisterDeviceVolumeChangeEventListener"

    invoke-virtual {v1, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    .line 17
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 18
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in handling unregisterDeviceVolumeChangeEventListener() request from creative; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 19
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final unregisterHeadphonePluggedEventListener(Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "unregisterHeadphonePluggedEventListener called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "Unregister headphone plugged event listener ..."

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getMediaProcessor()Lcom/inmobi/media/jt;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 9
    iget-object v1, v0, Lcom/inmobi/media/jt;->f:Lcom/inmobi/media/ms;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/inmobi/media/ms;->a()V

    :cond_2
    const/4 v1, 0x0

    .line 10
    iput-object v1, v0, Lcom/inmobi/media/jt;->f:Lcom/inmobi/media/ms;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 11
    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    const-string v2, "Unexpected error"

    const-string v3, "unregisterHeadphonePluggedEventListener"

    invoke-virtual {v1, p1, v2, v3}, Lcom/inmobi/media/b70;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_3

    .line 17
    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    .line 18
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SDK encountered unexpected error in handling unregisterHeadphonePluggedEventListener() request from creative; "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 19
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final updateVideoPosition(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    sget-object v0, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateVideoPosition is called with position - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    sget-object p1, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    .line 4
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 5
    const-string v0, "errorMsg"

    const-string v1, "Invalid position"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 6
    const-string v0, "command"

    const-string v1, "updateVideoPlayerPosition"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 7
    const-string v0, "params"

    const-string v1, "null"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "VideoCommandError"

    if-eqz p2, :cond_4

    const/4 v2, 0x0

    .line 8
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 9
    const-class v3, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    .line 10
    invoke-static {v0, v3, v2, v2}, Lcom/inmobi/media/to;->a(Lorg/json/JSONObject;Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 11
    check-cast v0, Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;

    if-eqz v0, :cond_2

    .line 12
    sget-object v3, Lcom/inmobi/media/nm;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 13
    new-instance v6, Lcom/inmobi/media/bp;

    invoke-direct {v6, p0, v0, p2, v2}, Lcom/inmobi/media/bp;-><init>(Lcom/inmobi/media/cp;Lcom/inmobi/media/videoPlayer/model/VideoViewPosition;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    move-object v2, p2

    goto :goto_1

    .line 20
    :cond_2
    :goto_0
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 22
    sget-object v0, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 24
    invoke-virtual {p2, p1, v1}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 25
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p2, v0

    .line 32
    iget-object v0, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 34
    sget-object v3, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 35
    invoke-virtual {v0, p1, v1}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 39
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_3

    sget-object v2, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v3, "Error while creating position Json."

    invoke-virtual {v0, v2, v3, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_3
    :goto_1
    if-nez v2, :cond_5

    .line 42
    :cond_4
    iget-object p2, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    .line 44
    sget-object v0, Lcom/inmobi/media/sj;->b:Lcom/inmobi/media/sj;

    .line 45
    invoke-virtual {p2, p1, v1}, Lcom/inmobi/media/b70;->a(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 46
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :cond_5
    return-void
.end method

.method public final useCustomClose(Ljava/lang/String;Z)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "useCustomClose called:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/inmobi/media/cp;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/inmobi/media/cp$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p2, p1}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda4;-><init>(Lcom/inmobi/media/cp;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final zoom(Ljava/lang/String;I)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/cp;->c:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/dp;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "zoom is called "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    new-instance p1, Lcom/inmobi/media/cp$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0, p2}, Lcom/inmobi/media/cp$$ExternalSyntheticLambda6;-><init>(Lcom/inmobi/media/cp;I)V

    invoke-static {p1}, Lcom/inmobi/media/wd0;->a(Ljava/lang/Runnable;)V

    return-void
.end method
