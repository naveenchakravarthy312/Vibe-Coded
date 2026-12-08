.class public final Lcom/google/android/gms/internal/ads/zzhvv;
.super Lcom/google/android/gms/internal/ads/zzihc;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziij;


# static fields
.field public static final synthetic zza:I

.field private static final zze:Lcom/google/android/gms/internal/ads/zzhvv;


# instance fields
.field private zzb:I

.field private zzc:I

.field private zzd:Lcom/google/android/gms/internal/ads/zzhvx;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzhvv;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzhvv;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzhvv;->zze:Lcom/google/android/gms/internal/ads/zzhvv;

    const-class v1, Lcom/google/android/gms/internal/ads/zzhvv;

    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbv(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzihc;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzihc;-><init>()V

    return-void
.end method

.method public static zzc(Lcom/google/android/gms/internal/ads/zzifx;Lcom/google/android/gms/internal/ads/zzigm;)Lcom/google/android/gms/internal/ads/zzhvv;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzihu;
        }
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzhvv;->zze:Lcom/google/android/gms/internal/ads/zzhvv;

    invoke-static {v0, p0, p1}, Lcom/google/android/gms/internal/ads/zzihc;->zzbU(Lcom/google/android/gms/internal/ads/zzihc;Lcom/google/android/gms/internal/ads/zzifx;Lcom/google/android/gms/internal/ads/zzigm;)Lcom/google/android/gms/internal/ads/zzihc;

    move-result-object p0

    check-cast p0, Lcom/google/android/gms/internal/ads/zzhvv;

    return-object p0
.end method

.method public static zzd()Lcom/google/android/gms/internal/ads/zzhvu;
    .locals 1

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzhvv;->zze:Lcom/google/android/gms/internal/ads/zzhvv;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbn()Lcom/google/android/gms/internal/ads/zzigw;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzhvu;

    return-object v0
.end method

.method static synthetic zzg()Lcom/google/android/gms/internal/ads/zzhvv;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzhvv;->zze:Lcom/google/android/gms/internal/ads/zzhvv;

    return-object v0
.end method


# virtual methods
.method public final zza()I
    .locals 1

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzhvv;->zzc:I

    return v0
.end method

.method public final zzb()Lcom/google/android/gms/internal/ads/zzhvx;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzhvv;->zzd:Lcom/google/android/gms/internal/ads/zzhvx;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzhvx;->zzd()Lcom/google/android/gms/internal/ads/zzhvx;

    move-result-object v0

    :cond_0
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
    new-instance p1, Lcom/google/android/gms/internal/ads/zzhvu;

    .line 3
    invoke-direct {p1, p3}, Lcom/google/android/gms/internal/ads/zzhvu;-><init>([B)V

    return-object p1

    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzhvv;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzhvv;-><init>()V

    return-object p1

    .line 1
    :cond_2
    const-string p1, "zzc"

    const-string p2, "zzd"

    const-string p3, "zzb"

    filled-new-array {p3, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lcom/google/android/gms/internal/ads/zzhvv;->zze:Lcom/google/android/gms/internal/ads/zzhvv;

    const-string p3, "\u0000\u0002\u0000\u0001\u0001\u0002\u0002\u0000\u0000\u0000\u0001\u000b\u0002\u1009\u0000"

    .line 2
    invoke-static {p2, p3, p1}, Lcom/google/android/gms/internal/ads/zzhvv;->zzbx(Lcom/google/android/gms/internal/ads/zziii;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method final synthetic zze(Lcom/google/android/gms/internal/ads/zzhvx;)V
    .locals 0

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzhvv;->zzd:Lcom/google/android/gms/internal/ads/zzhvx;

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzhvv;->zzb:I

    or-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzhvv;->zzb:I

    return-void
.end method
