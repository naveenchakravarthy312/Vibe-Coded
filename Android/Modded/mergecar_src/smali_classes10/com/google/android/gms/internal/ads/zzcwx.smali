.class public Lcom/google/android/gms/internal/ads/zzcwx;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzcyw;

.field private final zzb:Landroid/view/View;

.field private final zzc:Lcom/google/android/gms/internal/ads/zzflr;

.field private final zzd:Lcom/google/android/gms/internal/ads/zzcly;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/google/android/gms/internal/ads/zzcly;Lcom/google/android/gms/internal/ads/zzcyw;Lcom/google/android/gms/internal/ads/zzflr;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzcwx;->zzb:Landroid/view/View;

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zzcwx;->zzd:Lcom/google/android/gms/internal/ads/zzcly;

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzcwx;->zza:Lcom/google/android/gms/internal/ads/zzcyw;

    iput-object p4, p0, Lcom/google/android/gms/internal/ads/zzcwx;->zzc:Lcom/google/android/gms/internal/ads/zzflr;

    return-void
.end method


# virtual methods
.method public final zza()Lcom/google/android/gms/internal/ads/zzcly;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzcwx;->zzd:Lcom/google/android/gms/internal/ads/zzcly;

    return-object v0
.end method

.method public final zzb()Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzcwx;->zzb:Landroid/view/View;

    return-object v0
.end method

.method public final zzc()Lcom/google/android/gms/internal/ads/zzcyw;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzcwx;->zza:Lcom/google/android/gms/internal/ads/zzcyw;

    return-object v0
.end method

.method public final zzd()Lcom/google/android/gms/internal/ads/zzflr;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzcwx;->zzc:Lcom/google/android/gms/internal/ads/zzflr;

    return-object v0
.end method

.method public zze(Ljava/util/Set;)Lcom/google/android/gms/internal/ads/zzdfo;
    .locals 1

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzdfo;

    invoke-direct {v0, p1}, Lcom/google/android/gms/internal/ads/zzdfo;-><init>(Ljava/util/Set;)V

    return-object v0
.end method
