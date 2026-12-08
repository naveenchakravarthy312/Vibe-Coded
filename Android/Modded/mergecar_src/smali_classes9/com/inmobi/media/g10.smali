.class public final Lcom/inmobi/media/g10;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:Lcom/inmobi/media/s00;

.field public b:Lcom/inmobi/media/e10;

.field public c:Lcom/inmobi/media/l00;

.field public synthetic d:Ljava/lang/Object;

.field public final synthetic e:Lcom/inmobi/media/i10;

.field public f:I


# direct methods
.method public constructor <init>(Lcom/inmobi/media/i10;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/g10;->e:Lcom/inmobi/media/i10;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/g10;->d:Ljava/lang/Object;

    iget p1, p0, Lcom/inmobi/media/g10;->f:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/inmobi/media/g10;->f:I

    iget-object p1, p0, Lcom/inmobi/media/g10;->e:Lcom/inmobi/media/i10;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Lcom/inmobi/media/i10;->a(Lcom/inmobi/media/s00;Lcom/inmobi/media/e10;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
