.class public final Lcom/inmobi/media/sh0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lcom/inmobi/media/sh0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/sh0;

    invoke-direct {v0}, Lcom/inmobi/media/sh0;-><init>()V

    sput-object v0, Lcom/inmobi/media/sh0;->a:Lcom/inmobi/media/sh0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lcom/inmobi/media/e0;Ljava/util/List;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p4, Lcom/inmobi/media/rh0;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lcom/inmobi/media/rh0;

    iget v1, v0, Lcom/inmobi/media/rh0;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/rh0;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/rh0;

    invoke-direct {v0, p0, p4}, Lcom/inmobi/media/rh0;-><init>(Lcom/inmobi/media/sh0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p4, v0, Lcom/inmobi/media/rh0;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/inmobi/media/rh0;->d:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lcom/inmobi/media/rh0;->a:Lcom/inmobi/media/xg0;

    :try_start_0
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/inmobi/media/dh0; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    new-instance p4, Lcom/inmobi/media/xg0;

    .line 3
    iget-object v2, p2, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 4
    invoke-direct {p4, v2}, Lcom/inmobi/media/xg0;-><init>(Lcom/inmobi/media/n0;)V

    .line 5
    new-instance v4, Lcom/inmobi/media/ph0;

    .line 6
    iget-object v5, p2, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 7
    iget-object v5, v5, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 8
    iget-object v5, v5, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 9
    invoke-virtual {v5}, Lcom/inmobi/media/core/config/models/AdConfig;->getVastVideo()Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;

    move-result-object v5

    .line 10
    iget-object p2, p2, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 11
    iget-object p2, p2, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    .line 12
    invoke-direct {v4, v5, p4, p2}, Lcom/inmobi/media/ph0;-><init>(Lcom/inmobi/media/core/config/models/AdConfig$VastVideoConfig;Lcom/inmobi/media/xg0;Lcom/inmobi/media/bm;)V

    .line 13
    :try_start_1
    const-string p2, "VastParseStart"

    .line 14
    invoke-static {v2}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object v2

    .line 15
    invoke-static {p2, v2}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 16
    iput-object p4, v0, Lcom/inmobi/media/rh0;->a:Lcom/inmobi/media/xg0;

    iput v3, v0, Lcom/inmobi/media/rh0;->d:I

    invoke-virtual {v4, p1, p3, v0}, Lcom/inmobi/media/ph0;->a(Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catch Lcom/inmobi/media/dh0; {:try_start_1 .. :try_end_1} :catch_1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    move-object v6, p4

    move-object p4, p1

    move-object p1, v6

    .line 17
    :goto_1
    :try_start_2
    move-object p2, p4

    check-cast p2, Lcom/inmobi/media/ah0;

    .line 18
    const-string p2, "VastParseSuccess"

    .line 19
    iget-object p3, p1, Lcom/inmobi/media/xg0;->a:Lcom/inmobi/media/n0;

    .line 20
    invoke-static {p3}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p3

    .line 21
    invoke-static {p2, p3}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V
    :try_end_2
    .catch Lcom/inmobi/media/dh0; {:try_start_2 .. :try_end_2} :catch_0

    return-object p4

    :goto_2
    move-object p4, p1

    goto :goto_3

    :catch_1
    move-exception p1

    move-object p2, p1

    .line 22
    :goto_3
    iget-short p1, p2, Lcom/inmobi/media/dh0;->a:S

    .line 23
    iget-object p3, p4, Lcom/inmobi/media/xg0;->a:Lcom/inmobi/media/n0;

    .line 24
    invoke-static {p3}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p3

    .line 25
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    const-string p4, "errorCode"

    invoke-interface {p3, p4, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    const-string p1, "VastParseFailure"

    invoke-static {p1, p3}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 28
    throw p2
.end method
