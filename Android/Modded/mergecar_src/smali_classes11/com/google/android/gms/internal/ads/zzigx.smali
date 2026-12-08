.class public final Lcom/google/android/gms/internal/ads/zzigx;
.super Lcom/google/android/gms/internal/ads/zzifi;
.source "com.google.android.gms:play-services-ads-api@@25.5.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzihc;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/internal/ads/zzihc;)V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzifi;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzigx;->zza:Lcom/google/android/gms/internal/ads/zzihc;

    return-void
.end method


# virtual methods
.method public final synthetic zzb(Lcom/google/android/gms/internal/ads/zzigb;Lcom/google/android/gms/internal/ads/zzigm;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzihu;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzigx;->zza:Lcom/google/android/gms/internal/ads/zzihc;

    invoke-static {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzihc;->zzbP(Lcom/google/android/gms/internal/ads/zzihc;Lcom/google/android/gms/internal/ads/zzigb;Lcom/google/android/gms/internal/ads/zzigm;)Lcom/google/android/gms/internal/ads/zzihc;

    move-result-object p1

    return-object p1
.end method

.method final synthetic zzc()Lcom/google/android/gms/internal/ads/zzihc;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzigx;->zza:Lcom/google/android/gms/internal/ads/zzihc;

    return-object v0
.end method
