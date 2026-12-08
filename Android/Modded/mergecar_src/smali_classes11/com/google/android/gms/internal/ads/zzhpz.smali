.class final Lcom/google/android/gms/internal/ads/zzhpz;
.super Lcom/google/android/gms/internal/ads/zzhqb;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field final synthetic zza:Lcom/google/android/gms/internal/ads/zzhqa;


# direct methods
.method constructor <init>(Ljava/lang/Class;Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzhqa;)V
    .locals 0

    .line 1
    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzhpz;->zza:Lcom/google/android/gms/internal/ads/zzhqa;

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zzhqb;-><init>(Ljava/lang/Class;Ljava/lang/Class;[B)V

    return-void
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/ads/zzhgc;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzhpz;->zza:Lcom/google/android/gms/internal/ads/zzhqa;

    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/ads/zzhqa;->zza(Lcom/google/android/gms/internal/ads/zzhgc;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
