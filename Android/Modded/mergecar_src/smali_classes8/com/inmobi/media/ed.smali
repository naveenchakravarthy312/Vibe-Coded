.class public final Lcom/inmobi/media/ed;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lcom/inmobi/media/fd;

.field public final synthetic c:I

.field public final synthetic d:I

.field public final synthetic e:I

.field public final synthetic f:I

.field public final synthetic g:I


# direct methods
.method public constructor <init>(Lcom/inmobi/media/fd;IIIIILkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ed;->b:Lcom/inmobi/media/fd;

    iput p2, p0, Lcom/inmobi/media/ed;->c:I

    iput p3, p0, Lcom/inmobi/media/ed;->d:I

    iput p4, p0, Lcom/inmobi/media/ed;->e:I

    iput p5, p0, Lcom/inmobi/media/ed;->f:I

    iput p6, p0, Lcom/inmobi/media/ed;->g:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    .line 1
    new-instance v0, Lcom/inmobi/media/ed;

    iget-object v1, p0, Lcom/inmobi/media/ed;->b:Lcom/inmobi/media/fd;

    iget v2, p0, Lcom/inmobi/media/ed;->c:I

    iget v3, p0, Lcom/inmobi/media/ed;->d:I

    iget v4, p0, Lcom/inmobi/media/ed;->e:I

    iget v5, p0, Lcom/inmobi/media/ed;->f:I

    iget v6, p0, Lcom/inmobi/media/ed;->g:I

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/inmobi/media/ed;-><init>(Lcom/inmobi/media/fd;IIIIILkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/inmobi/media/ed;->a:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/ed;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/inmobi/media/ed;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/ed;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/inmobi/media/ed;->a:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/ed;->b:Lcom/inmobi/media/fd;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget v0, p0, Lcom/inmobi/media/ed;->c:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 6
    iget-object v1, p0, Lcom/inmobi/media/ed;->b:Lcom/inmobi/media/fd;

    if-nez v2, :cond_1

    .line 7
    iget-object p1, v1, Lcom/inmobi/media/fd;->b:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    .line 8
    iget-byte v0, v1, Lcom/inmobi/media/fd;->a:B

    .line 9
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CustomView drawable for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " cannot be created"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v1, "CustomView"

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 14
    :cond_1
    iget v3, p0, Lcom/inmobi/media/ed;->d:I

    .line 15
    iget v4, p0, Lcom/inmobi/media/ed;->e:I

    .line 16
    iget v5, p0, Lcom/inmobi/media/ed;->f:I

    .line 17
    iget v6, p0, Lcom/inmobi/media/ed;->g:I

    .line 18
    invoke-virtual/range {v1 .. v6}, Lcom/inmobi/media/fd;->a(Landroid/graphics/drawable/Drawable;IIII)V

    .line 19
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
