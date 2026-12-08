.class public abstract Lcom/inmobi/media/uc;
.super Lcom/inmobi/media/k1;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/o90;


# instance fields
.field public final h:Lcom/inmobi/media/u3;

.field public final i:Lcom/inmobi/media/vt;

.field public final j:Lcom/inmobi/media/ot;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/vt;Lcom/inmobi/media/ot;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/inmobi/media/k1;-><init>(Lcom/inmobi/media/u3;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/uc;->h:Lcom/inmobi/media/u3;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/uc;->i:Lcom/inmobi/media/vt;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/uc;->j:Lcom/inmobi/media/ot;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    return-void
.end method

.method public final a(Lcom/inmobi/ads/InMobiAdRequestStatus;)V
    .locals 9

    .line 35
    iget-object v0, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 36
    const-string v1, "transitionToLoadDroppedState 2007"

    const-string v2, "AUM-CreatedState"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    :cond_0
    new-instance v3, Lcom/inmobi/media/lq;

    .line 41
    iget-object v6, p0, Lcom/inmobi/media/uc;->h:Lcom/inmobi/media/u3;

    .line 42
    iget-object v7, p0, Lcom/inmobi/media/uc;->i:Lcom/inmobi/media/vt;

    .line 43
    iget-object v8, p0, Lcom/inmobi/media/uc;->j:Lcom/inmobi/media/ot;

    const/16 v4, 0x7d7

    move-object v5, p1

    .line 44
    invoke-direct/range {v3 .. v8}, Lcom/inmobi/media/lq;-><init>(SLcom/inmobi/ads/InMobiAdRequestStatus;Lcom/inmobi/media/u3;Lcom/inmobi/ads/controllers/PublisherCallbacks;Lcom/inmobi/media/h;)V

    .line 52
    iget-object p1, p0, Lcom/inmobi/media/uc;->j:Lcom/inmobi/media/ot;

    invoke-virtual {p1, v3, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method

.method public final a([B)V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    const-string v1, "AUM-CreatedState"

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 2
    new-instance v3, Ljava/lang/String;

    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "load called: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/k1;->f:Lcom/inmobi/media/i1;

    .line 4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, v0, Lcom/inmobi/media/i1;->a:J

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/k1;->g:Lcom/inmobi/media/s1;

    .line 7
    iget-object v3, v0, Lcom/inmobi/media/s1;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 8
    new-instance v6, Lcom/inmobi/media/l1;

    invoke-direct {v6, v0, v2}, Lcom/inmobi/media/l1;-><init>(Lcom/inmobi/media/s1;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 9
    invoke-virtual {p0}, Lcom/inmobi/media/uc;->b()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 10
    iget-object p1, p0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_2

    .line 11
    const-string v0, "Missing Dependencies"

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void

    .line 16
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/uc;->h:Lcom/inmobi/media/u3;

    iget-object v1, p0, Lcom/inmobi/media/uc;->j:Lcom/inmobi/media/ot;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    new-instance v5, Lcom/inmobi/media/jq;

    invoke-direct {v5, v0, v1}, Lcom/inmobi/media/jq;-><init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/h;)V

    .line 18
    move-object v0, p0

    check-cast v0, Lcom/inmobi/media/hu;

    .line 19
    iget-object v1, v0, Lcom/inmobi/media/k1;->e:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_4

    .line 20
    const-string v2, "AUM-NativeCreatedState"

    const-string v3, "transitionToLoadResponseState"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    :cond_4
    new-instance v2, Lcom/inmobi/media/bv;

    .line 23
    iget-object v4, v0, Lcom/inmobi/media/hu;->k:Lcom/inmobi/media/u3;

    .line 25
    iget-object v6, v0, Lcom/inmobi/media/hu;->l:Lcom/inmobi/media/vt;

    .line 26
    iget-object v7, v0, Lcom/inmobi/media/hu;->m:Lcom/inmobi/media/ot;

    move-object v3, p1

    .line 27
    invoke-direct/range {v2 .. v7}, Lcom/inmobi/media/bv;-><init>([BLcom/inmobi/media/u3;Lcom/inmobi/media/y3;Lcom/inmobi/media/vt;Lcom/inmobi/media/ot;)V

    .line 34
    iget-object p1, v0, Lcom/inmobi/media/hu;->m:Lcom/inmobi/media/ot;

    invoke-virtual {p1, v2, v0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method

.method public final b()Z
    .locals 2

    .line 1
    :try_start_0
    const-class v0, Lcom/squareup/picasso/Picasso;

    invoke-static {v0}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v0

    .line 2
    invoke-interface {v0}, Lkotlin/reflect/KClass;->getSimpleName()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 3
    :try_start_1
    const-class v0, Landroidx/browser/customtabs/CustomTabsClient;

    invoke-static {v0}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v0

    .line 4
    invoke-interface {v0}, Lkotlin/reflect/KClass;->getSimpleName()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 5
    :catch_0
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v1, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->MISSING_REQUIRED_DEPENDENCIES:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v1}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    .line 6
    invoke-virtual {p0, v0}, Lcom/inmobi/media/uc;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    const/4 v0, 0x1

    return v0

    :catch_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public final c()V
    .locals 0

    return-void
.end method
