.class public final Lcom/google/android/gms/internal/ads/zzfsd;
.super Lcom/google/android/gms/internal/ads/zzihc;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziij;


# static fields
.field private static final zzd:Lcom/google/android/gms/internal/ads/zzfsd;


# instance fields
.field private zza:I

.field private zzb:Lcom/google/android/gms/internal/ads/zziho;

.field private zzc:Lcom/google/android/gms/internal/ads/zzikh;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzfsd;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzfsd;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzfsd;->zzd:Lcom/google/android/gms/internal/ads/zzfsd;

    const-class v1, Lcom/google/android/gms/internal/ads/zzfsd;

    .line 2
    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbv(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzihc;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzihc;-><init>()V

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzfsd;->zzbN()Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzfsd;->zzb:Lcom/google/android/gms/internal/ads/zziho;

    return-void
.end method

.method public static zzb()Lcom/google/android/gms/internal/ads/zzfsa;
    .locals 1

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzfsd;->zzd:Lcom/google/android/gms/internal/ads/zzfsd;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbn()Lcom/google/android/gms/internal/ads/zzigw;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzfsa;

    return-object v0
.end method

.method static synthetic zze()Lcom/google/android/gms/internal/ads/zzfsd;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzfsd;->zzd:Lcom/google/android/gms/internal/ads/zzfsd;

    return-object v0
.end method


# virtual methods
.method public final zza()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzfsd;->zzb:Lcom/google/android/gms/internal/ads/zziho;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziho;->size()I

    move-result v0

    return v0
.end method

.method final synthetic zzc(Lcom/google/android/gms/internal/ads/zzfsc;)V
    .locals 2

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzfsd;->zzb:Lcom/google/android/gms/internal/ads/zziho;

    .line 2
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziho;->zza()Z

    move-result v1

    if-nez v1, :cond_0

    .line 3
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbO(Lcom/google/android/gms/internal/ads/zziho;)Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzfsd;->zzb:Lcom/google/android/gms/internal/ads/zziho;

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzfsd;->zzb:Lcom/google/android/gms/internal/ads/zziho;

    .line 4
    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method final synthetic zzd()V
    .locals 1

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzfsd;->zzbN()Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzfsd;->zzb:Lcom/google/android/gms/internal/ads/zziho;

    return-void
.end method

.method protected final zzde(Lcom/google/android/gms/internal/ads/zzihb;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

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
    new-instance p1, Lcom/google/android/gms/internal/ads/zzfsa;

    .line 3
    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzfsa;-><init>([B)V

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzfsd;

    .line 4
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzfsd;-><init>()V

    return-object p1

    .line 1
    :cond_2
    const-class p1, Lcom/google/android/gms/internal/ads/zzfsc;

    const-string p2, "zzc"

    const-string p3, "zza"

    const-string v0, "zzb"

    filled-new-array {p3, v0, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/ads/zzfsd;->zzd:Lcom/google/android/gms/internal/ads/zzfsd;

    const-string p3, "\u0004\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0001\u0000\u0001\u001b\u0002\u1009\u0000"

    .line 2
    invoke-static {p2, p3, p1}, Lcom/google/android/gms/internal/ads/zzfsd;->zzbx(Lcom/google/android/gms/internal/ads/zziii;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
