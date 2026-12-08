.class public final Lcom/inmobi/media/lo;
.super Lcom/inmobi/media/r3;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public G:I

.field public H:Z

.field public I:Z

.field public final J:Lcom/inmobi/media/xd0;

.field public K:Lkotlin/jvm/functions/Function0;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/inmobi/media/b2;Lcom/inmobi/media/no;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/inmobi/media/r3;-><init>(Landroid/content/Context;Lcom/inmobi/media/b2;Lcom/inmobi/media/m3;)V

    .line 13
    new-instance v0, Lcom/inmobi/media/xd0;

    invoke-direct {v0}, Lcom/inmobi/media/xd0;-><init>()V

    iput-object v0, p0, Lcom/inmobi/media/lo;->J:Lcom/inmobi/media/xd0;

    .line 14
    iget-wide v0, p2, Lcom/inmobi/media/b2;->a:J

    .line 15
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Creating new adUnit for adPlacement-ID : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    invoke-virtual {p0, p1, p2, p3}, Lcom/inmobi/media/r3;->a(Landroid/content/Context;Lcom/inmobi/media/b2;Lcom/inmobi/media/m3;)V

    .line 17
    invoke-super {p0}, Lcom/inmobi/media/r3;->L()V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/lo;Lcom/inmobi/media/ze;)Lkotlin/Unit;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 152
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v1, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->NETWORK_UNREACHABLE:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v1}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    .line 153
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_1

    const/16 v1, 0x15

    if-eq p1, v1, :cond_0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/16 p1, 0x84f

    goto :goto_1

    :pswitch_1
    const/16 p1, 0x84e

    goto :goto_1

    :pswitch_2
    const/16 p1, 0x84d

    goto :goto_1

    :pswitch_3
    const/16 p1, 0x84c

    goto :goto_1

    :pswitch_4
    const/16 p1, 0x84b

    goto :goto_1

    :cond_0
    const/16 p1, 0x8b5

    goto :goto_1

    :cond_1
    :goto_0
    const/16 p1, 0x84a

    :goto_1
    const/4 v1, 0x1

    .line 154
    invoke-virtual {p0, v0, v1, p1}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;ZS)V

    .line 159
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0xc
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static final a(Lcom/inmobi/media/lo;S)Lkotlin/Unit;
    .locals 3

    const/4 v0, 0x2

    .line 218
    const-string v1, "InMobiInterstitial"

    const-string v2, "RenderProcess of the WebView has crashed. Please create another adUnit"

    invoke-static {v0, v1, v2}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 219
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 220
    const-string v1, "lo"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    :cond_0
    invoke-virtual {p0, p1}, Lcom/inmobi/media/r3;->a(S)V

    const/4 p1, 0x0

    .line 222
    iput-object p1, p0, Lcom/inmobi/media/lo;->K:Lkotlin/jvm/functions/Function0;

    .line 223
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/b70;Lcom/inmobi/media/lo;I)V
    .locals 1

    .line 172
    invoke-virtual {p0}, Lcom/inmobi/media/b70;->o()V

    const/4 p0, 0x0

    .line 173
    invoke-virtual {p1, p2, p0}, Lcom/inmobi/media/r3;->a(IZ)V

    .line 174
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "destroyContainer caller="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " does not edit indexes"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/inmobi/media/r3;->b(Ljava/lang/String;)V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/lo;)V
    .locals 5

    .line 175
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->e()V

    .line 176
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    const-string v1, "InMobiInterstitial"

    if-eqz v0, :cond_0

    .line 177
    iget-object v2, p0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 178
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Interstitial ad dismissed for placement id: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 179
    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 184
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/inmobi/media/m3;->a()V

    return-void

    .line 185
    :cond_1
    iget-object p0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p0, :cond_2

    .line 186
    const-string v0, "Listener was garbage collected. Unable to give callback"

    invoke-virtual {p0, v1, v0}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static final a(Lcom/inmobi/media/lo;Lcom/inmobi/media/b70;ILandroid/content/Context;I)V
    .locals 3

    .line 9
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 10
    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 11
    iget-object v1, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 12
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    if-ltz v0, :cond_3

    .line 13
    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 14
    invoke-virtual {p0, p3}, Lcom/inmobi/media/lo;->b(Landroid/content/Context;)S

    move-result p2

    if-nez p2, :cond_2

    const/4 p2, 0x1

    .line 16
    invoke-virtual {p0, p4, p2}, Lcom/inmobi/media/r3;->b(IZ)V

    .line 17
    iget-object p2, p0, Lcom/inmobi/media/r3;->k:Landroid/os/Handler;

    if-eqz p2, :cond_1

    .line 18
    new-instance p3, Lcom/inmobi/media/lo$$ExternalSyntheticLambda9;

    invoke-direct {p3, p1, p0, p4}, Lcom/inmobi/media/lo$$ExternalSyntheticLambda9;-><init>(Lcom/inmobi/media/b70;Lcom/inmobi/media/lo;I)V

    .line 19
    iget-object p0, p0, Lcom/inmobi/media/r3;->c:Lcom/inmobi/media/core/config/models/AdConfig;

    .line 20
    invoke-virtual {p0}, Lcom/inmobi/media/core/config/models/AdConfig;->getTimeouts()Lcom/inmobi/unification/sdk/model/initialization/TimeoutConfigurations;

    move-result-object p0

    invoke-virtual {p0}, Lcom/inmobi/unification/sdk/model/initialization/TimeoutConfigurations;->b0()I

    move-result p0

    if-ltz p0, :cond_0

    int-to-long p0, p0

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0x32

    .line 21
    :goto_0
    invoke-virtual {p2, p3, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void

    .line 27
    :cond_2
    invoke-virtual {p0, p4}, Lcom/inmobi/media/r3;->e(I)V

    .line 28
    invoke-virtual {p0, p4, v2}, Lcom/inmobi/media/r3;->b(IZ)V

    return-void

    .line 29
    :cond_3
    invoke-virtual {p0, p2}, Lcom/inmobi/media/r3;->e(I)V

    .line 30
    invoke-virtual {p1, v2}, Lcom/inmobi/media/b70;->b(Z)V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/lo;Lcom/inmobi/media/m3;Landroid/content/Context;)V
    .locals 0

    .line 8
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/lo;->a(Lcom/inmobi/media/m3;Landroid/content/Context;)V

    return-void
