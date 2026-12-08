.class public final Lcom/inmobi/media/z1;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Ljava/lang/String;

.field public b:J

.field public c:Ljava/util/Map;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Z

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/z1;->a:Ljava/lang/String;

    const-wide/high16 v0, -0x8000000000000000L

    .line 4
    iput-wide v0, p0, Lcom/inmobi/media/z1;->b:J

    .line 5
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    iput-object p1, p0, Lcom/inmobi/media/z1;->f:Ljava/lang/String;

    .line 7
    const-string p1, ""

    iput-object p1, p0, Lcom/inmobi/media/z1;->g:Ljava/lang/String;

    .line 8
    iput-object p1, p0, Lcom/inmobi/media/z1;->h:Ljava/lang/String;

    .line 12
    const-string p1, "activity"

    iput-object p1, p0, Lcom/inmobi/media/z1;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Lcom/inmobi/media/b2;
    .locals 8

    .line 1
    iget-wide v0, p0, Lcom/inmobi/media/z1;->b:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v0, v0, v2

    if-eqz v0, :cond_7

    .line 5
    new-instance v1, Lcom/inmobi/media/b2;

    .line 6
    iget-wide v2, p0, Lcom/inmobi/media/z1;->b:J

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/z1;->c:Ljava/util/Map;

    const-string v7, "tp"

    if-eqz v0, :cond_0

    .line 8
    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_1

    :cond_0
    const-string v0, ""

    :cond_1
    move-object v4, v0

    .line 9
    iget-object v5, p0, Lcom/inmobi/media/z1;->a:Ljava/lang/String;

    .line 10
    iget-object v6, p0, Lcom/inmobi/media/z1;->e:Ljava/lang/String;

    .line 11
    invoke-direct/range {v1 .. v6}, Lcom/inmobi/media/b2;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    iget-object v0, p0, Lcom/inmobi/media/z1;->d:Ljava/lang/String;

    .line 18
    iput-object v0, v1, Lcom/inmobi/media/b2;->d:Ljava/lang/String;

    .line 19
    iget-object v0, p0, Lcom/inmobi/media/z1;->c:Ljava/util/Map;

    .line 20
    iput-object v0, v1, Lcom/inmobi/media/b2;->c:Ljava/util/Map;

    .line 21
    iget-object v0, p0, Lcom/inmobi/media/z1;->g:Ljava/lang/String;

    .line 22
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 152
    iput-object v0, v1, Lcom/inmobi/media/b2;->h:Ljava/lang/String;

    .line 153
    iget-object v0, p0, Lcom/inmobi/media/z1;->h:Ljava/lang/String;

    .line 154
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 285
    iput-object v0, v1, Lcom/inmobi/media/b2;->i:Ljava/lang/String;

    .line 286
    iget-object v0, p0, Lcom/inmobi/media/z1;->c:Ljava/util/Map;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 287
    const-string v3, "ab-type"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_0

    :cond_2
    move-object v3, v2

    :goto_0
    const-string v4, "inline"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 288
    sget-object v3, Lcom/inmobi/media/b2;->n:Ljava/util/Set;

    if-eqz v0, :cond_3

    .line 289
    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_1

    :cond_3
    move-object v4, v2

    :goto_1
    invoke-static {v3, v4}, Lkotlin/collections/CollectionsKt;->contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    if-eqz v0, :cond_4

    .line 290
    const-string v2, "ab-ad-slot"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    :cond_4
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    const/4 v0, 0x1

    goto :goto_3

    :cond_6
    :goto_2
    const/4 v0, 0x0

    .line 291
    :goto_3
    iput-boolean v0, v1, Lcom/inmobi/media/b2;->j:Z

    .line 292
    iget-object v0, p0, Lcom/inmobi/media/z1;->j:Ljava/lang/String;

    .line 293
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 427
    iput-object v0, v1, Lcom/inmobi/media/b2;->k:Ljava/lang/String;

    .line 428
    iget-object v0, p0, Lcom/inmobi/media/z1;->f:Ljava/lang/String;

    .line 429
    iput-object v0, v1, Lcom/inmobi/media/b2;->g:Ljava/lang/String;

    .line 430
    iget-boolean v0, p0, Lcom/inmobi/media/z1;->i:Z

    .line 431
    iput-boolean v0, v1, Lcom/inmobi/media/b2;->l:Z

    .line 432
    iget-object v0, p0, Lcom/inmobi/media/z1;->k:Ljava/lang/String;

    .line 433
    iput-object v0, v1, Lcom/inmobi/media/b2;->m:Ljava/lang/String;

    return-object v1

    .line 434
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "When the integration type is IM, IM-Plc can\'t be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
