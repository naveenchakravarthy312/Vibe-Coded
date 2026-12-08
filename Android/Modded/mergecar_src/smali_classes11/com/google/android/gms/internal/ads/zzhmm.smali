.class public final Lcom/google/android/gms/internal/ads/zzhmm;
.super Lcom/google/android/gms/internal/ads/zzhmn;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# direct methods
.method public constructor <init>([B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzhmn;-><init>([B)V

    return-void
.end method


# virtual methods
.method final zza([BI)Lcom/google/android/gms/internal/ads/zzhml;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzhmk;

    invoke-direct {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzhmk;-><init>([BI)V

    return-object v0
.end method