.end method

.method public static final b(Lcom/inmobi/media/lo;)V
    .locals 1

    .line 67
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lo;->f(Lcom/inmobi/media/m3;)V

    return-void
.end method

.method public static final c(Lcom/inmobi/media/lo;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lo;->g(Lcom/inmobi/media/m3;)V

    return-void
.end method

.method public static final d(Lcom/inmobi/media/lo;)Lkotlin/Unit;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->Z()V

    .line 2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final e(Lcom/inmobi/media/lo;)V
    .locals 4

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->O()V

    .line 4
    iget-boolean v0, p0, Lcom/inmobi/media/r3;->t:Z

    if-eqz v0, :cond_1

    .line 5
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->s()Lcom/inmobi/media/ads/network/common/model/AdSet;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getAds()Ljava/util/LinkedList;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move v2, v1

    :goto_1
    if-ge v2, v0, :cond_1

    .line 6
    iget v3, p0, Lcom/inmobi/media/r3;->p:I

    add-int/2addr v3, v1

    .line 7
    iput v3, p0, Lcom/inmobi/media/r3;->p:I

    .line 8
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->O()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method public final C()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->W()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-super {p0}, Lcom/inmobi/media/r3;->C()V

    :cond_0
    return-void
.end method

.method public final F()V
    .locals 4

    .line 1
    invoke-super {p0}, Lcom/inmobi/media/r3;->F()V

    .line 2
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->t()Ljava/lang/String;

    move-result-object v0

    const-string v1, "html"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/inmobi/media/r3;->t()Ljava/lang/String;

    move-result-object v0

    const-string v1, "htmlUrl"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v1, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->INTERNAL_ERROR:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v1}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/4 v1, 0x1

    const/16 v2, 0x39

    .line 5
    invoke-virtual {p0, v0, v1, v2}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;ZS)V

    return-void

    .line 6
    :cond_0
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_1

    .line 8
    iget-object v1, p0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 9
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Interstitial ad successfully fetched for placement id: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "InMobiInterstitial"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object v0

    const-string v1, "lo"

    if-eqz v0, :cond_3

    .line 11
    iget-object v2, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v2, :cond_2

    .line 12
    const-string v3, "callback - onFetchSuccess"

    invoke-virtual {v2, v1, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    :cond_2
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->c(Lcom/inmobi/media/m3;)V

    return-void

    :cond_3
    const/16 v0, 0x88c

    .line 15
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->c(S)V

    .line 16
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_4

    .line 17
    const-string v2, "listener is null"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public final J()V
    .locals 1

    .line 1
    invoke-super {p0}, Lcom/inmobi/media/r3;->J()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lcom/inmobi/media/lo;->G:I

    .line 3
    iput-boolean v0, p0, Lcom/inmobi/media/lo;->H:Z

    return-void
.end method

.method public final W()Z
    .locals 5

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->E()Z

    move-result v0

    const-string v1, "lo"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 3
    const-string v4, "Some of the dependency libraries for Interstitial not found"

    invoke-virtual {v0, v1, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v1, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->MISSING_REQUIRED_DEPENDENCIES:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v1}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/16 v1, 0x7d7

    .line 6
    invoke-virtual {p0, v0, v2, v1}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;ZS)V

    return v3

    .line 13
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object v0

    if-nez v0, :cond_2

    return v3

    .line 14
    :cond_2
    invoke-virtual {p0, v0}, Lcom/inmobi/media/lo;->h(Lcom/inmobi/media/m3;)Z

    move-result v0

    if-eqz v0, :cond_3

    return v3

    .line 15
    :cond_3
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v4, 0x4

    if-ne v4, v0, :cond_8

    .line 16
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->z()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 17
    invoke-super {p0}, Lcom/inmobi/media/r3;->d()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lcom/inmobi/media/lo;->K:Lkotlin/jvm/functions/Function0;

    goto :goto_1

    .line 19
    :cond_4
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_5

    .line 20
    const-string v2, "An ad is ready with the ad unit. Signaling ad load success ..."

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    :cond_5
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object v0

    if-nez v0, :cond_6

    .line 26
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_7

    .line 27
    const-string v1, "InMobiInterstitial"

    const-string v2, "Listener was garbage collected. Unable to give callback"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 34
    :cond_6
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->c(Lcom/inmobi/media/m3;)V

    .line 35
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->d(Lcom/inmobi/media/m3;)V

    :cond_7
    :goto_0
    return v3

    .line 36
    :cond_8
    :goto_1
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->D()V

    return v2
.end method

.method public final X()I
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->s()Lcom/inmobi/media/ads/network/common/model/AdSet;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getPodSuccessCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-lt v3, v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 2
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->s()Lcom/inmobi/media/ads/network/common/model/AdSet;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/inmobi/media/ads/network/common/model/AdSet;->getAds()Ljava/util/LinkedList;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-lez v3, :cond_2

    move-object v1, v0

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_3
    return v2
.end method

