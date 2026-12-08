.class public final Lcom/inmobi/media/ba0;
.super Lcom/inmobi/media/xf;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final c:Lcom/inmobi/media/st;

.field public final d:Ljava/lang/String;

.field public final e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/st;Lcom/inmobi/media/k3;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/inmobi/media/xf;-><init>(Lcom/inmobi/media/st;Lcom/inmobi/media/k3;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/ba0;->c:Lcom/inmobi/media/st;

    .line 3
    iget-object p2, p1, Lcom/inmobi/media/st;->b:Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

    .line 4
    invoke-virtual {p2}, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;->getAssetsObject()Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;

    move-result-object p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getMedia()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getType()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v0

    :goto_0
    iput-object p2, p0, Lcom/inmobi/media/ba0;->d:Ljava/lang/String;

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/st;->b:Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

    .line 6
    invoke-virtual {p1}, Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;->getAssetsObject()Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/inmobi/media/ads/network/inmobiJson/model/JsonAssetObject;->getMedia()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeMedia;->getImage()Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;

    move-result-object v0

    :cond_1
    iput-object v0, p0, Lcom/inmobi/media/ba0;->e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Exception;)Lcom/inmobi/media/dg;
    .locals 3

    .line 129
    iget-object v0, p0, Lcom/inmobi/media/ba0;->e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;->getRequired()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 130
    iget-object v0, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 131
    iget-object v0, v0, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 132
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 133
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 134
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Static Load Failure: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "StaticExperienceLoader"

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    :cond_0
    new-instance p1, Lcom/inmobi/media/ag;

    const/16 v0, 0x93a

    invoke-direct {p1, v0}, Lcom/inmobi/media/ag;-><init>(S)V

    return-object p1

    .line 137
    :cond_1
    new-instance p1, Lcom/inmobi/media/cg;

    invoke-direct {p1}, Lcom/inmobi/media/cg;-><init>()V

    return-object p1
.end method

