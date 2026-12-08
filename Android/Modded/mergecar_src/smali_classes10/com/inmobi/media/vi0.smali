.class public final Lcom/inmobi/media/vi0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lcom/inmobi/media/zi0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/vi0;->b:Lcom/inmobi/media/zi0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/vi0;

    iget-object v1, p0, Lcom/inmobi/media/vi0;->b:Lcom/inmobi/media/zi0;

    invoke-direct {v0, v1, p2}, Lcom/inmobi/media/vi0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/vi0;->a:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Lcom/inmobi/media/bi0;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    new-instance v0, Lcom/inmobi/media/vi0;

    iget-object v1, p0, Lcom/inmobi/media/vi0;->b:Lcom/inmobi/media/zi0;

    invoke-direct {v0, v1, p2}, Lcom/inmobi/media/vi0;-><init>(Lcom/inmobi/media/zi0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/vi0;->a:Ljava/lang/Object;

    .line 2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/vi0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/inmobi/media/vi0;->a:Ljava/lang/Object;

    check-cast p1, Lcom/inmobi/media/bi0;

    iget-object v0, p0, Lcom/inmobi/media/vi0;->b:Lcom/inmobi/media/zi0;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/zi0;->c:Lcom/inmobi/media/aj0;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/aj0;->g:Lcom/inmobi/media/bl0;

    .line 4
    invoke-virtual {v0, p1}, Lcom/inmobi/media/bl0;->a(Lcom/inmobi/media/ns;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