.method public final Y()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/b2;->f:Ljava/lang/String;

    .line 3
    const-string v1, "AB"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/inmobi/media/r3;->c:Lcom/inmobi/media/core/config/models/AdConfig;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getSkipNetCheckHB()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 4
    :goto_0
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    const-string v2, "lo"

    if-eqz v1, :cond_2

    if-eqz v0, :cond_1

    .line 5
    const-string v1, "renderAd without internet check"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->Z()V

    return-void

    :cond_2
    if-eqz v0, :cond_3

    .line 8
    const-string v1, "renderAd"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_3
    new-instance v0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/inmobi/media/lo$$ExternalSyntheticLambda6;-><init>(Lcom/inmobi/media/lo;)V

    new-instance v1, Lcom/inmobi/media/lo$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/inmobi/media/lo$$ExternalSyntheticLambda7;-><init>(Lcom/inmobi/media/lo;)V

    invoke-virtual {p0, v0, v1}, Lcom/inmobi/media/r3;->a(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final Z()V
    .locals 6

    const-string v0, "Cannot handle markupType: "

    .line 1
    iget-object v1, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    const-string v2, "lo"

    if-eqz v1, :cond_0

    .line 2
    const-string v3, "renderAdPostInternetCheck"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->J()V

    const/4 v1, 0x1

    .line 5
    :try_start_0
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->N()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 6
    :cond_1
    iget-object v3, p0, Lcom/inmobi/media/r3;->A:Lcom/inmobi/media/x3;

    .line 7
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, v3, Lcom/inmobi/media/x3;->g:J

    .line 9
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->t()Ljava/lang/String;

    move-result-object v3

    .line 10
    const-string v4, "html"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 11
    const-string v4, "htmlUrl"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    .line 12
    :cond_2
    iget-object v3, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v3, :cond_3

    .line 13
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->t()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v2, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :cond_3
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v3, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->INTERNAL_ERROR:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v3}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/16 v3, 0x849

    .line 16
    invoke-virtual {p0, v0, v1, v3}, Lcom/inmobi/media/r3;->b(Lcom/inmobi/ads/InMobiAdRequestStatus;ZS)V

    return-void

    .line 17
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/inmobi/media/r3;->k:Landroid/os/Handler;

    if-eqz v0, :cond_5

    .line 18
    new-instance v3, Lcom/inmobi/media/lo$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0}, Lcom/inmobi/media/lo$$ExternalSyntheticLambda8;-><init>(Lcom/inmobi/media/lo;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    :goto_1
    return-void

    :catch_0
    move-exception v0

    .line 19
    iget-object v3, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v3, :cond_6

    .line 20
    const-string v4, "Exception while loading ad."

    invoke-virtual {v3, v2, v4, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 22
    :cond_6
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v2, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->INTERNAL_ERROR:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v2}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/16 v2, 0x856

    .line 23
    invoke-virtual {p0, v0, v1, v2}, Lcom/inmobi/media/r3;->b(Lcom/inmobi/ads/InMobiAdRequestStatus;ZS)V

    return-void
.end method

.method public final a(B)V
    .locals 6

    const/4 v0, 0x1

    if-ne p1, v0, :cond_5

    .line 94
    iget-boolean v1, p0, Lcom/inmobi/media/r3;->t:Z

    if-eqz v1, :cond_4

    .line 95
    iget-byte p1, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    .line 96
    iget-object p1, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_0

    .line 97
    const-string v2, "lo"

    const-string v3, "RenderView time out"

    invoke-virtual {p1, v2, v3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->X()I

    move-result p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, p1, :cond_2

    .line 99
    iget-object v4, p0, Lcom/inmobi/media/r3;->s:Ljava/util/TreeSet;

    .line 100
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 101
    :cond_2
    :goto_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, p1, v1}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/media/b70;Ljava/lang/Integer;I)V

    .line 102
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->i()V

    .line 103
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->f()V

    .line 105
    new-instance p1, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v1, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->INTERNAL_ERROR:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {p1, v1}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/16 v1, 0x85b

    .line 106
    invoke-virtual {p0, p1, v0, v1}, Lcom/inmobi/media/r3;->b(Lcom/inmobi/ads/InMobiAdRequestStatus;ZS)V

    return-void

    .line 112
    :cond_3
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->f()V

    return-void

    .line 115
    :cond_4
    invoke-super {p0, p1}, Lcom/inmobi/media/r3;->a(B)V

    return-void

    .line 120
    :cond_5
    invoke-super {p0, p1}, Lcom/inmobi/media/r3;->a(B)V

    return-void
.end method

.method public final a(ILcom/inmobi/media/b70;)V
    .locals 0

    return-void
.end method

