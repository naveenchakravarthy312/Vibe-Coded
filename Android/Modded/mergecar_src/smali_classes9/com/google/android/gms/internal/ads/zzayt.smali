.class public final Lcom/google/android/gms/internal/ads/zzayt;
.super Lcom/google/android/gms/internal/ads/zzihc;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziij;


# static fields
.field private static final zze:Lcom/google/android/gms/internal/ads/zzayt;


# instance fields
.field private zza:I

.field private zzb:J

.field private zzc:I

.field private zzd:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzayt;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzayt;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzayt;->zze:Lcom/google/android/gms/internal/ads/zzayt;

    const-class v1, Lcom/google/android/gms/internal/ads/zzayt;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbv(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzihc;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzihc;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzayt;->zzb:J

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzayt;->zzc:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzayt;->zzd:I

    return-void
.end method

.method public static zza()Lcom/google/android/gms/internal/ads/zzays;
    .locals 1

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzayt;->zze:Lcom/google/android/gms/internal/ads/zzayt;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbn()Lcom/google/android/gms/internal/ads/zzigw;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzays;

    return-object v0
.end method

.method static synthetic zze()Lcom/google/android/gms/internal/ads/zzayt;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzayt;->zze:Lcom/google/android/gms/internal/ads/zzayt;

    return-object v0
.end method


# virtual methods
.method final synthetic zzb(J)V
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzayt;->zza:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzayt;->zza:I

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzayt;->zzb:J

    return-void
.end method

.method final synthetic zzc(Lcom/google/android/gms/internal/ads/zzazv;)V
    .locals 0

    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzazv;->zza()I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzayt;->zzc:I

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzayt;->zza:I

    or-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzayt;->zza:I

    return-void
.end method

.method final synthetic zzd(Lcom/google/android/gms/internal/ads/zzazv;)V
    .locals 0

    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzazv;->zza()I

    move-result p1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzayt;->zzd:I

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzayt;->zza:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzayt;->zza:I

    return-void
.end method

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
    new-instance p1, Lcom/google/android/gms/internal/ads/zzays;

    .line 3
    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzays;-><init>([B)V

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzayt;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzayt;-><init>()V

    return-object p1

    .line 1
    :cond_2
    sget-object v3, Lcom/google/android/gms/internal/ads/zzazu;->zza:Lcom/google/android/gms/internal/ads/zzihi;

    const-string v4, "zzd"

    const-string v0, "zza"

    const-string v1, "zzb"

    const-string v2, "zzc"

    move-object v5, v3

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/ads/zzayt;->zze:Lcom/google/android/gms/internal/ads/zzayt;

    const-string p3, "\u0001\u0003\u0000\u0001\u0001\u0003\u0003\u0000\u0000\u0000\u0001\u1002\u0000\u0002\u180c\u0001\u0003\u180c\u0002"

    .line 2
    invoke-static {p2, p3, p1}, Lcom/google/android/gms/internal/ads/zzayt;->zzbx(Lcom/google/android/gms/internal/ads/zziii;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
