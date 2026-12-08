.class public final Lcom/google/android/gms/internal/ads/zzimj;
.super Lcom/google/android/gms/internal/ads/zzihc;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziij;


# static fields
.field private static final zzl:Lcom/google/android/gms/internal/ads/zzimj;


# instance fields
.field private zza:I

.field private zzb:I

.field private zzc:Ljava/lang/String;

.field private zzd:Lcom/google/android/gms/internal/ads/zzilp;

.field private zze:Lcom/google/android/gms/internal/ads/zzilt;

.field private zzf:I

.field private zzg:Lcom/google/android/gms/internal/ads/zzihk;

.field private zzh:Ljava/lang/String;

.field private zzi:I

.field private zzj:Lcom/google/android/gms/internal/ads/zziho;

.field private zzk:B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzimj;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzimj;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzimj;->zzl:Lcom/google/android/gms/internal/ads/zzimj;

    const-class v1, Lcom/google/android/gms/internal/ads/zzimj;

    .line 2
    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbv(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzihc;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzihc;-><init>()V

    const/4 v0, 0x2

    iput-byte v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzk:B

    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzc:Ljava/lang/String;

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzimj;->zzbD()Lcom/google/android/gms/internal/ads/zzihk;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzg:Lcom/google/android/gms/internal/ads/zzihk;

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzh:Ljava/lang/String;

    .line 3
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzimj;->zzbN()Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzj:Lcom/google/android/gms/internal/ads/zziho;

    return-void
.end method

.method public static zze()Lcom/google/android/gms/internal/ads/zzimi;
    .locals 1

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzimj;->zzl:Lcom/google/android/gms/internal/ads/zzimj;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbn()Lcom/google/android/gms/internal/ads/zzigw;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzimi;

    return-object v0
.end method

.method static synthetic zzk()Lcom/google/android/gms/internal/ads/zzimj;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzimj;->zzl:Lcom/google/android/gms/internal/ads/zzimj;

    return-object v0
.end method


# virtual methods
.method public final zzc()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzc:Ljava/lang/String;

    return-object v0
.end method

.method public final zzd()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzj:Lcom/google/android/gms/internal/ads/zziho;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziho;->size()I

    move-result v0

    return v0
.end method

.method protected final zzde(Lcom/google/android/gms/internal/ads/zzihb;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    .line 1
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzihb;->ordinal()I

    move-result p1

    if-eqz p1, :cond_5

    const/4 p3, 0x1

    const/4 v0, 0x0

    if-eq p1, p3, :cond_3

    const/4 p2, 0x2

    if-eq p1, p2, :cond_2

    const/4 p2, 0x3

    if-eq p1, p2, :cond_1

    const/4 p2, 0x4

    if-eq p1, p2, :cond_0

    return-object v0

    .line 3
    :cond_0
    new-instance p1, Lcom/google/android/gms/internal/ads/zzimi;

    .line 4
    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzimi;-><init>([B)V

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzimj;

    .line 5
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzimj;-><init>()V

    return-object p1

    .line 2
    :cond_2
    sget-object v9, Lcom/google/android/gms/internal/ads/zzimg;->zza:Lcom/google/android/gms/internal/ads/zzihi;

    const-string v10, "zzj"

    const-string v0, "zza"

    const-string v1, "zzb"

    const-string v2, "zzc"

    const-string v3, "zzd"

    const-string v4, "zze"

    const-string v5, "zzf"

    const-string v6, "zzg"

    const-string v7, "zzh"

    const-string v8, "zzi"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/ads/zzimj;->zzl:Lcom/google/android/gms/internal/ads/zzimj;

    const-string p3, "\u0001\t\u0000\u0001\u0001\t\t\u0000\u0002\u0003\u0001\u1504\u0000\u0002\u1008\u0001\u0003\u1409\u0002\u0004\u1409\u0003\u0005\u1004\u0004\u0006\u0016\u0007\u1008\u0005\u0008\u180c\u0006\t\u001a"

    .line 3
    invoke-static {p2, p3, p1}, Lcom/google/android/gms/internal/ads/zzimj;->zzbx(Lcom/google/android/gms/internal/ads/zziii;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_3
    if-nez p2, :cond_4

    const/4 p3, 0x0

    .line 1
    :cond_4
    iput-byte p3, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzk:B

    return-object v0

    :cond_5
    iget-byte p1, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzk:B

    .line 2
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    return-object p1
.end method

.method final synthetic zzg(I)V
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zza:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zza:I

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzb:I

    return-void
.end method

.method final synthetic zzh(Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zza:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zza:I

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzc:Ljava/lang/String;

    return-void
.end method

.method final synthetic zzi(Lcom/google/android/gms/internal/ads/zzilp;)V
    .locals 0

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzd:Lcom/google/android/gms/internal/ads/zzilp;

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzimj;->zza:I

    or-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzimj;->zza:I

    return-void
.end method

.method final synthetic zzj(Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzj:Lcom/google/android/gms/internal/ads/zziho;

    .line 2
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziho;->zza()Z

    move-result v1

    if-nez v1, :cond_0

    .line 3
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbO(Lcom/google/android/gms/internal/ads/zziho;)Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzj:Lcom/google/android/gms/internal/ads/zziho;

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzj:Lcom/google/android/gms/internal/ads/zziho;

    .line 4
    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method final synthetic zzl(I)V
    .locals 0

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzimj;->zzi:I

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzimj;->zza:I

    or-int/lit8 p1, p1, 0x40

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzimj;->zza:I

    return-void
.end method