.method public final a(ILcom/inmobi/media/b70;Landroid/content/Context;)V
    .locals 9

    .line 121
    iget-boolean v0, p0, Lcom/inmobi/media/r3;->t:Z

    const-string v1, "lo"

    if-nez v0, :cond_1

    .line 122
    iget-object p1, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_0

    .line 123
    const-string p2, "Cannot show an pod ad as isPod is not set."

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    move-object v4, p0

    goto/16 :goto_0

    .line 124
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/r3;->s:Ljava/util/TreeSet;

    .line 125
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 126
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 127
    invoke-virtual {v0, p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-le p1, v0, :cond_5

    .line 128
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 129
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_5

    .line 130
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 131
    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 132
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 133
    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/b70;

    if-eqz v0, :cond_2

    .line 134
    iget-boolean v0, v0, Lcom/inmobi/media/b70;->D0:Z

    if-nez v0, :cond_2

    goto :goto_1

    .line 135
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 136
    invoke-virtual {v0, p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v8

    .line 137
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 138
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-ltz v8, :cond_4

    .line 139
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    if-ge v8, v0, :cond_4

    .line 140
    iget v6, p0, Lcom/inmobi/media/r3;->q:I

    if-nez p3, :cond_3

    .line 141
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->o()Landroid/content/Context;

    move-result-object p3

    :cond_3
    move-object v7, p3

    .line 142
    invoke-super {p0, p1, p2, v7}, Lcom/inmobi/media/r3;->a(ILcom/inmobi/media/b70;Landroid/content/Context;)V

    .line 143
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "showPodAdAtIndex "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " does not edit indexes"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/r3;->b(Ljava/lang/String;)V

    .line 144
    iget-object p1, p0, Lcom/inmobi/media/r3;->k:Landroid/os/Handler;

    if-eqz p1, :cond_0

    .line 145
    new-instance v3, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;

    move-object v4, p0

    move-object v5, p2

    invoke-direct/range {v3 .. v8}, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/lo;Lcom/inmobi/media/b70;ILandroid/content/Context;I)V

    invoke-virtual {p1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void

    :cond_4
    move-object v4, p0

    move-object v5, p2

    .line 146
    invoke-virtual {v5, v2}, Lcom/inmobi/media/b70;->b(Z)V

    return-void

    :cond_5
    :goto_1
    move-object v4, p0

    move-object v5, p2

    .line 147
    iget-object p1, v4, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_6

    .line 148
    const-string p2, "Cannot show an pod ad with invalid index passed"

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    :cond_6
    iget-object p1, v4, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 150
    invoke-virtual {p1, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 151
    invoke-virtual {p0, p1, v2}, Lcom/inmobi/media/r3;->b(IZ)V

    return-void
.end method

.method public final a(Lcom/inmobi/media/b70;Landroid/app/Activity;)V
    .locals 3

    .line 31
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 32
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "closeCurrentPodAd "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "r3"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    :cond_0
    iget-boolean v0, p0, Lcom/inmobi/media/r3;->t:Z

    if-eqz v0, :cond_2

    .line 34
    iget-object v0, p0, Lcom/inmobi/media/r3;->s:Ljava/util/TreeSet;

    .line 35
    iget-object v1, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 36
    invoke-virtual {v1, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeSet;->higher(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    .line 38
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lcom/inmobi/media/lo;->a(ILcom/inmobi/media/b70;Landroid/content/Context;)V

    return-void

    .line 40
    :cond_1
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->b()V

    :cond_2
    return-void
.end method

.method public final a(Lcom/inmobi/media/b70;SLjava/lang/String;)V
    .locals 3

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 160
    invoke-super {p0, p1, p2, p3}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/media/b70;SLjava/lang/String;)V

    .line 161
    iget-boolean p3, p0, Lcom/inmobi/media/r3;->t:Z

    if-eqz p3, :cond_2

    .line 162
    iget-object p3, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 163
    invoke-virtual {p3, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p3

    .line 164
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->X()I

    move-result v0

    const/4 v1, 0x1

    if-ge p3, v0, :cond_1

    const/16 v0, 0x859

    if-ne p2, v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    :goto_0
    const/4 v2, 0x0

    .line 167
    invoke-virtual {p0, p1, v2, v0}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/media/b70;Ljava/lang/Integer;I)V

    .line 168
    invoke-virtual {p0, p2}, Lcom/inmobi/media/lo;->f(S)V

    .line 169
    :cond_1
    invoke-virtual {p0, p3, v1}, Lcom/inmobi/media/r3;->a(IZ)V

    return-void

    .line 170
    :cond_2
    invoke-virtual {p0, p2}, Lcom/inmobi/media/lo;->f(S)V

    return-void
.end method

.method public final a(Lcom/inmobi/media/b70;Z)V
    .locals 7

    .line 187
    invoke-super {p0, p1, p2}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/media/b70;Z)V

    .line 188
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    if-eqz p2, :cond_0

    const/16 p1, 0x8ac

    goto :goto_0

    :cond_0
    const/16 p1, 0x8ab

    .line 189
    :goto_0
    new-instance p2, Lcom/inmobi/media/lo$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lcom/inmobi/media/lo$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/lo;S)V

    iput-object p2, p0, Lcom/inmobi/media/lo;->K:Lkotlin/jvm/functions/Function0;

    return-void

    :cond_1
    const-string v1, "lo"

    const-string v2, "InMobiInterstitial"

    const/4 v3, 0x2

    const/4 v4, 0x6

    const-string v5, "RenderProcess of the WebView has crashed. Please create another adUnit"

    if-ne v0, v4, :cond_6

    if-eqz p2, :cond_2

    const/16 v0, 0x8ae

    goto :goto_1

    :cond_2
    const/16 v0, 0x8ad

    .line 190
    :goto_1
    invoke-static {v3, v2, v5}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 191
    iget-object v2, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v2, :cond_3

    .line 192
    invoke-virtual {v2, v1, v5}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    :cond_3
    invoke-static {p1}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/b70;)V

    .line 194
    iget-boolean v1, p0, Lcom/inmobi/media/lo;->H:Z

    if-eqz v1, :cond_4

    goto :goto_4

    .line 197
    :cond_4
    iget v1, p0, Lcom/inmobi/media/lo;->G:I

    if-nez v1, :cond_5

    .line 198
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->a(S)V

    return-void

    .line 200
    :cond_5
    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/b70;->a(ZS)V

    .line 201
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/lo;->f(Lcom/inmobi/media/m3;)V

    return-void

    :cond_6
    const/4 v6, 0x7

    if-ne v0, v6, :cond_c

    if-eqz p2, :cond_7

    const/16 v0, 0x8b0

    goto :goto_2

    :cond_7
    const/16 v0, 0x8af

    .line 202
    :goto_2
    invoke-static {v3, v2, v5}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 203
    iget-object v2, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v2, :cond_8

    .line 204
    invoke-virtual {v2, v1, v5}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    :cond_8
    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/b70;->a(ZS)V

    .line 206
    invoke-static {p1}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/b70;)V

    .line 207
    iget-object p2, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 208
    invoke-virtual {p2}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_9
    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/b70;

    if-eq v0, p1, :cond_9

    if-eqz v0, :cond_9

    .line 209
    invoke-static {v0}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/b70;)V

    goto :goto_3

    .line 210
    :cond_a
    iget-boolean p1, p0, Lcom/inmobi/media/lo;->H:Z

    if-eqz p1, :cond_b

    goto :goto_4

    :cond_b
    const/4 p1, 0x1

    .line 213
    iput-boolean p1, p0, Lcom/inmobi/media/lo;->H:Z

    .line 214
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->e()V

    const/4 p1, 0x0

    .line 215
    iput p1, p0, Lcom/inmobi/media/lo;->G:I

    .line 216
    invoke-virtual {p0, v4}, Lcom/inmobi/media/r3;->c(B)V

    .line 217
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object p1

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Lcom/inmobi/media/m3;->a()V

    :cond_c
    :goto_4
    return-void
.end method

