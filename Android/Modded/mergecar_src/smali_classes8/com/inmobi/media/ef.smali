.class public final Lcom/inmobi/media/ef;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:Lcom/inmobi/media/kf0;

.field public b:Lcom/inmobi/media/bf;

.field public c:Z

.field public d:Z

.field public e:I

.field public f:I

.field public g:J

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/inmobi/media/lf;

.field public j:I


# direct methods
.method public constructor <init>(Lcom/inmobi/media/lf;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ef;->i:Lcom/inmobi/media/lf;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ef;->h:Ljava/lang/Object;

    iget p1, p0, Lcom/inmobi/media/ef;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/inmobi/media/ef;->j:I

    iget-object p1, p0, Lcom/inmobi/media/ef;->i:Lcom/inmobi/media/lf;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Lcom/inmobi/media/lf;->a(Lcom/inmobi/media/lf;ZLkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
