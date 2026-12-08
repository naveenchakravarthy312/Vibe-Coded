.class public final Lcom/inmobi/media/ff;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:J

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcom/inmobi/media/lf;

.field public d:I


# direct methods
.method public constructor <init>(Lcom/inmobi/media/lf;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ff;->c:Lcom/inmobi/media/lf;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Lcom/inmobi/media/ff;->b:Ljava/lang/Object;

    iget p1, p0, Lcom/inmobi/media/ff;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/inmobi/media/ff;->d:I

    iget-object p1, p0, Lcom/inmobi/media/ff;->c:Lcom/inmobi/media/lf;

    const-wide/16 v0, 0x0

    .line 1
    invoke-virtual {p1, v0, v1, p0}, Lcom/inmobi/media/lf;->a(JLkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
