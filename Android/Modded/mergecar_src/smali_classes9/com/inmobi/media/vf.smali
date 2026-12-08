.class public final Lcom/inmobi/media/vf;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Landroidx/media3/common/Player;

.field public final b:Lkotlinx/coroutines/CoroutineScope;

.field public final c:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final d:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public e:Lkotlinx/coroutines/Job;

.field public f:Lkotlinx/coroutines/Job;

.field public g:I

.field public h:[Z

.field public final i:[I

.field public final j:[Lcom/inmobi/media/bi0;

.field public final k:J

.field public final l:J


# direct methods
.method public constructor <init>(Landroidx/media3/exoplayer/ExoPlayer;Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;Lkotlinx/coroutines/CoroutineScope;JLkotlinx/coroutines/flow/MutableSharedFlow;Lcom/inmobi/media/videoPlayer/model/TrackPercentage;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/vf;->a:Landroidx/media3/common/Player;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/vf;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 6
    iput-object p6, p0, Lcom/inmobi/media/vf;->c:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 9
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p3, 0x0

    invoke-direct {p1, p3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/inmobi/media/vf;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p1, -0x1

    .line 12
    iput p1, p0, Lcom/inmobi/media/vf;->g:I

    const/4 p1, 0x4

    .line 13
    new-array p6, p1, [Z

    move v0, p3

    :goto_0
    if-ge v0, p1, :cond_0

    aput-boolean p3, p6, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iput-object p6, p0, Lcom/inmobi/media/vf;->h:[Z

    .line 18
    invoke-virtual {p7}, Lcom/inmobi/media/videoPlayer/model/TrackPercentage;->getQ1()I

    move-result p6

    invoke-virtual {p7}, Lcom/inmobi/media/videoPlayer/model/TrackPercentage;->getQ2()I

    move-result v0

    invoke-virtual {p7}, Lcom/inmobi/media/videoPlayer/model/TrackPercentage;->getQ3()I

    move-result v1

    invoke-virtual {p7}, Lcom/inmobi/media/videoPlayer/model/TrackPercentage;->getQ4()I

    move-result p7

    filled-new-array {p6, v0, v1, p7}, [I

    move-result-object p6

    iput-object p6, p0, Lcom/inmobi/media/vf;->i:[I

    .line 19
    new-array p1, p1, [Lcom/inmobi/media/bi0;

    sget-object p6, Lcom/inmobi/media/hj0;->a:Lcom/inmobi/media/hj0;

    aput-object p6, p1, p3

    sget-object p3, Lcom/inmobi/media/tk0;->a:Lcom/inmobi/media/tk0;

    const/4 p6, 0x1

    aput-object p3, p1, p6

    sget-object p3, Lcom/inmobi/media/cl0;->a:Lcom/inmobi/media/cl0;

    const/4 p6, 0x2

    aput-object p3, p1, p6

    sget-object p3, Lcom/inmobi/media/ij0;->a:Lcom/inmobi/media/ij0;

    const/4 p6, 0x3

    aput-object p3, p1, p6

    iput-object p1, p0, Lcom/inmobi/media/vf;->j:[Lcom/inmobi/media/bi0;

    const-wide/16 p6, 0xc8

    .line 21
    iput-wide p6, p0, Lcom/inmobi/media/vf;->k:J

    .line 23
    invoke-virtual {p2}, Lcom/inmobi/media/core/config/models/AdConfig$HybridNativeConfig;->getMinProgressInterval()J

    move-result-wide p1

    invoke-static {p4, p5, p1, p2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/inmobi/media/vf;->l:J

    return-void
.end method

.method public static final a(Lcom/inmobi/media/vf;Lcom/inmobi/media/uf;)Ljava/lang/Object;
    .locals 6

    .line 143
    iget-object v0, p0, Lcom/inmobi/media/vf;->a:Landroidx/media3/common/Player;

    .line 144
    invoke-interface {v0}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 145
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/vf;->a:Landroidx/media3/common/Player;

    invoke-interface {v0}, Landroidx/media3/common/Player;->getDuration()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1

    .line 146
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 147
    :cond_1
    iget-object v2, p0, Lcom/inmobi/media/vf;->a:Landroidx/media3/common/Player;

    invoke-interface {v2}, Landroidx/media3/common/Player;->getCurrentPosition()J

    move-result-wide v2

    .line 148
    iget v4, p0, Lcom/inmobi/media/vf;->g:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 150
    :cond_2
    iget-object p0, p0, Lcom/inmobi/media/vf;->c:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v4, Lcom/inmobi/media/oj;

    invoke-direct {v4, v2, v3, v0, v1}, Lcom/inmobi/media/oj;-><init>(JJ)V

    invoke-interface {p0, v4, p1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_3

    return-object p0

    :cond_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/vf;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 9

    .line 1
    instance-of v0, p1, Lcom/inmobi/media/sf;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/sf;

    iget v1, v0, Lcom/inmobi/media/sf;->d:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/sf;->d:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/sf;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/sf;-><init>(Lcom/inmobi/media/vf;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/sf;->b:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 118
    iget v2, v0, Lcom/inmobi/media/sf;->d:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget v2, v0, Lcom/inmobi/media/sf;->a:I

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_3

    :cond_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 119
    iget-object p1, p0, Lcom/inmobi/media/vf;->a:Landroidx/media3/common/Player;

    invoke-interface {p1}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_4

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 120
    :cond_4
    iget-object p1, p0, Lcom/inmobi/media/vf;->a:Landroidx/media3/common/Player;

    invoke-interface {p1}, Landroidx/media3/common/Player;->getDuration()J

    move-result-wide v5

    long-to-int p1, v5

    if-gtz p1, :cond_5

    .line 121
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 122
    :cond_5
    iget-object v2, p0, Lcom/inmobi/media/vf;->a:Landroidx/media3/common/Player;

    invoke-interface {v2}, Landroidx/media3/common/Player;->getCurrentPosition()J

    move-result-wide v5

    long-to-int v2, v5

    mul-int/lit8 v2, v2, 0x64

    .line 123
    div-int/2addr v2, p1

    .line 125
    iget v5, p0, Lcom/inmobi/media/vf;->g:I

    const/4 v6, 0x0

    if-ne v5, v3, :cond_7

    iget-object v5, p0, Lcom/inmobi/media/vf;->i:[I

    aget v5, v5, v6

    if-ge v2, v5, :cond_7

    const/4 v5, -0x1

    .line 126
    iput v5, p0, Lcom/inmobi/media/vf;->g:I

    const/4 v5, 0x4

    .line 127
    new-array v7, v5, [Z

    move v8, v6

    :goto_1
    if-ge v8, v5, :cond_6

    aput-boolean v6, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_6
    iput-object v7, p0, Lcom/inmobi/media/vf;->h:[Z

    .line 130
    :cond_7
    iput v2, v0, Lcom/inmobi/media/sf;->a:I

    iput v4, v0, Lcom/inmobi/media/sf;->d:I

    .line 131
    iget v4, p0, Lcom/inmobi/media/vf;->g:I

    if-ltz v4, :cond_8

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_2

    .line 132
    :cond_8
    iput v6, p0, Lcom/inmobi/media/vf;->g:I

    .line 133
    iget-object v4, p0, Lcom/inmobi/media/vf;->c:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 134
    new-instance v5, Lcom/inmobi/media/vk0;

    int-to-float p1, p1

    const-string v6, "ExoVideoProgressTracker"

    invoke-direct {v5, v6, p1}, Lcom/inmobi/media/vk0;-><init>(Ljava/lang/String;F)V

    .line 135
    invoke-interface {v4, v5, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    if-ne p1, v4, :cond_9

    goto :goto_2

    :cond_9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_2
    if-ne p1, v1, :cond_a

    goto :goto_4

    .line 136
    :cond_a
    :goto_3
    iput v3, v0, Lcom/inmobi/media/sf;->d:I

    invoke-virtual {p0, v2, v0}, Lcom/inmobi/media/vf;->a(ILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_b

    :goto_4
    return-object v1

    .line 137
    :cond_b
    :goto_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a(ILkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p2, Lcom/inmobi/media/qf;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/inmobi/media/qf;

    iget v1, v0, Lcom/inmobi/media/qf;->f:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/qf;->f:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/qf;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/qf;-><init>(Lcom/inmobi/media/vf;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p2, v0, Lcom/inmobi/media/qf;->d:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 151
    iget v2, v0, Lcom/inmobi/media/qf;->f:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget p1, v0, Lcom/inmobi/media/qf;->c:I

    iget v2, v0, Lcom/inmobi/media/qf;->b:I

    iget v4, v0, Lcom/inmobi/media/qf;->a:I

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move p2, v4

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 152
    iget-object p2, p0, Lcom/inmobi/media/vf;->i:[I

    array-length p2, p2

    const/4 v2, 0x0

    move v6, p2

    move p2, p1

    move p1, v6

    :goto_1
    if-ge v2, p1, :cond_4

    .line 153
    iget-object v4, p0, Lcom/inmobi/media/vf;->i:[I

    aget v4, v4, v2

    if-lt p2, v4, :cond_3

    iget-object v4, p0, Lcom/inmobi/media/vf;->h:[Z

    aget-boolean v5, v4, v2

    if-nez v5, :cond_3

    .line 154
    aput-boolean v3, v4, v2

    .line 155
    iget-object v4, p0, Lcom/inmobi/media/vf;->c:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v5, p0, Lcom/inmobi/media/vf;->j:[Lcom/inmobi/media/bi0;

    aget-object v5, v5, v2

    iput p2, v0, Lcom/inmobi/media/qf;->a:I

    iput v2, v0, Lcom/inmobi/media/qf;->b:I

    iput p1, v0, Lcom/inmobi/media/qf;->c:I

    iput v3, v0, Lcom/inmobi/media/qf;->f:I

    invoke-interface {v4, v5, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_3

    return-object v1

    :cond_3
    :goto_2
    add-int/2addr v2, v3

    goto :goto_1

    .line 158
    :cond_4
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final a()V
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/inmobi/media/vf;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 139
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/vf;->e:Lkotlinx/coroutines/Job;

    invoke-static {v0}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    .line 140
    iget-object v0, p0, Lcom/inmobi/media/vf;->f:Lkotlinx/coroutines/Job;

    invoke-static {v0}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    const/4 v0, 0x0

    .line 141
    iput-object v0, p0, Lcom/inmobi/media/vf;->e:Lkotlinx/coroutines/Job;

    .line 142
    iput-object v0, p0, Lcom/inmobi/media/vf;->f:Lkotlinx/coroutines/Job;

    return-void
.end method
