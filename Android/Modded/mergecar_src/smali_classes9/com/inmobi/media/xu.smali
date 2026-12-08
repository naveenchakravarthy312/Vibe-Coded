.class public final Lcom/inmobi/media/xu;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/yu;

.field public b:J

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public final e:Lcom/inmobi/media/cq;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/yu;)V
    .locals 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 7
    new-instance v3, Lcom/inmobi/media/vu;

    invoke-direct {v3, p0}, Lcom/inmobi/media/vu;-><init>(Lcom/inmobi/media/xu;)V

    .line 36
    new-instance v4, Lcom/inmobi/media/wu;

    invoke-direct {v4, p0}, Lcom/inmobi/media/wu;-><init>(Lcom/inmobi/media/xu;)V

    .line 57
    new-instance v2, Lcom/inmobi/media/dq;

    .line 58
    iget-object v0, p1, Lcom/inmobi/media/yu;->d:Lcom/inmobi/media/hq;

    .line 59
    iget-object v0, v0, Lcom/inmobi/media/hq;->i:Ljava/lang/String;

    .line 60
    iget-object v1, p1, Lcom/inmobi/media/yu;->b:Lcom/inmobi/media/n0;

    .line 61
    iget-object v1, v1, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 62
    iget-object v1, v1, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 63
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig;->isCCTEnabled()Z

    move-result v1

    const/4 v5, 0x0

    const/16 v6, 0x10

    .line 64
    invoke-direct {v2, v5, v0, v1, v6}, Lcom/inmobi/media/dq;-><init>(ZLjava/lang/String;ZI)V

    .line 71
    new-instance v0, Lcom/inmobi/media/cq;

    .line 72
    iget-object v1, p1, Lcom/inmobi/media/yu;->a:Landroid/content/Context;

    .line 73
    iget-object v5, p1, Lcom/inmobi/media/yu;->d:Lcom/inmobi/media/hq;

    .line 74
    iget-object v6, p1, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    const/16 v7, 0x80

    .line 75
    invoke-direct/range {v0 .. v7}, Lcom/inmobi/media/cq;-><init>(Landroid/content/Context;Lcom/inmobi/media/dq;Lcom/inmobi/media/vu;Lcom/inmobi/media/f50;Lcom/inmobi/media/hq;Lcom/inmobi/media/am;I)V

    iput-object v0, p0, Lcom/inmobi/media/xu;->e:Lcom/inmobi/media/cq;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/inmobi/media/xu;->b:J

    .line 2
    iget-object v2, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 3
    iget-object v2, v2, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    if-eqz v2, :cond_0

    .line 4
    iget-object v3, p0, Lcom/inmobi/media/xu;->c:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "handleLandingPageUrl: viewTouchTimestamp="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lastClickedAssetUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v2, Lcom/inmobi/media/bm;

    const-string v1, "PublisherViewClickHandler"

    invoke-virtual {v2, v1, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/xu;->c:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/inmobi/media/xu;->d:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/inmobi/media/xu;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final a(Landroid/content/Intent;)V
    .locals 7

    .line 33
    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 34
    iget-object v1, v0, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    const-string v2, "PublisherViewClickHandler"

    if-eqz v1, :cond_0

    .line 35
    iget-object v0, v0, Lcom/inmobi/media/yu;->b:Lcom/inmobi/media/n0;

    .line 36
    iget-object v3, v0, Lcom/inmobi/media/n0;->e:Ljava/lang/String;

    .line 37
    iget-object v0, v0, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 38
    iget-object v0, v0, Lcom/inmobi/media/v3;->a:Lcom/inmobi/media/t20;

    .line 39
    iget-wide v4, v0, Lcom/inmobi/media/t20;->a:J

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "openEmbeddedBrowser: creativeId="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", placementId="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, v2, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 43
    iget-object v0, v0, Lcom/inmobi/media/yu;->b:Lcom/inmobi/media/n0;

    .line 44
    iget-object v0, v0, Lcom/inmobi/media/n0;->e:Ljava/lang/String;

    .line 45
    const-string v1, "creativeId"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 48
    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 49
    iget-object v0, v0, Lcom/inmobi/media/yu;->b:Lcom/inmobi/media/n0;

    .line 50
    iget-object v0, v0, Lcom/inmobi/media/n0;->m:Lcom/inmobi/media/m0;

    .line 51
    iget-object v0, v0, Lcom/inmobi/media/m0;->b:Ljava/lang/String;

    .line 52
    const-string v1, "impressionId"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 58
    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 59
    iget-object v0, v0, Lcom/inmobi/media/yu;->b:Lcom/inmobi/media/n0;

    .line 60
    iget-object v0, v0, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 61
    iget-object v0, v0, Lcom/inmobi/media/v3;->a:Lcom/inmobi/media/t20;

    .line 62
    iget-wide v0, v0, Lcom/inmobi/media/t20;->a:J

    .line 63
    const-string v3, "placementId"

    invoke-virtual {p1, v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 67
    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 68
    iget-boolean v0, v0, Lcom/inmobi/media/yu;->c:Z

    .line 69
    const-string v1, "supportLockScreen"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 71
    sget-object v0, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 72
    iget-object v0, v0, Lcom/inmobi/media/yu;->a:Landroid/content/Context;

    .line 73
    invoke-static {v0, p1}, Lcom/inmobi/media/k80;->a(Landroid/content/Context;Landroid/content/Intent;)V

    .line 74
    iget-object p1, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 75
    iget-object p1, p1, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_1

    .line 76
    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "Embedded browser activity started"

    invoke-virtual {p1, v2, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 7
    iget-object v0, v0, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    const-string v1, "PublisherViewClickHandler"

    if-eqz v0, :cond_0

    .line 8
    invoke-static {p1}, Landroid/webkit/URLUtil;->isNetworkUrl(Ljava/lang/String;)Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "handleLandingPageUrl: processing url="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", isNetworkUrl="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 9
    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    :cond_0
    iget-object v3, p0, Lcom/inmobi/media/xu;->e:Lcom/inmobi/media/cq;

    const/4 v7, 0x0

    const/16 v8, 0x18

    const-string v4, "nativeOpen"

    const/4 v5, 0x0

    move-object v6, p1

    invoke-static/range {v3 .. v8}, Lcom/inmobi/media/cq;->a(Lcom/inmobi/media/cq;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;I)Lcom/inmobi/media/bq;

    move-result-object p1

    .line 14
    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 15
    iget-object v0, v0, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    if-eqz v0, :cond_1

    .line 16
    iget v2, p1, Lcom/inmobi/media/bq;->a:I

    .line 17
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "processOpenRequest result: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    :cond_1
    iget p1, p1, Lcom/inmobi/media/bq;->a:I

    .line 19
    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    .line 20
    iget-object p1, v0, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    if-eqz p1, :cond_5

    .line 21
    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "Redirection resolved successfully"

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 22
    :cond_2
    iget-object p1, v0, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    if-eqz p2, :cond_4

    if-eqz p1, :cond_3

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Primary URL failed, trying fallback URL: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 24
    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/4 p1, 0x0

    .line 28
    invoke-virtual {p0, p2, p1}, Lcom/inmobi/media/xu;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    if-eqz p1, :cond_5

    .line 32
    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "Landing Page Handling Failed - no fallback URL available"

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public final b()V
    .locals 4

    .line 22
    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 23
    iget-object v1, v0, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    if-eqz v1, :cond_0

    .line 24
    iget-object v0, v0, Lcom/inmobi/media/yu;->b:Lcom/inmobi/media/n0;

    .line 25
    iget-object v0, v0, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 26
    iget-object v0, v0, Lcom/inmobi/media/v3;->a:Lcom/inmobi/media/t20;

    .line 27
    iget-boolean v0, v0, Lcom/inmobi/media/t20;->g:Z

    .line 28
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "takeAction called, isLockScreen="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v2, "PublisherViewClickHandler"

    invoke-virtual {v1, v2, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 30
    iget-object v0, v0, Lcom/inmobi/media/yu;->b:Lcom/inmobi/media/n0;

    .line 31
    iget-object v0, v0, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 32
    iget-object v0, v0, Lcom/inmobi/media/v3;->a:Lcom/inmobi/media/t20;

    .line 33
    iget-boolean v0, v0, Lcom/inmobi/media/t20;->g:Z

    if-eqz v0, :cond_1

    .line 34
    invoke-virtual {p0}, Lcom/inmobi/media/xu;->a()V

    :cond_1
    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    const-string v1, "PublisherViewClickHandler"

    if-eqz v0, :cond_0

    .line 3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "handleNativeAssetClickUrl: url="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", fallbackUrl="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_0
    iput-object p1, p0, Lcom/inmobi/media/xu;->c:Ljava/lang/String;

    .line 5
    iput-object p2, p0, Lcom/inmobi/media/xu;->d:Ljava/lang/String;

    .line 7
    iget-object p1, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 8
    iget-object p2, p1, Lcom/inmobi/media/yu;->b:Lcom/inmobi/media/n0;

    .line 9
    iget-object p2, p2, Lcom/inmobi/media/n0;->a:Lcom/inmobi/media/v3;

    .line 10
    iget-object p2, p2, Lcom/inmobi/media/v3;->a:Lcom/inmobi/media/t20;

    .line 11
    iget-boolean p2, p2, Lcom/inmobi/media/t20;->g:Z

    .line 12
    iget-object p1, p1, Lcom/inmobi/media/yu;->g:Lcom/inmobi/media/am;

    if-eqz p2, :cond_2

    if-eqz p1, :cond_1

    .line 13
    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "Lock screen ad clicked, firing callback only"

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 15
    iget-object p1, p1, Lcom/inmobi/media/yu;->f:Lcom/inmobi/media/s3;

    .line 16
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    check-cast p1, Lcom/inmobi/media/h;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/h;->a(Ljava/util/Map;)V

    return-void

    :cond_2
    if-eqz p1, :cond_3

    .line 17
    check-cast p1, Lcom/inmobi/media/bm;

    const-string p2, "Firing onAdClicked callback and handling landing page URL"

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    :cond_3
    iget-object p1, p0, Lcom/inmobi/media/xu;->a:Lcom/inmobi/media/yu;

    .line 19
    iget-object p1, p1, Lcom/inmobi/media/yu;->f:Lcom/inmobi/media/s3;

    .line 20
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object p2

    check-cast p1, Lcom/inmobi/media/h;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/h;->a(Ljava/util/Map;)V

    .line 21
    invoke-virtual {p0}, Lcom/inmobi/media/xu;->a()V

    return-void
.end method
