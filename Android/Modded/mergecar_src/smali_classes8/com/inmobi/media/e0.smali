.class public final Lcom/inmobi/media/e0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/zj;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/u3;

.field public final b:Lcom/inmobi/media/n0;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/n0;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    iput-object p1, p0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 5
    iput-object p2, p0, Lcom/inmobi/media/e0;->b:Lcom/inmobi/media/n0;

    return-void
.end method


# virtual methods
.method public final a()Lcom/inmobi/media/am;
    .locals 1

    iget-object v0, p0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 1
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    return-object v0
.end method

.method public final b()Lkotlinx/coroutines/CoroutineScope;
    .locals 1

    iget-object v0, p0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 1
    iget-object v0, v0, Lcom/inmobi/media/u3;->e:Lkotlinx/coroutines/CoroutineScope;

    return-object v0
.end method

.method public final c()Lcom/inmobi/media/s1;
    .locals 1

    iget-object v0, p0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 1
    iget-object v0, v0, Lcom/inmobi/media/u3;->f:Lcom/inmobi/media/s1;

    return-object v0
.end method
