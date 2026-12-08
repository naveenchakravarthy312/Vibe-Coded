.class public final Lcom/inmobi/media/me;
.super Lcom/inmobi/media/y6;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final b:Lcom/inmobi/media/au;

.field public final c:Lcom/inmobi/media/xh0;

.field public final d:Lcom/inmobi/media/n90;

.field public final e:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/au;Lcom/inmobi/media/xh0;Lcom/inmobi/media/n90;Lcom/inmobi/media/n90;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Lcom/inmobi/media/me$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/inmobi/media/me$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/au;)V

    invoke-direct {p0, v0}, Lcom/inmobi/media/y6;-><init>(Lkotlin/jvm/functions/Function0;)V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/me;->b:Lcom/inmobi/media/au;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/me;->c:Lcom/inmobi/media/xh0;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/me;->d:Lcom/inmobi/media/n90;

    .line 10
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 p4, -0x1

    invoke-direct {p1, p4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lcom/inmobi/media/me;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 11
    iget-object p1, p2, Lcom/inmobi/media/xh0;->c:Ljava/util/ArrayList;

    .line 12
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 13
    :cond_0
    sget-object p1, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    invoke-virtual {p3, p1}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/au;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/au;->a:Lcom/inmobi/media/i1;

    .line 2
    invoke-static {p0}, Lcom/inmobi/media/cu;->a(Lcom/inmobi/media/i1;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final b(Lcom/inmobi/media/v7;)V
    .locals 9

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/me;->b:Lcom/inmobi/media/au;

    .line 2
    iget p1, p1, Lcom/inmobi/media/au;->e:I

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/me;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 5
    iget-object v1, p0, Lcom/inmobi/media/me;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    move-result v1

    if-gt p1, v1, :cond_0

    goto :goto_2

    .line 6
    :cond_0
    iget-object v1, p0, Lcom/inmobi/media/me;->c:Lcom/inmobi/media/xh0;

    .line 7
    iget-object v1, v1, Lcom/inmobi/media/xh0;->c:Ljava/util/ArrayList;

    .line 8
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 9
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :cond_1
    :goto_0
    if-ge v5, v3, :cond_2

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    move-object v7, v6

    check-cast v7, Lcom/inmobi/media/le;

    add-int/lit8 v8, v0, 0x1

    .line 10
    iget v7, v7, Lcom/inmobi/media/le;->a:I

    if-gt v8, v7, :cond_1

    if-gt v7, p1, :cond_1

    .line 11
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 12
    :cond_2
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    .line 14
    :cond_3
    iget-object p1, p0, Lcom/inmobi/media/me;->d:Lcom/inmobi/media/n90;

    .line 15
    sget-object v0, Lcom/inmobi/media/jy;->a:Lcom/inmobi/media/jy;

    check-cast p1, Lcom/inmobi/media/y6;

    invoke-virtual {p1, v0}, Lcom/inmobi/media/y6;->a(Lcom/inmobi/media/v7;)V

    .line 16
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    move v0, v4

    :goto_1
    if-ge v0, p1, :cond_4

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    check-cast v1, Lcom/inmobi/media/le;

    .line 17
    iget-object v1, v1, Lcom/inmobi/media/le;->b:Ljava/lang/String;

    .line 18
    iget-object v3, p0, Lcom/inmobi/media/me;->b:Lcom/inmobi/media/au;

    .line 19
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    .line 20
    invoke-static {v1, v3, v5}, Lcom/inmobi/media/cu;->a(Ljava/lang/String;Lcom/inmobi/media/au;Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    .line 21
    sget-object v3, Lcom/inmobi/media/s9;->a:Lcom/inmobi/media/s9;

    .line 22
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x0

    .line 191
    invoke-static {v1, v4, v3}, Lcom/inmobi/media/s9;->a(Ljava/lang/String;ZLcom/inmobi/media/am;)V

    goto :goto_1

    :cond_4
    :goto_2
    return-void
.end method
