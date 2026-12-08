.class public final Lcom/inmobi/media/ny;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lcom/inmobi/media/ty;

.field public c:I


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ty;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ny;->b:Lcom/inmobi/media/ty;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/inmobi/media/ny;->a:Ljava/lang/Object;

    iget p1, p0, Lcom/inmobi/media/ny;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/inmobi/media/ny;->c:I

    iget-object p1, p0, Lcom/inmobi/media/ny;->b:Lcom/inmobi/media/ty;

    .line 1
    invoke-virtual {p1, p0}, Lcom/inmobi/media/ty;->g(Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
