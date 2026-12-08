.class final Lcom/google/android/gms/internal/ads/zzvg;
.super Landroid/os/Handler;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field final synthetic zza:Lcom/google/android/gms/internal/ads/zzvi;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/ads/zzvi;Landroid/os/Looper;)V
    .locals 0

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzvg;->zza:Lcom/google/android/gms/internal/ads/zzvi;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzvg;->zza:Lcom/google/android/gms/internal/ads/zzvi;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzvi;->zzh(Landroid/os/Message;)V

    return-void
.end method
