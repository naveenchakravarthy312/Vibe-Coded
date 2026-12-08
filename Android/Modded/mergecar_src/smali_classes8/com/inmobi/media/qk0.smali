.class public final Lcom/inmobi/media/qk0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Landroid/media/MediaPlayer;

.field public final b:Lkotlinx/coroutines/CoroutineScope;

.field public final c:J

.field public final d:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final e:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public f:Lkotlinx/coroutines/Job;

.field public g:I


# direct methods
.method public constructor <init>(Landroid/media/MediaPlayer;Lkotlinx/coroutines/CoroutineScope;JLkotlinx/coroutines/flow/MutableSharedFlow;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/qk0;->a:Landroid/media/MediaPlayer;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/qk0;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 4
    iput-wide p3, p0, Lcom/inmobi/media/qk0;->c:J

    .line 5
    iput-object p5, p0, Lcom/inmobi/media/qk0;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 8
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/inmobi/media/qk0;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p1, -0x1

    .line 10
    iput p1, p0, Lcom/inmobi/media/qk0;->g:I

    return-void
.end method

.method public static final a(Lcom/inmobi/media/qk0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;
    .locals 12

    .line 1
    instance-of v0, p1, Lcom/inmobi/media/ok0;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/ok0;

    iget v1, v0, Lcom/inmobi/media/ok0;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/inmobi/media/ok0;->e:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/inmobi/media/ok0;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/ok0;-><init>(Lcom/inmobi/media/qk0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V

    :goto_0
    iget-object p1, v0, Lcom/inmobi/media/ok0;->c:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 129
    iget v2, v0, Lcom/inmobi/media/ok0;->e:I

    const/4 v3, 0x4

    const/16 v4, 0x19

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v7, :cond_3

    if-eq v2, v6, :cond_2

    if-ne v2, v5, :cond_1

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_8

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget v2, v0, Lcom/inmobi/media/ok0;->b:I

    iget v4, v0, Lcom/inmobi/media/ok0;->a:I

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_3
    iget v2, v0, Lcom/inmobi/media/ok0;->b:I

    iget v8, v0, Lcom/inmobi/media/ok0;->a:I

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move p1, v8

    goto :goto_4

    :cond_4
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 131
    iget-object p1, p0, Lcom/inmobi/media/qk0;->a:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    .line 132
    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move p1, v2

    :goto_1
    if-eqz p1, :cond_14

    .line 133
    iget-object p1, p0, Lcom/inmobi/media/qk0;->a:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result p1

    .line 134
    iget-object v8, p0, Lcom/inmobi/media/qk0;->a:Landroid/media/MediaPlayer;

    invoke-virtual {v8}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v8

    const/4 v9, -0x1

    if-ne v8, v9, :cond_5

    .line 136
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto/16 :goto_9

    :cond_5
    if-lez v8, :cond_6

    mul-int/lit8 v10, p1, 0x64

    .line 137
    div-int/2addr v10, v8

    goto :goto_2

    :cond_6
    move v10, v2

    .line 138
    :goto_2
    iget v11, p0, Lcom/inmobi/media/qk0;->g:I

    if-ne v11, v3, :cond_7

    if-ge v10, v4, :cond_7

    .line 139
    iput v9, p0, Lcom/inmobi/media/qk0;->g:I

    .line 140
    :cond_7
    iput p1, v0, Lcom/inmobi/media/ok0;->a:I

    iput v10, v0, Lcom/inmobi/media/ok0;->b:I

    iput v7, v0, Lcom/inmobi/media/ok0;->e:I

    .line 141
    iget v9, p0, Lcom/inmobi/media/qk0;->g:I

    if-ltz v9, :cond_8

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_3

    .line 143
    :cond_8
    iput v2, p0, Lcom/inmobi/media/qk0;->g:I

    .line 144
    iget-object v2, p0, Lcom/inmobi/media/qk0;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 145
    new-instance v9, Lcom/inmobi/media/vk0;

    int-to-float v8, v8

    const-string v11, "VideoProgressTracker"

    invoke-direct {v9, v11, v8}, Lcom/inmobi/media/vk0;-><init>(Ljava/lang/String;F)V

    .line 146
    invoke-interface {v2, v9, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    if-ne v2, v8, :cond_9

    goto :goto_3

    :cond_9
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_3
    if-ne v2, v1, :cond_a

    goto/16 :goto_9

    :cond_a
    move v2, v10

    .line 147
    :goto_4
    iput p1, v0, Lcom/inmobi/media/ok0;->a:I

    iput v2, v0, Lcom/inmobi/media/ok0;->b:I

    iput v6, v0, Lcom/inmobi/media/ok0;->e:I

    .line 148
    invoke-virtual {p0, v2, v4, v7}, Lcom/inmobi/media/qk0;->a(III)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 149
    iput v7, p0, Lcom/inmobi/media/qk0;->g:I

    .line 150
    iget-object v4, p0, Lcom/inmobi/media/qk0;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    sget-object v6, Lcom/inmobi/media/hj0;->a:Lcom/inmobi/media/hj0;

    invoke-interface {v4, v6, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    if-ne v4, v6, :cond_b

    goto :goto_5

    :cond_b
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_5

    :cond_c
    const/16 v4, 0x32

    .line 153
    invoke-virtual {p0, v2, v4, v6}, Lcom/inmobi/media/qk0;->a(III)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 154
    iput v6, p0, Lcom/inmobi/media/qk0;->g:I

    .line 155
    iget-object v4, p0, Lcom/inmobi/media/qk0;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    sget-object v6, Lcom/inmobi/media/tk0;->a:Lcom/inmobi/media/tk0;

    invoke-interface {v4, v6, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    if-ne v4, v6, :cond_d

    goto :goto_5

    :cond_d
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_5

    :cond_e
    const/16 v4, 0x4b

    .line 158
    invoke-virtual {p0, v2, v4, v5}, Lcom/inmobi/media/qk0;->a(III)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 159
    iput v5, p0, Lcom/inmobi/media/qk0;->g:I

    .line 160
    iget-object v4, p0, Lcom/inmobi/media/qk0;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    sget-object v6, Lcom/inmobi/media/cl0;->a:Lcom/inmobi/media/cl0;

    invoke-interface {v4, v6, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v6

    if-ne v4, v6, :cond_f

    goto :goto_5

    :cond_f
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_5

    .line 163
    :cond_10
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_5
    if-ne v4, v1, :cond_11

    goto :goto_9

    :cond_11
    move v4, p1

    .line 164
    :goto_6
    iput v5, v0, Lcom/inmobi/media/ok0;->e:I

    .line 165
    iget p1, p0, Lcom/inmobi/media/qk0;->g:I

    if-ne p1, v3, :cond_12

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_7

    .line 167
    :cond_12
    iget-object p0, p0, Lcom/inmobi/media/qk0;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance p1, Lcom/inmobi/media/ik0;

    invoke-direct {p1, v4, v2}, Lcom/inmobi/media/ik0;-><init>(II)V

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_13

    goto :goto_7

    :cond_13
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_7
    if-ne p0, v1, :cond_14

    goto :goto_9

    .line 168
    :cond_14
    :goto_8
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_9
    return-object v1
.end method

.method public static final a(Lcom/inmobi/media/qk0;Landroid/media/MediaPlayer;)V
    .locals 6

    const/4 p1, 0x4

    .line 170
    iput p1, p0, Lcom/inmobi/media/qk0;->g:I

    .line 171
    iget-object v0, p0, Lcom/inmobi/media/qk0;->b:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/inmobi/media/nk0;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lcom/inmobi/media/nk0;-><init>(Lcom/inmobi/media/qk0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 169
    iget-object v0, p0, Lcom/inmobi/media/qk0;->a:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/inmobi/media/qk0$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/inmobi/media/qk0$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/qk0;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return-void
.end method

.method public final a(III)Z
    .locals 2

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-lt p3, v0, :cond_1

    const/4 v0, 0x4

    if-le p3, v0, :cond_0

    goto :goto_0

    :cond_0
    if-lt p1, p2, :cond_1

    .line 172
    iget p1, p0, Lcom/inmobi/media/qk0;->g:I

    const/4 p2, 0x1

    sub-int/2addr p3, p2

    if-ne p1, p3, :cond_1

    return p2

    :cond_1
    :goto_0
    return v1
.end method

.method public final b()V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qk0;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 5
    :cond_0
    iget-object v1, p0, Lcom/inmobi/media/qk0;->b:Lkotlinx/coroutines/CoroutineScope;

    new-instance v4, Lcom/inmobi/media/pk0;

    const/4 v0, 0x0

    invoke-direct {v4, p0, v0}, Lcom/inmobi/media/pk0;-><init>(Lcom/inmobi/media/qk0;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    .line 15
    iput-object v0, p0, Lcom/inmobi/media/qk0;->f:Lkotlinx/coroutines/Job;

    .line 17
    invoke-virtual {p0}, Lcom/inmobi/media/qk0;->a()V

    return-void
.end method

.method public final c()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qk0;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/qk0;->a:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/qk0;->f:Lkotlinx/coroutines/Job;

    invoke-static {v0}, Lcom/inmobi/media/hg;->a(Lkotlinx/coroutines/Job;)V

    .line 7
    iput-object v1, p0, Lcom/inmobi/media/qk0;->f:Lkotlinx/coroutines/Job;

    return-void
.end method
