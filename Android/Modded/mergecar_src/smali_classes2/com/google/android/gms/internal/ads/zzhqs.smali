.class public final Lcom/google/android/gms/internal/ads/zzhqs;
.super Lcom/google/android/gms/internal/ads/zzhro;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzhqz;

.field private final zzb:Lcom/google/android/gms/internal/ads/zzidz;

.field private final zzc:Lcom/google/android/gms/internal/ads/zzidx;

.field private final zzd:Ljava/lang/Integer;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/internal/ads/zzhqz;Lcom/google/android/gms/internal/ads/zzidz;Lcom/google/android/gms/internal/ads/zzidx;Ljava/lang/Integer;[B)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzhro;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzhqs;->zza:Lcom/google/android/gms/internal/ads/zzhqz;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzhqs;->zzb:Lcom/google/android/gms/internal/ads/zzidz;

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzhqs;->zzc:Lcom/google/android/gms/internal/ads/zzidx;

    iput-object p4, p0, Lcom/google/android/gms/internal/ads/zzhqs;->zzd:Ljava/lang/Integer;

    return-void
.end method

.method public static zzc()Lcom/google/android/gms/internal/ads/zzhqr;
    .locals 2

    new-instance v0, Lcom/google/android/gms/internal/ads/zzhqr;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzhqr;-><init>([B)V

    return-object v0
.end method


# virtual methods
.method public final synthetic zza()Lcom/google/android/gms/internal/ads/zzhgt;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzhqs;->zza:Lcom/google/android/gms/internal/ads/zzhqz;

    return-object v0
.end method

.method public final zzb()Ljava/lang/Integer;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzhqs;->zzd:Ljava/lang/Integer;

    return-object v0
.end method

.method public final zzd()Lcom/google/android/gms/internal/ads/zzidz;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzhqs;->zzb:Lcom/google/android/gms/internal/ads/zzidz;

    return-object v0
.end method

.method public final zze()Lcom/google/android/gms/internal/ads/zzidx;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzhqs;->zzc:Lcom/google/android/gms/internal/ads/zzidx;

    return-object v0
.end method

.method public final zzf()Lcom/google/android/gms/internal/ads/zzhqz;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzhqs;->zza:Lcom/google/android/gms/internal/ads/zzhqz;

    return-object v0
.end method
