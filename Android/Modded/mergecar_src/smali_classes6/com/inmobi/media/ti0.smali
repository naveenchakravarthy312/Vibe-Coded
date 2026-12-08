.class public final Lcom/inmobi/media/ti0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:I

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcom/inmobi/media/zi0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ti0;->c:Lcom/inmobi/media/zi0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/ti0;

    iget-object v1, p0, Lcom/inmobi/media/ti0;->c:Lcom/inmobi/media/zi0;

    invoke-direct {v0, v1, p2}, Lcom/inmobi/media/ti0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/ti0;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lcom/inmobi/media/bi0;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance v0, Lcom/inmobi/media/ti0;

    iget-object v1, p0, Lcom/inmobi/media/ti0;->c:Lcom/inmobi/media/zi0;

    invoke-direct {v0, v1, p2}, Lcom/inmobi/media/ti0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/ti0;->b:Ljava/lang/Object;

    .line 2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/ti0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/ti0;->a:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lcom/inmobi/media/ti0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/inmobi/media/bi0;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/inmobi/media/ti0;->b:Ljava/lang/Object;

    check-cast p1, Lcom/inmobi/media/bi0;

    .line 2
    iget-object v1, p0, Lcom/inmobi/media/ti0;->c:Lcom/inmobi/media/zi0;

    .line 3
    iget-object v1, v1, Lcom/inmobi/media/zi0;->d:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 4
    iput-object p1, p0, Lcom/inmobi/media/ti0;->b:Ljava/lang/Object;

    iput v2, p0, Lcom/inmobi/media/ti0;->a:I

    invoke-interface {v1, p1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, p1

    .line 5
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/ti0;->c:Lcom/inmobi/media/zi0;

    .line 6
    iget-object p1, p1, Lcom/inmobi/media/zi0;->c:Lcom/inmobi/media/aj0;

    .line 7
    iget-object p1, p1, Lcom/inmobi/media/aj0;->f:Lcom/inmobi/media/wh0;

    .line 8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 94
    instance-of v1, v0, Lcom/inmobi/media/pj0;

    if-eqz v1, :cond_3

    check-cast v0, Lcom/inmobi/media/pj0;

    .line 95
    iget-object v1, p1, Lcom/inmobi/media/wh0;->b:Lcom/inmobi/media/au;

    .line 96
    iget-object v0, v0, Lcom/inmobi/media/pj0;->a:Ljava/lang/String;

    .line 97
    invoke-static {v0}, Lcom/inmobi/media/rg0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 98
    iput-object v0, v1, Lcom/inmobi/media/au;->d:Ljava/lang/String;

    .line 99
    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 100
    iget-object p1, p1, Lcom/inmobi/media/vh0;->f:Lcom/inmobi/media/mt;

    .line 101
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto/16 :goto_1

    .line 102
    :cond_3
    instance-of v1, v0, Lcom/inmobi/media/ai0;

    const/4 v3, 0x0

    if-eqz v1, :cond_4

    const/16 v0, 0x195

    .line 103
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[ERRORCODE]"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 104
    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 105
    iget-object p1, p1, Lcom/inmobi/media/vh0;->m:Lcom/inmobi/media/mt;

    .line 106
    new-instance v1, Lcom/inmobi/media/qn0;

    const/4 v2, 0x2

    invoke-direct {v1, v0, v3, v2}, Lcom/inmobi/media/qn0;-><init>(Ljava/util/Map;Ljava/util/ArrayList;I)V

    invoke-virtual {p1, v1}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto/16 :goto_1

    .line 107
    :cond_4
    instance-of v1, v0, Lcom/inmobi/media/vk0;

    if-eqz v1, :cond_6

    .line 109
    check-cast v0, Lcom/inmobi/media/vk0;

    .line 110
    iget-object v0, v0, Lcom/inmobi/media/vk0;->b:Ljava/lang/String;

    .line 111
    iget-object v1, p1, Lcom/inmobi/media/wh0;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    if-le v1, v2, :cond_5

    .line 116
    const-string v1, "trigger"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    new-array v1, v2, [Lkotlin/Pair;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    .line 117
    invoke-static {v1}, Lkotlin/collections/MapsKt;->mutableMapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    .line 118
    const-string v1, "MultipleVideoReadyFired"

    invoke-static {v1, v0}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 119
    :cond_5
    iget-object v0, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 120
    iget-object v0, v0, Lcom/inmobi/media/vh0;->g:Lcom/inmobi/media/mt;

    .line 121
    sget-object v1, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {v0, v1}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    .line 122
    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 123
    iget-object p1, p1, Lcom/inmobi/media/vh0;->h:Lcom/inmobi/media/n90;

    .line 124
    invoke-virtual {p1, v1}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto/16 :goto_1

    .line 125
    :cond_6
    instance-of v1, v0, Lcom/inmobi/media/sk0;

    if-eqz v1, :cond_7

    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 126
    iget-object p1, p1, Lcom/inmobi/media/vh0;->l:Lcom/inmobi/media/mt;

    .line 127
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto/16 :goto_1

    .line 128
    :cond_7
    instance-of v1, v0, Lcom/inmobi/media/zj0;

    if-eqz v1, :cond_8

    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 129
    iget-object p1, p1, Lcom/inmobi/media/vh0;->k:Lcom/inmobi/media/mt;

    .line 130
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto/16 :goto_1

    .line 131
    :cond_8
    instance-of v1, v0, Lcom/inmobi/media/hj0;

    if-eqz v1, :cond_9

    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 132
    iget-object p1, p1, Lcom/inmobi/media/vh0;->b:Lcom/inmobi/media/mt;

    .line 133
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto/16 :goto_1

    .line 134
    :cond_9
    instance-of v1, v0, Lcom/inmobi/media/tk0;

    if-eqz v1, :cond_a

    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 135
    iget-object p1, p1, Lcom/inmobi/media/vh0;->c:Lcom/inmobi/media/mt;

    .line 136
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto :goto_1

    .line 137
    :cond_a
    instance-of v1, v0, Lcom/inmobi/media/cl0;

    if-eqz v1, :cond_b

    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 138
    iget-object p1, p1, Lcom/inmobi/media/vh0;->d:Lcom/inmobi/media/mt;

    .line 139
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto :goto_1

    .line 140
    :cond_b
    instance-of v1, v0, Lcom/inmobi/media/zh0;

    if-eqz v1, :cond_c

    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 141
    iget-object p1, p1, Lcom/inmobi/media/vh0;->e:Lcom/inmobi/media/mt;

    .line 142
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto :goto_1

    .line 143
    :cond_c
    instance-of v1, v0, Lcom/inmobi/media/ik0;

    if-eqz v1, :cond_d

    check-cast v0, Lcom/inmobi/media/ik0;

    .line 144
    iget-object v1, p1, Lcom/inmobi/media/wh0;->b:Lcom/inmobi/media/au;

    .line 145
    iget v0, v0, Lcom/inmobi/media/ik0;->a:I

    .line 146
    iput v0, v1, Lcom/inmobi/media/au;->e:I

    .line 147
    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 148
    iget-object p1, p1, Lcom/inmobi/media/vh0;->n:Lcom/inmobi/media/me;

    .line 149
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto :goto_1

    .line 150
    :cond_d
    instance-of v1, v0, Lcom/inmobi/media/h6;

    if-eqz v1, :cond_f

    check-cast v0, Lcom/inmobi/media/h6;

    .line 151
    iget-boolean v0, v0, Lcom/inmobi/media/h6;->a:Z

    .line 152
    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    if-eqz v0, :cond_e

    .line 153
    iget-object p1, p1, Lcom/inmobi/media/vh0;->i:Lcom/inmobi/media/mt;

    .line 154
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto :goto_1

    .line 155
    :cond_e
    iget-object p1, p1, Lcom/inmobi/media/vh0;->j:Lcom/inmobi/media/mt;

    .line 156
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    goto :goto_1

    .line 157
    :cond_f
    instance-of v1, v0, Lcom/inmobi/media/sa;

    if-eqz v1, :cond_10

    check-cast v0, Lcom/inmobi/media/sa;

    .line 158
    iget-object p1, p1, Lcom/inmobi/media/wh0;->c:Lcom/inmobi/media/vh0;

    .line 159
    iget-object p1, p1, Lcom/inmobi/media/vh0;->o:Lcom/inmobi/media/mt;

    .line 160
    new-instance v1, Lcom/inmobi/media/qn0;

    .line 161
    iget-object v0, v0, Lcom/inmobi/media/sa;->a:Ljava/util/ArrayList;

    .line 162
    invoke-direct {v1, v3, v0, v2}, Lcom/inmobi/media/qn0;-><init>(Ljava/util/Map;Ljava/util/ArrayList;I)V

    .line 163
    invoke-virtual {p1, v1}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    .line 164
    :cond_10
    :goto_1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
