.class public final Lcom/inmobi/media/fa;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public a:Lcom/inmobi/media/ga;

.field public b:Ljava/util/Iterator;

.field public c:Lcom/inmobi/media/wg0;

.field public d:Ljava/util/Iterator;

.field public e:I

.field public final synthetic f:Lcom/inmobi/media/ga;

.field public final synthetic g:Ljava/util/List;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ga;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/fa;->f:Lcom/inmobi/media/ga;

    iput-object p2, p0, Lcom/inmobi/media/fa;->g:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance p1, Lcom/inmobi/media/fa;

    iget-object v0, p0, Lcom/inmobi/media/fa;->f:Lcom/inmobi/media/ga;

    iget-object v1, p0, Lcom/inmobi/media/fa;->g:Ljava/util/List;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/fa;-><init>(Lcom/inmobi/media/ga;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance p1, Lcom/inmobi/media/fa;

    iget-object v0, p0, Lcom/inmobi/media/fa;->f:Lcom/inmobi/media/ga;

    iget-object v1, p0, Lcom/inmobi/media/fa;->g:Ljava/util/List;

    invoke-direct {p1, v0, v1, p2}, Lcom/inmobi/media/fa;-><init>(Lcom/inmobi/media/ga;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    .line 2
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/fa;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1
    iget v1, p0, Lcom/inmobi/media/fa;->e:I

    const/4 v2, 0x1

    const-string v3, "CompanionAdManager"

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/inmobi/media/fa;->d:Ljava/util/Iterator;

    iget-object v4, p0, Lcom/inmobi/media/fa;->c:Lcom/inmobi/media/wg0;

    iget-object v5, p0, Lcom/inmobi/media/fa;->b:Ljava/util/Iterator;

    iget-object v6, p0, Lcom/inmobi/media/fa;->a:Lcom/inmobi/media/ga;

    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/inmobi/media/os; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    :catch_0
    move-exception p1

    goto/16 :goto_2

    :catch_1
    move-exception p1

    goto/16 :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/fa;->f:Lcom/inmobi/media/ga;

    .line 3
    iget-object p1, p1, Lcom/inmobi/media/ga;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_2

    .line 4
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "Companion Load Started"

    invoke-virtual {p1, v3, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_2
    iget-object p1, p0, Lcom/inmobi/media/fa;->f:Lcom/inmobi/media/ga;

    sget-object v1, Lcom/inmobi/media/ka;->a:Lcom/inmobi/media/ka;

    .line 6
    iput-object v1, p1, Lcom/inmobi/media/ga;->i:Lcom/inmobi/media/la;

    .line 7
    iget-object v1, p0, Lcom/inmobi/media/fa;->g:Ljava/util/List;

    .line 127
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/inmobi/media/wg0;

    .line 128
    iget-object v5, v4, Lcom/inmobi/media/wg0;->a:Ljava/util/ArrayList;

    .line 129
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/inmobi/media/u70;

    .line 130
    :try_start_1
    iget-object v7, p1, Lcom/inmobi/media/ga;->j:Lcom/inmobi/media/qa;

    .line 131
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 132
    new-instance v8, Lcom/inmobi/media/z90;

    iget-object v9, v7, Lcom/inmobi/media/qa;->a:Landroid/content/Context;

    iget-object v7, v7, Lcom/inmobi/media/qa;->b:Lcom/inmobi/media/am;

    invoke-direct {v8, v7, v9}, Lcom/inmobi/media/z90;-><init>(Lcom/inmobi/media/am;Landroid/content/Context;)V

    .line 133
    iput-object v8, p1, Lcom/inmobi/media/ga;->h:Lcom/inmobi/media/z90;

    .line 134
    iput-object p1, p0, Lcom/inmobi/media/fa;->a:Lcom/inmobi/media/ga;

    iput-object v1, p0, Lcom/inmobi/media/fa;->b:Ljava/util/Iterator;

    iput-object v4, p0, Lcom/inmobi/media/fa;->c:Lcom/inmobi/media/wg0;

    iput-object v5, p0, Lcom/inmobi/media/fa;->d:Ljava/util/Iterator;

    iput v2, p0, Lcom/inmobi/media/fa;->e:I

    invoke-virtual {v8, v6, p0}, Lcom/inmobi/media/z90;->a(Lcom/inmobi/media/u70;Lcom/inmobi/media/fa;)Ljava/lang/Object;

    move-result-object v6
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lcom/inmobi/media/os; {:try_start_1 .. :try_end_1} :catch_2

    if-ne v6, v0, :cond_5

    return-object v0

    :cond_5
    move-object v10, v6

    move-object v6, p1

    move-object p1, v10

    move-object v10, v5

    move-object v5, v1

    move-object v1, v10

    .line 135
    :goto_1
    :try_start_2
    check-cast p1, Landroid/view/View;

    .line 136
    iput-object p1, v6, Lcom/inmobi/media/ga;->f:Landroid/view/View;

    .line 137
    iput-object v4, v6, Lcom/inmobi/media/ga;->g:Lcom/inmobi/media/wg0;

    .line 138
    sget-object p1, Lcom/inmobi/media/ha;->a:Lcom/inmobi/media/ha;

    .line 139
    iput-object p1, v6, Lcom/inmobi/media/ga;->i:Lcom/inmobi/media/la;

    .line 140
    iget-object p1, v6, Lcom/inmobi/media/ga;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_6

    .line 141
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Successfully inflated companion ad: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v3, v7}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    :cond_6
    iget-object p1, v6, Lcom/inmobi/media/ga;->b:Lcom/inmobi/media/ra;

    .line 143
    const-string v7, "CompanionAdLoadSuccess"

    .line 144
    iget-object p1, p1, Lcom/inmobi/media/ra;->a:Lcom/inmobi/media/n0;

    .line 145
    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 146
    invoke-static {v7, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 147
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lcom/inmobi/media/os; {:try_start_2 .. :try_end_2} :catch_0

    return-object p1

    :goto_2
    move-object v10, v6

    move-object v6, p1

    move-object p1, v10

    move-object v10, v5

    move-object v5, v1

    move-object v1, v10

    goto :goto_4

    :goto_3
    move-object v10, v6

    move-object v6, p1

    move-object p1, v10

    move-object v10, v5

    move-object v5, v1

    move-object v1, v10

    goto :goto_5

    :catch_2
    move-exception v6

    goto :goto_4

    :catch_3
    move-exception v6

    goto :goto_5

    .line 148
    :goto_4
    iget-object v7, p1, Lcom/inmobi/media/ga;->c:Lcom/inmobi/media/am;

    if-eqz v7, :cond_4

    .line 149
    invoke-virtual {v6}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Failed to fetch companion ad: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    check-cast v7, Lcom/inmobi/media/bm;

    invoke-virtual {v7, v3, v6}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 150
    :goto_5
    iget-object v7, p1, Lcom/inmobi/media/ga;->c:Lcom/inmobi/media/am;

    if-eqz v7, :cond_4

    .line 151
    invoke-virtual {v6}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Invalid companion type: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    check-cast v7, Lcom/inmobi/media/bm;

    invoke-virtual {v7, v3, v6}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 158
    :cond_7
    iget-object p1, p0, Lcom/inmobi/media/fa;->f:Lcom/inmobi/media/ga;

    .line 159
    iget-object p1, p1, Lcom/inmobi/media/ga;->b:Lcom/inmobi/media/ra;

    .line 160
    iget-object p1, p1, Lcom/inmobi/media/ra;->a:Lcom/inmobi/media/n0;

    .line 161
    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 162
    const-string v0, "CompanionAdLoadFailure"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    .line 163
    iget-object p1, p0, Lcom/inmobi/media/fa;->f:Lcom/inmobi/media/ga;

    sget-object v0, Lcom/inmobi/media/ja;->a:Lcom/inmobi/media/ja;

    .line 164
    iput-object v0, p1, Lcom/inmobi/media/ga;->i:Lcom/inmobi/media/la;

    .line 165
    iget-object p1, p1, Lcom/inmobi/media/ga;->c:Lcom/inmobi/media/am;

    if-eqz p1, :cond_8

    .line 166
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Failed to inflate companion ad"

    invoke-virtual {p1, v3, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    :cond_8
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
