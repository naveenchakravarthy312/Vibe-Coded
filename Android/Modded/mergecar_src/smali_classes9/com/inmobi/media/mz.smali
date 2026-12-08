.class public final Lcom/inmobi/media/mz;
.super Lcom/inmobi/media/pl0;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final synthetic g:I


# instance fields
.field public final d:Lcom/inmobi/media/ql0;

.field public e:Lcom/inmobi/media/l3;

.field public final f:Lcom/inmobi/media/am;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/b70;Lcom/inmobi/media/ql0;Lcom/inmobi/media/l3;Lcom/inmobi/media/am;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1}, Lcom/inmobi/media/pl0;-><init>(Lcom/inmobi/media/b70;)V

    .line 2
    iput-object p2, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    .line 3
    iput-object p3, p0, Lcom/inmobi/media/mz;->e:Lcom/inmobi/media/l3;

    .line 4
    iput-object p4, p0, Lcom/inmobi/media/mz;->f:Lcom/inmobi/media/am;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 32
    iget-object v0, p0, Lcom/inmobi/media/mz;->f:Lcom/inmobi/media/am;

    const-string v1, "mz"

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "destroy"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    :cond_0
    invoke-super {p0}, Lcom/inmobi/media/ql0;->a()V

    const/4 v0, 0x0

    .line 35
    :try_start_0
    iput-object v0, p0, Lcom/inmobi/media/mz;->e:Lcom/inmobi/media/l3;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->a()V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 40
    :try_start_1
    iget-object v2, p0, Lcom/inmobi/media/mz;->f:Lcom/inmobi/media/am;

    if-eqz v2, :cond_1

    const-string v3, "Exception in destroy with message"

    check-cast v2, Lcom/inmobi/media/bm;

    invoke-virtual {v2, v1, v3, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 42
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->a()V

    return-void

    :goto_0
    iget-object v1, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v1}, Lcom/inmobi/media/ql0;->a()V

    throw v0
.end method

.method public final a(Landroid/content/Context;B)V
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/ql0;->a(Landroid/content/Context;B)V

    return-void
.end method

