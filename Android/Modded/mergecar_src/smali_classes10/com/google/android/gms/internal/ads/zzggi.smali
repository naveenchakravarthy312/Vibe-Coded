.class final Lcom/google/android/gms/internal/ads/zzggi;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzgjd;


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzgge;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/internal/ads/zzgge;[B)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzggi;->zza:Lcom/google/android/gms/internal/ads/zzgge;

    return-void
.end method


# virtual methods
.method public final zza()Lcom/google/android/gms/internal/ads/zzgje;
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzggk;

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzggi;->zza:Lcom/google/android/gms/internal/ads/zzgge;

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzggk;-><init>(Lcom/google/android/gms/internal/ads/zzgge;)V

    return-object v0
.end method
