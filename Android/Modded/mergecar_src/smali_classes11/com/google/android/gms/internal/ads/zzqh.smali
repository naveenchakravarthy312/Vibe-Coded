.class final synthetic Lcom/google/android/gms/internal/ads/zzqh;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic zza:Lcom/google/android/gms/internal/ads/zzqj;

.field private final synthetic zzb:Landroid/media/metrics/PlaybackErrorEvent;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/internal/ads/zzqj;Landroid/media/metrics/PlaybackErrorEvent;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzqh;->zza:Lcom/google/android/gms/internal/ads/zzqj;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzqh;->zzb:Landroid/media/metrics/PlaybackErrorEvent;

    return-void
.end method


# virtual methods
.method public final synthetic run()V
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzqh;->zza:Lcom/google/android/gms/internal/ads/zzqj;

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzqh;->zzb:Landroid/media/metrics/PlaybackErrorEvent;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzqj;->zzr(Landroid/media/metrics/PlaybackErrorEvent;)V

    return-void
.end method
