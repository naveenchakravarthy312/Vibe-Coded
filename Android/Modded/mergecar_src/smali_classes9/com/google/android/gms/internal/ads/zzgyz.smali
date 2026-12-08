.class final Lcom/google/android/gms/internal/ads/zzgyz;
.super Lcom/google/android/gms/internal/ads/zzgwy;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzgzb;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/ads/zzgzb;I)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzgzb;->size()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lcom/google/android/gms/internal/ads/zzgwy;-><init>(II)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzgyz;->zza:Lcom/google/android/gms/internal/ads/zzgzb;

    return-void
.end method


# virtual methods
.method final zza(I)Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgyz;->zza:Lcom/google/android/gms/internal/ads/zzgzb;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzgzb;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
