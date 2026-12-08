.class public final synthetic Lcom/vungle/ads/internal/ui/view/d$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Lcom/vungle/ads/internal/ui/view/d;


# direct methods
.method public synthetic constructor <init>(Lcom/vungle/ads/internal/ui/view/d;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/vungle/ads/internal/ui/view/d$$ExternalSyntheticLambda2;->f$0:Lcom/vungle/ads/internal/ui/view/d;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .locals 5

    const-string v0, "LiftoffMonetize|SafeDK: Execution> Lcom/vungle/ads/internal/ui/view/d$$ExternalSyntheticLambda2;->onCompletion(Landroid/media/MediaPlayer;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.vungle"

    const-string v0, "com.vungle"

    const-string v1, "media-player"

    invoke-static {v0, p1, v1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onVideoCompleted(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p1}, Lcom/vungle/ads/internal/ui/view/d$$ExternalSyntheticLambda2;->safedk_d$$ExternalSyntheticLambda2_onCompletion_0ae16ea718275f8aea90a4a0d869e1f8(Landroid/media/MediaPlayer;)V

    return-void
.end method

.method public safedk_d$$ExternalSyntheticLambda2_onCompletion_0ae16ea718275f8aea90a4a0d869e1f8(Landroid/media/MediaPlayer;)V
    .locals 1
    .param p1, "p0"    # Landroid/media/MediaPlayer;

    .line 0
    iget-object v0, p0, Lcom/vungle/ads/internal/ui/view/d$$ExternalSyntheticLambda2;->f$0:Lcom/vungle/ads/internal/ui/view/d;

    invoke-static {v0, p1}, Lcom/vungle/ads/internal/ui/view/d;->b(Lcom/vungle/ads/internal/ui/view/d;Landroid/media/MediaPlayer;)V

    return-void
.end method
