.class final synthetic Lcom/google/android/gms/internal/ads/zzadf;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic zza:Lcom/google/android/gms/internal/ads/zzadh;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/internal/ads/zzadh;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzadf;->zza:Lcom/google/android/gms/internal/ads/zzadh;

    return-void
.end method


# virtual methods
.method public final synthetic run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzadf;->zza:Lcom/google/android/gms/internal/ads/zzadh;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzadh;->zza:Lcom/google/android/gms/internal/ads/zzadi;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzadi;->zzB()Lcom/google/android/gms/internal/ads/zzafh;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzafh;->zzc()V

    return-void
.end method
