.class public final Lcom/google/android/gms/internal/ads/zzazo;
.super Lcom/google/android/gms/internal/ads/zzihc;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziij;


# static fields
.field private static final zzc:Lcom/google/android/gms/internal/ads/zzazo;


# instance fields
.field private zza:Lcom/google/android/gms/internal/ads/zzihn;

.field private zzb:Lcom/google/android/gms/internal/ads/zzihn;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzazo;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzazo;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzazo;->zzc:Lcom/google/android/gms/internal/ads/zzazo;

    const-class v1, Lcom/google/android/gms/internal/ads/zzazo;

    .line 2
    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbv(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzihc;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzihc;-><init>()V

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzazo;->zzbF()Lcom/google/android/gms/internal/ads/zzihn;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzazo;->zza:Lcom/google/android/gms/internal/ads/zzihn;

    .line 3
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzazo;->zzbF()Lcom/google/android/gms/internal/ads/zzihn;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzazo;->zzb:Lcom/google/android/gms/internal/ads/zzihn;

    return-void
.end method

.method static synthetic zza()Lcom/google/android/gms/internal/ads/zzazo;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzazo;->zzc:Lcom/google/android/gms/internal/ads/zzazo;

    return-object v0
.end method


# virtual methods
.method protected final zzde(Lcom/google/android/gms/internal/ads/zzihb;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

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
    new-instance p1, Lcom/google/android/gms/internal/ads/zzazn;

    .line 3
    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzazn;-><init>([B)V

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzazo;

    .line 4
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzazo;-><init>()V

    return-object p1

    .line 1
    :cond_2
    const-string p1, "zza"

    const-string p2, "zzb"

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/ads/zzazo;->zzc:Lcom/google/android/gms/internal/ads/zzazo;

    const-string p3, "\u0001\u0002\u0000\u0000\u0001\u0002\u0002\u0000\u0002\u0000\u0001%\u0002%"

    .line 2
    invoke-static {p2, p3, p1}, Lcom/google/android/gms/internal/ads/zzazo;->zzbx(Lcom/google/android/gms/internal/ads/zziii;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
