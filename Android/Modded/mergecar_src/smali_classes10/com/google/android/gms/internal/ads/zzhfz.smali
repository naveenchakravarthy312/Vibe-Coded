.class public interface abstract Lcom/google/android/gms/internal/ads/zzhfz;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# virtual methods
.method public zza(Lcom/google/android/gms/internal/ads/zzhgo;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 1
    new-instance p1, Ljava/security/GeneralSecurityException;

    const-string p2, "createPrimitive is unimplemented"

    invoke-direct {p1, p2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public zzb(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    const/4 p1, 0x0

    throw p1
.end method
