.class public final Lcom/inmobi/media/gd0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:Landroid/content/Context;

.field public b:Lcom/inmobi/media/sb0;

.field public c:Lcom/inmobi/media/wc0;

.field public d:Lcom/inmobi/media/hm0;

.field public e:Lkotlin/jvm/functions/Function2;

.field public f:Ljava/util/ArrayList;

.field public synthetic g:Ljava/lang/Object;

.field public final synthetic h:Lcom/inmobi/media/id0;

.field public i:I


# direct methods
.method public constructor <init>(Lcom/inmobi/media/id0;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/gd0;->h:Lcom/inmobi/media/id0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/gd0;->g:Ljava/lang/Object;

    iget p1, p0, Lcom/inmobi/media/gd0;->i:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/inmobi/media/gd0;->i:I

    iget-object v0, p0, Lcom/inmobi/media/gd0;->h:Lcom/inmobi/media/id0;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v8, p0

    invoke-virtual/range {v0 .. v8}, Lcom/inmobi/media/id0;->a(Landroid/content/Context;Lcom/inmobi/media/mb0;Lcom/inmobi/media/sb0;Lcom/inmobi/media/core/config/models/SignalsConfig$SynapseConfig;Lcom/inmobi/media/wc0;Lcom/inmobi/media/hm0;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/jvm/internal/ContinuationImpl;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