.method public final a(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/mz;->e:Lcom/inmobi/media/l3;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/az;

    .line 7
    iget-byte v1, v0, Lcom/inmobi/media/az;->e:B

    invoke-static {v1}, Lcom/inmobi/media/az;->a(B)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 8
    iget-object v0, v0, Lcom/inmobi/media/az;->f:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/iab/omid/library/inmobi/adsession/AdSession;->removeFriendlyObstruction(Landroid/view/View;)V

    .line 9
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/ql0;->a(Landroid/view/View;)V

    return-void
.end method

.method public final a(Landroid/view/View;Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/mz;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addFriendlyView with obstruction code: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "mz"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/mz;->e:Lcom/inmobi/media/l3;

    if-eqz v0, :cond_1

    check-cast v0, Lcom/inmobi/media/az;

    .line 3
    iget-byte v1, v0, Lcom/inmobi/media/az;->e:B

    invoke-static {v1}, Lcom/inmobi/media/az;->a(B)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/az;->f:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lcom/iab/omid/library/inmobi/adsession/AdSession;->addFriendlyObstruction(Landroid/view/View;Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;Ljava/lang/String;)V

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/ql0;->a(Landroid/view/View;Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;)V

    return-void
.end method

.method public final a(Ljava/util/Map;)V
    .locals 5

    const-string v0, "Exception in startTrackingForImpression with message : "

    .line 10
    iget-object v1, p0, Lcom/inmobi/media/mz;->f:Lcom/inmobi/media/am;

    const-string v2, "mz"

    if-eqz v1, :cond_0

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v3, "startTrackingForImpression"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/inmobi/media/ql0;->c:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 12
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig;->getViewability()Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;

    move-result-object v1

    .line 13
    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig$ViewabilityConfig;->getOmidConfig()Lcom/inmobi/media/core/config/models/AdConfig$OmidConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/inmobi/media/core/config/models/AdConfig$OmidConfig;->isOmidEnabled()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 14
    sget-object v1, Lcom/inmobi/media/uz;->a:Lcom/inmobi/media/vz;

    .line 15
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    invoke-static {}, Lcom/iab/omid/library/inmobi/Omid;->isActive()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 17
    iget-object v1, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v1}, Lcom/inmobi/media/ql0;->b()Landroid/view/View;

    move-result-object v1

    .line 18
    instance-of v3, v1, Landroid/webkit/WebView;

    if-eqz v3, :cond_1

    check-cast v1, Landroid/webkit/WebView;

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_3

    .line 20
    iget-object v3, p0, Lcom/inmobi/media/mz;->f:Lcom/inmobi/media/am;

    if-eqz v3, :cond_2

    const-string v4, "creating OMSDK session"

    check-cast v3, Lcom/inmobi/media/bm;

    invoke-virtual {v3, v2, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    :cond_2
    iget-object v3, p0, Lcom/inmobi/media/mz;->e:Lcom/inmobi/media/l3;

    if-eqz v3, :cond_3

    check-cast v3, Lcom/inmobi/media/az;

    invoke-virtual {v3, v1, p1}, Lcom/inmobi/media/az;->a(Landroid/webkit/WebView;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/ql0;->a(Ljava/util/Map;)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 28
    :try_start_1
    iget-object v3, p0, Lcom/inmobi/media/mz;->f:Lcom/inmobi/media/am;

    if-eqz v3, :cond_4

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v3, Lcom/inmobi/media/bm;

    invoke-virtual {v3, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 30
    :cond_4
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/ql0;->a(Ljava/util/Map;)V

    return-void

    :goto_1
    iget-object v1, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v1, p1}, Lcom/inmobi/media/ql0;->a(Ljava/util/Map;)V

    throw v0
.end method

.method public final b()Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->b()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final c()Landroid/view/View;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/mz;->f:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "mz"

    const-string v2, "inflateView called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->c()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final d()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/mz;->e:Lcom/inmobi/media/l3;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/az;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/az;->f:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public final e()V
    .locals 5

    const-string v0, "mz"

    const-string v1, "Exception in stopTrackingForImpression with message : "

    .line 1
    :try_start_0
    iget-object v2, p0, Lcom/inmobi/media/mz;->f:Lcom/inmobi/media/am;

    if-eqz v2, :cond_0

    const-string v3, "stopTrackingForImpression"

    check-cast v2, Lcom/inmobi/media/bm;

    invoke-virtual {v2, v0, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    iget-object v2, p0, Lcom/inmobi/media/mz;->e:Lcom/inmobi/media/l3;

    if-eqz v2, :cond_2

    check-cast v2, Lcom/inmobi/media/az;

    .line 3
    iget-object v3, v2, Lcom/inmobi/media/az;->f:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/iab/omid/library/inmobi/adsession/AdSession;->finish()V

    :cond_1
    const/4 v3, 0x0

    .line 4
    iput-object v3, v2, Lcom/inmobi/media/az;->f:Lcom/iab/omid/library/inmobi/adsession/AdSession;

    const/4 v4, 0x3

    .line 5
    iput-byte v4, v2, Lcom/inmobi/media/az;->e:B

    .line 6
    iput-object v3, v2, Lcom/inmobi/media/az;->c:Lcom/iab/omid/library/inmobi/adsession/AdSessionContext;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->e()V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 8
    :try_start_1
    iget-object v3, p0, Lcom/inmobi/media/mz;->f:Lcom/inmobi/media/am;

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v3, Lcom/inmobi/media/bm;

    invoke-virtual {v3, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 10
    :cond_3
    iget-object v0, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v0}, Lcom/inmobi/media/ql0;->e()V

    return-void

    :goto_0
    iget-object v1, p0, Lcom/inmobi/media/mz;->d:Lcom/inmobi/media/ql0;

    invoke-virtual {v1}, Lcom/inmobi/media/ql0;->e()V

    throw v0
.end method
