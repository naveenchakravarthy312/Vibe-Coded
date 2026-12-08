.class public final Lcom/inmobi/media/ch0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Lcom/inmobi/media/ch0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/ch0;

    invoke-direct {v0}, Lcom/inmobi/media/ch0;-><init>()V

    sput-object v0, Lcom/inmobi/media/ch0;->a:Lcom/inmobi/media/ch0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p2

    instance-of v1, v0, Lcom/inmobi/media/bh0;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/inmobi/media/bh0;

    iget v2, v1, Lcom/inmobi/media/bh0;->e:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lcom/inmobi/media/bh0;->e:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/inmobi/media/bh0;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcom/inmobi/media/bh0;-><init>(Lcom/inmobi/media/ch0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object v0, v1, Lcom/inmobi/media/bh0;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 1
    iget v4, v1, Lcom/inmobi/media/bh0;->e:I

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v4, :cond_3

    if-eq v4, v6, :cond_2

    if-ne v4, v5, :cond_1

    iget v4, v1, Lcom/inmobi/media/bh0;->a:I

    iget-object v7, v1, Lcom/inmobi/media/bh0;->b:Lcom/inmobi/media/yx;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v4, v1, Lcom/inmobi/media/bh0;->a:I

    iget-object v7, v1, Lcom/inmobi/media/bh0;->b:Lcom/inmobi/media/yx;

    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    invoke-static/range {p1 .. p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x4

    const/4 v12, 0x0

    const-string v8, " "

    const-string v9, "%20"

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    .line 45
    invoke-static {v14}, Lcom/inmobi/media/yg0;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 47
    new-instance v13, Lcom/inmobi/media/yx;

    const/16 v19, 0x0

    const/16 v20, 0x3e

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-direct/range {v13 .. v20}, Lcom/inmobi/media/yx;-><init>(Ljava/lang/String;Ljava/util/Map;Lcom/inmobi/media/ze0;Ljava/util/Map;Lcom/inmobi/media/z70;ZI)V

    const/4 v4, 0x0

    move-object v7, v13

    :cond_4
    :goto_1
    add-int/lit8 v0, v4, 0x1

    const/4 v8, 0x3

    if-ge v4, v8, :cond_8

    .line 48
    sget-object v4, Lcom/inmobi/media/wx;->c:Lkotlin/Lazy;

    invoke-interface {v4}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/hm;

    .line 49
    iput-object v7, v1, Lcom/inmobi/media/bh0;->b:Lcom/inmobi/media/yx;

    iput v0, v1, Lcom/inmobi/media/bh0;->a:I

    iput v6, v1, Lcom/inmobi/media/bh0;->e:I

    .line 50
    iget-object v4, v4, Lcom/inmobi/media/hm;->a:Lcom/inmobi/media/tb;

    .line 51
    invoke-virtual {v4, v7, v1}, Lcom/inmobi/media/tb;->a(Lcom/inmobi/media/cy;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_5

    goto :goto_3

    :cond_5
    move-object/from16 v21, v4

    move v4, v0

    move-object/from16 v0, v21

    .line 52
    :goto_2
    check-cast v0, Lcom/inmobi/media/dy;

    .line 61
    invoke-static {v0}, Lcom/inmobi/media/qg0;->a(Lcom/inmobi/media/dy;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 62
    sget-object v1, Lcom/inmobi/media/iy;->a:Lkotlin/ranges/IntRange;

    .line 63
    invoke-interface {v0}, Lcom/inmobi/media/dy;->d()Lokio/ByteString;

    move-result-object v0

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Lokio/ByteString;->string(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 64
    :cond_6
    sget-object v8, Lcom/inmobi/media/iy;->b:Lkotlin/ranges/IntRange;

    invoke-virtual {v8}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v9

    invoke-virtual {v8}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v8

    invoke-interface {v0}, Lcom/inmobi/media/dy;->a()I

    move-result v0

    if-gt v9, v0, :cond_7

    if-le v0, v8, :cond_8

    .line 65
    :cond_7
    iput-object v7, v1, Lcom/inmobi/media/bh0;->b:Lcom/inmobi/media/yx;

    iput v4, v1, Lcom/inmobi/media/bh0;->a:I

    iput v5, v1, Lcom/inmobi/media/bh0;->e:I

    const-wide/16 v8, 0x64

    invoke-static {v8, v9, v1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_4

    :goto_3
    return-object v3

    .line 68
    :cond_8
    new-instance v0, Lcom/inmobi/media/dh0;

    const/16 v1, 0x459

    invoke-direct {v0, v1}, Lcom/inmobi/media/dh0;-><init>(S)V

    throw v0

    .line 70
    :cond_9
    new-instance v0, Lcom/inmobi/media/dh0;

    const/16 v1, 0x45a

    invoke-direct {v0, v1}, Lcom/inmobi/media/dh0;-><init>(S)V

    throw v0
.end method
