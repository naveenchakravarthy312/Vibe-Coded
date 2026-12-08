.class public abstract Lcom/google/android/gms/internal/ads/zzbkc;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# static fields
.field public static final zza:Lcom/google/android/gms/internal/ads/zzbkc;

.field public static final zzb:Lcom/google/android/gms/internal/ads/zzbkc;

.field public static final zzc:Lcom/google/android/gms/internal/ads/zzbkc;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzbjz;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzbjz;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzbkc;->zza:Lcom/google/android/gms/internal/ads/zzbkc;

    .line 2
    new-instance v0, Lcom/google/android/gms/internal/ads/zzbka;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzbka;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzbkc;->zzb:Lcom/google/android/gms/internal/ads/zzbkc;

    .line 3
    new-instance v0, Lcom/google/android/gms/internal/ads/zzbkb;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzbkb;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzbkc;->zzc:Lcom/google/android/gms/internal/ads/zzbkc;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract zza(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method
