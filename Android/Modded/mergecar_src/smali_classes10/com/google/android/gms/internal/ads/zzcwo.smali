.class public final Lcom/google/android/gms/internal/ads/zzcwo;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzipf;


# instance fields
.field private final zza:Lcom/google/android/gms/internal/ads/zzcwn;


# direct methods
.method private constructor <init>(Lcom/google/android/gms/internal/ads/zzcwn;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzcwo;->zza:Lcom/google/android/gms/internal/ads/zzcwn;

    return-void
.end method

.method public static zzc(Lcom/google/android/gms/internal/ads/zzcwn;)Lcom/google/android/gms/internal/ads/zzcwo;
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzcwo;

    invoke-direct {v0, p0}, Lcom/google/android/gms/internal/ads/zzcwo;-><init>(Lcom/google/android/gms/internal/ads/zzcwn;)V

    return-object v0
.end method


# virtual methods
.method public final zza()Landroid/view/ViewGroup;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzcwo;->zza:Lcom/google/android/gms/internal/ads/zzcwn;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzcwn;->zza()Landroid/view/ViewGroup;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic zzb()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzcwo;->zza:Lcom/google/android/gms/internal/ads/zzcwn;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzcwn;->zza()Landroid/view/ViewGroup;

    move-result-object v0

    return-object v0
.end method
