.class public final Lcom/inmobi/media/wt;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/e0;

.field public final b:Lkotlin/Lazy;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/e0;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/wt;->a:Lcom/inmobi/media/e0;

    .line 7
    new-instance p1, Lcom/inmobi/media/wt$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/inmobi/media/wt$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/wt;)V

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/inmobi/media/wt;->b:Lkotlin/Lazy;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/wt;)Lcom/inmobi/media/rt;
    .locals 2

    .line 1
    new-instance v0, Lcom/inmobi/media/rt;

    iget-object p0, p0, Lcom/inmobi/media/wt;->a:Lcom/inmobi/media/e0;

    .line 2
    iget-object v1, p0, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    .line 3
    iget-object p0, p0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 4
    iget-object p0, p0, Lcom/inmobi/media/u3;->d:Lcom/inmobi/media/i1;

    .line 5
    invoke-direct {v0, v1, p0}, Lcom/inmobi/media/rt;-><init>(Lcom/inmobi/media/n0;Lcom/inmobi/media/i1;)V

    return-object v0
.end method