.method public final a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p1, Lcom/inmobi/media/aa0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/aa0;

    iget v1, v0, Lcom/inmobi/media/aa0;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/aa0;->c:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/aa0;

    check-cast p1, Lkotlin/coroutines/jvm/internal/ContinuationImpl;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/aa0;-><init>(Lcom/inmobi/media/ba0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/aa0;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/inmobi/media/aa0;->c:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    const-string v5, "StaticExperienceLoader"

    const/4 v6, 0x0

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_5

    :catch_0
    move-exception p1

    goto/16 :goto_6

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 4
    iget-object p1, p1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 5
    iget-object p1, p1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_4

    .line 6
    iget-object v2, p0, Lcom/inmobi/media/ba0;->d:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "load called - mediaType: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v5, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_4
    iget-object p1, p0, Lcom/inmobi/media/ba0;->d:Ljava/lang/String;

    const-string v2, "static"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 9
    iget-object p1, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 10
    iget-object p1, p1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 11
    iget-object p1, p1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 12
    iget-object p1, p1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_5

    .line 13
    iget-object v0, p0, Lcom/inmobi/media/ba0;->d:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid Media Type - expected STATIC, got: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v5, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    :cond_5
    new-instance p1, Lcom/inmobi/media/cg;

    invoke-direct {p1}, Lcom/inmobi/media/cg;-><init>()V

    return-object p1

    .line 17
    :cond_6
    iget-object p1, p0, Lcom/inmobi/media/ba0;->e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;

    if-nez p1, :cond_8

    .line 18
    iget-object p1, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 19
    iget-object p1, p1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 20
    iget-object p1, p1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 21
    iget-object p1, p1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_7

    .line 22
    const-string v0, "Invalid Native Image - nativeImage is null"

    invoke-virtual {p1, v5, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    :cond_7
    new-instance p1, Lcom/inmobi/media/ag;

    const/16 v0, 0x939

    invoke-direct {p1, v0}, Lcom/inmobi/media/ag;-><init>(S)V

    return-object p1

    .line 26
    :cond_8
    iput v4, v0, Lcom/inmobi/media/aa0;->c:I

    .line 27
    iget-object p1, p0, Lcom/inmobi/media/ba0;->c:Lcom/inmobi/media/st;

    .line 28
    iget-object p1, p1, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 29
    iget-object p1, p1, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 30
    iget-object p1, p1, Lcom/inmobi/media/n0;->d:Lcom/inmobi/media/ads/network/common/model/MetaInfo;

    if-eqz p1, :cond_9

    .line 31
    invoke-virtual {p1}, Lcom/inmobi/media/ads/network/common/model/MetaInfo;->getOmsdkInfo()Lcom/inmobi/media/ads/network/common/model/OmSdkInfo;

    move-result-object p1

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lcom/inmobi/media/ads/network/common/model/OmSdkInfo;->getAdVerifications()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 51
    new-instance v2, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {p1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 52
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 53
    check-cast v4, Lcom/inmobi/media/ads/network/common/model/AdVerification;

    .line 54
    new-instance v7, Lcom/inmobi/media/qz;

    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/common/model/AdVerification;->getVendor()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/common/model/AdVerification;->getVerificationParams()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/common/model/AdVerification;->getJavascriptResource()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v8, v9, v4}, Lcom/inmobi/media/qz;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_9
    move-object v2, v6

    :cond_a
    if-nez v2, :cond_b

    .line 76
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    :cond_b
    invoke-virtual {p0, v2, v0}, Lcom/inmobi/media/xf;->a(Ljava/util/List;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne p1, v2, :cond_c

    goto :goto_2

    :cond_c
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_2
    if-ne p1, v1, :cond_d

    goto :goto_4

    .line 77
    :cond_d
    :goto_3
    new-instance p1, Lcom/inmobi/media/ja0;

    .line 78
    iget-object v2, p0, Lcom/inmobi/media/ba0;->e:Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;

    invoke-virtual {v2}, Lcom/inmobi/media/ads/network/inmobiJson/model/NativeImage;->getAssets()Ljava/util/List;

    move-result-object v2

    .line 79
    new-instance v4, Lcom/inmobi/media/pa0;

    iget-object v7, p0, Lcom/inmobi/media/ba0;->c:Lcom/inmobi/media/st;

    .line 80
    iget-object v7, v7, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 81
    iget-object v7, v7, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 82
    invoke-direct {v4, v7}, Lcom/inmobi/media/pa0;-><init>(Lcom/inmobi/media/n0;)V

    .line 83
    invoke-direct {p1, v2, v4}, Lcom/inmobi/media/ja0;-><init>(Ljava/util/List;Lcom/inmobi/media/pa0;)V

    .line 88
    iget-object v2, p0, Lcom/inmobi/media/ba0;->c:Lcom/inmobi/media/st;

    .line 89
    iget-object v2, v2, Lcom/inmobi/media/st;->g:Lkotlin/Lazy;

    .line 90
    invoke-interface {v2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/xs;

    .line 91
    :try_start_1
    iget-object v4, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 92
    iget-object v4, v4, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 93
    iget-object v4, v4, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 94
    iget-object v4, v4, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v4, :cond_e

    .line 95
    const-string v7, "load - loading static experience via MediaViewManager"

    invoke-virtual {v4, v5, v7}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    :cond_e
    iput v3, v0, Lcom/inmobi/media/aa0;->c:I

    invoke-virtual {v2, p1, v0}, Lcom/inmobi/media/xs;->a(Lcom/inmobi/media/zf;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_f

    :goto_4
    return-object v1

    .line 97
    :cond_f
    :goto_5
    check-cast p1, Lcom/inmobi/media/ads/nativeAd/MediaView;

    .line 121
    new-instance v0, Lcom/inmobi/media/bg;

    .line 122
    invoke-direct {v0, p1, v6}, Lcom/inmobi/media/bg;-><init>(Lcom/inmobi/media/ads/nativeAd/MediaView;Lcom/inmobi/media/ug0;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    .line 123
    :goto_6
    iget-object v0, p0, Lcom/inmobi/media/xf;->a:Lcom/inmobi/media/st;

    .line 124
    iget-object v0, v0, Lcom/inmobi/media/st;->a:Lcom/inmobi/media/e0;

    .line 125
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 126
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_10

    .line 127
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "load - exception during media view load: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    :cond_10
    invoke-virtual {p0, p1}, Lcom/inmobi/media/ba0;->a(Ljava/lang/Exception;)Lcom/inmobi/media/dg;

    move-result-object p1

    return-object p1
.end method
