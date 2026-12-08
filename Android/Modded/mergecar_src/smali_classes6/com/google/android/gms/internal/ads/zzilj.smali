.class public final Lcom/google/android/gms/internal/ads/zzilj;
.super Lcom/google/android/gms/internal/ads/zzihc;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziij;


# static fields
.field private static final zzf:Lcom/google/android/gms/internal/ads/zzilj;


# instance fields
.field private zza:I

.field private zzb:I

.field private zzc:I

.field private zzd:Z

.field private zze:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzilj;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzilj;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzilj;->zzf:Lcom/google/android/gms/internal/ads/zzilj;

    const-class v1, Lcom/google/android/gms/internal/ads/zzilj;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbv(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzihc;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzihc;-><init>()V

    return-void
.end method

.method static synthetic zzc()Lcom/google/android/gms/internal/ads/zzilj;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzilj;->zzf:Lcom/google/android/gms/internal/ads/zzilj;

    return-object v0
.end method


# virtual methods
.method protected final zzde(Lcom/google/android/gms/internal/ads/zzihb;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzihb;->ordinal()I

    move-result p1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_2

    const/4 p2, 0x3

    if-eq p1, p2, :cond_1

    const/4 p2, 0x4

    const/4 p3, 0x0

    if-eq p1, p2, :cond_0

    return-object p3

    .line 2
    :cond_0
    new-instance p1, Lcom/google/android/gms/internal/ads/zzilh;

    .line 3
    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzilh;-><init>([B)V

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzilj;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzilj;-><init>()V

    return-object p1

    .line 1
    :cond_2
    sget-object v2, Lcom/google/android/gms/internal/ads/zzili;->zza:Lcom/google/android/gms/internal/ads/zzihi;

    sget-object v4, Lcom/google/android/gms/internal/ads/zzilg;->zza:Lcom/google/android/gms/internal/ads/zzihi;

    const-string v5, "zzd"

    const-string v6, "zze"

    const-string v0, "zza"

    const-string v1, "zzb"

    const-string v3, "zzc"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/ads/zzilj;->zzf:Lcom/google/android/gms/internal/ads/zzilj;

    const-string p3, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0000\u0000\u0001\u180c\u0000\u0002\u180c\u0001\u0003\u1007\u0002\u0004\u1002\u0003"

    .line 2
    invoke-static {p2, p3, p1}, Lcom/google/android/gms/internal/ads/zzilj;->zzbx(Lcom/google/android/gms/internal/ads/zziii;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
