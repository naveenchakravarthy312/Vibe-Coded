.class public final Lcom/google/android/gms/internal/ads/zzfre;
.super Lcom/google/android/gms/internal/ads/zzihc;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziij;


# static fields
.field private static final zzg:Lcom/google/android/gms/internal/ads/zzfre;


# instance fields
.field private zza:J

.field private zzb:Lcom/google/android/gms/internal/ads/zzihk;

.field private zzc:Lcom/google/android/gms/internal/ads/zziho;

.field private zzd:Lcom/google/android/gms/internal/ads/zziho;

.field private zze:Lcom/google/android/gms/internal/ads/zziho;

.field private zzf:Lcom/google/android/gms/internal/ads/zziho;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzfre;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzfre;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzfre;->zzg:Lcom/google/android/gms/internal/ads/zzfre;

    const-class v1, Lcom/google/android/gms/internal/ads/zzfre;

    .line 2
    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbv(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzihc;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzihc;-><init>()V

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzfre;->zzbD()Lcom/google/android/gms/internal/ads/zzihk;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzfre;->zzb:Lcom/google/android/gms/internal/ads/zzihk;

    .line 3
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzfre;->zzbN()Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzfre;->zzc:Lcom/google/android/gms/internal/ads/zziho;

    .line 4
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzfre;->zzbN()Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzfre;->zzd:Lcom/google/android/gms/internal/ads/zziho;

    .line 5
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzfre;->zzbN()Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzfre;->zze:Lcom/google/android/gms/internal/ads/zziho;

    .line 6
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzfre;->zzbN()Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzfre;->zzf:Lcom/google/android/gms/internal/ads/zziho;

    return-void
.end method

.method static synthetic zza()Lcom/google/android/gms/internal/ads/zzfre;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzfre;->zzg:Lcom/google/android/gms/internal/ads/zzfre;

    return-object v0
.end method


# virtual methods
.method protected final zzde(Lcom/google/android/gms/internal/ads/zzihb;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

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
    new-instance p1, Lcom/google/android/gms/internal/ads/zzfrd;

    .line 3
    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzfrd;-><init>([B)V

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzfre;

    .line 4
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzfre;-><init>()V

    return-object p1

    .line 1
    :cond_2
    const-string v4, "zze"

    const-string v5, "zzf"

    const-string v0, "zza"

    const-string v1, "zzb"

    const-string v2, "zzc"

    const-string v3, "zzd"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/ads/zzfre;->zzg:Lcom/google/android/gms/internal/ads/zzfre;

    const-string p3, "\u0004\u0006\u0000\u0000\u0001\u0006\u0006\u0000\u0005\u0000\u0001\u0002\u0002,\u0003\u021a\u0004\u021a\u0005\u021a\u0006\u021a"

    .line 2
    invoke-static {p2, p3, p1}, Lcom/google/android/gms/internal/ads/zzfre;->zzbx(Lcom/google/android/gms/internal/ads/zziii;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
