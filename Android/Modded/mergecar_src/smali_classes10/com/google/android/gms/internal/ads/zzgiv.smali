.class final Lcom/google/android/gms/internal/ads/zzgiv;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzhed;


# instance fields
.field final synthetic zza:Lcom/google/android/gms/internal/ads/zzgix;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/ads/zzgix;)V
    .locals 0

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzgiv;->zza:Lcom/google/android/gms/internal/ads/zzgix;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final zza(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public final bridge synthetic zzb(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgiv;->zza:Lcom/google/android/gms/internal/ads/zzgix;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzgix;->zzg()Lcom/google/android/gms/internal/ads/zzgin;

    move-result-object v0

    check-cast p1, Lcom/google/android/gms/internal/ads/zzgim;

    .line 2
    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/ads/zzgin;->zzc(Lcom/google/android/gms/internal/ads/zzgim;)V

    return-void
.end method
