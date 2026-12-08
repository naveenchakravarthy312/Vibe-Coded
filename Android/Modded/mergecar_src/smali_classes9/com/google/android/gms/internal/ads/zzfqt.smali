.class final synthetic Lcom/google/android/gms/internal/ads/zzfqt;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzdjz;


# instance fields
.field private final synthetic zza:Lcom/google/android/gms/internal/ads/zzfqc;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/internal/ads/zzfqc;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzfqt;->zza:Lcom/google/android/gms/internal/ads/zzfqc;

    return-void
.end method


# virtual methods
.method public final synthetic zza(Ljava/lang/Object;)V
    .locals 2

    check-cast p1, Lcom/google/android/gms/internal/ads/zzfqw;

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzfqt;->zza:Lcom/google/android/gms/internal/ads/zzfqc;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfqc;->zza()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzfqp;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzfqc;->zzb()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Lcom/google/android/gms/internal/ads/zzfqw;->zzdM(Lcom/google/android/gms/internal/ads/zzfqp;Ljava/lang/String;)V

    return-void
.end method
