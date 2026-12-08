.class public final Lcom/moloco/sdk/internal/publisher/I;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/moloco/sdk/publisher/RewardedInterstitialAd;
.implements Lcom/moloco/sdk/internal/publisher/s;
.implements Lcom/moloco/sdk/publisher/FullscreenAd;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/publisher/I$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/moloco/sdk/publisher/RewardedInterstitialAd;",
        "Lcom/moloco/sdk/internal/publisher/s;",
        "Lcom/moloco/sdk/publisher/FullscreenAd<",
        "Lcom/moloco/sdk/publisher/RewardedInterstitialAdShowListener;",
        ">;"
    }
.end annotation


# static fields
.field public static final e:Lcom/moloco/sdk/internal/publisher/I$a;

.field public static final f:Ljava/lang/String; = "reward_on_skip_visible"


# instance fields
.field public final a:Lcom/moloco/sdk/internal/publisher/w;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/moloco/sdk/internal/publisher/w<",
            "Lcom/moloco/sdk/publisher/RewardedInterstitialAdShowListener;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/lang/String;

.field public final c:Lcom/moloco/sdk/internal/services/config/a;

.field public final d:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/moloco/sdk/internal/publisher/I$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/moloco/sdk/internal/publisher/I$a;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/moloco/sdk/internal/publisher/I;->e:Lcom/moloco/sdk/internal/publisher/I$a;

    return-void
.end method

.method public constructor <init>(Lcom/moloco/sdk/internal/publisher/w;Ljava/lang/String;Lcom/moloco/sdk/internal/services/config/a;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/publisher/w<",
            "-",
            "Lcom/moloco/sdk/publisher/RewardedInterstitialAdShowListener;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/moloco/sdk/internal/services/config/a;",
            "Lcom/moloco/sdk/acm/recorder/MetricsRecorder;",
            ")V"
        }
    .end annotation

    const-string v0, "fullscreenAd"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adUnitId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "configService"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metricsRecorder"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    .line 3
    iput-object p2, p0, Lcom/moloco/sdk/internal/publisher/I;->b:Ljava/lang/String;

    .line 4
    iput-object p3, p0, Lcom/moloco/sdk/internal/publisher/I;->c:Lcom/moloco/sdk/internal/services/config/a;

    .line 5
    iput-object p4, p0, Lcom/moloco/sdk/internal/publisher/I;->d:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    return-void
.end method

