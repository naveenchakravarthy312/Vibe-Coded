.class public final Lcom/google/android/gms/internal/ads/zzioi;
.super Lcom/google/android/gms/internal/ads/zzihc;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziij;


# static fields
.field private static final zze:Lcom/google/android/gms/internal/ads/zzioi;


# instance fields
.field private zza:I

.field private zzb:Ljava/lang/String;

.field private zzc:I

.field private zzd:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzioi;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzioi;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzioi;->zze:Lcom/google/android/gms/internal/ads/zzioi;

    const-class v1, Lcom/google/android/gms/internal/ads/zzioi;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbv(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzihc;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzihc;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzioi;->zzb:Ljava/lang/String;

    return-void
.end method

.method static synthetic zzc()Lcom/google/android/gms/internal/ads/zzioi;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzioi;->zze:Lcom/google/android/gms/internal/ads/zzioi;

    return-object v0
.end method


# virtual methods
.method protected final zzde(Lcom/google/android/gms/internal/ads/zzihb;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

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
    new-instance p1, Lcom/google/android/gms/internal/ads/zzioh;

    .line 3
    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzioh;-><init>([B)V

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzioi;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzioi;-><init>()V

    return-object p1

    .line 1
    :cond_2
    sget-object p1, Lcom/google/android/gms/internal/ads/zziol;->zza:Lcom/google/android/gms/internal/ads/zzihi;

    const-string p2, "zzd"

    const-string p3, "zza"

    const-string v0, "zzb"

    const-string v1, "zzc"

    filled-new-array {p3, v0, v1, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/ads/zzioi;->zze:Lcom/google/android/gms/internal/ads/zzioi;

    const-string p3, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u180c\u0001\u0003\u1004\u0002"

    .line 2
    invoke-static {p2, p3, p1}, Lcom/google/android/gms/internal/ads/zzioi;->zzbx(Lcom/google/android/gms/internal/ads/zziii;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
