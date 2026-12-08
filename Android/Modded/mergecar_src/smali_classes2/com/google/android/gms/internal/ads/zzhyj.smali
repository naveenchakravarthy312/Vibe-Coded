.class final synthetic Lcom/google/android/gms/internal/ads/zzhyj;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzhqo;


# static fields
.field static final synthetic zza:Lcom/google/android/gms/internal/ads/zzhyj;


# direct methods
.method public static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/google/android/gms/internal/ads/zzhyj;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzhyj;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzhyj;->zza:Lcom/google/android/gms/internal/ads/zzhyj;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic zza()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lcom/google/android/gms/internal/ads/zzhyy;->zza:Lcom/google/android/gms/internal/ads/zzhxk;

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzhzs;->zza:Ljava/math/BigInteger;

    .line 2
    new-instance v0, Lcom/google/android/gms/internal/ads/zzhzp;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzhzp;-><init>([B)V

    sget-object v1, Lcom/google/android/gms/internal/ads/zzhzq;->zzc:Lcom/google/android/gms/internal/ads/zzhzq;

    .line 3
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzhzp;->zzd(Lcom/google/android/gms/internal/ads/zzhzq;)Lcom/google/android/gms/internal/ads/zzhzp;

    .line 4
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzhzp;->zze(Lcom/google/android/gms/internal/ads/zzhzq;)Lcom/google/android/gms/internal/ads/zzhzp;

    const/16 v1, 0x40

    .line 5
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzhzp;->zzf(I)Lcom/google/android/gms/internal/ads/zzhzp;

    const/16 v1, 0x1000

    .line 6
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzhzp;->zza(I)Lcom/google/android/gms/internal/ads/zzhzp;

    sget-object v1, Lcom/google/android/gms/internal/ads/zzhzs;->zza:Ljava/math/BigInteger;

    .line 7
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzhzp;->zzb(Ljava/math/BigInteger;)Lcom/google/android/gms/internal/ads/zzhzp;

    sget-object v1, Lcom/google/android/gms/internal/ads/zzhzr;->zza:Lcom/google/android/gms/internal/ads/zzhzr;

    .line 8
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzhzp;->zzc(Lcom/google/android/gms/internal/ads/zzhzr;)Lcom/google/android/gms/internal/ads/zzhzp;

    .line 9
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzhzp;->zzg()Lcom/google/android/gms/internal/ads/zzhzs;

    move-result-object v0

    return-object v0
.end method
