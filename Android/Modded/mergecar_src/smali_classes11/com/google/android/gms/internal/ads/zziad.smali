.class public abstract Lcom/google/android/gms/internal/ads/zziad;
.super Lcom/google/android/gms/internal/ads/zzhgc;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzhgc;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic zza()Lcom/google/android/gms/internal/ads/zzhgt;
    .locals 1

    const/4 v0, 0x0

    throw v0
.end method

.method public final zzb()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zziad;->zzg()Lcom/google/android/gms/internal/ads/zziae;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziae;->zzb()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public abstract zzg()Lcom/google/android/gms/internal/ads/zziae;
.end method
