.class public final Lcom/google/android/gms/internal/ads/zzbey;
.super Lcom/google/android/gms/internal/ads/zzihc;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziij;


# static fields
.field private static final zzd:Lcom/google/android/gms/internal/ads/zzbey;


# instance fields
.field private zza:I

.field private zzb:Lcom/google/android/gms/internal/ads/zzbfa;

.field private zzc:Lcom/google/android/gms/internal/ads/zzifx;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzbey;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzbey;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzbey;->zzd:Lcom/google/android/gms/internal/ads/zzbey;

    const-class v1, Lcom/google/android/gms/internal/ads/zzbey;

    .line 2
    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbv(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzihc;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzihc;-><init>()V

    .line 2
    sget-object v0, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzbey;->zzc:Lcom/google/android/gms/internal/ads/zzifx;

    return-void
.end method

.method public static zze()Lcom/google/android/gms/internal/ads/zzbey;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzbey;->zzd:Lcom/google/android/gms/internal/ads/zzbey;

    return-object v0
.end method

.method static synthetic zzg()Lcom/google/android/gms/internal/ads/zzbey;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzbey;->zzd:Lcom/google/android/gms/internal/ads/zzbey;

    return-object v0
.end method


# virtual methods
.method public final zza()Z
    .locals 2

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzbey;->zza:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final zzb()Lcom/google/android/gms/internal/ads/zzbfa;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzbey;->zzb:Lcom/google/android/gms/internal/ads/zzbfa;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzbfa;->zzd()Lcom/google/android/gms/internal/ads/zzbfa;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public final zzc()Z
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzbey;->zza:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final zzd()Lcom/google/android/gms/internal/ads/zzifx;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzbey;->zzc:Lcom/google/android/gms/internal/ads/zzifx;

    return-object v0
.end method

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
    new-instance p1, Lcom/google/android/gms/internal/ads/zzbex;

    .line 3
    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzbex;-><init>([B)V

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzbey;

    .line 4
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzbey;-><init>()V

    return-object p1

    .line 1
    :cond_2
    const-string p1, "zzb"

    const-string p2, "zzc"

    const-string p3, "zza"

    filled-new-array {p3, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/ads/zzbey;->zzd:Lcom/google/android/gms/internal/ads/zzbey;

    const-string p3, "\u0004\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u1009\u0000\u0002\u100a\u0001"

    .line 2
    invoke-static {p2, p3, p1}, Lcom/google/android/gms/internal/ads/zzbey;->zzbx(Lcom/google/android/gms/internal/ads/zziii;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