.method public static final a(Lcom/moloco/sdk/internal/publisher/I;)Lcom/moloco/sdk/internal/ortb/model/D;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/w;->e()Lcom/moloco/sdk/internal/ortb/model/D;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/publisher/K;)Lkotlin/Unit;
    .locals 0

    .line 5
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/K;->b()V

    .line 6
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/publisher/K;Lcom/moloco/sdk/internal/publisher/I;Z)Lkotlin/Unit;
    .locals 1

    .line 3
    iget-object p1, p1, Lcom/moloco/sdk/internal/publisher/I;->b:Ljava/lang/String;

    const/4 p2, 0x0

    const/4 v0, 0x6

    invoke-static {p1, p2, p2, v0, p2}, Lcom/moloco/sdk/publisher/MolocoAdKt;->createAdInfo$default(Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;ILjava/lang/Object;)Lcom/moloco/sdk/publisher/MolocoAd;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/publisher/K;->onRewardedVideoCompleted(Lcom/moloco/sdk/publisher/MolocoAd;)V

    .line 4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final b(Lcom/moloco/sdk/internal/publisher/I;)Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/w;->g()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Lcom/moloco/sdk/internal/publisher/K;)Lkotlin/Unit;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/K;->a()V

    .line 3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final c(Lcom/moloco/sdk/internal/publisher/I;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/publisher/w;->b()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(JJ)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/moloco/sdk/internal/publisher/w;->a(JJ)V

    return-void
.end method

.method public destroy()V
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/w;->destroy()V

    return-void
.end method

.method public getCreateAdObjectDuration-UwyO8pc()J
    .locals 2

    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/w;->getCreateAdObjectDuration-UwyO8pc()J

    move-result-wide v0

    return-wide v0
.end method

.method public isLoaded()Z
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/publisher/w;->isLoaded()Z

    move-result v0

    return v0
.end method

.method public load(Ljava/lang/String;Lcom/moloco/sdk/publisher/AdLoad$Listener;)V
    .locals 1

    const-string v0, "bidResponseJson"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {v0, p1, p2}, Lcom/moloco/sdk/internal/publisher/w;->load(Ljava/lang/String;Lcom/moloco/sdk/publisher/AdLoad$Listener;)V

    return-void
.end method

.method public setCreateAdObjectDuration-LRDsOJo(J)V
    .locals 1

    iget-object v0, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {v0, p1, p2}, Lcom/moloco/sdk/internal/publisher/w;->setCreateAdObjectDuration-LRDsOJo(J)V

    return-void
.end method

.method public bridge synthetic show(Lcom/moloco/sdk/publisher/AdShowListener;)V
    .locals 0

    .line 1
    check-cast p1, Lcom/moloco/sdk/publisher/RewardedInterstitialAdShowListener;

    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/publisher/I;->show(Lcom/moloco/sdk/publisher/RewardedInterstitialAdShowListener;)V

    return-void
.end method

.method public show(Lcom/moloco/sdk/publisher/RewardedInterstitialAdShowListener;)V
    .locals 8

    .line 2
    new-instance v1, Lcom/moloco/sdk/internal/publisher/L;

    new-instance v0, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda0;-><init>(Lcom/moloco/sdk/internal/publisher/I;)V

    .line 5
    invoke-static {}, Lcom/moloco/sdk/internal/A;->b()Lcom/moloco/sdk/internal/y;

    move-result-object v2

    .line 6
    invoke-direct {v1, p1, v0, v2}, Lcom/moloco/sdk/internal/publisher/L;-><init>(Lcom/moloco/sdk/publisher/RewardedInterstitialAdShowListener;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/internal/y;)V

    .line 12
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/I;->c:Lcom/moloco/sdk/internal/services/config/a;

    const-string v0, "reward_on_skip_visible"

    invoke-interface {p1, v0}, Lcom/moloco/sdk/internal/services/config/a;->a(Ljava/lang/String;)Z

    move-result v5

    .line 15
    new-instance v0, Lcom/moloco/sdk/internal/publisher/K;

    .line 17
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {p1}, Lcom/moloco/sdk/internal/publisher/w;->b()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;

    move-result-object p1

    sget-object v2, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;->a:Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/j;

    if-ne p1, v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    move v2, p1

    .line 18
    new-instance v3, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda1;-><init>(Lcom/moloco/sdk/internal/publisher/I;)V

    .line 23
    iget-object v4, p0, Lcom/moloco/sdk/internal/publisher/I;->b:Ljava/lang/String;

    .line 24
    new-instance v6, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda2;

    invoke-direct {v6, p0}, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda2;-><init>(Lcom/moloco/sdk/internal/publisher/I;)V

    .line 32
    iget-object v7, p0, Lcom/moloco/sdk/internal/publisher/I;->d:Lcom/moloco/sdk/acm/recorder/MetricsRecorder;

    .line 33
    invoke-direct/range {v0 .. v7}, Lcom/moloco/sdk/internal/publisher/K;-><init>(Lcom/moloco/sdk/publisher/RewardedInterstitialAdShowListener;ZLkotlin/jvm/functions/Function0;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Lcom/moloco/sdk/acm/recorder/MetricsRecorder;)V

    .line 43
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    new-instance v1, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0, p0}, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda3;-><init>(Lcom/moloco/sdk/internal/publisher/K;Lcom/moloco/sdk/internal/publisher/I;)V

    invoke-virtual {p1, v1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lkotlin/jvm/functions/Function1;)V

    .line 48
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    new-instance v1, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda4;-><init>(Lcom/moloco/sdk/internal/publisher/K;)V

    invoke-virtual {p1, v1}, Lcom/moloco/sdk/internal/publisher/w;->a(Lkotlin/jvm/functions/Function0;)V

    .line 53
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    new-instance v1, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0}, Lcom/moloco/sdk/internal/publisher/I$$ExternalSyntheticLambda5;-><init>(Lcom/moloco/sdk/internal/publisher/K;)V

    invoke-virtual {p1, v1}, Lcom/moloco/sdk/internal/publisher/w;->b(Lkotlin/jvm/functions/Function0;)V

    .line 57
    iget-object p1, p0, Lcom/moloco/sdk/internal/publisher/I;->a:Lcom/moloco/sdk/internal/publisher/w;

    invoke-virtual {p1, v0}, Lcom/moloco/sdk/internal/publisher/w;->show(Lcom/moloco/sdk/publisher/AdShowListener;)V

    return-void
.end method
