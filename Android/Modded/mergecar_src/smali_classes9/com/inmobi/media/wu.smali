.class public final Lcom/inmobi/media/wu;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/f50;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/xu;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/xu;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/wu;->a:Lcom/inmobi/media/xu;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    iget-object p1, p0, Lcom/inmobi/media/wu;->a:Lcom/inmobi/media/xu;

    .line 11
    iget-object p1, p1, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 12
    iget-object p1, p1, Lcom/inmobi/media/yu;->e:Lcom/inmobi/media/rt;

    .line 13
    iget-object p1, p1, Lcom/inmobi/media/rt;->a:Lcom/inmobi/media/n0;

    .line 14
    invoke-static {p1}, Lcom/inmobi/media/se0;->a(Lcom/inmobi/media/n0;)Ljava/util/Map;

    move-result-object p1

    .line 15
    const-string v0, "BlockAutoRedirection"

    invoke-static {v0, p1}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public final a()Z
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/wu;->a:Lcom/inmobi/media/xu;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/yu;->b:Lcom/inmobi/media/n0;

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 5
    iget-object v0, v0, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 6
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getUserTouchResetTime()J

    move-result-wide v0

    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 8
    iget-object v4, p0, Lcom/inmobi/media/wu;->a:Lcom/inmobi/media/xu;

    .line 9
    iget-wide v4, v4, Lcom/inmobi/media/xu;->b:J

    sub-long/2addr v2, v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_0

    cmp-long v0, v2, v0

    if-gez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final c()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/wu;->a:Lcom/inmobi/media/xu;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/yu;->b:Lcom/inmobi/media/n0;

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 5
    iget-object v0, v0, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 6
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getRendering()Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$RenderingConfig;->getAutoRedirectionEnforcement()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7
    invoke-virtual {p0}, Lcom/inmobi/media/wu;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public final getViewTouchTimestamp()J
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/wu;->a:Lcom/inmobi/media/xu;

    .line 2
    iget-wide v0, v0, Lcom/inmobi/media/xu;->b:J

    return-wide v0
.end method
