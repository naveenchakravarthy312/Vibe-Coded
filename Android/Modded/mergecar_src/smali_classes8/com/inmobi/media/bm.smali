.class public final Lcom/inmobi/media/bm;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/am;


# instance fields
.field public a:Lcom/inmobi/media/a60;

.field public final b:Lcom/inmobi/media/ud0;


# direct methods
.method public constructor <init>(Landroid/content/Context;DLcom/inmobi/media/lr;ZIJ)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Lcom/inmobi/media/ud0;

    invoke-direct {v0}, Lcom/inmobi/media/ud0;-><init>()V

    iput-object v0, p0, Lcom/inmobi/media/bm;->b:Lcom/inmobi/media/ud0;

    if-nez p5, :cond_0

    move-object p5, p4

    move-wide p3, p2

    move-object p2, p1

    .line 24
    new-instance p1, Lcom/inmobi/media/a60;

    move-wide v1, p7

    move p8, p6

    move-wide p6, v1

    invoke-direct/range {p1 .. p8}, Lcom/inmobi/media/a60;-><init>(Landroid/content/Context;DLcom/inmobi/media/lr;JI)V

    iput-object p1, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    .line 32
    sget-object p2, Lcom/inmobi/media/xr;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {p1}, Lcom/inmobi/media/wr;->b(Lcom/inmobi/media/a60;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/inmobi/media/a60;->b()V

    .line 14
    :cond_0
    sget-object v0, Lcom/inmobi/media/xr;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    invoke-static {v0}, Lcom/inmobi/media/wr;->a(Lcom/inmobi/media/a60;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/lr;->b:Lcom/inmobi/media/lr;

    invoke-virtual {v0, v1, p1, p2}, Lcom/inmobi/media/a60;->a(Lcom/inmobi/media/lr;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/bm;->b:Lcom/inmobi/media/ud0;

    if-eqz v0, :cond_1

    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V
    .locals 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/lr;->c:Lcom/inmobi/media/lr;

    invoke-static {p3}, Lkotlin/ExceptionsKt;->stackTraceToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nError: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Lcom/inmobi/media/a60;->a(Lcom/inmobi/media/lr;Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/bm;->b:Lcom/inmobi/media/ud0;

    if-eqz v0, :cond_1

    .line 6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1
    return-void
.end method

.method public final a(Z)V
    .locals 2

    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "forceSend "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 8
    iget-object v0, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/inmobi/media/a60;->b(Z)V

    :cond_0
    if-nez p1, :cond_2

    .line 9
    iget-object p1, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz p1, :cond_1

    .line 10
    iget-object p1, p1, Lcom/inmobi/media/a60;->f:Lcom/inmobi/media/g80;

    invoke-virtual {p1}, Lcom/inmobi/media/g80;->a()Z

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    goto :goto_0

    .line 11
    :cond_1
    sget-object p1, Lcom/inmobi/media/xr;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object p1, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    invoke-static {p1}, Lcom/inmobi/media/wr;->a(Lcom/inmobi/media/a60;)V

    const/4 p1, 0x0

    .line 12
    iput-object p1, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    :cond_2
    :goto_0
    return-void
.end method

.method public final b()V
    .locals 1

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/inmobi/media/a60;->a()V

    :cond_0
    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/lr;->c:Lcom/inmobi/media/lr;

    invoke-virtual {v0, v1, p1, p2}, Lcom/inmobi/media/a60;->a(Lcom/inmobi/media/lr;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/bm;->b:Lcom/inmobi/media/ud0;

    if-eqz v0, :cond_1

    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1
    return-void
.end method

.method public final c(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/lr;->a:Lcom/inmobi/media/lr;

    invoke-virtual {v0, v1, p1, p2}, Lcom/inmobi/media/a60;->a(Lcom/inmobi/media/lr;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/bm;->b:Lcom/inmobi/media/ud0;

    if-eqz v0, :cond_1

    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1
    return-void
.end method

.method public final d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/bm;->a:Lcom/inmobi/media/a60;

    if-eqz v0, :cond_0

    sget-object v1, Lcom/inmobi/media/lr;->d:Lcom/inmobi/media/lr;

    invoke-virtual {v0, v1, p1, p2}, Lcom/inmobi/media/a60;->a(Lcom/inmobi/media/lr;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/bm;->b:Lcom/inmobi/media/ud0;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "STATE_CHANGE: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1
    return-void
.end method
