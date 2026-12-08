.class public final Lcom/inmobi/media/bl0;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/n0;

.field public final b:[Z


# direct methods
.method public constructor <init>(Lcom/inmobi/media/n0;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/bl0;->a:Lcom/inmobi/media/n0;

    const/4 p1, 0x5

    .line 3
    new-array v0, p1, [Z

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_0

    aput-boolean v1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iput-object v0, p0, Lcom/inmobi/media/bl0;->b:[Z

    return-void
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/ns;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    instance-of v0, p1, Lcom/inmobi/media/mj0;

    if-eqz v0, :cond_0

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/bl0;->a:Lcom/inmobi/media/n0;

    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 3
    const-string v0, "VideoLoadStarted"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 4
    :cond_0
    instance-of v0, p1, Lcom/inmobi/media/pj0;

    if-eqz v0, :cond_1

    .line 5
    iget-object p1, p0, Lcom/inmobi/media/bl0;->a:Lcom/inmobi/media/n0;

    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 6
    const-string v0, "VideoLoadSuccess"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 7
    :cond_1
    instance-of v0, p1, Lcom/inmobi/media/vk0;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 8
    iget-object p1, p0, Lcom/inmobi/media/bl0;->b:[Z

    const/4 v0, 0x0

    aget-boolean v2, p1, v0

    if-eqz v2, :cond_2

    goto/16 :goto_0

    .line 9
    :cond_2
    aput-boolean v1, p1, v0

    .line 10
    iget-object p1, p0, Lcom/inmobi/media/bl0;->a:Lcom/inmobi/media/n0;

    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 11
    const-string v0, "VideoStart"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 12
    :cond_3
    instance-of v0, p1, Lcom/inmobi/media/hj0;

    if-eqz v0, :cond_5

    .line 13
    iget-object p1, p0, Lcom/inmobi/media/bl0;->b:[Z

    aget-boolean v0, p1, v1

    if-eqz v0, :cond_4

    goto/16 :goto_0

    .line 14
    :cond_4
    aput-boolean v1, p1, v1

    .line 15
    iget-object p1, p0, Lcom/inmobi/media/bl0;->a:Lcom/inmobi/media/n0;

    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 16
    const-string v0, "VideoFirstQuartile"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 17
    :cond_5
    instance-of v0, p1, Lcom/inmobi/media/tk0;

    if-eqz v0, :cond_7

    .line 18
    iget-object p1, p0, Lcom/inmobi/media/bl0;->b:[Z

    const/4 v0, 0x2

    aget-boolean v2, p1, v0

    if-eqz v2, :cond_6

    goto :goto_0

    .line 19
    :cond_6
    aput-boolean v1, p1, v0

    .line 20
    iget-object p1, p0, Lcom/inmobi/media/bl0;->a:Lcom/inmobi/media/n0;

    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 21
    const-string v0, "VideoSecondQuartile"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 22
    :cond_7
    instance-of v0, p1, Lcom/inmobi/media/cl0;

    if-eqz v0, :cond_9

    .line 23
    iget-object p1, p0, Lcom/inmobi/media/bl0;->b:[Z

    const/4 v0, 0x3

    aget-boolean v2, p1, v0

    if-eqz v2, :cond_8

    goto :goto_0

    .line 24
    :cond_8
    aput-boolean v1, p1, v0

    .line 25
    iget-object p1, p0, Lcom/inmobi/media/bl0;->a:Lcom/inmobi/media/n0;

    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 26
    const-string v0, "VideoThirdQuartile"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 27
    :cond_9
    instance-of v0, p1, Lcom/inmobi/media/zh0;

    if-eqz v0, :cond_b

    .line 28
    iget-object p1, p0, Lcom/inmobi/media/bl0;->b:[Z

    const/4 v0, 0x4

    aget-boolean v2, p1, v0

    if-eqz v2, :cond_a

    goto :goto_0

    .line 29
    :cond_a
    aput-boolean v1, p1, v0

    .line 30
    iget-object p1, p0, Lcom/inmobi/media/bl0;->a:Lcom/inmobi/media/n0;

    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 31
    const-string v0, "VideoComplete"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void

    .line 32
    :cond_b
    instance-of p1, p1, Lcom/inmobi/media/ai0;

    if-eqz p1, :cond_c

    .line 33
    iget-object p1, p0, Lcom/inmobi/media/bl0;->a:Lcom/inmobi/media/n0;

    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 34
    invoke-static {p1}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    const/16 v0, 0x42

    .line 35
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    const-string v1, "errorCode"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    const-string v0, "VideoLoadFailure"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    :cond_c
    :goto_0
    return-void
.end method
