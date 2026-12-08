.class final Lcom/google/android/gms/internal/ads/zziep;
.super Lcom/google/android/gms/internal/ads/zzier;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/ads/zzieq;)V
    .locals 0

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzieq;->zza:Lcom/google/android/gms/internal/ads/zziet;

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzier;-><init>(Lcom/google/android/gms/internal/ads/zziet;)V

    return-void
.end method


# virtual methods
.method public final next()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzier;->zza()Lcom/google/android/gms/internal/ads/zzies;

    move-result-object v0

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzies;->zzf:Ljava/lang/Object;

    return-object v0
.end method
