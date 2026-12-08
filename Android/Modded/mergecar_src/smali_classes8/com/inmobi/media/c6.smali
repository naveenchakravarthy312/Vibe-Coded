.class public final Lcom/inmobi/media/c6;
.super Lcom/inmobi/media/p6;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final L:Lcom/inmobi/media/i6;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/inmobi/media/b2;Lcom/inmobi/media/l6;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/inmobi/media/p6;-><init>(Landroid/content/Context;Lcom/inmobi/media/b2;Lcom/inmobi/media/nf0;)V

    .line 3
    new-instance p1, Lcom/inmobi/media/i6;

    invoke-direct {p1}, Lcom/inmobi/media/i6;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/c6;->L:Lcom/inmobi/media/i6;

    return-void
.end method


# virtual methods
.method public final W()Z
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    const-string v1, "r3"

    if-eqz v0, :cond_0

    .line 2
    const-string v2, "canProceedToLoad"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/p6;->E()Z

    .line 4
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v3, v0, :cond_c

    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v4, 0x2

    if-ne v4, v0, :cond_1

    goto/16 :goto_2

    .line 5
    :cond_1
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v5, 0x7

    const-string v6, "InMobi"

    if-ne v5, v0, :cond_3

    .line 6
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v4, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->AD_ACTIVE:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v4}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/16 v4, 0xf

    .line 7
    invoke-virtual {p0, v0, v2, v4}, Lcom/inmobi/media/r3;->b(Lcom/inmobi/ads/InMobiAdRequestStatus;ZS)V

    .line 8
    iget-object v0, p0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 9
    iget-wide v4, v0, Lcom/inmobi/media/b2;->a:J

    .line 10
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "An ad is currently being viewed by the user. Please wait for the user to close the ad before requesting for another ad for placement id: "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 11
    invoke-static {v3, v6, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 12
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_2

    .line 13
    const-string v3, "Ad is active. ignore load"

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return v2

    .line 14
    :cond_3
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v5, 0x4

    if-ne v0, v5, :cond_b

    .line 15
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->z()Z

    move-result v0

    .line 16
    iget-object v5, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_5

    if-eqz v5, :cond_4

    .line 17
    const-string v0, "ad is expired, clearing"

    invoke-virtual {v5, v1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    :cond_4
    invoke-virtual {p0}, Lcom/inmobi/media/p6;->d()V

    goto :goto_1

    :cond_5
    if-eqz v5, :cond_6

    .line 20
    const-string v0, "signalCanShowForStateReady"

    invoke-virtual {v5, v1, v0}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    :cond_6
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_7

    .line 22
    const-string v3, "An ad is ready with the ad unit. Signaling ad load success ..."

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    :cond_7
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object v0

    if-nez v0, :cond_8

    .line 29
    const-string v0, "Listener was garbage collected. Unable to give callback"

    invoke-static {v4, v6, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 30
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_a

    .line 31
    const-string v3, "listener is null. load show callback missed"

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 32
    :cond_8
    iget-object v3, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v3, :cond_9

    .line 33
    const-string v4, "callback - onLoadSuccess"

    invoke-virtual {v3, v1, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    :cond_9
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->d(Lcom/inmobi/media/m3;)V

    :cond_a
    :goto_0
    return v2

    .line 35
    :cond_b
    :goto_1
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->D()V

    return v3

    .line 36
    :cond_c
    :goto_2
    const-string v0, "An ad load is already in progress. Please wait for the load to complete before requesting for another ad"

    invoke-static {v3, v1, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 37
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_d

    .line 38
    const-string v3, "ad load in progress. ignore load"

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    const/16 v0, 0x35

    .line 39
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->b(S)V

    return v2
.end method

.method public final a(Lcom/inmobi/media/k6;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/inmobi/media/m3;->a(Lcom/inmobi/media/k6;)V

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/c6;->L:Lcom/inmobi/media/i6;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    iget-boolean v1, v0, Lcom/inmobi/media/i6;->a:Z

    if-eqz v1, :cond_1

    goto :goto_0

    .line 7
    :cond_1
    sget-object v1, Lcom/inmobi/media/k6;->e:Lcom/inmobi/media/k6;

    if-ne p1, v1, :cond_2

    const/4 p1, 0x1

    .line 8
    iput-boolean p1, v0, Lcom/inmobi/media/i6;->a:Z

    .line 9
    sget-object v0, Lcom/inmobi/media/fl;->d:Lcom/inmobi/media/fl;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/inmobi/media/x6;->a:J

    .line 11
    iget v1, v0, Lcom/inmobi/media/x6;->b:I

    add-int/2addr v1, p1

    iput v1, v0, Lcom/inmobi/media/x6;->b:I

    :cond_2
    :goto_0
    return-void
.end method

.method public final a(Z)V
    .locals 4

    .line 12
    sget-object v0, Lcom/inmobi/media/fl;->d:Lcom/inmobi/media/fl;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_0

    return-void

    .line 14
    :cond_0
    sget-object v2, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "audio_pref_file"

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 15
    iget-object v2, v0, Lcom/inmobi/media/x6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    const/4 v3, 0x0

    if-eqz p1, :cond_1

    add-int/lit8 v2, v2, -0x1

    .line 16
    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    goto :goto_0

    :cond_1
    add-int/lit8 p1, v2, 0x1

    .line 17
    :goto_0
    iget-object v0, v0, Lcom/inmobi/media/x6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 18
    const-string v0, "user_mute_count"

    invoke-virtual {v1, v0, p1, v3}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;IZ)V

    return-void
.end method

.method public final d0()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AdUnit "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " state - CREATED"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "r3"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 3
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->c(B)V

    const/16 v0, 0x869

    .line 4
    invoke-virtual {p0, v0}, Lcom/inmobi/media/c6;->f(S)V

    return-void
.end method

.method public final f(S)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    const-string v1, "r3"

    if-eqz v0, :cond_0

    .line 2
    const-string v2, "onShowFailure"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object v0

    if-nez v0, :cond_1

    .line 5
    const-string v0, "InMobi"

    const-string v2, "Listener was garbage collected. Unable to give callback"

    const/4 v3, 0x2

    invoke-static {v3, v0, v2}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_3

    .line 7
    const-string v2, "listener is null. show fail callback missed. "

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 8
    :cond_1
    iget-object v2, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v2, :cond_2

    .line 9
    const-string v3, "callback - onAdShowFailed"

    invoke-virtual {v2, v1, v3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_2
    invoke-virtual {v0}, Lcom/inmobi/media/m3;->b()V

    :cond_3
    :goto_0
    if-eqz p1, :cond_5

    .line 11
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_4

    .line 12
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "show failed - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    :cond_4
    invoke-virtual {p0, p1}, Lcom/inmobi/media/r3;->d(S)V

    :cond_5
    return-void
.end method

.method public final i(Lcom/inmobi/media/b70;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    const-string v1, "r3"

    if-eqz v0, :cond_0

    .line 2
    const-string v2, "onRenderViewVisible"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v2, 0x4

    if-ne v0, v2, :cond_2

    .line 4
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 5
    iget-object v2, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v2, :cond_1

    .line 6
    const-string v3, "callback - onAdDisplayed"

    invoke-virtual {v2, v1, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_1
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/media/m3;)V

    .line 10
    :cond_2
    invoke-super {p0, p1}, Lcom/inmobi/media/p6;->i(Lcom/inmobi/media/b70;)V

    return-void
.end method

.method public final m()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "audio"

    return-object v0
.end method
