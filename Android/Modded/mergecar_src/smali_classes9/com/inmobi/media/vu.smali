.class public final Lcom/inmobi/media/vu;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/tp;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/xu;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/xu;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/vu;->a:Lcom/inmobi/media/xu;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 11

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/vu;->a:Lcom/inmobi/media/xu;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    .line 5
    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "PublisherViewClickHandler"

    const-string v2, "User left application"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/vu;->a:Lcom/inmobi/media/xu;

    .line 7
    iget-object v0, v0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 8
    iget-object v0, v0, Lcom/inmobi/media/yu;->f:Lcom/inmobi/media/s3;

    .line 9
    check-cast v0, Lcom/inmobi/media/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    check-cast v0, Lcom/inmobi/media/ot;

    .line 11
    iget-object v0, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 12
    instance-of v1, v0, Lcom/inmobi/media/q70;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast v0, Lcom/inmobi/media/q70;

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_3

    .line 13
    iget-object v1, v0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 14
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 15
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_2

    .line 16
    const-string v3, "AUM-RenderedState"

    const-string v4, "onUserLeftApplication"

    invoke-virtual {v1, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    :cond_2
    sget-object v5, Lcom/inmobi/media/nm;->g:Lkotlinx/coroutines/CoroutineScope;

    .line 18
    new-instance v8, Lcom/inmobi/media/p70;

    invoke-direct {v8, v0, v2}, Lcom/inmobi/media/p70;-><init>(Lcom/inmobi/media/q70;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_3
    return-void
.end method

.method public final a(Landroid/content/Intent;)V
    .locals 4

    .line 23
    iget-object v0, p0, Lcom/inmobi/media/vu;->a:Lcom/inmobi/media/xu;

    .line 24
    iget-object v0, v0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 25
    iget-object v0, v0, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    .line 26
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Starting activity: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "PublisherViewClickHandler"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/vu;->a:Lcom/inmobi/media/xu;

    .line 28
    invoke-virtual {v0, p1}, Lcom/inmobi/media/xu;->a(Landroid/content/Intent;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    iget-object p1, p0, Lcom/inmobi/media/vu;->a:Lcom/inmobi/media/xu;

    .line 20
    iget-object p1, p1, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 21
    iget-object p1, p1, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_0

    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Landing page error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p1, Lcom/inmobi/media/bm;

    const-string p3, "PublisherViewClickHandler"

    invoke-virtual {p1, p3, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method