.method public final a(Lcom/inmobi/media/m3;Landroid/content/Context;)V
    .locals 5

    const-string v0, "InMobiInterstitial"

    if-nez p1, :cond_1

    .line 41
    iget-object p1, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_0

    .line 42
    const-string p2, "Listener was garbage collected. Unable to give callback"

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/16 p1, 0x867

    .line 46
    invoke-virtual {p0, p1}, Lcom/inmobi/media/r3;->a(S)V

    return-void

    .line 49
    :cond_1
    iget-object v1, p0, Lcom/inmobi/media/lo;->K:Lkotlin/jvm/functions/Function0;

    if-eqz v1, :cond_2

    .line 50
    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void

    .line 51
    :cond_2
    iget-byte v1, p0, Lcom/inmobi/media/r3;->b:B

    const/16 v2, 0x8

    const/4 v3, 0x2

    const-string v4, "lo"

    if-ne v1, v2, :cond_4

    .line 52
    iget-object p1, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_3

    .line 53
    const-string p2, "unload has been called on this ad. Dont show. "

    invoke-virtual {p1, v4, p2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    :cond_3
    const-string p1, "Failed to show Ad as creative has called unload() on the Ad"

    invoke-static {v3, v4, p1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x8bf

    .line 59
    invoke-virtual {p0, p1}, Lcom/inmobi/media/r3;->a(S)V

    return-void

    .line 60
    :cond_4
    iget-byte v1, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v2, 0x4

    if-ne v1, v2, :cond_9

    .line 61
    invoke-virtual {p0, p1}, Lcom/inmobi/media/r3;->e(Lcom/inmobi/media/m3;)V

    const/4 v0, 0x6

    .line 65
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->c(B)V

    .line 67
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->z()Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 p1, 0x869

    .line 68
    invoke-virtual {p0, p1}, Lcom/inmobi/media/r3;->a(S)V

    const/4 p1, 0x0

    .line 69
    invoke-virtual {p0, p1}, Lcom/inmobi/media/r3;->c(B)V

    .line 70
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->j()Lcom/inmobi/media/b70;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 71
    invoke-interface {p1}, Lcom/inmobi/media/j0;->b()V

    :cond_5
    return-void

    :cond_6
    if-nez p2, :cond_7

    .line 72
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->o()Landroid/content/Context;

    move-result-object p2

    :cond_7
    invoke-virtual {p0, p2}, Lcom/inmobi/media/lo;->b(Landroid/content/Context;)S

    move-result p2

    if-eqz p2, :cond_8

    .line 81
    invoke-virtual {p0, p2}, Lcom/inmobi/media/r3;->a(S)V

    return-void

    .line 83
    :cond_8
    invoke-virtual {p1}, Lcom/inmobi/media/m3;->c()V

    return-void

    .line 84
    :cond_9
    const-string p1, "Ad Load is not complete. Please wait for the Ad to be in a ready state before calling show."

    invoke-static {v3, v0, p1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 85
    iget-object p2, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p2, :cond_a

    .line 86
    invoke-virtual {p2, v4, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    const/4 p2, 0x1

    .line 87
    invoke-static {p2, v4, p1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x868

    .line 88
    invoke-virtual {p0, p1}, Lcom/inmobi/media/r3;->a(S)V

    return-void
.end method

.method public final a(Lcom/inmobi/media/no;Landroid/content/Context;)V
    .locals 2

    .line 3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 4
    invoke-virtual {p0, p1, p2}, Lcom/inmobi/media/lo;->a(Lcom/inmobi/media/m3;Landroid/content/Context;)V

    return-void

    .line 5
    :cond_0
    sget-object v0, Lcom/inmobi/media/pf;->e:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/hs;

    .line 6
    iget-object v0, v0, Lcom/inmobi/media/hs;->a:Landroid/os/Handler;

    .line 7
    new-instance v1, Lcom/inmobi/media/lo$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lcom/inmobi/media/lo$$ExternalSyntheticLambda5;-><init>(Lcom/inmobi/media/lo;Lcom/inmobi/media/m3;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final a([B)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->W()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-super {p0, p1}, Lcom/inmobi/media/r3;->a([B)V

    :cond_0
    return-void
.end method

.method public final a(Lcom/inmobi/media/b70;)Z
    .locals 2

    .line 89
    iget-boolean v0, p0, Lcom/inmobi/media/r3;->t:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 91
    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 92
    iget-object v0, p0, Lcom/inmobi/media/r3;->s:Ljava/util/TreeSet;

    .line 93
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/TreeSet;->higher(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method public final a0()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    const-string v1, "lo"

    if-eqz v0, :cond_0

    .line 2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AdUnit "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " state - READY"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x4

    .line 3
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->c(B)V

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/r3;->A:Lcom/inmobi/media/x3;

    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/inmobi/media/x3;->i:J

    .line 7
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->Q()V

    .line 8
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->T()V

    .line 9
    iget-object v0, p0, Lcom/inmobi/media/lo;->J:Lcom/inmobi/media/xd0;

    const/4 v2, 0x1

    .line 10
    iput-boolean v2, v0, Lcom/inmobi/media/xd0;->a:Z

    .line 11
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->n()Lcom/inmobi/media/m3;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 12
    iget-object v2, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v2, :cond_1

    .line 13
    const-string v3, "signaling Success"

    invoke-virtual {v2, v1, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    :cond_1
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->d(Lcom/inmobi/media/m3;)V

    :cond_2
    return-void
.end method

.method public final b(Landroid/content/Context;)S
    .locals 7

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    const-string v1, "lo"

    .line 3
    const-string v2, ">>> Starting InMobiAdActivity to display interstitial ad ..."

    .line 4
    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->j()Lcom/inmobi/media/b70;

    move-result-object v0

    if-nez v0, :cond_1

    const/16 p1, 0x86b

    return p1

    .line 9
    :cond_1
    const-string v1, "unknown"

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getMarkupType()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 p1, 0x86c

    return p1

    .line 12
    :cond_2
    sget-object v1, Lcom/inmobi/ads/rendering/InMobiAdActivity;->t:Landroid/util/SparseArray;

    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    .line 14
    sget-object v2, Lcom/inmobi/ads/rendering/InMobiAdActivity;->t:Landroid/util/SparseArray;

    .line 15
    invoke-virtual {v2, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 16
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    invoke-direct {v0, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 17
    iget-object v2, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v2, :cond_3

    .line 18
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    sget-object v4, Lcom/inmobi/media/al;->a:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    sget-object v5, Lcom/inmobi/media/al;->a:Ljava/util/HashMap;

    new-instance v6, Ljava/lang/ref/WeakReference;

    invoke-direct {v6, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v5, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    const-string v2, "loggerCacheKey"

    invoke-virtual {v3}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 23
    :cond_3
    const-string v2, "com.inmobi.ads.rendering.InMobiAdActivity.EXTRA_AD_CONTAINER_INDEX"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 25
    const-string v1, "com.inmobi.ads.rendering.InMobiAdActivity.EXTRA_AD_ACTIVITY_TYPE"

    const/16 v2, 0x66

    .line 26
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 31
    const-string v1, "com.inmobi.ads.rendering.InMobiAdActivity.EXTRA_AD_CONTAINER_TYPE"

    .line 32
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->t()Ljava/lang/String;

    move-result-object v2

    .line 33
    const-string v3, "html"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v2, 0xc8

    goto :goto_0

    .line 34
    :cond_4
    const-string v3, "htmlUrl"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    const/16 v2, 0xca

    goto :goto_0

    :cond_5
    const/16 v2, 0xc9

    .line 35
    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 43
    const-string v1, "com.inmobi.ads.rendering.InMobiAdActivity.EXTRA_AD_ACTIVITY_IS_FULL_SCREEN"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-nez p1, :cond_6

    const/16 p1, 0x86d

    return p1

    .line 44
    :cond_6
    iget-boolean v1, p0, Lcom/inmobi/media/r3;->t:Z

    if-eqz v1, :cond_8

    .line 45
    iget-wide v1, p0, Lcom/inmobi/media/r3;->r:J

    const-wide/16 v3, -0x1

    cmp-long v1, v1, v3

    if-nez v1, :cond_7

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 47
    iput-wide v1, p0, Lcom/inmobi/media/r3;->r:J

    .line 48
    :cond_7
    const-string v1, "show startActivity does not edit indexes"

    invoke-virtual {p0, v1}, Lcom/inmobi/media/r3;->b(Ljava/lang/String;)V

    .line 49
    iget v1, p0, Lcom/inmobi/media/r3;->p:I

    if-lez v1, :cond_8

    const/high16 v1, 0x24000000

    .line 50
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 54
    :cond_8
    invoke-static {p1, v0}, Lcom/inmobi/media/k80;->a(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x0

    return p1

    :catch_0
    move-exception p1

    .line 55
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_9

    .line 56
    const-string v1, "InMobiInterstitial"

    const-string v2, "Cannot show ad; SDK encountered an unexpected error"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    :cond_9
    sget-object v0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 61
    invoke-static {p1}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    const/16 p1, 0x86a

    return p1
.end method

.method public final b()V
    .locals 3

    .line 62
    iget-boolean v0, p0, Lcom/inmobi/media/r3;->t:Z

    if-eqz v0, :cond_1

    .line 63
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 64
    const-string v1, "lo"

    const-string v2, "Closing the ad as closeAll is called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/r3;->k:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 66
    new-instance v1, Lcom/inmobi/media/lo$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/inmobi/media/lo$$ExternalSyntheticLambda4;-><init>(Lcom/inmobi/media/lo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public final b0()V
    .locals 12

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "submitAdNotReady "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "r3"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/lo;->J:Lcom/inmobi/media/xd0;

    .line 4
    iget-object v1, p0, Lcom/inmobi/media/r3;->A:Lcom/inmobi/media/x3;

    .line 5
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->q()Lcom/inmobi/media/ads/network/common/model/Ad;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/inmobi/media/ads/network/common/model/Ad;->getMetaInfo()Lcom/inmobi/media/ads/network/common/model/MetaInfo;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/inmobi/media/ads/network/common/model/MetaInfo;->getCreativeType()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v3

    .line 6
    :goto_0
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->s()Lcom/inmobi/media/ads/network/common/model/AdSet;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Lcom/inmobi/media/ads/network/common/model/AdSet;->isRewarded()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    goto :goto_1

    :cond_2
    move-object v4, v3

    .line 7
    :goto_1
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->t()Ljava/lang/String;

    move-result-object v5

    .line 8
    iget-byte v6, p0, Lcom/inmobi/media/r3;->b:B

    .line 9
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->q()Lcom/inmobi/media/ads/network/common/model/Ad;

    move-result-object v7

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Lcom/inmobi/media/ads/network/common/model/Ad;->getImpressionId()Ljava/lang/String;

    move-result-object v3

    .line 10
    :cond_3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 13
    iget-wide v8, v1, Lcom/inmobi/media/x3;->c:J

    .line 14
    sget-object v10, Lcom/inmobi/media/sg0;->a:Lkotlinx/coroutines/CoroutineScope;

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    sub-long/2addr v10, v8

    .line 16
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const-string v9, "latency"

    invoke-virtual {v7, v9, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v6, :cond_4

    const/16 v6, 0x89c

    goto :goto_2

    :cond_4
    const/4 v8, 0x1

    if-ne v6, v8, :cond_5

    const/16 v6, 0x8ea

    goto :goto_2

    :cond_5
    const/4 v8, 0x2

    if-ne v6, v8, :cond_6

    const/16 v6, 0x8eb

    goto :goto_2

    :cond_6
    const/4 v8, 0x3

    if-ne v6, v8, :cond_7

    const/16 v6, 0x8ec

    goto :goto_2

    :cond_7
    const/4 v8, 0x6

    if-ne v6, v8, :cond_8

    const/16 v6, 0x8ed

    goto :goto_2

    :cond_8
    const/4 v8, 0x7

    if-ne v6, v8, :cond_9

    const/16 v6, 0x8a1

    goto :goto_2

    :cond_9
    const/16 v8, 0x8

    if-ne v6, v8, :cond_a

    const/16 v6, 0x8c2

    goto :goto_2

    :cond_a
    const/16 v6, 0x8a2

    .line 17
    :goto_2
    invoke-static {v6}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    const-string v8, "errorCode"

    invoke-virtual {v7, v8, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    const-string v6, "markupType"

    invoke-virtual {v7, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v2, :cond_b

    .line 19
    const-string v5, "creativeType"

    invoke-virtual {v7, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    if-eqz v3, :cond_c

    .line 20
    const-string v2, "impressionId"

    invoke-virtual {v7, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    if-eqz v4, :cond_d

    .line 21
    const-string v2, "isRewarded"

    invoke-virtual {v7, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    :cond_d
    invoke-virtual {v1}, Lcom/inmobi/media/x3;->a()Ljava/lang/String;

    move-result-object v2

    .line 23
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_e

    .line 24
    const-string v3, "metadataBlob"

    invoke-virtual {v7, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    :cond_e
    iget-object v2, v1, Lcom/inmobi/media/x3;->a:Lcom/inmobi/media/r3;

    .line 26
    invoke-virtual {v2}, Lcom/inmobi/media/r3;->m()Ljava/lang/String;

    move-result-object v2

    .line 27
    const-string v3, "adType"

    invoke-virtual {v7, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    invoke-static {}, Lcom/inmobi/media/ud;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "networkType"

    invoke-virtual {v7, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    iget-object v2, v1, Lcom/inmobi/media/x3;->a:Lcom/inmobi/media/r3;

    .line 30
    iget-object v2, v2, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 31
    iget-wide v2, v2, Lcom/inmobi/media/b2;->a:J

    .line 32
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const-string v3, "plId"

    invoke-virtual {v7, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    iget-boolean v0, v0, Lcom/inmobi/media/xd0;->a:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v2, "isAdLoaded"

    invoke-virtual {v7, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    iget-object v0, v1, Lcom/inmobi/media/x3;->a:Lcom/inmobi/media/r3;

    .line 35
    iget-object v0, v0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 36
    iget-object v0, v0, Lcom/inmobi/media/b2;->f:Ljava/lang/String;

    if-eqz v0, :cond_f

    .line 37
    const-string v1, "plType"

    invoke-virtual {v7, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    :cond_f
    const-string v0, "AdNotReady"

    invoke-static {v0, v7}, Lcom/inmobi/media/ge0;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public final c0()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    iget-object v1, p0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Successfully loaded Interstitial ad markup in the WebView for placement id: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4
    const-string v2, "InMobiInterstitial"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->h()V

    .line 9
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->a0()V

    return-void
.end method

.method public final d()V
    .locals 1

    .line 3
    invoke-super {p0}, Lcom/inmobi/media/r3;->d()V

    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Lcom/inmobi/media/lo;->K:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public final declared-synchronized e(Lcom/inmobi/media/b70;)V
    .locals 1

    monitor-enter p0

    .line 1
    :try_start_0
    iget-object p1, p0, Lcom/inmobi/media/r3;->k:Landroid/os/Handler;

    if-eqz p1, :cond_0

    .line 2
    new-instance v0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/inmobi/media/lo$$ExternalSyntheticLambda3;-><init>(Lcom/inmobi/media/lo;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final declared-synchronized f(Lcom/inmobi/media/b70;)V
    .locals 1

    monitor-enter p0

    .line 34
    :try_start_0
    iget-object p1, p0, Lcom/inmobi/media/r3;->k:Landroid/os/Handler;

    if-eqz p1, :cond_0

    .line 35
    new-instance v0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/inmobi/media/lo$$ExternalSyntheticLambda2;-><init>(Lcom/inmobi/media/lo;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final f(Lcom/inmobi/media/m3;)V
    .locals 5

    .line 12
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    const-string v1, "lo"

    if-eqz v0, :cond_0

    .line 13
    iget-byte v2, p0, Lcom/inmobi/media/r3;->b:B

    .line 14
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "handleAdScreenDismissed "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :cond_0
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v2, 0x7

    const/4 v3, 0x6

    if-ne v0, v2, :cond_1

    .line 16
    iget p1, p0, Lcom/inmobi/media/lo;->G:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/inmobi/media/lo;->G:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_5

    .line 18
    invoke-virtual {p0, v3}, Lcom/inmobi/media/r3;->c(B)V

    .line 19
    iget-object p1, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_5

    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "AdUnit "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " state - RENDERED"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 21
    :cond_1
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    if-eq v0, v3, :cond_2

    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/16 v1, 0x8

    if-ne v0, v1, :cond_5

    .line 22
    :cond_2
    iget v0, p0, Lcom/inmobi/media/lo;->G:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/inmobi/media/lo;->G:I

    .line 23
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    const-string v1, "InMobiInterstitial"

    if-eqz v0, :cond_3

    .line 24
    iget-object v2, p0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 25
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Interstitial ad dismissed for placement id: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 26
    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    if-eqz p1, :cond_4

    .line 31
    invoke-virtual {p1}, Lcom/inmobi/media/m3;->a()V

    return-void

    .line 32
    :cond_4
    iget-object p1, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_5

    .line 33
    const-string v0, "Listener was garbage collected. Unable to give callback"

    invoke-virtual {p1, v1, v0}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public final f(S)V
    .locals 4

    .line 1
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 3
    iget-object v1, p0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 4
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to load the Interstitial markup in the WebView for placement id: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5
    const-string v2, "InMobiInterstitial"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_0
    new-instance v0, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v1, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->INTERNAL_ERROR:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v0, v1}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/4 v1, 0x1

    .line 11
    invoke-virtual {p0, v0, v1, p1}, Lcom/inmobi/media/r3;->b(Lcom/inmobi/ads/InMobiAdRequestStatus;ZS)V

    :cond_1
    return-void
.end method

.method public final g(Lcom/inmobi/media/m3;)V
    .locals 4

    .line 1
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const/4 v1, 0x6

    const/4 v2, 0x7

    const/4 v3, 0x1

    if-ne v0, v1, :cond_2

    .line 2
    iget v0, p0, Lcom/inmobi/media/lo;->G:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/inmobi/media/lo;->G:I

    if-ne v0, v3, :cond_1

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    iget-object v1, p0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Successfully displayed Interstitial for placement id: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 6
    const-string v2, "InMobiInterstitial"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_3

    const/4 v0, 0x4

    .line 11
    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->b(B)V

    .line 12
    invoke-virtual {p0, p1}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/media/m3;)V

    return-void

    .line 15
    :cond_1
    invoke-virtual {p0, v2}, Lcom/inmobi/media/r3;->c(B)V

    return-void

    .line 16
    :cond_2
    iget-byte p1, p0, Lcom/inmobi/media/r3;->b:B

    if-ne p1, v2, :cond_3

    .line 17
    iget p1, p0, Lcom/inmobi/media/lo;->G:I

    add-int/2addr p1, v3

    iput p1, p0, Lcom/inmobi/media/lo;->G:I

    :cond_3
    return-void
.end method

.method public final h(Lcom/inmobi/media/m3;)Z
    .locals 6

    .line 1
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    const-string v1, "An ad load is already in progress. Please wait for the load to complete before requesting for another ad for placement id: "

    const-string v2, "InMobiInterstitial"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_1

    .line 2
    iget-object p1, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_0

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5
    invoke-virtual {p1, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_0
    new-instance p1, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v0, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->REPETITIVE_LOAD:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {p1, v0}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/16 v0, 0x7d8

    .line 11
    invoke-virtual {p0, p1, v3, v0}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;ZS)V

    return v4

    :cond_1
    const/4 v5, 0x7

    if-eq v0, v5, :cond_7

    const/4 v5, 0x6

    if-ne v0, v5, :cond_2

    goto :goto_2

    :cond_2
    const/4 v5, 0x2

    if-ne v0, v5, :cond_6

    .line 33
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->t()Ljava/lang/String;

    move-result-object v0

    const-string v5, "html"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lcom/inmobi/media/r3;->t()Ljava/lang/String;

    move-result-object v0

    const-string v5, "htmlUrl"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 44
    :cond_3
    invoke-virtual {p0, p1}, Lcom/inmobi/media/r3;->c(Lcom/inmobi/media/m3;)V

    goto :goto_1

    .line 45
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_5

    .line 46
    iget-object v0, p0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 47
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-virtual {p1, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    :cond_5
    new-instance p1, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v0, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->REPETITIVE_LOAD:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {p1, v0}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/16 v0, 0x7db

    .line 54
    invoke-virtual {p0, p1, v3, v0}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;ZS)V

    :goto_1
    return v4

    :cond_6
    return v3

    .line 55
    :cond_7
    :goto_2
    iget-object p1, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_8

    .line 56
    iget-object v0, p0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "An ad is currently being viewed by the user. Please wait for the user to close the ad before requesting for another ad for placement id: "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 58
    invoke-virtual {p1, v2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    :cond_8
    new-instance p1, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v0, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->AD_ACTIVE:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {p1, v0}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    const/16 v0, 0x7da

    .line 64
    invoke-virtual {p0, p1, v3, v0}, Lcom/inmobi/media/r3;->a(Lcom/inmobi/ads/InMobiAdRequestStatus;ZS)V

    return v4
.end method

.method public final i()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 2
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_4

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 4
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    .line 5
    iget-object v2, p0, Lcom/inmobi/media/r3;->s:Ljava/util/TreeSet;

    .line 6
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_3

    .line 7
    :cond_1
    iget-object v2, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 8
    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/inmobi/media/b70;

    if-eqz v2, :cond_2

    .line 9
    invoke-virtual {v2}, Lcom/inmobi/media/b70;->getMarkupType()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    const-string v4, "htmlUrl"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 10
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    iget-object v3, v2, Lcom/inmobi/media/b70;->A:Lkotlinx/coroutines/Job;

    if-eqz v3, :cond_3

    .line 12
    invoke-interface {v3}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_3

    const/16 v3, 0xc1e

    goto :goto_2

    :cond_3
    const/16 v3, 0xc1f

    .line 13
    :goto_2
    invoke-static {v3}, Lcom/inmobi/media/r3;->e(S)Ljava/lang/String;

    move-result-object v3

    .line 14
    invoke-virtual {p0, v2, v3}, Lcom/inmobi/media/r3;->b(Lcom/inmobi/media/b70;Ljava/lang/String;)V

    .line 15
    invoke-virtual {v2}, Lcom/inmobi/media/b70;->i()V

    :cond_4
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    :goto_4
    return-void
.end method

.method public final m()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "int"

    return-object v0
.end method

.method public final m(Lcom/inmobi/media/b70;)V
    .locals 7

    .line 2
    invoke-super {p0, p1}, Lcom/inmobi/media/r3;->m(Lcom/inmobi/media/b70;)V

    .line 3
    iget-boolean v0, p0, Lcom/inmobi/media/r3;->t:Z

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 5
    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 6
    iget v0, p0, Lcom/inmobi/media/r3;->q:I

    const-string v3, "lo"

    if-ge p1, v0, :cond_0

    .line 7
    iget-object v1, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_5

    .line 8
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Ignoring loaded ad with index "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " as current rendering index is "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 9
    invoke-virtual {v1, v3, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 10
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/r3;->s:Ljava/util/TreeSet;

    .line 11
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 12
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "add index="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " on fireAdReady"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/inmobi/media/r3;->b(Ljava/lang/String;)V

    .line 13
    iget-byte v0, p0, Lcom/inmobi/media/r3;->b:B

    if-ne v0, v1, :cond_5

    .line 14
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->X()I

    move-result v0

    const/4 v1, 0x0

    move v4, v1

    :goto_0
    if-ge v4, v0, :cond_2

    .line 15
    iget-object v5, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 16
    invoke-virtual {v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 17
    iget-object v5, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 18
    invoke-virtual {v5, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 19
    iget-object v5, p0, Lcom/inmobi/media/r3;->s:Ljava/util/TreeSet;

    .line 20
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 21
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_3

    .line 22
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Providing success based on index "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v3, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    :cond_3
    invoke-virtual {p0, v2}, Lcom/inmobi/media/r3;->b(B)V

    .line 24
    iput v1, p0, Lcom/inmobi/media/r3;->q:I

    .line 25
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->c0()V

    return-void

    .line 26
    :cond_4
    iget-byte p1, p0, Lcom/inmobi/media/r3;->b:B

    if-ne p1, v1, :cond_5

    .line 27
    invoke-virtual {p0, v2}, Lcom/inmobi/media/r3;->b(B)V

    .line 28
    invoke-virtual {p0}, Lcom/inmobi/media/lo;->c0()V

    :cond_5
    :goto_1
    return-void
.end method

.method public final n(Lcom/inmobi/media/b70;)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/inmobi/media/r3;->t:Z

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {p0, p1}, Lcom/inmobi/media/lo;->a(Lcom/inmobi/media/b70;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 3
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->V()V

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/r3;->V()V

    .line 8
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Lcom/inmobi/media/r3;->n(Lcom/inmobi/media/b70;)V

    return-void
.end method

.method public final r()Lcom/inmobi/media/b70;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget v0, p0, Lcom/inmobi/media/r3;->q:I

    iget-object v1, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lcom/inmobi/media/r3;->i:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget v1, p0, Lcom/inmobi/media/r3;->q:I

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/b70;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2
    :goto_0
    iget-boolean v1, p0, Lcom/inmobi/media/lo;->I:Z

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    .line 3
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->n()V

    :cond_1
    return-object v0
.end method

.method public final u()B
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
