.class final Lcom/google/android/gms/internal/ads/zzijd;
.super Ljava/util/AbstractSet;
.source "com.google.android.gms:play-services-ads-api@@25.5.0"


# instance fields
.field final synthetic zza:Lcom/google/android/gms/internal/ads/zzije;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/internal/ads/zzije;[B)V
    .locals 0

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzijd;->zza:Lcom/google/android/gms/internal/ads/zzije;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public final contains(Ljava/lang/Object;)Z
    .locals 3

    .line 1
    check-cast p1, Ljava/util/Map$Entry;

    .line 2
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzijd;->zza:Lcom/google/android/gms/internal/ads/zzije;

    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzije;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 3
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x1

    if-eq v0, p1, :cond_1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 4
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return v1

    :cond_0
    return v2

    :cond_1
    return v1
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzijd;->zza:Lcom/google/android/gms/internal/ads/zzije;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzije;->zzd()V

    new-instance v1, Lcom/google/android/gms/internal/ads/zzijc;

    const/4 v2, 0x0

    .line 2
    invoke-direct {v1, v0, v2}, Lcom/google/android/gms/internal/ads/zzijc;-><init>(Lcom/google/android/gms/internal/ads/zzije;[B)V

    return-object v1
.end method

.method public final size()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzijd;->zza:Lcom/google/android/gms/internal/ads/zzije;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzije;->size()I

    move-result v0

    return v0
.end method
