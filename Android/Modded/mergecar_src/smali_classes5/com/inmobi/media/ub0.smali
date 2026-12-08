.class public final Lcom/inmobi/media/ub0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lcom/inmobi/media/ub0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/inmobi/media/ub0;

    invoke-direct {v0}, Lcom/inmobi/media/ub0;-><init>()V

    sput-object v0, Lcom/inmobi/media/ub0;->a:Lcom/inmobi/media/ub0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/z70;)Ljava/lang/Object;
    .locals 8

    .line 62
    :try_start_0
    sget-object v0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {}, Lcom/inmobi/media/r4;->a()Lcom/inmobi/media/g4;

    move-result-object v0

    const/4 v1, 0x0

    .line 63
    invoke-static {p1, v0, v1, v1}, Lcom/inmobi/media/qc0;->a(Ljava/lang/String;Lcom/inmobi/media/g4;ZZ)Lorg/json/JSONObject;

    move-result-object v0

    .line 64
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 65
    invoke-static {p1, v0}, Lcom/inmobi/media/hc0;->a(Ljava/lang/String;[B)[B

    move-result-object v0

    .line 66
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    new-instance v1, Lcom/inmobi/media/ay;

    .line 70
    const-string v2, "X-IM-Bundle-Id"

    invoke-static {v2, p1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    .line 71
    invoke-static {p1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v3

    .line 74
    new-instance v5, Lcom/inmobi/media/c8;

    invoke-direct {v5, v0}, Lcom/inmobi/media/c8;-><init>([B)V

    const/16 v7, 0x24

    const/4 v4, 0x0

    move-object v2, p0

    move-object v6, p2

    .line 75
    invoke-direct/range {v1 .. v7}, Lcom/inmobi/media/ay;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Lcom/inmobi/media/t70;Lcom/inmobi/media/z70;I)V

    .line 76
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 80
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Synapse handshake request build failed: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 81
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :catch_1
    move-exception v0

    move-object p0, v0

    .line 82
    throw p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lcom/inmobi/media/z70;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 7

    const-string v0, "Synapse handshake non-2xx response: "

    const-string v1, "Synapse handshake network-layer failure: "

    const-string v2, "Synapse handshake status code: "

    instance-of v3, p3, Lcom/inmobi/media/tb0;

    if-eqz v3, :cond_0

    move-object v3, p3

    check-cast v3, Lcom/inmobi/media/tb0;

    iget v4, v3, Lcom/inmobi/media/tb0;->c:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lcom/inmobi/media/tb0;->c:I

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/inmobi/media/tb0;

    invoke-direct {v3, p0, p3}, Lcom/inmobi/media/tb0;-><init>(Lcom/inmobi/media/ub0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p3, v3, Lcom/inmobi/media/tb0;->a:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    .line 1
    iget v5, v3, Lcom/inmobi/media/tb0;->c:I

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    :try_start_0
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto/16 :goto_4

    :catch_1
    move-exception p1

    goto/16 :goto_5

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    sget-object p3, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p3, :cond_a

    .line 3
    invoke-virtual {p3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_3

    goto/16 :goto_6

    .line 8
    :cond_3
    invoke-static {p1, p3, p2}, Lcom/inmobi/media/ub0;->a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/z70;)Ljava/lang/Object;

    move-result-object p1

    .line 9
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p2

    if-nez p2, :cond_9

    check-cast p1, Lcom/inmobi/media/ay;

    .line 10
    :try_start_1
    sget-object p2, Lcom/inmobi/media/wx;->c:Lkotlin/Lazy;

    invoke-interface {p2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/hm;

    .line 11
    iput v6, v3, Lcom/inmobi/media/tb0;->c:I

    .line 12
    iget-object p2, p2, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    .line 13
    invoke-virtual {p2, p1, v3}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v4, :cond_4

    return-object v4

    .line 14
    :cond_4
    :goto_1
    check-cast p3, Lcom/inmobi/media/dy;

    .line 31
    invoke-interface {p3}, Lcom/inmobi/media/dy;->a()I

    move-result p1

    .line 32
    invoke-interface {p3}, Lcom/inmobi/media/dy;->e()Ljava/lang/String;

    move-result-object p2

    .line 34
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    const v2, 0x8000

    const/16 v3, -0x8000

    if-eqz p2, :cond_6

    .line 36
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " ("

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 37
    new-instance p2, Lcom/inmobi/media/gb0;

    if-gt v3, p1, :cond_5

    if-ge p1, v2, :cond_5

    int-to-short p1, p1

    goto :goto_2

    :cond_5
    const/16 p1, 0x9e2

    :goto_2
    invoke-direct {p2, p1}, Lcom/inmobi/media/gb0;-><init>(S)V

    return-object p2

    :cond_6
    const/16 p2, 0xc8

    if-gt p2, p1, :cond_7

    const/16 p2, 0x12c

    if-ge p1, p2, :cond_7

    .line 48
    new-instance p1, Lcom/inmobi/media/hb0;

    invoke-interface {p3}, Lcom/inmobi/media/dy;->d()Lokio/ByteString;

    move-result-object p2

    invoke-virtual {p2}, Lokio/ByteString;->toByteArray()[B

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/inmobi/media/hb0;-><init>([B)V

    return-object p1

    .line 42
    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    new-instance p2, Lcom/inmobi/media/gb0;

    if-gt v3, p1, :cond_8

    if-ge p1, v2, :cond_8

    int-to-short p1, p1

    goto :goto_3

    :cond_8
    const/16 p1, 0x9e1

    :goto_3
    invoke-direct {p2, p1}, Lcom/inmobi/media/gb0;-><init>(S)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p2

    .line 52
    :goto_4
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Synapse handshake failed: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    new-instance p1, Lcom/inmobi/media/gb0;

    .line 54
    sget-object p2, Lcom/inmobi/media/ze;->b:Lcom/inmobi/media/xe;

    const/16 p2, 0xb3

    .line 55
    invoke-direct {p1, p2}, Lcom/inmobi/media/gb0;-><init>(S)V

    return-object p1

    .line 56
    :goto_5
    throw p1

    .line 57
    :cond_9
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Synapse handshake request build failed: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    new-instance p1, Lcom/inmobi/media/gb0;

    .line 59
    sget-object p2, Lcom/inmobi/media/ze;->b:Lcom/inmobi/media/xe;

    const/16 p2, 0xb7

    .line 60
    invoke-direct {p1, p2}, Lcom/inmobi/media/gb0;-><init>(S)V

    return-object p1

    .line 61
    :cond_a
    :goto_6
    new-instance p1, Lcom/inmobi/media/gb0;

    const/16 p2, 0x9e6

    invoke-direct {p1, p2}, Lcom/inmobi/media/gb0;-><init>(S)V

    return-object p1
.end method
