.class public final Lcom/google/android/gms/internal/ads/zzhue;
.super Lcom/google/android/gms/internal/ads/zzigw;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziij;


# direct methods
.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    throw v0
.end method

.method synthetic constructor <init>([B)V
    .locals 0

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzhuf;->zzg()Lcom/google/android/gms/internal/ads/zzhuf;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzigw;-><init>(Lcom/google/android/gms/internal/ads/zzihc;)V

    return-void
.end method


# virtual methods
.method public final zza(I)Lcom/google/android/gms/internal/ads/zzhue;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzigw;->zzbg()V

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzhue;->zza:Lcom/google/android/gms/internal/ads/zzihc;

    .line 2
    check-cast v0, Lcom/google/android/gms/internal/ads/zzhuf;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzhuf;->zze(I)V

    return-object p0
.end method
