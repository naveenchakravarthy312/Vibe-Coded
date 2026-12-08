.class public final Lcom/inmobi/ads/InMobiNative;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/inmobi/ads/InMobiNative$Companion;,
        Lcom/inmobi/ads/InMobiNative$LockScreenListener;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0094\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0008\u000c\u0018\u0000 K2\u00020\u0001:\u0002LKB\u001f\u0012\u0006\u0010\u0003\u001a\u00020\u0002\u0012\u0006\u0010\u0005\u001a\u00020\u0004\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0015\u0010\u000b\u001a\u00020\n2\u0006\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u0015\u0010\u000e\u001a\u00020\n2\u0006\u0010\u0007\u001a\u00020\r\u00a2\u0006\u0004\u0008\u000e\u0010\u000fJ\u0015\u0010\u0012\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\u0010\u00a2\u0006\u0004\u0008\u0012\u0010\u0013J\u0017\u0010\u0016\u001a\u00020\n2\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0014\u00a2\u0006\u0004\u0008\u0016\u0010\u0017J\r\u0010\u0016\u001a\u00020\n\u00a2\u0006\u0004\u0008\u0016\u0010\u0018J\u0015\u0010\u001b\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\u0019\u00a2\u0006\u0004\u0008\u001b\u0010\u001cJ\r\u0010\u001d\u001a\u00020\n\u00a2\u0006\u0004\u0008\u001d\u0010\u0018J\r\u0010\u001e\u001a\u00020\n\u00a2\u0006\u0004\u0008\u001e\u0010\u0018J\u000f\u0010 \u001a\u0004\u0018\u00010\u001f\u00a2\u0006\u0004\u0008 \u0010!J\u000f\u0010\"\u001a\u0004\u0018\u00010\u001f\u00a2\u0006\u0004\u0008\"\u0010!J\u000f\u0010$\u001a\u0004\u0018\u00010#\u00a2\u0006\u0004\u0008$\u0010%J\u000f\u0010&\u001a\u0004\u0018\u00010\u001f\u00a2\u0006\u0004\u0008&\u0010!J\r\u0010(\u001a\u00020\'\u00a2\u0006\u0004\u0008(\u0010)J\u000f\u0010*\u001a\u0004\u0018\u00010\u001f\u00a2\u0006\u0004\u0008*\u0010!J\u000f\u0010,\u001a\u0004\u0018\u00010+\u00a2\u0006\u0004\u0008,\u0010-J\u000f\u0010/\u001a\u0004\u0018\u00010.\u00a2\u0006\u0004\u0008/\u00100J\r\u00102\u001a\u000201\u00a2\u0006\u0004\u00082\u00103J\u0015\u00106\u001a\u00020\n2\u0006\u00105\u001a\u000204\u00a2\u0006\u0004\u00086\u00107J\u001d\u0010;\u001a\u00020\n2\u0006\u00109\u001a\u0002082\u0006\u0010:\u001a\u000204\u00a2\u0006\u0004\u0008;\u0010<J\u000f\u0010>\u001a\u0004\u0018\u00010=\u00a2\u0006\u0004\u0008>\u0010?J\r\u0010@\u001a\u000201\u00a2\u0006\u0004\u0008@\u00103J#\u0010C\u001a\u00020\n2\u0014\u0010B\u001a\u0010\u0012\u0004\u0012\u00020\u001f\u0012\u0004\u0012\u00020\u001f\u0018\u00010A\u00a2\u0006\u0004\u0008C\u0010DJ\u0017\u0010F\u001a\u00020\n2\u0008\u0010E\u001a\u0004\u0018\u00010\u001f\u00a2\u0006\u0004\u0008F\u0010GJ\u0017\u0010I\u001a\u00020\n2\u0008\u0010H\u001a\u0004\u0018\u00010\u001f\u00a2\u0006\u0004\u0008I\u0010GJ\r\u0010J\u001a\u00020\n\u00a2\u0006\u0004\u0008J\u0010\u0018\u00a8\u0006M"
    }
    d2 = {
        "Lcom/inmobi/ads/InMobiNative;",
        "",
        "Landroid/content/Context;",
        "context",
        "",
        "placementId",
        "Lcom/inmobi/ads/listeners/NativeAdEventListener;",
        "listener",
        "<init>",
        "(Landroid/content/Context;JLcom/inmobi/ads/listeners/NativeAdEventListener;)V",
        "",
        "setListener",
        "(Lcom/inmobi/ads/listeners/NativeAdEventListener;)V",
        "Lcom/inmobi/ads/listeners/VideoEventListener;",
        "setVideoEventListener",
        "(Lcom/inmobi/ads/listeners/VideoEventListener;)V",
        "Lcom/inmobi/ads/InMobiNative$LockScreenListener;",
        "lockScreenListener",
        "showOnLockScreen",
        "(Lcom/inmobi/ads/InMobiNative$LockScreenListener;)V",
        "",
        "response",
        "load",
        "([B)V",
        "()V",
        "Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;",
        "inMobiNativeViewData",
        "registerViewForTracking",
        "(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V",
        "unTrackViews",
        "takeAction",
        "",
        "getAdTitle",
        "()Ljava/lang/String;",
        "getAdDescription",
        "Lcom/inmobi/media/ads/nativeAd/InMobiNativeImage;",
        "getAdIcon",
        "()Lcom/inmobi/media/ads/nativeAd/InMobiNativeImage;",
        "getCtaText",
        "",
        "getAdRating",
        "()F",
        "getAdvertiserName",
        "Lcom/inmobi/media/ads/nativeAd/MediaView;",
        "getMediaView",
        "()Lcom/inmobi/media/ads/nativeAd/MediaView;",
        "Landroid/view/View;",
        "getAdChoiceIcon",
        "()Landroid/view/View;",
        "",
        "isVideo",
        "()Z",
        "",
        "minBidToWin",
        "notifyWin",
        "(D)V",
        "",
        "lossReason",
        "auctionPrice",
        "notifyLoss",
        "(ID)V",
        "Lorg/json/JSONObject;",
        "getAdContent",
        "()Lorg/json/JSONObject;",
        "isReady",
        "",
        "extras",
        "setExtras",
        "(Ljava/util/Map;)V",
        "keywords",
        "setKeywords",
        "(Ljava/lang/String;)V",
        "contentUrl",
        "setContentUrl",
        "destroy",
        "Companion",
        "LockScreenListener",
        "media_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final APP_INSTALLS:Ljava/lang/String; = "AppInstalls"

.field public static final Companion:Lcom/inmobi/ads/InMobiNative$Companion;

.field public static final LIKES:Ljava/lang/String; = "Likes"

.field public static final b:Ljava/lang/String;


# instance fields
.field public final a:Lcom/inmobi/media/ru;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/inmobi/ads/InMobiNative$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/inmobi/ads/InMobiNative$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/inmobi/ads/InMobiNative;->Companion:Lcom/inmobi/ads/InMobiNative$Companion;

    .line 1
    const-string v0, "InMobiNative"

    sput-object v0, Lcom/inmobi/ads/InMobiNative;->b:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;JLcom/inmobi/ads/listeners/NativeAdEventListener;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Lcom/inmobi/media/ru;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/inmobi/media/ru;-><init>(Lcom/inmobi/ads/InMobiNative;Landroid/content/Context;J)V

    iput-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 36
    invoke-static {}, Lcom/inmobi/media/k80;->c()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 37
    iget-object p1, v0, Lcom/inmobi/media/ru;->b:Lcom/inmobi/media/h30;

    .line 38
    iput-object p4, p1, Lcom/inmobi/media/h30;->a:Lcom/inmobi/ads/listeners/NativeAdEventListener;

    return-void

    .line 39
    :cond_0
    new-instance p1, Lcom/inmobi/ads/exceptions/SdkNotInitializedException;

    sget-object p2, Lcom/inmobi/ads/InMobiNative;->b:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p1, p2}, Lcom/inmobi/ads/exceptions/SdkNotInitializedException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final destroy()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    .line 2
    :try_start_0
    iput-object v1, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    .line 3
    iget-object v2, v0, Lcom/inmobi/media/ru;->b:Lcom/inmobi/media/h30;

    .line 4
    iput-object v1, v2, Lcom/inmobi/media/h30;->a:Lcom/inmobi/ads/listeners/NativeAdEventListener;

    .line 5
    iput-object v1, v2, Lcom/inmobi/media/h30;->b:Lcom/inmobi/ads/listeners/VideoEventListener;

    .line 6
    iput-object v1, v2, Lcom/inmobi/media/h30;->c:Lcom/inmobi/ads/InMobiNative$LockScreenListener;

    .line 7
    iget-object v1, v0, Lcom/inmobi/media/ru;->c:Lcom/inmobi/media/vt;

    .line 8
    iget-object v1, v1, Lcom/inmobi/media/vt;->c:Ljava/lang/ref/WeakReference;

    .line 9
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->clear()V

    .line 10
    iget-object v0, v0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    .line 11
    iget-object v0, v0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 12
    invoke-virtual {v0}, Lcom/inmobi/media/h;->j()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 13
    sget-object v1, Lcom/inmobi/media/su;->a:Ljava/lang/String;

    const/4 v2, 0x1

    const-string v3, "Failed to destroy ad; SDK encountered an unexpected error"

    invoke-static {v2, v1, v3}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 14
    sget-object v1, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 15
    invoke-static {v0}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    return-void
