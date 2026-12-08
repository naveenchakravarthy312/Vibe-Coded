.class public final Lcom/inmobi/media/vt;
.super Lcom/inmobi/ads/controllers/PublisherCallbacks;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/h30;

.field public final b:Lcom/inmobi/media/qu;

.field public final c:Ljava/lang/ref/WeakReference;


# direct methods
.method public constructor <init>(Lcom/inmobi/ads/InMobiNative;Lcom/inmobi/media/h30;Lcom/inmobi/media/qu;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/inmobi/ads/controllers/PublisherCallbacks;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 3
    iput-object p3, p0, Lcom/inmobi/media/vt;->b:Lcom/inmobi/media/qu;

    .line 6
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/inmobi/media/vt;->c:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/vt;Lcom/inmobi/ads/AdMetaInfo;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 10

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    iget-object v0, p0, Lcom/inmobi/media/vt;->b:Lcom/inmobi/media/qu;

    .line 8
    iget-object v0, v0, Lcom/inmobi/media/qu;->a:Lcom/inmobi/media/ru;

    .line 9
    iget-object v0, v0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    .line 10
    iget-object v0, v0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 11
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    iget-object v0, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 13
    instance-of v1, v0, Lcom/inmobi/media/og;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/inmobi/media/og;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 14
    iget-object v1, v0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 15
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 16
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_1

    .line 17
    const-string v2, "AUM-FetchedState"

    const-string v3, "Inflate Called"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    :cond_1
    check-cast v0, Lcom/inmobi/media/mu;

    .line 19
    iget-object v1, v0, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 20
    iget-object v1, v1, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 21
    iget-object v1, v1, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_2

    .line 22
    const-string v2, "AUM-NativeFetchedState"

    const-string v3, "transitionToLoadingState Called - starting ad inflation"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    :cond_2
    new-instance v4, Lcom/inmobi/media/qv;

    .line 24
    iget-object v5, v0, Lcom/inmobi/media/mu;->f:Lcom/inmobi/media/e0;

    .line 25
    iget-object v6, v0, Lcom/inmobi/media/mu;->g:Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;

    .line 26
    iget-object v7, v0, Lcom/inmobi/media/mu;->h:Lcom/inmobi/media/y3;

    .line 27
    iget-object v8, v0, Lcom/inmobi/media/mu;->i:Lcom/inmobi/media/vt;

    .line 28
    iget-object v9, v0, Lcom/inmobi/media/mu;->j:Lcom/inmobi/media/ot;

    .line 29
    invoke-direct/range {v4 .. v9}, Lcom/inmobi/media/qv;-><init>(Lcom/inmobi/media/e0;Lcom/inmobi/media/ads/network/inmobiJson/model/InMobiJsonResponse;Lcom/inmobi/media/y3;Lcom/inmobi/media/vt;Lcom/inmobi/media/ot;)V

    .line 36
    iget-object v1, v0, Lcom/inmobi/media/mu;->j:Lcom/inmobi/media/ot;

    invoke-virtual {v1, v4, v0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    .line 37
    :cond_3
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 38
    iget-object p0, p0, Lcom/inmobi/media/h30;->a:Lcom/inmobi/ads/listeners/NativeAdEventListener;

    if-eqz p0, :cond_4

    .line 39
    invoke-virtual {p0, p2, p1}, Lcom/inmobi/ads/listeners/AdEventListener;->onAdFetchSuccessful(Ljava/lang/Object;Lcom/inmobi/ads/AdMetaInfo;)V

    .line 40
    :cond_4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/vt;Lcom/inmobi/ads/InMobiAdRequestStatus;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 103
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 104
    iget-object p0, p0, Lcom/inmobi/media/h30;->a:Lcom/inmobi/ads/listeners/NativeAdEventListener;

    if-eqz p0, :cond_0

    .line 105
    invoke-virtual {p0, p2, p1}, Lcom/inmobi/ads/listeners/AdEventListener;->onAdLoadFailed(Ljava/lang/Object;Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    .line 106
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/vt;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 107
    iget-object v0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 108
    iget-object v0, v0, Lcom/inmobi/media/h30;->a:Lcom/inmobi/ads/listeners/NativeAdEventListener;

    if-eqz v0, :cond_0

    .line 109
    invoke-virtual {v0, p1}, Lcom/inmobi/ads/listeners/NativeAdEventListener;->onAdClicked(Lcom/inmobi/ads/InMobiNative;)V

    .line 110
    :cond_0
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 111
    iget-object p0, p0, Lcom/inmobi/media/h30;->c:Lcom/inmobi/ads/InMobiNative$LockScreenListener;

    if-eqz p0, :cond_1

    .line 112
    invoke-interface {p0, p1}, Lcom/inmobi/ads/InMobiNative$LockScreenListener;->onActionRequired(Lcom/inmobi/ads/InMobiNative;)V

    .line 113
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/vt;Lcom/inmobi/media/qe0;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 119
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 120
    iget-object p0, p0, Lcom/inmobi/media/h30;->a:Lcom/inmobi/ads/listeners/NativeAdEventListener;

    if-eqz p0, :cond_0

    .line 121
    invoke-virtual {p0, p2}, Lcom/inmobi/ads/listeners/AdEventListener;->onAdImpression(Ljava/lang/Object;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 122
    invoke-virtual {p1}, Lcom/inmobi/media/qe0;->c()V

    .line 123
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/vt;Lcom/inmobi/media/qw;Lcom/inmobi/ads/AdMetaInfo;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 1

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    iget-object v0, p0, Lcom/inmobi/media/vt;->b:Lcom/inmobi/media/qu;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 97
    iget-object v0, v0, Lcom/inmobi/media/qu;->a:Lcom/inmobi/media/ru;

    .line 98
    iput-object p1, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    .line 99
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 100
    iget-object p0, p0, Lcom/inmobi/media/h30;->a:Lcom/inmobi/ads/listeners/NativeAdEventListener;

    if-eqz p0, :cond_0

    .line 101
    invoke-virtual {p0, p3, p2}, Lcom/inmobi/ads/listeners/AdEventListener;->onAdLoadSucceeded(Ljava/lang/Object;Lcom/inmobi/ads/AdMetaInfo;)V

    .line 102
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(ZLcom/inmobi/media/vt;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[AdFlow] PublisherCallbacks: onAudioStateChanged: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 115
    iget-object p1, p1, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 116
    iget-object p1, p1, Lcom/inmobi/media/h30;->b:Lcom/inmobi/ads/listeners/VideoEventListener;

    if-eqz p1, :cond_0

    .line 117
    invoke-virtual {p1, p2, p0}, Lcom/inmobi/ads/listeners/VideoEventListener;->onAudioStateChanged(Lcom/inmobi/ads/InMobiNative;Z)V

    .line 118
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final b(Lcom/inmobi/media/vt;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 2
    iget-object p0, p0, Lcom/inmobi/media/h30;->a:Lcom/inmobi/ads/listeners/NativeAdEventListener;

    if-eqz p0, :cond_0

    .line 3
    invoke-virtual {p0, p1}, Lcom/inmobi/ads/listeners/NativeAdEventListener;->onAdFullScreenDismissed(Lcom/inmobi/ads/InMobiNative;)V

    .line 4
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final c(Lcom/inmobi/media/vt;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 2
    iget-object p0, p0, Lcom/inmobi/media/h30;->a:Lcom/inmobi/ads/listeners/NativeAdEventListener;

    if-eqz p0, :cond_0

    .line 3
    invoke-virtual {p0, p1}, Lcom/inmobi/ads/listeners/NativeAdEventListener;->onAdFullScreenDisplayed(Lcom/inmobi/ads/InMobiNative;)V

    .line 4
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final d(Lcom/inmobi/media/vt;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 2
    iget-object p0, p0, Lcom/inmobi/media/h30;->a:Lcom/inmobi/ads/listeners/NativeAdEventListener;

    if-eqz p0, :cond_0

    .line 3
    invoke-virtual {p0, p1}, Lcom/inmobi/ads/listeners/NativeAdEventListener;->onUserWillLeaveApplication(Lcom/inmobi/ads/InMobiNative;)V

    .line 4
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final e(Lcom/inmobi/media/vt;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 2
    iget-object p0, p0, Lcom/inmobi/media/h30;->b:Lcom/inmobi/ads/listeners/VideoEventListener;

    if-eqz p0, :cond_0

    .line 3
    invoke-virtual {p0, p1}, Lcom/inmobi/ads/listeners/VideoEventListener;->onVideoCompleted(Lcom/inmobi/ads/InMobiNative;)V

    .line 4
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final f(Lcom/inmobi/media/vt;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 2
    iget-object p0, p0, Lcom/inmobi/media/h30;->b:Lcom/inmobi/ads/listeners/VideoEventListener;

    if-eqz p0, :cond_0

    .line 3
    invoke-virtual {p0, p1}, Lcom/inmobi/ads/listeners/VideoEventListener;->onVideoPaused(Lcom/inmobi/ads/InMobiNative;)V

    .line 4
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final g(Lcom/inmobi/media/vt;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 2
    iget-object p0, p0, Lcom/inmobi/media/h30;->b:Lcom/inmobi/ads/listeners/VideoEventListener;

    if-eqz p0, :cond_0

    .line 3
    invoke-virtual {p0, p1}, Lcom/inmobi/ads/listeners/VideoEventListener;->onVideoResumed(Lcom/inmobi/ads/InMobiNative;)V

    .line 4
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final h(Lcom/inmobi/media/vt;Lcom/inmobi/ads/InMobiNative;)Lkotlin/Unit;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/vt;->a:Lcom/inmobi/media/h30;

    .line 2
    iget-object p0, p0, Lcom/inmobi/media/h30;->b:Lcom/inmobi/ads/listeners/VideoEventListener;

    if-eqz p0, :cond_0

    .line 3
    invoke-virtual {p0, p1}, Lcom/inmobi/ads/listeners/VideoEventListener;->onVideoStarted(Lcom/inmobi/ads/InMobiNative;)V

    .line 4
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/inmobi/media/qw;Lcom/inmobi/ads/AdMetaInfo;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    new-instance v0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1, p2}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda12;-><init>(Lcom/inmobi/media/vt;Lcom/inmobi/media/qw;Lcom/inmobi/ads/AdMetaInfo;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final a(Lkotlin/jvm/functions/Function1;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/vt;->c:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/ads/InMobiNative;

    if-nez v0, :cond_0

    .line 3
    const-string p1, "NativeCallbacks"

    const-string v0, "Lost reference to InMobiNative! callback cannot be given"

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 6
    :cond_0
    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final getType()B
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final onAdClicked(Ljava/util/Map;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance p1, Lcom/inmobi/media/vt$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda7;-><init>(Lcom/inmobi/media/vt;)V

    invoke-virtual {p0, p1}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final onAdDismissed()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda8;-><init>(Lcom/inmobi/media/vt;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final onAdDisplayed(Lcom/inmobi/ads/AdMetaInfo;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance p1, Lcom/inmobi/media/vt$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda4;-><init>(Lcom/inmobi/media/vt;)V

    invoke-virtual {p0, p1}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final onAdFetchFailed(Lcom/inmobi/ads/InMobiAdRequestStatus;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-virtual {p0, p1}, Lcom/inmobi/media/vt;->onAdLoadFailed(Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    return-void
.end method

.method public final onAdFetchSuccessful(Lcom/inmobi/ads/AdMetaInfo;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda5;-><init>(Lcom/inmobi/media/vt;Lcom/inmobi/ads/AdMetaInfo;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final onAdImpression(Lcom/inmobi/media/qe0;)V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda9;-><init>(Lcom/inmobi/media/vt;Lcom/inmobi/media/qe0;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final onAdLoadFailed(Lcom/inmobi/ads/InMobiAdRequestStatus;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/vt;Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final onAudioStateChanged(Z)V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda10;

    invoke-direct {v0, p1, p0}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda10;-><init>(ZLcom/inmobi/media/vt;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final onUserLeftApplication()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda11;-><init>(Lcom/inmobi/media/vt;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final onVideoCompleted()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/vt;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final onVideoPaused()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda2;-><init>(Lcom/inmobi/media/vt;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final onVideoResumed()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda6;-><init>(Lcom/inmobi/media/vt;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final onVideoStarted()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/vt$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/inmobi/media/vt$$ExternalSyntheticLambda3;-><init>(Lcom/inmobi/media/vt;)V

    invoke-virtual {p0, v0}, Lcom/inmobi/media/vt;->a(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method
