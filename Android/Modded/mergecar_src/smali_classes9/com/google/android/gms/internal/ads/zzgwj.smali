.class final synthetic Lcom/google/android/gms/internal/ads/zzgwj;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads-api@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzgwn;


# instance fields
.field private final synthetic zza:Lcom/google/android/gms/internal/ads/zzgvp;


# direct methods
.method synthetic constructor <init>(Lcom/google/android/gms/internal/ads/zzgvp;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzgwj;->zza:Lcom/google/android/gms/internal/ads/zzgvp;

    return-void
.end method


# virtual methods
.method public final synthetic zza(Lcom/google/android/gms/internal/ads/zzgwo;Ljava/lang/CharSequence;)Ljava/util/Iterator;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzgwj;->zza:Lcom/google/android/gms/internal/ads/zzgvp;

    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/ads/zzgvp;->zza(Ljava/lang/CharSequence;)Lcom/google/android/gms/internal/ads/zzgvo;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/internal/ads/zzgwg;

    invoke-direct {v1, p1, p2, v0}, Lcom/google/android/gms/internal/ads/zzgwg;-><init>(Lcom/google/android/gms/internal/ads/zzgwo;Ljava/lang/CharSequence;Lcom/google/android/gms/internal/ads/zzgvo;)V

    return-object v1
.end method