.end method

.method public final getAdChoiceIcon()Landroid/view/View;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/qw;->j:Landroid/view/View;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getAdContent()Lorg/json/JSONObject;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/qw;->e:Lorg/json/JSONObject;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getAdDescription()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/qw;->b:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getAdIcon()Lcom/inmobi/media/ads/nativeAd/InMobiNativeImage;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/qw;->c:Lcom/inmobi/media/ads/nativeAd/InMobiNativeImage;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getAdRating()F
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/qw;->g:Ljava/lang/Float;

    if-eqz v0, :cond_0

    .line 4
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final getAdTitle()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/qw;->a:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getAdvertiserName()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/qw;->f:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getCtaText()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/qw;->d:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getMediaView()Lcom/inmobi/media/ads/nativeAd/MediaView;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    if-eqz v0, :cond_0

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/qw;->i:Lcom/inmobi/media/ads/nativeAd/MediaView;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final isReady()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final isVideo()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->e:Lcom/inmobi/media/qw;

    if-eqz v0, :cond_0

    .line 3
    iget-boolean v0, v0, Lcom/inmobi/media/qw;->h:Z

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final load()V
    .locals 3

    .line 7
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 8
    iget-object v1, v0, Lcom/inmobi/media/ru;->a:Lcom/inmobi/media/t20;

    .line 9
    const-string v2, "NonAB"

    iput-object v2, v1, Lcom/inmobi/media/t20;->h:Ljava/lang/String;

    .line 10
    iget-object v0, v0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    .line 11
    iget-object v0, v0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 12
    invoke-virtual {v0}, Lcom/inmobi/media/h;->c()V

    return-void
