.class public final Lcom/inmobi/media/gi0;
.super Lcom/inmobi/media/xf;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final c:Lcom/inmobi/media/st;

.field public final d:Ljava/lang/String;

.field public final e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

.field public final f:Lcom/inmobi/media/bl0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/st;Lcom/inmobi/media/k3;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/inmobi/media/xf;-><init>(Lcom/inmobi/media/st;Lcom/inmobi/media/k3;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/gi0;->c:Lcom/inmobi/media/st;

    .line 3
    iget-object p2, p1, Lcom/inmobi/media/st;->b:Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

    .line 4
    invoke-virtual {p2}, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;->getAssetsObject()Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;

    move-result-object p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getMedia()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v0

    :goto_0
    if-eqz p2, :cond_1

    .line 5
    invoke-virtual {p2}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getType()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v0

    :goto_1
    iput-object v1, p0, Lcom/inmobi/media/gi0;->d:Ljava/lang/String;

    if-eqz p2, :cond_2

    .line 6
    invoke-virtual {p2}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getVideo()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    move-result-object v0

    :cond_2
    iput-object v0, p0, Lcom/inmobi/media/gi0;->e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    .line 8
    new-instance p2, Lcom/inmobi/media/bl0;

    .line 9
    iget-object p1, p1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 10
    iget-object p1, p1, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 11
    invoke-direct {p2, p1}, Lcom/inmobi/media/bl0;-><init>(Lcom/inmobi/media/n0;)V

    iput-object p2, p0, Lcom/inmobi/media/gi0;->f:Lcom/inmobi/media/bl0;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Exception;Lcom/inmobi/media/ug0;)Lcom/inmobi/media/dg;
    .locals 2

    .line 413
    iget-object v0, p0, Lcom/inmobi/media/gi0;->e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;->getRequired()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 414
    iget-object p2, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 415
    iget-object p2, p2, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 416
    iget-object p2, p2, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 417
    iget-object p2, p2, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p2, :cond_1

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Media Load Failure: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VideoExperienceLoader"

    invoke-virtual {p2, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 423
    :cond_1
    iget-object p2, p0, Lcom/inmobi/media/gi0;->f:Lcom/inmobi/media/bl0;

    .line 424
    new-instance v0, Lcom/inmobi/media/ai0;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    const-string p1, ""

    :cond_2
    invoke-direct {v0, p1}, Lcom/inmobi/media/ai0;-><init>(Ljava/lang/String;)V

    .line 425
    invoke-virtual {p2, v0}, Lcom/inmobi/media/bl0;->a(Lcom/inmobi/media/ns;)V

    .line 428
    new-instance p1, Lcom/inmobi/media/ag;

    const/16 p2, 0x93a

    invoke-direct {p1, p2}, Lcom/inmobi/media/ag;-><init>(S)V

    return-object p1

    .line 430
    :cond_3
    new-instance p1, Lcom/inmobi/media/cg;

    invoke-direct {p1, p2}, Lcom/inmobi/media/cg;-><init>(Lcom/inmobi/media/ug0;)V

    return-object p1
.end method

.method public final a(Lcom/inmobi/media/ug0;Lcom/inmobi/media/aj0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p3, Lcom/inmobi/media/ei0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/inmobi/media/ei0;

    iget v1, v0, Lcom/inmobi/media/ei0;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/ei0;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/ei0;

    invoke-direct {v0, p0, p3}, Lcom/inmobi/media/ei0;-><init>(Lcom/inmobi/media/gi0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p3, v0, Lcom/inmobi/media/ei0;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 385
    iget v2, v0, Lcom/inmobi/media/ei0;->d:I

    const-string v3, "VideoExperienceLoader"

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p1, v0, Lcom/inmobi/media/ei0;->a:Lcom/inmobi/media/ug0;

    :try_start_0
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 389
    iget-object p3, p0, Lcom/inmobi/media/gi0;->c:Lcom/inmobi/media/st;

    .line 390
    iget-object p3, p3, Lcom/inmobi/media/st;->g:Lkotlin/Lazy;

    .line 391
    invoke-interface {p3}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/inmobi/media/xs;

    .line 392
    :try_start_1
    iget-object v2, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 393
    iget-object v2, v2, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 394
    iget-object v2, v2, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 395
    iget-object v2, v2, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v2, :cond_3

    .line 396
    const-string v5, "onPrepareExperienceModelSuccess - loading video experience"

    invoke-virtual {v2, v3, v5}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    :cond_3
    iput-object p1, v0, Lcom/inmobi/media/ei0;->a:Lcom/inmobi/media/ug0;

    iput v4, v0, Lcom/inmobi/media/ei0;->d:I

    invoke-virtual {p3, p2, v0}, Lcom/inmobi/media/xs;->a(Lcom/inmobi/media/zf;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_4

    return-object v1

    .line 398
    :cond_4
    :goto_1
    check-cast p3, Lcom/inmobi/media/ads/nativeAd/MediaView;

    .line 406
    new-instance p2, Lcom/inmobi/media/bg;

    invoke-direct {p2, p3, p1}, Lcom/inmobi/media/bg;-><init>(Lcom/inmobi/media/ads/nativeAd/MediaView;Lcom/inmobi/media/ug0;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p2

    :catch_0
    move-exception p2

    .line 407
    iget-object p3, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 408
    iget-object p3, p3, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 409
    iget-object p3, p3, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 410
    iget-object p3, p3, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p3, :cond_5

    .line 411
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onPrepareExperienceModelSuccess - exception during media load: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v3, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    :cond_5
    invoke-virtual {p0, p2, p1}, Lcom/inmobi/media/gi0;->a(Ljava/lang/Exception;Lcom/inmobi/media/ug0;)Lcom/inmobi/media/dg;

    move-result-object p1

    return-object p1
.end method

.method public final a(Ljava/lang/String;Ljava/util/ArrayList;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 7

    const-string v0, "parseVastTag - processing VAST tag with "

    instance-of v1, p3, Lcom/inmobi/media/fi0;

    if-eqz v1, :cond_0

    move-object v1, p3

    check-cast v1, Lcom/inmobi/media/fi0;

    iget v2, v1, Lcom/inmobi/media/fi0;->c:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/inmobi/media/fi0;->c:I

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/inmobi/media/fi0;

    invoke-direct {v1, p0, p3}, Lcom/inmobi/media/fi0;-><init>(Lcom/inmobi/media/gi0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p3, v1, Lcom/inmobi/media/fi0;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 370
    iget v3, v1, Lcom/inmobi/media/fi0;->c:I

    const-string v4, "VideoExperienceLoader"

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    if-ne v3, v5, :cond_1

    :try_start_0
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/inmobi/media/dh0; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 371
    :try_start_1
    iget-object p3, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 372
    iget-object p3, p3, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 373
    iget-object p3, p3, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 374
    iget-object p3, p3, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p3, :cond_3

    .line 375
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " error URLs"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v4, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    :cond_3
    sget-object p3, Lcom/inmobi/media/sh0;->a:Lcom/inmobi/media/sh0;

    iget-object v0, p0, Lcom/inmobi/media/gi0;->c:Lcom/inmobi/media/st;

    .line 377
    iget-object v0, v0, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 378
    iput v5, v1, Lcom/inmobi/media/fi0;->c:I

    invoke-virtual {p3, p1, v0, p2, v1}, Lcom/inmobi/media/sh0;->a(Ljava/lang/String;Lcom/inmobi/media/e0;Ljava/util/List;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v2, :cond_4

    return-object v2

    .line 379
    :cond_4
    :goto_1
    check-cast p3, Lcom/inmobi/media/ah0;
    :try_end_1
    .catch Lcom/inmobi/media/dh0; {:try_start_1 .. :try_end_1} :catch_0

    return-object p3

    :catch_0
    move-exception p1

    .line 380
    iget-object p2, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 381
    iget-object p2, p2, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 382
    iget-object p2, p2, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 383
    iget-object p2, p2, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p2, :cond_5

    .line 384
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "parseVastTag - VAST parse exception: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v4, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lcom/inmobi/media/di0;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/inmobi/media/di0;

    iget v3, v2, Lcom/inmobi/media/di0;->d:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/inmobi/media/di0;->d:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/inmobi/media/di0;

    check-cast v1, Lkotlin/coroutines/jvm/internal/ContinuationImpl;

    invoke-direct {v2, v0, v1}, Lcom/inmobi/media/di0;-><init>(Lcom/inmobi/media/gi0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v1, v2, Lcom/inmobi/media/di0;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 1
    iget v4, v2, Lcom/inmobi/media/di0;->d:I

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const-string v8, "VideoExperienceLoader"

    if-eqz v4, :cond_4

    if-eq v4, v7, :cond_3

    if-eq v4, v6, :cond_2

    if-ne v4, v5, :cond_1

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    return-object v1

    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    iget-object v4, v2, Lcom/inmobi/media/di0;->a:Lcom/inmobi/media/ah0;

    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_3
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_4
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 3
    iget-object v1, v1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 4
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 5
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_5

    .line 6
    iget-object v4, v0, Lcom/inmobi/media/gi0;->d:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "load called - mediaType: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v8, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_5
    iget-object v1, v0, Lcom/inmobi/media/gi0;->d:Ljava/lang/String;

    const-string v4, "video"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 9
    iget-object v1, v0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 10
    iget-object v1, v1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 11
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 12
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_6

    .line 13
    iget-object v2, v0, Lcom/inmobi/media/gi0;->d:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Invalid Media Type - expected VIDEO, got: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v8, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    :cond_6
    new-instance v1, Lcom/inmobi/media/cg;

    invoke-direct {v1}, Lcom/inmobi/media/cg;-><init>()V

    return-object v1

    .line 17
    :cond_7
    iget-object v1, v0, Lcom/inmobi/media/gi0;->e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    if-nez v1, :cond_9

    .line 18
    iget-object v1, v0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 19
    iget-object v1, v1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 20
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 21
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_8

    .line 22
    const-string v2, "Invalid Native Video - nativeVideo is null"

    invoke-virtual {v1, v8, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    :cond_8
    new-instance v1, Lcom/inmobi/media/ag;

    const/16 v2, 0x939

    invoke-direct {v1, v2}, Lcom/inmobi/media/ag;-><init>(S)V

    return-object v1

    .line 26
    :cond_9
    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;->getTrackers()Ljava/util/List;

    move-result-object v1

    const-string v4, "error"

    invoke-static {v4, v1}, Lcom/inmobi/media/ub;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v1

    .line 27
    iget-object v4, v0, Lcom/inmobi/media/gi0;->e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;->getVastTag()Ljava/lang/String;

    move-result-object v4

    iput v7, v2, Lcom/inmobi/media/di0;->d:I

    invoke-virtual {v0, v4, v1, v2}, Lcom/inmobi/media/gi0;->a(Ljava/lang/String;Ljava/util/ArrayList;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_a

    goto/16 :goto_8

    :cond_a
    :goto_1
    move-object v4, v1

    check-cast v4, Lcom/inmobi/media/ah0;

    if-nez v4, :cond_e

    .line 28
    iget-object v1, v0, Lcom/inmobi/media/gi0;->e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;->getRequired()Z

    move-result v1

    goto :goto_2

    :cond_b
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_d

    .line 29
    iget-object v1, v0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 30
    iget-object v1, v1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 31
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 32
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_c

    .line 33
    const-string v2, "Vast Parse Failure - Video Required"

    invoke-virtual {v1, v8, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    :cond_c
    new-instance v1, Lcom/inmobi/media/ag;

    const/16 v2, 0x938

    invoke-direct {v1, v2}, Lcom/inmobi/media/ag;-><init>(S)V

    return-object v1

    .line 36
    :cond_d
    new-instance v1, Lcom/inmobi/media/cg;

    invoke-direct {v1}, Lcom/inmobi/media/cg;-><init>()V

    return-object v1

    .line 37
    :cond_e
    iget-object v1, v0, Lcom/inmobi/media/gi0;->c:Lcom/inmobi/media/st;

    .line 38
    iget-object v7, v4, Lcom/inmobi/media/ah0;->d:Ljava/lang/String;

    .line 39
    iget-object v8, v4, Lcom/inmobi/media/ah0;->c:Ljava/util/List;

    .line 40
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 41
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_f
    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_10

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/inmobi/media/kx;

    .line 42
    iget-object v11, v11, Lcom/inmobi/media/kx;->b:Ljava/lang/String;

    .line 43
    const-string v12, "click"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_f

    .line 76
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 77
    :cond_10
    new-instance v8, Lcom/inmobi/media/vg0;

    invoke-direct {v8, v7, v9}, Lcom/inmobi/media/vg0;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 78
    iput-object v8, v1, Lcom/inmobi/media/st;->e:Lcom/inmobi/media/vg0;

    .line 79
    iget-object v1, v4, Lcom/inmobi/media/ah0;->c:Ljava/util/List;

    .line 80
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 89
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    instance-of v9, v8, Lcom/inmobi/media/qz;

    if-eqz v9, :cond_11

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 90
    :cond_12
    iput-object v4, v2, Lcom/inmobi/media/di0;->a:Lcom/inmobi/media/ah0;

    iput v6, v2, Lcom/inmobi/media/di0;->d:I

    invoke-virtual {v0, v7, v2}, Lcom/inmobi/media/xf;->a(Ljava/util/List;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_13

    goto/16 :goto_8

    .line 91
    :cond_13
    :goto_5
    iget-object v1, v4, Lcom/inmobi/media/ah0;->a:Ljava/lang/String;

    .line 92
    iget-object v6, v4, Lcom/inmobi/media/ah0;->b:Ljava/lang/String;

    .line 93
    iget-object v7, v4, Lcom/inmobi/media/ah0;->e:Ljava/lang/String;

    .line 94
    invoke-static {v7}, Lcom/inmobi/media/th0;->a(Ljava/lang/String;)I

    move-result v7

    .line 95
    iget-object v8, v4, Lcom/inmobi/media/ah0;->c:Ljava/util/List;

    .line 96
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 97
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_14
    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_15

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcom/inmobi/media/kx;

    .line 98
    instance-of v11, v11, Lcom/inmobi/media/qz;

    if-nez v11, :cond_14

    .line 263
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 264
    :cond_15
    new-instance v8, Lcom/inmobi/media/ug0;

    invoke-direct {v8, v1, v6, v7, v9}, Lcom/inmobi/media/ug0;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/ArrayList;)V

    .line 271
    new-instance v10, Lcom/inmobi/media/aj0;

    .line 272
    iget-object v11, v4, Lcom/inmobi/media/ah0;->e:Ljava/lang/String;

    .line 273
    iget-object v12, v4, Lcom/inmobi/media/ah0;->f:Ljava/util/List;

    .line 274
    iget-object v13, v4, Lcom/inmobi/media/ah0;->g:Ljava/util/List;

    .line 275
    iget-object v1, v0, Lcom/inmobi/media/gi0;->c:Lcom/inmobi/media/st;

    .line 276
    iget-object v1, v1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 277
    iget-object v1, v1, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 278
    iget-object v1, v1, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 279
    iget-object v1, v1, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 280
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig;->getVastVideo()Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;

    move-result-object v14

    .line 281
    iget-object v1, v0, Lcom/inmobi/media/gi0;->e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;->getExperience()Lcom/inmobi/media/ads/network/inmobiJson/model/VideoExperience;

    move-result-object v1

    .line 282
    iget-object v4, v0, Lcom/inmobi/media/gi0;->c:Lcom/inmobi/media/st;

    .line 283
    iget-object v4, v4, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 284
    iget-object v4, v4, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 285
    iget-object v4, v4, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 286
    iget-object v6, v4, Lcom/inmobi/media/v3;->a:Lcom/inmobi/media/t20;

    .line 287
    iget-object v4, v4, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 288
    invoke-virtual {v4}, Lcom/inmobi/media/core/config/models/AdConfig;->getNative()Lcom/inmobi/media/core/config/models/AdConfig$NativeConfig;

    move-result-object v4

    .line 289
    new-instance v15, Lcom/inmobi/media/bk0;

    .line 290
    iget-boolean v6, v6, Lcom/inmobi/media/t20;->g:Z

    .line 291
    invoke-direct {v15, v6, v1, v4}, Lcom/inmobi/media/bk0;-><init>(ZLcom/inmobi/media/ads/network/inmobiJson/model/VideoExperience;Lcom/inmobi/media/core/config/models/AdConfig$NativeConfig;)V

    .line 292
    iget-object v1, v0, Lcom/inmobi/media/gi0;->c:Lcom/inmobi/media/st;

    .line 293
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 344
    new-instance v4, Lcom/inmobi/media/wh0;

    .line 345
    iget-object v6, v1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 346
    iget-object v6, v6, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 347
    iget-object v6, v6, Lcom/inmobi/media/u3;->d:Lcom/inmobi/media/i1;

    .line 348
    iget-object v1, v1, Lcom/inmobi/media/st;->b:Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

    .line 349
    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;->getAssetsObject()Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;

    move-result-object v1

    const/4 v7, 0x0

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getMedia()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;

    move-result-object v1

    goto :goto_7

    :cond_16
    move-object v1, v7

    :goto_7
    if-eqz v1, :cond_17

    .line 350
    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getVideo()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;

    move-result-object v1

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeVideo;->getTrackers()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_18

    :cond_17
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    .line 351
    :cond_18
    new-instance v9, Lcom/inmobi/media/rk0;

    invoke-direct {v9, v1}, Lcom/inmobi/media/rk0;-><init>(Ljava/util/List;)V

    .line 352
    invoke-direct {v4, v8, v6, v9}, Lcom/inmobi/media/wh0;-><init>(Lcom/inmobi/media/ug0;Lcom/inmobi/media/i1;Lcom/inmobi/media/rk0;)V

    .line 353
    iget-object v1, v0, Lcom/inmobi/media/gi0;->f:Lcom/inmobi/media/bl0;

    .line 354
    new-instance v6, Lcom/inmobi/media/ra;

    iget-object v9, v0, Lcom/inmobi/media/gi0;->c:Lcom/inmobi/media/st;

    .line 355
    iget-object v9, v9, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 356
    iget-object v9, v9, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 357
    invoke-direct {v6, v9}, Lcom/inmobi/media/ra;-><init>(Lcom/inmobi/media/n0;)V

    move-object/from16 v17, v1

    move-object/from16 v16, v4

    move-object/from16 v18, v6

    .line 358
    invoke-direct/range {v10 .. v18}, Lcom/inmobi/media/aj0;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/List;Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;Lcom/inmobi/media/bk0;Lcom/inmobi/media/wh0;Lcom/inmobi/media/bl0;Lcom/inmobi/media/ra;)V

    .line 369
    iput-object v7, v2, Lcom/inmobi/media/di0;->a:Lcom/inmobi/media/ah0;

    iput v5, v2, Lcom/inmobi/media/di0;->d:I

    invoke-virtual {v0, v8, v10, v2}, Lcom/inmobi/media/gi0;->a(Lcom/inmobi/media/ug0;Lcom/inmobi/media/aj0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_19

    :goto_8
    return-object v3

    :cond_19
    return-object v1
.end method
