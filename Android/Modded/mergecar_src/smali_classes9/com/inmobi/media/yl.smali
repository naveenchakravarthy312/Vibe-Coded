.class public final Lcom/inmobi/media/yl;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:Lcom/inmobi/media/zl;

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcom/inmobi/media/zl;

.field public d:I


# direct methods
.method public constructor <init>(Lcom/inmobi/media/zl;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/yl;->c:Lcom/inmobi/media/zl;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/yl;->b:Ljava/lang/Object;

    iget p1, p0, Lcom/inmobi/media/yl;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/inmobi/media/yl;->d:I

    iget-object p1, p0, Lcom/inmobi/media/yl;->c:Lcom/inmobi/media/zl;

    invoke-virtual {p1, p0}, Lcom/inmobi/media/zl;->a(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