.end method

.method public final load([B)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/ru;->a:Lcom/inmobi/media/t20;

    .line 3
    const-string v2, "AB"

    iput-object v2, v1, Lcom/inmobi/media/t20;->h:Ljava/lang/String;

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    .line 5
    iget-object v0, v0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 6
    invoke-virtual {v0, p1}, Lcom/inmobi/media/h;->a([B)V

    return-void
.end method

.method public final notifyLoss(ID)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 4
    invoke-virtual {v0, p1, p2, p3}, Lcom/inmobi/media/ot;->a(ID)Ljava/lang/String;

    move-result-object p1

    .line 5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_0

    const/4 p2, 0x1

    .line 6
    const-string p3, "InMobiNative"

    invoke-static {p2, p3, p1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final notifyWin(D)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 4
    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/ot;->a(D)Ljava/lang/String;

    move-result-object p1

    .line 5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_0

    const/4 p2, 0x1

    .line 6
    const-string v0, "InMobiNative"

    invoke-static {p2, v0, p1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final registerViewForTracking(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 102
    iget-object v0, v0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 103
    iget-object v0, v0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 104
    invoke-virtual {v0, p1}, Lcom/inmobi/media/ot;->a(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V

    return-void
.end method

.method public final setContentUrl(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->a:Lcom/inmobi/media/t20;

    .line 3
    iput-object p1, v0, Lcom/inmobi/media/t20;->f:Ljava/lang/String;

    return-void
.end method

.method public final setExtras(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    if-eqz p1, :cond_1

    .line 2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    const-string v1, "tp"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 4
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 5
    sput-object v1, Lcom/inmobi/media/l80;->b:Ljava/lang/String;

    .line 6
    :cond_0
    const-string v1, "tp-v"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 7
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 8
    sput-object v1, Lcom/inmobi/media/l80;->a:Ljava/lang/String;

    .line 9
    :cond_1
    iget-object v0, v0, Lcom/inmobi/media/ru;->a:Lcom/inmobi/media/t20;

    .line 10
    iput-object p1, v0, Lcom/inmobi/media/t20;->d:Ljava/util/Map;

    return-void
.end method

.method public final setKeywords(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->a:Lcom/inmobi/media/t20;

    .line 3
    iput-object p1, v0, Lcom/inmobi/media/t20;->c:Ljava/lang/String;

    return-void
.end method

.method public final setListener(Lcom/inmobi/ads/listeners/NativeAdEventListener;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->b:Lcom/inmobi/media/h30;

    .line 3
    iput-object p1, v0, Lcom/inmobi/media/h30;->a:Lcom/inmobi/ads/listeners/NativeAdEventListener;

    return-void
.end method

.method public final setVideoEventListener(Lcom/inmobi/ads/listeners/VideoEventListener;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->b:Lcom/inmobi/media/h30;

    .line 3
    iput-object p1, v0, Lcom/inmobi/media/h30;->b:Lcom/inmobi/ads/listeners/VideoEventListener;

    return-void
.end method

.method public final showOnLockScreen(Lcom/inmobi/ads/InMobiNative$LockScreenListener;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/ru;->a:Lcom/inmobi/media/t20;

    const/4 v2, 0x1

    .line 3
    iput-boolean v2, v1, Lcom/inmobi/media/t20;->g:Z

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/ru;->b:Lcom/inmobi/media/h30;

    .line 5
    iput-object p1, v0, Lcom/inmobi/media/h30;->c:Lcom/inmobi/ads/InMobiNative$LockScreenListener;

    return-void
.end method

.method public final takeAction()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 4
    iget-object v1, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 5
    instance-of v2, v1, Lcom/inmobi/media/dv;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Lcom/inmobi/media/dv;

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    const-string v2, "takeAction - delegating to ad unit"

    if-eqz v1, :cond_2

    .line 6
    iget-object v4, v1, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 7
    iget-object v4, v4, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 8
    iget-object v4, v4, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v4, :cond_1

    .line 9
    const-string v5, "AUM-NativeLoadedState"

    invoke-virtual {v4, v5, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_1
    iget-object v1, v1, Lcom/inmobi/media/dv;->h:Lcom/inmobi/media/tt;

    invoke-virtual {v1}, Lcom/inmobi/media/tt;->a()V

    .line 11
    :cond_2
    iget-object v0, v0, Lcom/inmobi/media/ot;->c:Lcom/inmobi/media/o90;

    .line 12
    instance-of v1, v0, Lcom/inmobi/media/hx;

    if-eqz v1, :cond_3

    move-object v3, v0

    check-cast v3, Lcom/inmobi/media/hx;

    :cond_3
    if-eqz v3, :cond_5

    .line 13
    iget-object v0, v3, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 14
    iget-object v0, v0, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 15
    iget-object v0, v0, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_4

    .line 16
    const-string v1, "AUM-NativeRenderedState"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    :cond_4
    iget-object v0, v3, Lcom/inmobi/media/hx;->f:Lcom/inmobi/media/tt;

    invoke-virtual {v0}, Lcom/inmobi/media/tt;->a()V

    :cond_5
    return-void
.end method

.method public final unTrackViews()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/ads/InMobiNative;->a:Lcom/inmobi/media/ru;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    .line 3
    iget-object v0, v0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 4
    invoke-virtual {v0}, Lcom/inmobi/media/ot;->f()V

    return-void
.end method
