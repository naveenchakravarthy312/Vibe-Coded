.class final Lcom/google/android/gms/internal/ads/zzhpp;
.super Lcom/google/android/gms/internal/ads/zzhpr;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field final synthetic zza:Lcom/google/android/gms/internal/ads/zzhpq;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzhpq;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzhpp;->zza:Lcom/google/android/gms/internal/ads/zzhpq;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzhpr;-><init>(Ljava/lang/String;[B)V

    return-void
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/ads/zzhgz;)Lcom/google/android/gms/internal/ads/zzhgt;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzhpp;->zza:Lcom/google/android/gms/internal/ads/zzhpq;

    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/ads/zzhpq;->zza(Lcom/google/android/gms/internal/ads/zzhgz;)Lcom/google/android/gms/internal/ads/zzhgt;

    move-result-object p1

    return-object p1
.end method
