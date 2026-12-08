.class public final Lcom/inmobi/media/w90;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:Ljava/lang/String;

.field public b:Lcom/inmobi/media/oa0;

.field public synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lcom/inmobi/media/z90;

.field public e:I


# direct methods
.method public constructor <init>(Lcom/inmobi/media/z90;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/w90;->d:Lcom/inmobi/media/z90;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/w90;->c:Ljava/lang/Object;

    iget p1, p0, Lcom/inmobi/media/w90;->e:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/inmobi/media/w90;->e:I

    iget-object p1, p0, Lcom/inmobi/media/w90;->d:Lcom/inmobi/media/z90;

    const/4 v0, 0x0

    invoke-static {p1, v0, v0, p0}, Lcom/inmobi/media/z90;->a(Lcom/inmobi/media/z90;Ljava/lang/String;Lcom/inmobi/media/oa0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
