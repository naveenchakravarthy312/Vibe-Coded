.class public final Lcom/google/android/gms/internal/ads/zzgwd;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads-api@@25.5.0"


# direct methods
.method public static zza()Lcom/google/android/gms/internal/ads/zzgwa;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzgwc;->zza:Lcom/google/android/gms/internal/ads/zzgwc;

    return-object v0
.end method

.method public static zzb(Lcom/google/android/gms/internal/ads/zzgwa;Lcom/google/android/gms/internal/ads/zzgwa;)Lcom/google/android/gms/internal/ads/zzgwa;
    .locals 3

    .line 2
    new-instance v0, Lcom/google/android/gms/internal/ads/zzgwb;

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/google/android/gms/internal/ads/zzgwa;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    move-object v2, p0

    check-cast v2, Lcom/google/android/gms/internal/ads/zzgwa;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    move-object p0, p1

    check-cast p0, Lcom/google/android/gms/internal/ads/zzgwa;

    const/4 p0, 0x1

    aput-object p1, v1, p0

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const/4 p1, 0x0

    invoke-direct {v0, p0, p1}, Lcom/google/android/gms/internal/ads/zzgwb;-><init>(Ljava/util/List;[B)V

    return-object v0
.end method
