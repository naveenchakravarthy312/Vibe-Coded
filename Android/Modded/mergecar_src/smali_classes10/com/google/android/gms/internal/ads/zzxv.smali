.class public interface abstract Lcom/google/android/gms/internal/ads/zzxv;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# virtual methods
.method public zzB(Lcom/google/android/gms/internal/ads/zzak;)V
    .locals 0

    return-void
.end method

.method public abstract zzE(Lcom/google/android/gms/internal/ads/zzxr;)V
.end method

.method public abstract zzH(Lcom/google/android/gms/internal/ads/zzxt;Lcom/google/android/gms/internal/ads/zzabv;J)Lcom/google/android/gms/internal/ads/zzxr;
.end method

.method public zzI()Lcom/google/android/gms/internal/ads/zzbf;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public zzJ()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public abstract zzK()Lcom/google/android/gms/internal/ads/zzak;
.end method

.method public abstract zzm(Landroid/os/Handler;Lcom/google/android/gms/internal/ads/zzye;)V
.end method

.method public abstract zzn(Lcom/google/android/gms/internal/ads/zzye;)V
.end method

.method public abstract zzo(Landroid/os/Handler;Lcom/google/android/gms/internal/ads/zzut;)V
.end method

.method public abstract zzp(Lcom/google/android/gms/internal/ads/zzut;)V
.end method

.method public zzq(Lcom/google/android/gms/internal/ads/zzxu;Lcom/google/android/gms/internal/ads/zzqn;Lcom/google/android/gms/internal/ads/zzaca;)V
    .locals 0

    .line 1
    invoke-interface {p3}, Lcom/google/android/gms/internal/ads/zzaca;->zze()Lcom/google/android/gms/internal/ads/zziu;

    .line 2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "prepareSource(MediaSourceCaller, TransferListener, PlayerId) not implemented"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public abstract zzr(Lcom/google/android/gms/internal/ads/zzxu;)V
.end method

.method public abstract zzs(Lcom/google/android/gms/internal/ads/zzxu;)V
.end method

.method public abstract zzt(Lcom/google/android/gms/internal/ads/zzxu;)V
.end method

.method public abstract zzu()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
