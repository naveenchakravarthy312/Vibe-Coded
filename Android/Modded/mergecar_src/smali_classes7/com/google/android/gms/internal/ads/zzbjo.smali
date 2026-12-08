.class final synthetic Lcom/google/android/gms/internal/ads/zzbjo;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads-api@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzgwr;


# instance fields
.field private final synthetic zza:Lcom/google/android/gms/internal/ads/zzbjp;

.field private final synthetic zzb:Lcom/google/android/gms/internal/ads/zzbji;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/internal/ads/zzbjp;Lcom/google/android/gms/internal/ads/zzbji;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzbjo;->zza:Lcom/google/android/gms/internal/ads/zzbjp;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzbjo;->zzb:Lcom/google/android/gms/internal/ads/zzbji;

    return-void
.end method


# virtual methods
.method public final synthetic zza()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzbjo;->zza:Lcom/google/android/gms/internal/ads/zzbjp;

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzbjo;->zzb:Lcom/google/android/gms/internal/ads/zzbji;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzbjp;->zzf(Lcom/google/android/gms/internal/ads/zzbji;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
