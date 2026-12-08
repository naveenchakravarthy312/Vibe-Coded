.class final Lcom/google/android/gms/internal/ads/zziil;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads-api@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zziiz;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/google/android/gms/internal/ads/zziiz<",
        "TT;>;"
    }
.end annotation


# static fields
.field private static final zza:[I

.field private static final zzb:Lsun/misc/Unsafe;


# instance fields
.field private final zzc:[I

.field private final zzd:[Ljava/lang/Object;

.field private final zze:I

.field private final zzf:I

.field private final zzg:Lcom/google/android/gms/internal/ads/zziii;

.field private final zzh:Z

.field private final zzi:Z

.field private final zzj:[I

.field private final zzk:I

.field private final zzl:I

.field private final zzm:Lcom/google/android/gms/internal/ads/zzijk;

.field private final zzn:Lcom/google/android/gms/internal/ads/zzign;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    new-array v0, v0, [I

    sput-object v0, Lcom/google/android/gms/internal/ads/zziil;->zza:[I

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzijr;->zzn()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    return-void
.end method

.method private constructor <init>([I[Ljava/lang/Object;IILcom/google/android/gms/internal/ads/zziii;Z[IIILcom/google/android/gms/internal/ads/zziio;Lcom/google/android/gms/internal/ads/zzihy;Lcom/google/android/gms/internal/ads/zzijk;Lcom/google/android/gms/internal/ads/zzign;Lcom/google/android/gms/internal/ads/zziie;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    iput-object p2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzd:[Ljava/lang/Object;

    iput p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zze:I

    iput p4, p0, Lcom/google/android/gms/internal/ads/zziil;->zzf:I

    instance-of p1, p5, Lcom/google/android/gms/internal/ads/zzihc;

    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzi:Z

    const/4 p1, 0x0

    if-eqz p13, :cond_0

    instance-of p2, p5, Lcom/google/android/gms/internal/ads/zzigy;

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    :cond_0
    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    iput-object p7, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    iput p8, p0, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    iput p9, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    iput-object p12, p0, Lcom/google/android/gms/internal/ads/zziil;->zzm:Lcom/google/android/gms/internal/ads/zzijk;

    iput-object p13, p0, Lcom/google/android/gms/internal/ads/zziil;->zzn:Lcom/google/android/gms/internal/ads/zzign;

    iput-object p5, p0, Lcom/google/android/gms/internal/ads/zziil;->zzg:Lcom/google/android/gms/internal/ads/zziii;

    return-void
.end method

.method private final zzA(I)I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    add-int/lit8 p1, p1, 0x1

    aget p1, v0, p1

    return p1
.end method

.method private final zzB(I)I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    add-int/lit8 p1, p1, 0x2

    aget p1, v0, p1

    return p1
.end method

.method private static zzC(I)Z
    .locals 1

    const/high16 v0, 0x20000000

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static zzD(Ljava/lang/Object;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1
    :cond_0
    instance-of v0, p0, Lcom/google/android/gms/internal/ads/zzihc;

    if-eqz v0, :cond_1

    check-cast p0, Lcom/google/android/gms/internal/ads/zzihc;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzihc;->zzaX()Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static zzE(Ljava/lang/Object;)V
    .locals 2

    .line 1
    invoke-static {p0}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 2
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "Mutating immutable message: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static zzF(Ljava/lang/Object;J)I
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static zzG(Ljava/lang/Object;J)J
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method private final zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .locals 0

    .line 1
    invoke-direct {p0, p1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result p1

    invoke-direct {p0, p2, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result p2

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private final zzI(Ljava/lang/Object;IIII)Z
    .locals 1

    const v0, 0xfffff

    if-ne p3, v0, :cond_0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result p1

    return p1

    :cond_0
    and-int p1, p4, p5

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private final zzJ(Ljava/lang/Object;I)Z
    .locals 7

    .line 1
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzB(I)I

    move-result v0

    const v1, 0xfffff

    and-int v2, v0, v1

    int-to-long v2, v2

    const-wide/32 v4, 0xfffff

    cmp-long v4, v2, v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v4, :cond_14

    .line 2
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result p2

    and-int v0, p2, v1

    ushr-int/lit8 p2, p2, 0x14

    and-int/lit16 p2, p2, 0xff

    int-to-long v0, v0

    const-wide/16 v2, 0x0

    packed-switch p2, :pswitch_data_0

    .line 25
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zziil;->zzQ()Z

    move-result p1

    return p1

    .line 3
    :pswitch_0
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    return v6

    :cond_0
    return v5

    .line 4
    :pswitch_1
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_1

    return v6

    :cond_1
    return v5

    .line 5
    :pswitch_2
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_2

    return v6

    :cond_2
    return v5

    .line 6
    :pswitch_3
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_3

    return v6

    :cond_3
    return v5

    .line 7
    :pswitch_4
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_4

    return v6

    :cond_4
    return v5

    .line 8
    :pswitch_5
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_5

    return v6

    :cond_5
    return v5

    .line 9
    :pswitch_6
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_6

    return v6

    :cond_6
    return v5

    .line 10
    :pswitch_7
    sget-object p2, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzifx;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    return v6

    :cond_7
    return v5

    .line 11
    :pswitch_8
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_8

    return v6

    :cond_8
    return v5

    .line 12
    :pswitch_9
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 13
    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_a

    .line 14
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_9

    return v6

    :cond_9
    return v5

    :cond_a
    instance-of p2, p1, Lcom/google/android/gms/internal/ads/zzifx;

    if-eqz p2, :cond_c

    .line 15
    sget-object p2, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/ads/zzifx;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    return v6

    :cond_b
    return v5

    .line 16
    :cond_c
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zziil;->zzQ()Z

    move-result p1

    return p1

    .line 17
    :pswitch_a
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result p1

    return p1

    .line 18
    :pswitch_b
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_d

    return v6

    :cond_d
    return v5

    .line 19
    :pswitch_c
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_e

    return v6

    :cond_e
    return v5

    .line 20
    :pswitch_d
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-eqz p1, :cond_f

    return v6

    :cond_f
    return v5

    .line 21
    :pswitch_e
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_10

    return v6

    :cond_10
    return v5

    .line 22
    :pswitch_f
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_11

    return v6

    :cond_11
    return v5

    .line 23
    :pswitch_10
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    if-eqz p1, :cond_12

    return v6

    :cond_12
    return v5

    .line 24
    :pswitch_11
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p1

    cmp-long p1, p1, v2

    if-eqz p1, :cond_13

    return v6

    :cond_13
    return v5

    :cond_14
    ushr-int/lit8 p2, v0, 0x14

    shl-int p2, v6, p2

    .line 26
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    and-int/2addr p1, p2

    if-eqz p1, :cond_15

    return v6

    :cond_15
    return v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final zzK(Ljava/lang/Object;I)V
    .locals 4

    .line 1
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzB(I)I

    move-result p2

    const v0, 0xfffff

    and-int/2addr v0, p2

    int-to-long v0, v0

    const-wide/32 v2, 0xfffff

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    ushr-int/lit8 p2, p2, 0x14

    .line 2
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    const/4 v3, 0x1

    shl-int p2, v3, p2

    or-int/2addr p2, v2

    .line 3
    invoke-static {p1, v0, v1, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    return-void
.end method

.method private final zzL(Ljava/lang/Object;II)Z
    .locals 2

    .line 1
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzB(I)I

    move-result p3

    const v0, 0xfffff

    and-int/2addr p3, v0

    int-to-long v0, p3

    .line 2
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private final zzM(Ljava/lang/Object;Ljava/lang/Object;I)Z
    .locals 2

    .line 1
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzB(I)I

    move-result p3

    const v0, 0xfffff

    and-int/2addr p3, v0

    int-to-long v0, p3

    .line 2
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p1

    .line 3
    invoke-static {p2, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result p2

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private final zzN(Ljava/lang/Object;II)V
    .locals 2

    .line 1
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzB(I)I

    move-result p3

    const v0, 0xfffff

    and-int/2addr p3, v0

    int-to-long v0, p3

    invoke-static {p1, v0, v1, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    return-void
.end method

.method private final zzO(I)I
    .locals 1

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zze:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzf:I

    if-gt p1, v0, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzP(II)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method private final zzP(II)I
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    array-length v1, v0

    div-int/lit8 v1, v1, 0x3

    const/4 v2, -0x1

    add-int/2addr v1, v2

    :goto_0
    if-gt p2, v1, :cond_2

    add-int v3, v1, p2

    ushr-int/lit8 v3, v3, 0x1

    mul-int/lit8 v4, v3, 0x3

    aget v5, v0, v4

    if-ne p1, v5, :cond_0

    return v4

    :cond_0
    if-ge p1, v5, :cond_1

    add-int/lit8 v1, v3, -0x1

    goto :goto_0

    :cond_1
    add-int/lit8 p2, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private zzQ()Z
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static final zzR([BIILcom/google/android/gms/internal/ads/zzijx;Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzifl;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zzijx;->zza:Lcom/google/android/gms/internal/ads/zzijx;

    invoke-virtual {p3}, Lcom/google/android/gms/internal/ads/zzijx;->ordinal()I

    move-result p3

    const/4 v0, 0x1

    packed-switch p3, :pswitch_data_0

    .line 22
    :pswitch_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "unsupported field type."

    .line 23
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 3
    :pswitch_1
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 4
    sget p3, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-long p3, p1, v0

    const-wide/16 v0, 0x1

    and-long/2addr p1, v0

    neg-long p1, p1

    xor-long/2addr p1, p3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    return p0

    .line 5
    :pswitch_2
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    iget p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 6
    sget p2, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-int/lit8 p2, p1, 0x1

    and-int/2addr p1, v0

    neg-int p1, p1

    xor-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    return p0

    .line 20
    :pswitch_3
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzh([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    return p0

    .line 7
    :pswitch_4
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziis;->zza()Lcom/google/android/gms/internal/ads/zziis;

    move-result-object p3

    .line 8
    invoke-virtual {p3, p4}, Lcom/google/android/gms/internal/ads/zziis;->zzb(Ljava/lang/Class;)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object p3

    .line 9
    invoke-static {p3, p0, p1, p2, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzi(Lcom/google/android/gms/internal/ads/zziiz;[BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    return p0

    .line 2
    :pswitch_5
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzg([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    return p0

    .line 21
    :pswitch_6
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    const-wide/16 p3, 0x0

    cmp-long p1, p1, p3

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 22
    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    return p0

    :pswitch_7
    add-int/lit8 p2, p1, 0x4

    .line 17
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    return p2

    :pswitch_8
    add-int/lit8 p2, p1, 0x8

    .line 16
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    return p2

    .line 12
    :pswitch_9
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    iget p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 13
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    return p0

    .line 10
    :pswitch_a
    invoke-static {p0, p1, p5}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result p0

    iget-wide p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 11
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    return p0

    :pswitch_b
    add-int/lit8 p2, p1, 0x4

    .line 14
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    .line 15
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    return p2

    :pswitch_c
    add-int/lit8 p2, p1, 0x8

    .line 18
    invoke-static {p0, p1}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p0

    .line 19
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    iput-object p0, p5, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    return p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_9
        :pswitch_9
        :pswitch_7
        :pswitch_8
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static final zzS(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzigi;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 2
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/google/android/gms/internal/ads/zzigi;->zzm(ILjava/lang/String;)V

    return-void

    .line 3
    :cond_0
    check-cast p1, Lcom/google/android/gms/internal/ads/zzifx;

    invoke-virtual {p2, p0, p1}, Lcom/google/android/gms/internal/ads/zzigi;->zzn(ILcom/google/android/gms/internal/ads/zzifx;)V

    return-void
.end method

.method static zzh(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;
    .locals 2

    .line 1
    check-cast p0, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzijl;->zza()Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/google/android/gms/internal/ads/zzijl;->zzb()Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v0

    .line 2
    iput-object v0, p0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    :cond_0
    return-object v0
.end method

.method static zzm(Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zziig;Lcom/google/android/gms/internal/ads/zziio;Lcom/google/android/gms/internal/ads/zzihy;Lcom/google/android/gms/internal/ads/zzijk;Lcom/google/android/gms/internal/ads/zzign;Lcom/google/android/gms/internal/ads/zziie;)Lcom/google/android/gms/internal/ads/zziil;
    .locals 32

    move-object/from16 v0, p1

    .line 1
    sget-object v1, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    if-eqz v1, :cond_37

    instance-of v2, v0, Lcom/google/android/gms/internal/ads/zziiu;

    if-eqz v2, :cond_36

    .line 2
    check-cast v0, Lcom/google/android/gms/internal/ads/zziiu;

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziiu;->zzd()Ljava/lang/String;

    move-result-object v2

    .line 4
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    .line 5
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const v6, 0xd800

    if-lt v5, v6, :cond_0

    const/4 v5, 0x1

    :goto_0
    add-int/lit8 v8, v5, 0x1

    .line 6
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_1

    move v5, v8

    goto :goto_0

    :cond_0
    const/4 v8, 0x1

    :cond_1
    add-int/lit8 v5, v8, 0x1

    .line 7
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_3

    and-int/lit16 v8, v8, 0x1fff

    const/16 v10, 0xd

    :goto_1
    add-int/lit8 v11, v5, 0x1

    .line 8
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_2

    and-int/lit16 v5, v5, 0x1fff

    shl-int/2addr v5, v10

    or-int/2addr v8, v5

    add-int/lit8 v10, v10, 0xd

    move v5, v11

    goto :goto_1

    :cond_2
    shl-int/2addr v5, v10

    or-int/2addr v8, v5

    move v5, v11

    :cond_3
    if-nez v8, :cond_4

    sget-object v8, Lcom/google/android/gms/internal/ads/zziil;->zza:[I

    move v12, v4

    move v13, v12

    move v14, v13

    move/from16 v16, v14

    move/from16 v18, v16

    move-object/from16 v17, v8

    move/from16 v8, v18

    goto/16 :goto_a

    :cond_4
    add-int/lit8 v8, v5, 0x1

    .line 9
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_6

    and-int/lit16 v5, v5, 0x1fff

    const/16 v10, 0xd

    :goto_2
    add-int/lit8 v11, v8, 0x1

    .line 10
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_5

    and-int/lit16 v8, v8, 0x1fff

    shl-int/2addr v8, v10

    or-int/2addr v5, v8

    add-int/lit8 v10, v10, 0xd

    move v8, v11

    goto :goto_2

    :cond_5
    shl-int/2addr v8, v10

    or-int/2addr v5, v8

    move v8, v11

    :cond_6
    add-int/lit8 v10, v8, 0x1

    .line 11
    invoke-virtual {v2, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_8

    and-int/lit16 v8, v8, 0x1fff

    const/16 v11, 0xd

    :goto_3
    add-int/lit8 v12, v10, 0x1

    .line 12
    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_7

    and-int/lit16 v10, v10, 0x1fff

    shl-int/2addr v10, v11

    or-int/2addr v8, v10

    add-int/lit8 v11, v11, 0xd

    move v10, v12

    goto :goto_3

    :cond_7
    shl-int/2addr v10, v11

    or-int/2addr v8, v10

    move v10, v12

    :cond_8
    add-int/lit8 v11, v10, 0x1

    .line 13
    invoke-virtual {v2, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-lt v10, v6, :cond_a

    and-int/lit16 v10, v10, 0x1fff

    const/16 v12, 0xd

    :goto_4
    add-int/lit8 v13, v11, 0x1

    .line 14
    invoke-virtual {v2, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_9

    and-int/lit16 v11, v11, 0x1fff

    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    add-int/lit8 v12, v12, 0xd

    move v11, v13

    goto :goto_4

    :cond_9
    shl-int/2addr v11, v12

    or-int/2addr v10, v11

    move v11, v13

    :cond_a
    add-int/lit8 v12, v11, 0x1

    .line 15
    invoke-virtual {v2, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-lt v11, v6, :cond_c

    and-int/lit16 v11, v11, 0x1fff

    const/16 v13, 0xd

    :goto_5
    add-int/lit8 v14, v12, 0x1

    .line 16
    invoke-virtual {v2, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v6, :cond_b

    and-int/lit16 v12, v12, 0x1fff

    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    add-int/lit8 v13, v13, 0xd

    move v12, v14

    goto :goto_5

    :cond_b
    shl-int/2addr v12, v13

    or-int/2addr v11, v12

    move v12, v14

    :cond_c
    add-int/lit8 v13, v12, 0x1

    .line 17
    invoke-virtual {v2, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-lt v12, v6, :cond_e

    and-int/lit16 v12, v12, 0x1fff

    const/16 v14, 0xd

    :goto_6
    add-int/lit8 v15, v13, 0x1

    .line 18
    invoke-virtual {v2, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v6, :cond_d

    and-int/lit16 v13, v13, 0x1fff

    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    add-int/lit8 v14, v14, 0xd

    move v13, v15

    goto :goto_6

    :cond_d
    shl-int/2addr v13, v14

    or-int/2addr v12, v13

    move v13, v15

    :cond_e
    add-int/lit8 v14, v13, 0x1

    .line 19
    invoke-virtual {v2, v13}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-lt v13, v6, :cond_10

    and-int/lit16 v13, v13, 0x1fff

    const/16 v15, 0xd

    :goto_7
    add-int/lit8 v16, v14, 0x1

    .line 20
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v6, :cond_f

    and-int/lit16 v14, v14, 0x1fff

    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    add-int/lit8 v15, v15, 0xd

    move/from16 v14, v16

    goto :goto_7

    :cond_f
    shl-int/2addr v14, v15

    or-int/2addr v13, v14

    move/from16 v14, v16

    :cond_10
    add-int/lit8 v15, v14, 0x1

    .line 21
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v6, :cond_12

    :goto_8
    add-int/lit8 v14, v15, 0x1

    .line 22
    invoke-virtual {v2, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-lt v15, v6, :cond_11

    move v15, v14

    goto :goto_8

    :cond_11
    move v15, v14

    :cond_12
    add-int/lit8 v14, v15, 0x1

    .line 23
    invoke-virtual {v2, v15}, Ljava/lang/String;->charAt(I)C

    move-result v15

    if-lt v15, v6, :cond_14

    and-int/lit16 v15, v15, 0x1fff

    const/16 v16, 0xd

    :goto_9
    add-int/lit8 v17, v14, 0x1

    .line 24
    invoke-virtual {v2, v14}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-lt v14, v6, :cond_13

    and-int/lit16 v14, v14, 0x1fff

    shl-int v14, v14, v16

    or-int/2addr v15, v14

    add-int/lit8 v16, v16, 0xd

    move/from16 v14, v17

    goto :goto_9

    :cond_13
    shl-int v14, v14, v16

    or-int/2addr v15, v14

    move/from16 v14, v17

    :cond_14
    add-int v16, v15, v13

    add-int v4, v16, v5

    add-int v16, v5, v5

    add-int v16, v16, v8

    .line 25
    new-array v8, v4, [I

    move v4, v5

    move-object/from16 v17, v8

    move v8, v13

    move v5, v14

    move/from16 v18, v15

    move v13, v10

    move v14, v11

    .line 26
    :goto_a
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziiu;->zze()[Ljava/lang/Object;

    move-result-object v10

    .line 27
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zziiu;->zzb()Lcom/google/android/gms/internal/ads/zziii;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    add-int v19, v18, v8

    add-int v8, v12, v12

    mul-int/lit8 v12, v12, 0x3

    .line 28
    new-array v12, v12, [I

    .line 29
    new-array v8, v8, [Ljava/lang/Object;

    move/from16 v22, v18

    move/from16 v21, v19

    const/4 v15, 0x0

    const/16 v20, 0x0

    :goto_b
    if-ge v5, v3, :cond_35

    add-int/lit8 v23, v5, 0x1

    .line 30
    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-lt v5, v6, :cond_16

    and-int/lit16 v5, v5, 0x1fff

    move/from16 v9, v23

    const/16 v23, 0xd

    :goto_c
    add-int/lit8 v24, v9, 0x1

    .line 31
    invoke-virtual {v2, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v6, :cond_15

    and-int/lit16 v9, v9, 0x1fff

    shl-int v9, v9, v23

    or-int/2addr v5, v9

    add-int/lit8 v23, v23, 0xd

    move/from16 v9, v24

    goto :goto_c

    :cond_15
    shl-int v9, v9, v23

    or-int/2addr v5, v9

    move/from16 v9, v24

    goto :goto_d

    :cond_16
    move/from16 v9, v23

    :goto_d
    add-int/lit8 v23, v9, 0x1

    .line 32
    invoke-virtual {v2, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-lt v9, v6, :cond_18

    and-int/lit16 v9, v9, 0x1fff

    move/from16 v7, v23

    const/16 v23, 0xd

    :goto_e
    add-int/lit8 v25, v7, 0x1

    .line 33
    invoke-virtual {v2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v6, :cond_17

    and-int/lit16 v7, v7, 0x1fff

    shl-int v7, v7, v23

    or-int/2addr v9, v7

    add-int/lit8 v23, v23, 0xd

    move/from16 v7, v25

    goto :goto_e

    :cond_17
    shl-int v7, v7, v23

    or-int/2addr v9, v7

    move/from16 v7, v25

    goto :goto_f

    :cond_18
    move/from16 v7, v23

    :goto_f
    and-int/lit16 v6, v9, 0x400

    if-eqz v6, :cond_19

    add-int/lit8 v6, v15, 0x1

    .line 34
    aput v20, v17, v15

    move v15, v6

    :cond_19
    and-int/lit16 v6, v9, 0xff

    move-object/from16 v25, v0

    and-int/lit16 v0, v9, 0x800

    move/from16 v26, v0

    const/16 v0, 0x33

    if-lt v6, v0, :cond_23

    add-int/lit8 v0, v7, 0x1

    .line 35
    invoke-virtual {v2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    move/from16 v27, v0

    const v0, 0xd800

    if-lt v7, v0, :cond_1b

    and-int/lit16 v7, v7, 0x1fff

    move/from16 v30, v27

    move/from16 v27, v7

    move/from16 v7, v30

    const/16 v30, 0xd

    :goto_10
    add-int/lit8 v31, v7, 0x1

    .line 36
    invoke-virtual {v2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v0, :cond_1a

    and-int/lit16 v0, v7, 0x1fff

    shl-int v0, v0, v30

    or-int v27, v27, v0

    add-int/lit8 v30, v30, 0xd

    move/from16 v7, v31

    const v0, 0xd800

    goto :goto_10

    :cond_1a
    shl-int v0, v7, v30

    or-int v7, v27, v0

    move/from16 v0, v31

    goto :goto_11

    :cond_1b
    move/from16 v0, v27

    :goto_11
    move/from16 v27, v0

    add-int/lit8 v0, v6, -0x33

    move/from16 v30, v3

    const/16 v3, 0x9

    if-eq v0, v3, :cond_1f

    const/16 v3, 0x11

    if-ne v0, v3, :cond_1c

    goto :goto_13

    :cond_1c
    const/16 v3, 0xc

    if-ne v0, v3, :cond_20

    .line 38
    invoke-virtual/range {v25 .. v25}, Lcom/google/android/gms/internal/ads/zziiu;->zzc()I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_1e

    if-eqz v26, :cond_1d

    goto :goto_12

    :cond_1d
    const/4 v0, 0x0

    goto :goto_15

    :cond_1e
    :goto_12
    add-int/lit8 v0, v16, 0x1

    div-int/lit8 v24, v20, 0x3

    add-int v24, v24, v24

    add-int/lit8 v24, v24, 0x1

    .line 39
    aget-object v16, v10, v16

    aput-object v16, v8, v24

    goto :goto_14

    :cond_1f
    :goto_13
    const/4 v3, 0x1

    add-int/lit8 v0, v16, 0x1

    .line 36
    div-int/lit8 v24, v20, 0x3

    add-int v24, v24, v24

    add-int/lit8 v28, v24, 0x1

    .line 37
    aget-object v3, v10, v16

    aput-object v3, v8, v28

    :goto_14
    move/from16 v16, v0

    :cond_20
    move/from16 v0, v26

    :goto_15
    add-int/2addr v7, v7

    .line 40
    aget-object v3, v10, v7

    move/from16 v26, v0

    .line 41
    instance-of v0, v3, Ljava/lang/reflect/Field;

    if-eqz v0, :cond_21

    .line 42
    check-cast v3, Ljava/lang/reflect/Field;

    goto :goto_16

    .line 43
    :cond_21
    check-cast v3, Ljava/lang/String;

    invoke-static {v11, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzn(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 44
    aput-object v3, v10, v7

    add-int/lit8 v0, v21, 0x1

    .line 45
    aput v20, v17, v21

    move/from16 v21, v0

    :goto_16
    move v0, v4

    .line 46
    invoke-virtual {v1, v3}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    long-to-int v3, v3

    add-int/lit8 v7, v7, 0x1

    .line 47
    aget-object v4, v10, v7

    move/from16 v31, v0

    .line 48
    instance-of v0, v4, Ljava/lang/reflect/Field;

    if-eqz v0, :cond_22

    .line 49
    check-cast v4, Ljava/lang/reflect/Field;

    goto :goto_17

    .line 50
    :cond_22
    check-cast v4, Ljava/lang/String;

    invoke-static {v11, v4}, Lcom/google/android/gms/internal/ads/zziil;->zzn(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    .line 51
    aput-object v4, v10, v7

    :goto_17
    move v0, v3

    .line 52
    invoke-virtual {v1, v4}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    long-to-int v3, v3

    move-object/from16 v28, v2

    move/from16 v7, v27

    const/4 v2, 0x0

    move/from16 v27, v16

    move/from16 v16, v3

    move v3, v0

    move/from16 v0, v26

    goto/16 :goto_20

    :cond_23
    move/from16 v30, v3

    move/from16 v31, v4

    add-int/lit8 v0, v16, 0x1

    .line 53
    aget-object v3, v10, v16

    check-cast v3, Ljava/lang/String;

    invoke-static {v11, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzn(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/16 v4, 0x9

    if-eq v6, v4, :cond_2d

    const/16 v4, 0x11

    if-ne v6, v4, :cond_24

    goto/16 :goto_1c

    :cond_24
    const/16 v4, 0x1b

    if-eq v6, v4, :cond_2c

    const/16 v4, 0x31

    if-ne v6, v4, :cond_25

    add-int/lit8 v16, v16, 0x2

    move/from16 v27, v0

    const/4 v0, 0x1

    goto :goto_1a

    :cond_25
    const/16 v4, 0xc

    if-eq v6, v4, :cond_29

    const/16 v4, 0x1e

    if-eq v6, v4, :cond_29

    const/16 v4, 0x2c

    if-ne v6, v4, :cond_26

    goto :goto_18

    :cond_26
    const/16 v4, 0x32

    if-ne v6, v4, :cond_27

    add-int/lit8 v4, v16, 0x2

    add-int/lit8 v27, v22, 0x1

    .line 58
    aput v20, v17, v22

    div-int/lit8 v22, v20, 0x3

    .line 59
    aget-object v0, v10, v0

    add-int v22, v22, v22

    aput-object v0, v8, v22

    if-eqz v26, :cond_28

    add-int/lit8 v22, v22, 0x1

    add-int/lit8 v0, v16, 0x3

    .line 60
    aget-object v4, v10, v4

    aput-object v4, v8, v22

    move/from16 v22, v27

    :cond_27
    move/from16 v27, v0

    const/4 v0, 0x1

    goto :goto_1d

    :cond_28
    move/from16 v22, v27

    const/4 v0, 0x1

    const/16 v26, 0x0

    move/from16 v27, v4

    goto :goto_1d

    .line 56
    :cond_29
    :goto_18
    invoke-virtual/range {v25 .. v25}, Lcom/google/android/gms/internal/ads/zziiu;->zzc()I

    move-result v4

    move/from16 v27, v0

    const/4 v0, 0x1

    if-eq v4, v0, :cond_2b

    if-eqz v26, :cond_2a

    goto :goto_19

    :cond_2a
    const/16 v26, 0x0

    goto :goto_1d

    :cond_2b
    :goto_19
    add-int/lit8 v16, v16, 0x2

    div-int/lit8 v4, v20, 0x3

    add-int/2addr v4, v4

    add-int/2addr v4, v0

    .line 57
    aget-object v24, v10, v27

    aput-object v24, v8, v4

    goto :goto_1b

    :cond_2c
    move/from16 v27, v0

    const/4 v0, 0x1

    add-int/lit8 v16, v16, 0x2

    .line 68
    :goto_1a
    div-int/lit8 v4, v20, 0x3

    add-int/2addr v4, v4

    add-int/2addr v4, v0

    .line 55
    aget-object v24, v10, v27

    aput-object v24, v8, v4

    :goto_1b
    move/from16 v27, v16

    goto :goto_1d

    :cond_2d
    :goto_1c
    move/from16 v27, v0

    const/4 v0, 0x1

    .line 53
    div-int/lit8 v4, v20, 0x3

    add-int/2addr v4, v4

    add-int/2addr v4, v0

    .line 54
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v16

    aput-object v16, v8, v4

    .line 61
    :goto_1d
    invoke-virtual {v1, v3}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    long-to-int v3, v3

    and-int/lit16 v4, v9, 0x1000

    const v16, 0xfffff

    if-eqz v4, :cond_31

    const/16 v4, 0x11

    if-gt v6, v4, :cond_31

    add-int/lit8 v4, v7, 0x1

    .line 62
    invoke-virtual {v2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const v0, 0xd800

    if-lt v7, v0, :cond_2f

    and-int/lit16 v7, v7, 0x1fff

    const/16 v16, 0xd

    :goto_1e
    add-int/lit8 v23, v4, 0x1

    .line 63
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v0, :cond_2e

    and-int/lit16 v4, v4, 0x1fff

    shl-int v4, v4, v16

    or-int/2addr v7, v4

    add-int/lit8 v16, v16, 0xd

    move/from16 v4, v23

    goto :goto_1e

    :cond_2e
    shl-int v4, v4, v16

    or-int/2addr v7, v4

    move/from16 v4, v23

    :cond_2f
    add-int v16, v31, v31

    div-int/lit8 v23, v7, 0x20

    add-int v16, v16, v23

    .line 64
    aget-object v0, v10, v16

    move-object/from16 v28, v2

    .line 65
    instance-of v2, v0, Ljava/lang/reflect/Field;

    if-eqz v2, :cond_30

    .line 66
    check-cast v0, Ljava/lang/reflect/Field;

    goto :goto_1f

    .line 67
    :cond_30
    check-cast v0, Ljava/lang/String;

    invoke-static {v11, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzn(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 68
    aput-object v0, v10, v16

    :goto_1f
    move/from16 v29, v3

    .line 69
    invoke-virtual {v1, v0}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    long-to-int v3, v2

    rem-int/lit8 v7, v7, 0x20

    move/from16 v16, v3

    move v2, v7

    move/from16 v0, v26

    move/from16 v3, v29

    move v7, v4

    goto :goto_20

    :cond_31
    move-object/from16 v28, v2

    move/from16 v29, v3

    move/from16 v0, v26

    const/4 v2, 0x0

    :goto_20
    add-int/lit8 v4, v20, 0x1

    .line 70
    aput v5, v12, v20

    add-int/lit8 v5, v20, 0x2

    move/from16 v26, v0

    and-int/lit16 v0, v9, 0x200

    if-eqz v0, :cond_32

    const/high16 v0, 0x20000000

    goto :goto_21

    :cond_32
    const/4 v0, 0x0

    :goto_21
    and-int/lit16 v9, v9, 0x100

    if-eqz v9, :cond_33

    const/high16 v9, 0x10000000

    goto :goto_22

    :cond_33
    const/4 v9, 0x0

    :goto_22
    if-eqz v26, :cond_34

    const/high16 v26, -0x80000000

    goto :goto_23

    :cond_34
    const/16 v26, 0x0

    :goto_23
    shl-int/lit8 v6, v6, 0x14

    or-int/2addr v0, v9

    or-int v0, v0, v26

    or-int/2addr v0, v6

    or-int/2addr v0, v3

    .line 71
    aput v0, v12, v4

    add-int/lit8 v20, v20, 0x3

    shl-int/lit8 v0, v2, 0x14

    or-int v0, v0, v16

    .line 72
    aput v0, v12, v5

    move v5, v7

    move-object/from16 v0, v25

    move/from16 v16, v27

    move-object/from16 v2, v28

    move/from16 v3, v30

    move/from16 v4, v31

    const v6, 0xd800

    goto/16 :goto_b

    :cond_35
    move-object/from16 v25, v0

    .line 60
    new-instance v10, Lcom/google/android/gms/internal/ads/zziil;

    .line 73
    invoke-virtual/range {v25 .. v25}, Lcom/google/android/gms/internal/ads/zziiu;->zzb()Lcom/google/android/gms/internal/ads/zziii;

    move-result-object v15

    const/16 v16, 0x0

    move-object/from16 v20, p2

    move-object/from16 v21, p3

    move-object/from16 v22, p4

    move-object/from16 v23, p5

    move-object/from16 v24, p6

    move-object v11, v12

    move-object v12, v8

    invoke-direct/range {v10 .. v24}, Lcom/google/android/gms/internal/ads/zziil;-><init>([I[Ljava/lang/Object;IILcom/google/android/gms/internal/ads/zziii;Z[IIILcom/google/android/gms/internal/ads/zziio;Lcom/google/android/gms/internal/ads/zzihy;Lcom/google/android/gms/internal/ads/zzijk;Lcom/google/android/gms/internal/ads/zzign;Lcom/google/android/gms/internal/ads/zziie;)V

    return-object v10

    .line 74
    :cond_36
    check-cast v0, Lcom/google/android/gms/internal/ads/zzijf;

    const/4 v0, 0x0

    .line 75
    throw v0

    .line 1
    :cond_37
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Lite gencode is primarily intended for Android use and uses sun.misc.Unsafe which is not available in the current environment. To run in this environment, you may need to switch to standard gencode."

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static zzn(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 6

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 2
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    .line 3
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 4
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-object v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/lang/RuntimeException;

    .line 5
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    .line 6
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v3, v3, 0xb

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x1d

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    add-int/2addr v3, v4

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "Field "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " not found. Known fields are "

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private final zzo(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 5

    .line 1
    invoke-direct {p0, p2, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v0

    const v1, 0xfffff

    and-int/2addr v0, v1

    sget-object v1, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    int-to-long v2, v0

    .line 3
    invoke-virtual {v1, p2, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 6
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object p2

    .line 7
    invoke-direct {p0, p1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v4

    if-nez v4, :cond_2

    .line 8
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 9
    invoke-virtual {v1, p1, v2, v3, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_0

    .line 10
    :cond_1
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object v4

    .line 11
    invoke-interface {p2, v4, v0}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 12
    invoke-virtual {v1, p1, v2, v3, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 13
    :goto_0
    invoke-direct {p0, p1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    return-void

    .line 14
    :cond_2
    invoke-virtual {v1, p1, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p3

    .line 15
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 16
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object v4

    .line 17
    invoke-interface {p2, v4, p3}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 18
    invoke-virtual {v1, p1, v2, v3, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p3, v4

    .line 19
    :cond_3
    invoke-interface {p2, p3, v0}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 3
    :cond_4
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    new-instance v0, Ljava/lang/IllegalStateException;

    .line 4
    aget p1, p1, p3

    .line 5
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    add-int/lit8 p3, p3, 0x26

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    add-int/2addr p3, v1

    invoke-direct {v2, p3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p3, "Source subfield "

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is present but null: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final zzp(Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    aget v1, v0, p3

    .line 2
    invoke-direct {p0, p2, v1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    .line 3
    :cond_0
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v2, v3

    sget-object v3, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    int-to-long v4, v2

    .line 4
    invoke-virtual {v3, p2, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 7
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object p2

    .line 8
    invoke-direct {p0, p1, v1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v0

    if-nez v0, :cond_2

    .line 9
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 10
    invoke-virtual {v3, p1, v4, v5, v2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_0

    .line 11
    :cond_1
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object v0

    .line 12
    invoke-interface {p2, v0, v2}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 13
    invoke-virtual {v3, p1, v4, v5, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 14
    :goto_0
    invoke-direct {p0, p1, v1, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    return-void

    .line 15
    :cond_2
    invoke-virtual {v3, p1, v4, v5}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p3

    .line 16
    invoke-static {p3}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 17
    invoke-interface {p2}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object v0

    .line 18
    invoke-interface {p2, v0, p3}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 19
    invoke-virtual {v3, p1, v4, v5, v0}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object p3, v0

    .line 20
    :cond_3
    invoke-interface {p2, p3, v2}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    .line 4
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 5
    aget p3, v0, p3

    .line 6
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x26

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    add-int/2addr v0, v1

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "Source subfield "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " is present but null: "

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final zzq(I)Lcom/google/android/gms/internal/ads/zziiz;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzd:[Ljava/lang/Object;

    div-int/lit8 p1, p1, 0x3

    add-int/2addr p1, p1

    aget-object v1, v0, p1

    check-cast v1, Lcom/google/android/gms/internal/ads/zziiz;

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v1, p1, 0x1

    .line 2
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziis;->zza()Lcom/google/android/gms/internal/ads/zziis;

    move-result-object v2

    aget-object v1, v0, v1

    check-cast v1, Ljava/lang/Class;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/ads/zziis;->zzb(Ljava/lang/Class;)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    .line 3
    aput-object v1, v0, p1

    return-object v1
.end method

.method private final zzr(I)Ljava/lang/Object;
    .locals 1

    .line 1
    div-int/lit8 p1, p1, 0x3

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzd:[Ljava/lang/Object;

    add-int/2addr p1, p1

    aget-object p1, v0, p1

    return-object p1
.end method

.method private final zzs(I)Lcom/google/android/gms/internal/ads/zzihi;
    .locals 1

    .line 1
    div-int/lit8 p1, p1, 0x3

    add-int/2addr p1, p1

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzd:[Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    aget-object p1, v0, p1

    check-cast p1, Lcom/google/android/gms/internal/ads/zzihi;

    return-object p1
.end method

.method private final zzt(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 3

    .line 1
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v0

    .line 2
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    .line 3
    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result p2

    if-nez p2, :cond_0

    .line 4
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    int-to-long v1, v1

    sget-object p2, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    .line 5
    invoke-virtual {p2, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 6
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-object p1

    .line 7
    :cond_1
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object p2

    if-eqz p1, :cond_2

    .line 8
    invoke-interface {v0, p2, p1}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2
    return-object p2
.end method

.method private final zzu(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 3

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0, p1, v1, v2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 2
    invoke-direct {p0, p1, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    return-void
.end method

.method private final zzv(Ljava/lang/Object;II)Ljava/lang/Object;
    .locals 3

    .line 1
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v0

    .line 2
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result p2

    if-nez p2, :cond_0

    .line 3
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    sget-object p2, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    .line 4
    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result p3

    const v1, 0xfffff

    and-int/2addr p3, v1

    int-to-long v1, p3

    invoke-virtual {p2, p1, v1, v2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 5
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-object p1

    .line 6
    :cond_1
    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zziiz;->zza()Ljava/lang/Object;

    move-result-object p2

    if-eqz p1, :cond_2

    .line 7
    invoke-interface {v0, p2, p1}, Lcom/google/android/gms/internal/ads/zziiz;->zzd(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2
    return-object p2
.end method

.method private final zzw(Ljava/lang/Object;IILjava/lang/Object;)V
    .locals 3

    .line 1
    sget-object v0, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    invoke-direct {p0, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v1

    const v2, 0xfffff

    and-int/2addr v1, v2

    int-to-long v1, v1

    invoke-virtual {v0, p1, v1, v2, p4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 2
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    return-void
.end method

.method private final zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 1
    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    aget p4, p4, p2

    .line 2
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v0

    const v1, 0xfffff

    and-int/2addr v0, v1

    int-to-long v0, v0

    .line 3
    invoke-static {p1, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v0

    if-nez v0, :cond_1

    :goto_0
    return-object p3

    .line 5
    :cond_1
    check-cast p1, Lcom/google/android/gms/internal/ads/zziid;

    .line 6
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object p2

    .line 7
    check-cast p2, Lcom/google/android/gms/internal/ads/zziic;

    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zziic;->zze()Lcom/google/android/gms/internal/ads/zziib;

    move-result-object p2

    .line 8
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 9
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 10
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/google/android/gms/internal/ads/zzihi;->zza(I)Z

    move-result v2

    if-nez v2, :cond_2

    if-nez p3, :cond_3

    .line 11
    invoke-static {p5}, Lcom/google/android/gms/internal/ads/zzijm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object p3

    .line 12
    :cond_3
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zziic;->zzc(Lcom/google/android/gms/internal/ads/zziib;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    .line 13
    sget-object v3, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    .line 14
    new-array v3, v2, [B

    new-instance v4, Lcom/google/android/gms/internal/ads/zzigd;

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 15
    invoke-direct {v4, v3, v5, v2, v6}, Lcom/google/android/gms/internal/ads/zzigd;-><init>([BIILcom/google/android/gms/internal/ads/zzige;)V

    .line 16
    :try_start_0
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v4, p2, v2, v1}, Lcom/google/android/gms/internal/ads/zziic;->zzb(Lcom/google/android/gms/internal/ads/zzigh;Lcom/google/android/gms/internal/ads/zziib;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    invoke-static {v4, v3}, Lcom/google/android/gms/internal/ads/zzift;->zza(Lcom/google/android/gms/internal/ads/zzigh;[B)Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v1

    .line 18
    move-object v2, p3

    check-cast v2, Lcom/google/android/gms/internal/ads/zzijl;

    shl-int/lit8 v3, p4, 0x3

    or-int/lit8 v3, v3, 0x2

    .line 19
    invoke-virtual {v2, v3, v1}, Lcom/google/android/gms/internal/ads/zzijl;->zzk(ILjava/lang/Object;)V

    .line 20
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    .line 21
    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_4
    return-object p3
.end method

.method private static zzy(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zziiz;)Z
    .locals 2

    const v0, 0xfffff

    and-int/2addr p1, v0

    int-to-long v0, p1

    .line 1
    invoke-static {p0, v0, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p0

    .line 2
    invoke-interface {p2, p0}, Lcom/google/android/gms/internal/ads/zziiz;->zzl(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final zzz(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zzigc;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-static {p2}, Lcom/google/android/gms/internal/ads/zziil;->zzC(I)Z

    move-result v0

    const v1, 0xfffff

    and-int/2addr p2, v1

    int-to-long v1, p2

    if-eqz v0, :cond_0

    invoke-virtual {p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzn()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void

    :cond_0
    iget-boolean p2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzi:Z

    if-eqz p2, :cond_1

    .line 3
    invoke-virtual {p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzm()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void

    .line 2
    :cond_1
    invoke-virtual {p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzq()Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object p2

    invoke-static {p1, v1, v2, p2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final zza()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzg:Lcom/google/android/gms/internal/ads/zziii;

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbg()Lcom/google/android/gms/internal/ads/zzihc;

    move-result-object v0

    return-object v0
.end method

.method public final zzb(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 1
    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    array-length v2, v2

    const v3, 0xfffff

    if-ge v1, v2, :cond_3

    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v2

    ushr-int/lit8 v4, v2, 0x14

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x32

    if-le v4, v5, :cond_0

    const/16 v5, 0x45

    if-ge v4, v5, :cond_0

    goto/16 :goto_3

    :cond_0
    and-int/2addr v2, v3

    int-to-long v2, v2

    packed-switch v4, :pswitch_data_0

    goto/16 :goto_3

    .line 2
    :pswitch_0
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzM(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 3
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 4
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 5
    :pswitch_1
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 6
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    goto :goto_1

    .line 7
    :pswitch_2
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 8
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    :goto_1
    if-nez v2, :cond_2

    goto/16 :goto_2

    .line 9
    :pswitch_3
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 10
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 11
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 12
    :pswitch_4
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 13
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto/16 :goto_3

    .line 14
    :pswitch_5
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 15
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 16
    :pswitch_6
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 17
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto/16 :goto_3

    .line 18
    :pswitch_7
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 19
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 20
    :pswitch_8
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 21
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 22
    :pswitch_9
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 23
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 24
    :pswitch_a
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 25
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 26
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 27
    :pswitch_b
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 28
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 29
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 30
    :pswitch_c
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 31
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 32
    invoke-static {v4, v2}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_3

    .line 33
    :pswitch_d
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 34
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 35
    :pswitch_e
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 36
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto/16 :goto_3

    .line 37
    :pswitch_f
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 38
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto/16 :goto_3

    .line 39
    :pswitch_10
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 40
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto :goto_3

    .line 41
    :pswitch_11
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 42
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto :goto_3

    .line 43
    :pswitch_12
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 44
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v4

    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto :goto_3

    .line 45
    :pswitch_13
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 46
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v4

    .line 47
    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    if-ne v4, v2, :cond_1

    goto :goto_3

    .line 48
    :pswitch_14
    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzH(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 49
    invoke-static {p1, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    .line 50
    invoke-static {p2, v2, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    cmp-long v2, v4, v2

    if-nez v2, :cond_1

    goto :goto_3

    :cond_1
    :goto_2
    return v0

    :cond_2
    :goto_3
    add-int/lit8 v1, v1, 0x3

    goto/16 :goto_0

    .line 47
    :cond_3
    iget v1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    :goto_4
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    array-length v4, v2

    if-ge v1, v4, :cond_7

    .line 51
    aget v2, v2, v1

    .line 52
    invoke-direct {p0, p1, p2, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzM(Ljava/lang/Object;Ljava/lang/Object;I)Z

    move-result v4

    if-nez v4, :cond_4

    return v0

    .line 53
    :cond_4
    invoke-direct {p0, p1, v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_5

    .line 54
    :cond_5
    invoke-direct {p0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v2

    and-int/2addr v2, v3

    int-to-long v4, v2

    .line 55
    invoke-static {p1, v4, v5}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2, v4, v5}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    .line 56
    invoke-static {v2, v4}, Lcom/google/android/gms/internal/ads/zzija;->zzD(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    return v0

    :cond_6
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 57
    :cond_7
    move-object v1, p1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 58
    move-object v2, p2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 59
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v0

    :cond_8
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_9

    .line 60
    check-cast p1, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    .line 61
    check-cast p2, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object p2, p2, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    .line 62
    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/ads/zzigr;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_9
    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final zzc(Ljava/lang/Object;)I
    .locals 8

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 1
    :goto_0
    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    array-length v3, v3

    const v4, 0xfffff

    if-ge v1, v3, :cond_3

    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v3

    ushr-int/lit8 v5, v3, 0x14

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0x32

    if-le v5, v6, :cond_0

    const/16 v6, 0x45

    if-lt v5, v6, :cond_2

    :cond_0
    and-int/2addr v3, v4

    int-to-long v3, v3

    const/16 v6, 0x25

    const/16 v7, 0x20

    packed-switch v5, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    mul-int/lit8 v2, v2, 0x35

    .line 2
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_3

    :pswitch_1
    mul-int/lit8 v2, v2, 0x35

    .line 3
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_3

    :pswitch_2
    mul-int/lit8 v2, v2, 0x35

    .line 4
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 5
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v6

    goto :goto_1

    :pswitch_3
    mul-int/lit8 v2, v2, 0x35

    .line 6
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v3

    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    goto/16 :goto_2

    :pswitch_4
    mul-int/lit8 v2, v2, 0x35

    .line 7
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_3

    :pswitch_5
    mul-int/lit8 v2, v2, 0x35

    .line 8
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v3

    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    goto/16 :goto_2

    :pswitch_6
    mul-int/lit8 v2, v2, 0x35

    .line 9
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_3

    :pswitch_7
    mul-int/lit8 v2, v2, 0x35

    .line 10
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_3

    :pswitch_8
    mul-int/lit8 v2, v2, 0x35

    .line 11
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto/16 :goto_3

    :pswitch_9
    mul-int/lit8 v2, v2, 0x35

    .line 12
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    goto/16 :goto_3

    :pswitch_a
    mul-int/lit8 v2, v2, 0x35

    .line 13
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 14
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v6

    :cond_1
    :goto_1
    add-int/2addr v2, v6

    goto :goto_4

    :pswitch_b
    mul-int/lit8 v2, v2, 0x35

    .line 15
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    goto :goto_3

    :pswitch_c
    mul-int/lit8 v2, v2, 0x35

    .line 16
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result v3

    invoke-static {v3}, Lcom/google/android/gms/internal/ads/zzihp;->zzb(Z)I

    move-result v3

    goto :goto_3

    :pswitch_d
    mul-int/lit8 v2, v2, 0x35

    .line 17
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_3

    :pswitch_e
    mul-int/lit8 v2, v2, 0x35

    .line 18
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v3

    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    goto :goto_2

    :pswitch_f
    mul-int/lit8 v2, v2, 0x35

    .line 19
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v3

    goto :goto_3

    :pswitch_10
    mul-int/lit8 v2, v2, 0x35

    .line 20
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v3

    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    goto :goto_2

    :pswitch_11
    mul-int/lit8 v2, v2, 0x35

    .line 21
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v3

    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    goto :goto_2

    :pswitch_12
    mul-int/lit8 v2, v2, 0x35

    .line 22
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    goto :goto_3

    :pswitch_13
    mul-int/lit8 v2, v2, 0x35

    .line 23
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v3

    .line 24
    sget-object v5, Lcom/google/android/gms/internal/ads/zzihp;->zza:[B

    :goto_2
    ushr-long v5, v3, v7

    xor-long/2addr v3, v5

    long-to-int v3, v3

    :goto_3
    add-int/2addr v2, v3

    :cond_2
    :goto_4
    add-int/lit8 v1, v1, 0x3

    goto/16 :goto_0

    .line 22
    :cond_3
    iget v1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    :goto_5
    iget-object v3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    array-length v5, v3

    if-ge v1, v5, :cond_5

    .line 25
    aget v3, v3, v1

    .line 26
    invoke-direct {p0, p1, v0, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-nez v5, :cond_4

    mul-int/lit8 v2, v2, 0x35

    .line 27
    invoke-direct {p0, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v3

    and-int/2addr v3, v4

    int-to-long v5, v3

    invoke-static {p1, v5, v6}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v2, v3

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_5
    mul-int/lit8 v2, v2, 0x35

    .line 28
    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 29
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v2, v0

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_6

    mul-int/lit8 v2, v2, 0x35

    .line 30
    check-cast p1, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzigr;->zza:Lcom/google/android/gms/internal/ads/zzije;

    .line 31
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzije;->hashCode()I

    move-result p1

    add-int/2addr v2, p1

    :cond_6
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final zzd(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 8

    .line 1
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zziil;->zzE(Ljava/lang/Object;)V

    .line 2
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    array-length v2, v1

    if-ge v0, v2, :cond_4

    .line 3
    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v3, v2

    ushr-int/lit8 v2, v2, 0x14

    .line 4
    aget v1, v1, v0

    and-int/lit16 v2, v2, 0xff

    int-to-long v3, v3

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_2

    .line 13
    :pswitch_0
    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzp(Ljava/lang/Object;Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 14
    :pswitch_1
    invoke-direct {p0, p2, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 15
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 16
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_2

    .line 17
    :pswitch_2
    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzp(Ljava/lang/Object;Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 18
    :pswitch_3
    invoke-direct {p0, p2, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 19
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 20
    invoke-direct {p0, p1, v1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_2

    .line 21
    :pswitch_4
    sget v1, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 22
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    .line 23
    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zziie;->zzb(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 24
    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    goto/16 :goto_2

    .line 5
    :pswitch_5
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zziho;

    .line 6
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zziho;

    .line 7
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zziho;->size()I

    move-result v5

    .line 8
    invoke-interface {v2}, Lcom/google/android/gms/internal/ads/zziho;->size()I

    move-result v6

    if-lez v5, :cond_1

    if-lez v6, :cond_1

    .line 9
    invoke-interface {v1}, Lcom/google/android/gms/internal/ads/zziho;->zza()Z

    move-result v7

    if-nez v7, :cond_0

    add-int/2addr v6, v5

    .line 10
    invoke-interface {v1, v6}, Lcom/google/android/gms/internal/ads/zziho;->zzh(I)Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v1

    .line 11
    :cond_0
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zziho;->addAll(Ljava/util/Collection;)Z

    :cond_1
    if-gtz v5, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, v1

    .line 12
    :goto_1
    invoke-static {p1, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    goto/16 :goto_2

    .line 25
    :pswitch_6
    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzo(Ljava/lang/Object;Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 26
    :pswitch_7
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 27
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 28
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 29
    :pswitch_8
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 30
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 31
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 32
    :pswitch_9
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 33
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 34
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 35
    :pswitch_a
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 36
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 37
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 38
    :pswitch_b
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 39
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 40
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 41
    :pswitch_c
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 42
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 43
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 44
    :pswitch_d
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 45
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 46
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 47
    :pswitch_e
    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzo(Ljava/lang/Object;Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 48
    :pswitch_f
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 49
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 50
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 51
    :pswitch_10
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 52
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzg(Ljava/lang/Object;JZ)V

    .line 53
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_2

    .line 54
    :pswitch_11
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 55
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 56
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 57
    :pswitch_12
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 58
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 59
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 60
    :pswitch_13
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 61
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzb(Ljava/lang/Object;J)I

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 62
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 63
    :pswitch_14
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 64
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 65
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 66
    :pswitch_15
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 67
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzd(Ljava/lang/Object;J)J

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 68
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 69
    :pswitch_16
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 70
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result v1

    invoke-static {p1, v3, v4, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzi(Ljava/lang/Object;JF)V

    .line 71
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_2

    .line 72
    :pswitch_17
    invoke-direct {p0, p2, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 73
    invoke-static {p2, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide v1

    invoke-static {p1, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzk(Ljava/lang/Object;JD)V

    .line 74
    invoke-direct {p0, p1, v0}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x3

    goto/16 :goto_0

    :cond_4
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzm:Lcom/google/android/gms/internal/ads/zzijk;

    .line 75
    invoke-static {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzija;->zzF(Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzn:Lcom/google/android/gms/internal/ads/zzign;

    .line 76
    invoke-static {v0, p1, p2}, Lcom/google/android/gms/internal/ads/zzija;->zzE(Lcom/google/android/gms/internal/ads/zzign;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final zze(Ljava/lang/Object;)I
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1
    sget-object v6, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    const/4 v7, 0x0

    const v8, 0xfffff

    move v2, v7

    move v4, v2

    move v9, v4

    move v3, v8

    :goto_0
    iget-object v5, v0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    array-length v10, v5

    if-ge v2, v10, :cond_1c

    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v10

    ushr-int/lit8 v11, v10, 0x14

    .line 2
    aget v12, v5, v2

    add-int/lit8 v13, v2, 0x2

    .line 3
    aget v5, v5, v13

    and-int v13, v5, v8

    and-int/lit16 v11, v11, 0xff

    const/16 v14, 0x11

    const/4 v15, 0x1

    if-gt v11, v14, :cond_2

    if-eq v13, v3, :cond_1

    if-ne v13, v8, :cond_0

    move v3, v7

    goto :goto_1

    :cond_0
    int-to-long v3, v13

    .line 4
    invoke-virtual {v6, v1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v3

    :goto_1
    move v4, v3

    move v3, v13

    :cond_1
    ushr-int/lit8 v5, v5, 0x14

    shl-int v5, v15, v5

    goto :goto_2

    :cond_2
    move v5, v7

    :goto_2
    and-int/2addr v10, v8

    .line 5
    sget-object v13, Lcom/google/android/gms/internal/ads/zzigs;->zzJ:Lcom/google/android/gms/internal/ads/zzigs;

    .line 6
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzigs;->zza()I

    move-result v13

    if-lt v11, v13, :cond_3

    sget-object v13, Lcom/google/android/gms/internal/ads/zzigs;->zzW:Lcom/google/android/gms/internal/ads/zzigs;

    .line 5
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzigs;->zza()I

    :cond_3
    int-to-long v13, v10

    const/16 v10, 0x3f

    packed-switch v11, :pswitch_data_0

    goto/16 :goto_22

    .line 7
    :pswitch_0
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    .line 8
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zziii;

    .line 9
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v10

    .line 10
    invoke-static {v12, v5, v10}, Lcom/google/android/gms/internal/ads/zzija;->zzB(ILcom/google/android/gms/internal/ads/zziii;Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v5

    goto/16 :goto_19

    .line 11
    :pswitch_1
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 12
    invoke-static {v1, v13, v14}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v11

    .line 13
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    add-long v13, v11, v11

    shr-long v10, v11, v10

    xor-long/2addr v10, v13

    .line 14
    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v10

    goto/16 :goto_4

    .line 15
    :pswitch_2
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 16
    invoke-static {v1, v13, v14}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v10

    .line 17
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    add-int v11, v10, v10

    shr-int/lit8 v10, v10, 0x1f

    xor-int/2addr v10, v11

    .line 18
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    goto :goto_3

    .line 19
    :pswitch_3
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 20
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    goto/16 :goto_8

    .line 21
    :pswitch_4
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 22
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    goto/16 :goto_7

    .line 23
    :pswitch_5
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 24
    invoke-static {v1, v13, v14}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v10

    .line 25
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    int-to-long v10, v10

    .line 26
    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v10

    goto/16 :goto_4

    .line 27
    :pswitch_6
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 28
    invoke-static {v1, v13, v14}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v10

    .line 29
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    .line 30
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    :goto_3
    mul-int/lit8 v10, v10, 0x9

    rsub-int v5, v5, 0x160

    ushr-int/lit8 v5, v5, 0x6

    rsub-int v10, v10, 0x160

    goto/16 :goto_5

    .line 31
    :pswitch_7
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 32
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/google/android/gms/internal/ads/zzifx;

    .line 33
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    .line 34
    invoke-virtual {v10}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v10

    .line 35
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_1c

    .line 36
    :pswitch_8
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 37
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v10

    .line 38
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v11

    sget v12, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 39
    check-cast v10, Lcom/google/android/gms/internal/ads/zzifg;

    .line 40
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    .line 41
    invoke-virtual {v10, v11}, Lcom/google/android/gms/internal/ads/zzifg;->zzaT(Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v10

    .line 42
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_1c

    .line 43
    :pswitch_9
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 44
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v10

    instance-of v11, v10, Lcom/google/android/gms/internal/ads/zzifx;

    if-eqz v11, :cond_4

    .line 45
    check-cast v10, Lcom/google/android/gms/internal/ads/zzifx;

    .line 46
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    .line 47
    invoke-virtual {v10}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v10

    .line 48
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_1c

    .line 49
    :cond_4
    check-cast v10, Ljava/lang/String;

    .line 50
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    .line 51
    invoke-static {v10}, Lcom/google/android/gms/internal/ads/zzijw;->zzc(Ljava/lang/String;)I

    move-result v10

    .line 52
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_1c

    .line 53
    :pswitch_a
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 54
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    rsub-int v5, v5, 0x160

    ushr-int/lit8 v5, v5, 0x6

    add-int/2addr v5, v15

    goto/16 :goto_19

    .line 55
    :pswitch_b
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 56
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    goto :goto_7

    .line 57
    :pswitch_c
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 58
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    goto/16 :goto_8

    .line 59
    :pswitch_d
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 60
    invoke-static {v1, v13, v14}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v10

    .line 61
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    int-to-long v10, v10

    .line 62
    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v10

    goto :goto_4

    .line 63
    :pswitch_e
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 64
    invoke-static {v1, v13, v14}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v10

    .line 65
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    .line 66
    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v10

    goto :goto_4

    .line 67
    :pswitch_f
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 68
    invoke-static {v1, v13, v14}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v10

    .line 69
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    .line 70
    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v10

    :goto_4
    mul-int/lit8 v10, v10, 0x9

    rsub-int v5, v5, 0x160

    ushr-int/lit8 v5, v5, 0x6

    rsub-int v10, v10, 0x280

    :goto_5
    ushr-int/lit8 v10, v10, 0x6

    :goto_6
    add-int/2addr v5, v10

    goto/16 :goto_19

    .line 71
    :pswitch_10
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 72
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    :goto_7
    mul-int/lit8 v5, v5, 0x9

    rsub-int v5, v5, 0x160

    ushr-int/lit8 v5, v5, 0x6

    add-int/lit8 v5, v5, 0x4

    goto/16 :goto_19

    .line 73
    :pswitch_11
    invoke-direct {v0, v1, v12, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 74
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    :goto_8
    mul-int/lit8 v5, v5, 0x9

    rsub-int v5, v5, 0x160

    ushr-int/lit8 v5, v5, 0x6

    add-int/lit8 v5, v5, 0x8

    goto/16 :goto_19

    .line 75
    :pswitch_12
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object v10

    .line 76
    check-cast v5, Lcom/google/android/gms/internal/ads/zziid;

    .line 77
    check-cast v10, Lcom/google/android/gms/internal/ads/zziic;

    .line 78
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zziid;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_5

    goto/16 :goto_17

    .line 79
    :cond_5
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zziid;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v11, v7

    :goto_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_18

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map$Entry;

    .line 80
    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v10, v12, v14, v13}, Lcom/google/android/gms/internal/ads/zziic;->zzd(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v13

    add-int/2addr v11, v13

    goto :goto_9

    .line 81
    :pswitch_13
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 82
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v10

    .line 83
    sget v11, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 84
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v11

    if-nez v11, :cond_6

    move v14, v7

    goto :goto_b

    :cond_6
    move v13, v7

    move v14, v13

    :goto_a
    if-ge v13, v11, :cond_7

    .line 85
    invoke-interface {v5, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/google/android/gms/internal/ads/zziii;

    invoke-static {v12, v15, v10}, Lcom/google/android/gms/internal/ads/zzija;->zzB(ILcom/google/android/gms/internal/ads/zziii;Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v15

    add-int/2addr v14, v15

    add-int/lit8 v13, v13, 0x1

    goto :goto_a

    :cond_7
    :goto_b
    add-int/2addr v9, v14

    goto/16 :goto_22

    .line 86
    :pswitch_14
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 87
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzu(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 88
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 89
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_c

    .line 90
    :pswitch_15
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 91
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzy(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 92
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 93
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_c

    .line 94
    :pswitch_16
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 95
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 96
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x8

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 97
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 98
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_c

    .line 99
    :pswitch_17
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 100
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 101
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x4

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 102
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 103
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_c

    .line 104
    :pswitch_18
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 105
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzv(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 106
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 107
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_c

    .line 108
    :pswitch_19
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 109
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzx(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 110
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 111
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_c

    .line 112
    :pswitch_1a
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 113
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 114
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 115
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 116
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_c

    .line 117
    :pswitch_1b
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 118
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 119
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x4

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 120
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 121
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_c

    .line 122
    :pswitch_1c
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 123
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 124
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x8

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 125
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 126
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_c

    .line 127
    :pswitch_1d
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 128
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzw(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 129
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 130
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto :goto_c

    .line 131
    :pswitch_1e
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 132
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzt(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 133
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 134
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto :goto_c

    .line 135
    :pswitch_1f
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 136
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzs(Ljava/util/List;)I

    move-result v5

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 137
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 138
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto :goto_c

    .line 139
    :pswitch_20
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 140
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 141
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x4

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 142
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 143
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto :goto_c

    .line 144
    :pswitch_21
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 145
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 146
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    mul-int/lit8 v5, v5, 0x8

    if-lez v5, :cond_1b

    shl-int/lit8 v10, v12, 0x3

    .line 147
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    .line 148
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    :goto_c
    mul-int/lit8 v11, v11, 0x9

    rsub-int v10, v10, 0x160

    ushr-int/lit8 v10, v10, 0x6

    rsub-int v11, v11, 0x160

    ushr-int/lit8 v11, v11, 0x6

    add-int/2addr v10, v11

    add-int/2addr v10, v5

    :cond_8
    :goto_d
    add-int/2addr v9, v10

    goto/16 :goto_22

    .line 149
    :pswitch_22
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 150
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 151
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-nez v10, :cond_9

    :goto_e
    move v5, v7

    goto/16 :goto_19

    :cond_9
    shl-int/lit8 v11, v12, 0x3

    .line 152
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzu(Ljava/util/List;)I

    move-result v5

    .line 153
    invoke-static {v11}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    :goto_f
    mul-int/lit8 v11, v11, 0x9

    rsub-int v11, v11, 0x160

    ushr-int/lit8 v11, v11, 0x6

    mul-int/2addr v10, v11

    goto/16 :goto_6

    .line 154
    :pswitch_23
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 155
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 156
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-nez v10, :cond_a

    goto :goto_e

    :cond_a
    shl-int/lit8 v11, v12, 0x3

    .line 157
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzy(Ljava/util/List;)I

    move-result v5

    .line 158
    invoke-static {v11}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto :goto_f

    .line 159
    :pswitch_24
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 160
    invoke-static {v12, v5, v7}, Lcom/google/android/gms/internal/ads/zzija;->zzA(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_19

    .line 161
    :pswitch_25
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 162
    invoke-static {v12, v5, v7}, Lcom/google/android/gms/internal/ads/zzija;->zzz(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_19

    .line 163
    :pswitch_26
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 164
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 165
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-nez v10, :cond_b

    goto :goto_e

    :cond_b
    shl-int/lit8 v11, v12, 0x3

    .line 166
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzv(Ljava/util/List;)I

    move-result v5

    .line 167
    invoke-static {v11}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto :goto_f

    .line 168
    :pswitch_27
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 169
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 170
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-nez v10, :cond_c

    goto :goto_e

    :cond_c
    shl-int/lit8 v11, v12, 0x3

    .line 171
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzx(Ljava/util/List;)I

    move-result v5

    .line 172
    invoke-static {v11}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto :goto_f

    .line 173
    :pswitch_28
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 174
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 175
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-nez v10, :cond_d

    move v10, v7

    goto/16 :goto_d

    :cond_d
    shl-int/lit8 v11, v12, 0x3

    .line 176
    invoke-static {v11}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    mul-int/lit8 v11, v11, 0x9

    rsub-int v11, v11, 0x160

    ushr-int/lit8 v11, v11, 0x6

    mul-int/2addr v10, v11

    move v11, v7

    .line 177
    :goto_10
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v12

    if-ge v11, v12, :cond_8

    .line 178
    invoke-interface {v5, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/google/android/gms/internal/ads/zzifx;

    .line 179
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v12

    .line 180
    invoke-static {v12}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v13

    mul-int/lit8 v13, v13, 0x9

    rsub-int v13, v13, 0x160

    ushr-int/lit8 v13, v13, 0x6

    add-int/2addr v13, v12

    add-int/2addr v10, v13

    add-int/lit8 v11, v11, 0x1

    goto :goto_10

    .line 181
    :pswitch_29
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v10

    .line 182
    sget v11, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 183
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v11

    if-nez v11, :cond_e

    move v12, v7

    goto :goto_12

    :cond_e
    shl-int/lit8 v12, v12, 0x3

    .line 184
    invoke-static {v12}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v12

    mul-int/lit8 v12, v12, 0x9

    rsub-int v12, v12, 0x160

    ushr-int/lit8 v12, v12, 0x6

    mul-int/2addr v12, v11

    move v13, v7

    :goto_11
    if-ge v13, v11, :cond_f

    .line 185
    invoke-interface {v5, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    .line 186
    check-cast v14, Lcom/google/android/gms/internal/ads/zzifg;

    .line 187
    invoke-virtual {v14, v10}, Lcom/google/android/gms/internal/ads/zzifg;->zzaT(Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v14

    .line 188
    invoke-static {v14}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v15

    mul-int/lit8 v15, v15, 0x9

    rsub-int v15, v15, 0x160

    ushr-int/lit8 v15, v15, 0x6

    add-int/2addr v15, v14

    add-int/2addr v12, v15

    add-int/lit8 v13, v13, 0x1

    goto :goto_11

    :cond_f
    :goto_12
    add-int/2addr v9, v12

    goto/16 :goto_22

    .line 189
    :pswitch_2a
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 190
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-nez v10, :cond_10

    goto/16 :goto_17

    :cond_10
    shl-int/lit8 v11, v12, 0x3

    .line 191
    invoke-static {v11}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    mul-int/lit8 v11, v11, 0x9

    instance-of v12, v5, Lcom/google/android/gms/internal/ads/zzihx;

    rsub-int v11, v11, 0x160

    ushr-int/lit8 v11, v11, 0x6

    mul-int/2addr v11, v10

    if-eqz v12, :cond_12

    .line 199
    check-cast v5, Lcom/google/android/gms/internal/ads/zzihx;

    move v12, v7

    :goto_13
    if-ge v12, v10, :cond_18

    .line 200
    invoke-interface {v5}, Lcom/google/android/gms/internal/ads/zzihx;->zzc()Ljava/lang/Object;

    move-result-object v13

    instance-of v14, v13, Lcom/google/android/gms/internal/ads/zzifx;

    if-eqz v14, :cond_11

    .line 201
    check-cast v13, Lcom/google/android/gms/internal/ads/zzifx;

    .line 202
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v13

    .line 203
    invoke-static {v13}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v14

    goto :goto_14

    .line 204
    :cond_11
    check-cast v13, Ljava/lang/String;

    .line 205
    invoke-static {v13}, Lcom/google/android/gms/internal/ads/zzijw;->zzc(Ljava/lang/String;)I

    move-result v13

    .line 206
    invoke-static {v13}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v14

    :goto_14
    mul-int/lit8 v14, v14, 0x9

    rsub-int v14, v14, 0x160

    ushr-int/lit8 v14, v14, 0x6

    add-int/2addr v14, v13

    add-int/2addr v11, v14

    add-int/lit8 v12, v12, 0x1

    goto :goto_13

    :cond_12
    move v12, v7

    :goto_15
    if-ge v12, v10, :cond_18

    .line 192
    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    instance-of v14, v13, Lcom/google/android/gms/internal/ads/zzifx;

    if-eqz v14, :cond_13

    .line 193
    check-cast v13, Lcom/google/android/gms/internal/ads/zzifx;

    .line 194
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v13

    .line 195
    invoke-static {v13}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v14

    goto :goto_16

    .line 196
    :cond_13
    check-cast v13, Ljava/lang/String;

    .line 197
    invoke-static {v13}, Lcom/google/android/gms/internal/ads/zzijw;->zzc(Ljava/lang/String;)I

    move-result v13

    .line 198
    invoke-static {v13}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v14

    :goto_16
    mul-int/lit8 v14, v14, 0x9

    rsub-int v14, v14, 0x160

    ushr-int/lit8 v14, v14, 0x6

    add-int/2addr v14, v13

    add-int/2addr v11, v14

    add-int/lit8 v12, v12, 0x1

    goto :goto_15

    .line 207
    :pswitch_2b
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 208
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 209
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_14

    goto/16 :goto_e

    :cond_14
    shl-int/lit8 v10, v12, 0x3

    .line 210
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    rsub-int v10, v10, 0x160

    ushr-int/lit8 v10, v10, 0x6

    add-int/2addr v10, v15

    mul-int/2addr v5, v10

    goto/16 :goto_19

    .line 211
    :pswitch_2c
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 212
    invoke-static {v12, v5, v7}, Lcom/google/android/gms/internal/ads/zzija;->zzz(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_19

    .line 213
    :pswitch_2d
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 214
    invoke-static {v12, v5, v7}, Lcom/google/android/gms/internal/ads/zzija;->zzA(ILjava/util/List;Z)I

    move-result v5

    goto/16 :goto_19

    .line 215
    :pswitch_2e
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 216
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 217
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-nez v10, :cond_15

    goto/16 :goto_e

    :cond_15
    shl-int/lit8 v11, v12, 0x3

    .line 218
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzw(Ljava/util/List;)I

    move-result v5

    .line 219
    invoke-static {v11}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_f

    .line 220
    :pswitch_2f
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 221
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 222
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-nez v10, :cond_16

    goto/16 :goto_e

    :cond_16
    shl-int/lit8 v11, v12, 0x3

    .line 223
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzt(Ljava/util/List;)I

    move-result v5

    .line 224
    invoke-static {v11}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    goto/16 :goto_f

    .line 225
    :pswitch_30
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 226
    sget v10, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 227
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-nez v10, :cond_17

    :goto_17
    move v11, v7

    goto :goto_18

    :cond_17
    shl-int/lit8 v10, v12, 0x3

    .line 228
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzija;->zzs(Ljava/util/List;)I

    move-result v11

    .line 229
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    .line 230
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    mul-int/lit8 v10, v10, 0x9

    rsub-int v10, v10, 0x160

    ushr-int/lit8 v10, v10, 0x6

    mul-int/2addr v5, v10

    add-int/2addr v11, v5

    :cond_18
    :goto_18
    add-int/2addr v9, v11

    goto/16 :goto_22

    .line 231
    :pswitch_31
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 232
    invoke-static {v12, v5, v7}, Lcom/google/android/gms/internal/ads/zzija;->zzz(ILjava/util/List;Z)I

    move-result v5

    goto :goto_19

    .line 233
    :pswitch_32
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 234
    invoke-static {v12, v5, v7}, Lcom/google/android/gms/internal/ads/zzija;->zzA(ILjava/util/List;Z)I

    move-result v5

    :goto_19
    add-int/2addr v9, v5

    goto/16 :goto_22

    .line 235
    :pswitch_33
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1b

    .line 236
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zziii;

    .line 237
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v10

    .line 238
    invoke-static {v12, v5, v10}, Lcom/google/android/gms/internal/ads/zzija;->zzB(ILcom/google/android/gms/internal/ads/zziii;Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v5

    goto :goto_19

    .line 239
    :pswitch_34
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 240
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v11

    .line 241
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    add-long v13, v11, v11

    shr-long v10, v11, v10

    xor-long/2addr v10, v13

    .line 242
    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v5

    goto/16 :goto_1e

    .line 243
    :pswitch_35
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 244
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v5

    .line 245
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    add-int v10, v5, v5

    shr-int/lit8 v5, v5, 0x1f

    xor-int/2addr v5, v10

    .line 246
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    goto :goto_1a

    .line 247
    :pswitch_36
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 248
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_1d

    .line 249
    :pswitch_37
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 250
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_20

    .line 251
    :pswitch_38
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 252
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v5

    .line 253
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    int-to-long v10, v5

    .line 254
    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v5

    goto/16 :goto_1e

    .line 255
    :pswitch_39
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 256
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v5

    .line 257
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 258
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    :goto_1a
    mul-int/lit8 v5, v5, 0x9

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    rsub-int v5, v5, 0x160

    goto/16 :goto_1f

    .line 259
    :pswitch_3a
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 260
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zzifx;

    .line 261
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 262
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v5

    .line 263
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    :goto_1b
    mul-int/lit8 v10, v10, 0x9

    rsub-int v10, v10, 0x160

    ushr-int/lit8 v10, v10, 0x6

    add-int/2addr v10, v5

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    add-int/2addr v0, v10

    goto/16 :goto_21

    .line 264
    :pswitch_3b
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v5, v12, 0x3

    .line 265
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v10

    .line 266
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v11

    sget v12, Lcom/google/android/gms/internal/ads/zzija;->zza:I

    .line 267
    check-cast v10, Lcom/google/android/gms/internal/ads/zzifg;

    .line 268
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x9

    .line 269
    invoke-virtual {v10, v11}, Lcom/google/android/gms/internal/ads/zzifg;->zzaT(Lcom/google/android/gms/internal/ads/zziiz;)I

    move-result v10

    .line 270
    invoke-static {v10}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v11

    :goto_1c
    mul-int/lit8 v11, v11, 0x9

    rsub-int v11, v11, 0x160

    ushr-int/lit8 v11, v11, 0x6

    add-int/2addr v11, v10

    rsub-int v5, v5, 0x160

    ushr-int/lit8 v5, v5, 0x6

    add-int/2addr v5, v11

    goto/16 :goto_19

    .line 271
    :pswitch_3c
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 272
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    instance-of v10, v5, Lcom/google/android/gms/internal/ads/zzifx;

    if-eqz v10, :cond_19

    .line 273
    check-cast v5, Lcom/google/android/gms/internal/ads/zzifx;

    .line 274
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 275
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzifx;->zzb()I

    move-result v5

    .line 276
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    goto :goto_1b

    .line 277
    :cond_19
    check-cast v5, Ljava/lang/String;

    .line 278
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 279
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzijw;->zzc(Ljava/lang/String;)I

    move-result v5

    .line 280
    invoke-static {v5}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v10

    goto :goto_1b

    .line 281
    :pswitch_3d
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 282
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    add-int/2addr v0, v15

    goto/16 :goto_21

    .line 283
    :pswitch_3e
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 284
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    goto/16 :goto_20

    .line 285
    :pswitch_3f
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 286
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    :goto_1d
    mul-int/lit8 v0, v0, 0x9

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    add-int/lit8 v0, v0, 0x8

    goto :goto_21

    .line 287
    :pswitch_40
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 288
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v5

    .line 289
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    int-to-long v10, v5

    .line 290
    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v5

    goto :goto_1e

    .line 291
    :pswitch_41
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 292
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v10

    .line 293
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 294
    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v5

    goto :goto_1e

    .line 295
    :pswitch_42
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 296
    invoke-virtual {v6, v1, v13, v14}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v10

    .line 297
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x9

    .line 298
    invoke-static {v10, v11}, Ljava/lang/Long;->numberOfLeadingZeros(J)I

    move-result v5

    :goto_1e
    mul-int/lit8 v5, v5, 0x9

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    rsub-int v5, v5, 0x280

    :goto_1f
    ushr-int/lit8 v5, v5, 0x6

    add-int/2addr v0, v5

    goto :goto_21

    .line 299
    :pswitch_43
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1a

    shl-int/lit8 v0, v12, 0x3

    .line 300
    invoke-static {v0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    :goto_20
    mul-int/lit8 v0, v0, 0x9

    rsub-int v0, v0, 0x160

    ushr-int/lit8 v0, v0, 0x6

    add-int/lit8 v0, v0, 0x4

    :goto_21
    add-int/2addr v9, v0

    :cond_1a
    move-object/from16 v0, p0

    goto :goto_22

    .line 301
    :pswitch_44
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_1b

    shl-int/lit8 v1, v12, 0x3

    .line 302
    invoke-static {v1}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x9

    rsub-int v1, v1, 0x160

    ushr-int/lit8 v1, v1, 0x6

    add-int/lit8 v1, v1, 0x8

    add-int/2addr v9, v1

    :cond_1b
    :goto_22
    add-int/lit8 v2, v2, 0x3

    move-object/from16 v1, p1

    goto/16 :goto_0

    .line 303
    :cond_1c
    move-object/from16 v1, p1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 304
    move-object v2, v1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzijl;

    .line 305
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzijl;->zzi()I

    move-result v1

    add-int/2addr v9, v1

    iget-boolean v1, v0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v1, :cond_1e

    .line 306
    move-object/from16 v1, p1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzigr;->zza:Lcom/google/android/gms/internal/ads/zzije;

    .line 307
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzije;->size()I

    move-result v2

    move v3, v7

    :goto_23
    if-ge v7, v2, :cond_1d

    .line 308
    invoke-virtual {v1, v7}, Lcom/google/android/gms/internal/ads/zzije;->zzb(I)Ljava/util/Map$Entry;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/google/android/gms/internal/ads/zzijb;

    .line 309
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzijb;->zza()Lcom/google/android/gms/internal/ads/zzigq;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/google/android/gms/internal/ads/zzigq;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/google/android/gms/internal/ads/zzigr;->zzh(Lcom/google/android/gms/internal/ads/zzigq;Ljava/lang/Object;)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v7, v7, 0x1

    goto :goto_23

    :cond_1d
    add-int/2addr v9, v3

    :cond_1e
    return v9

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final zzf(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzigi;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    .line 1
    iget-boolean v2, v0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object v2, v2, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    iget-object v3, v2, Lcom/google/android/gms/internal/ads/zzigr;->zza:Lcom/google/android/gms/internal/ads/zzije;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzije;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 2
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzigr;->zzc()Ljava/util/Iterator;

    move-result-object v2

    .line 3
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    move-object v8, v2

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    const/4 v8, 0x0

    :goto_0
    iget-object v9, v0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    sget-object v10, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    const v11, 0xfffff

    move v4, v11

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_1
    array-length v13, v9

    if-ge v2, v13, :cond_9

    .line 4
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v13

    ushr-int/lit8 v14, v13, 0x14

    .line 5
    aget v15, v9, v2

    and-int/lit16 v14, v14, 0xff

    const/16 v7, 0x11

    if-gt v14, v7, :cond_3

    add-int/lit8 v7, v2, 0x2

    .line 6
    aget v7, v9, v7

    const/16 v16, 0x1

    and-int v12, v7, v11

    if-eq v12, v4, :cond_2

    if-ne v12, v11, :cond_1

    const/4 v5, 0x0

    goto :goto_2

    :cond_1
    int-to-long v4, v12

    .line 7
    invoke-virtual {v10, v1, v4, v5}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    move v5, v4

    :goto_2
    move v4, v12

    :cond_2
    ushr-int/lit8 v7, v7, 0x14

    shl-int v7, v16, v7

    move/from16 v17, v7

    move-object v7, v3

    move v3, v4

    move v4, v5

    move/from16 v5, v17

    goto :goto_3

    :cond_3
    const/16 v16, 0x1

    move-object v7, v3

    move v3, v4

    move v4, v5

    const/4 v5, 0x0

    :goto_3
    if-eqz v7, :cond_5

    .line 8
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/google/android/gms/internal/ads/zzigz;

    iget v12, v12, Lcom/google/android/gms/internal/ads/zzigz;->zza:I

    if-gt v12, v15, :cond_5

    iget-object v12, v0, Lcom/google/android/gms/internal/ads/zziil;->zzn:Lcom/google/android/gms/internal/ads/zzign;

    .line 9
    invoke-virtual {v12, v6, v7}, Lcom/google/android/gms/internal/ads/zzign;->zza(Lcom/google/android/gms/internal/ads/zzigi;Ljava/util/Map$Entry;)V

    .line 10
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    goto :goto_3

    :cond_4
    const/4 v7, 0x0

    goto :goto_3

    :cond_5
    and-int v12, v13, v11

    int-to-long v12, v12

    packed-switch v14, :pswitch_data_0

    :cond_6
    :goto_4
    const/4 v14, 0x0

    goto/16 :goto_6

    .line 109
    :pswitch_0
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 110
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v12

    .line 111
    invoke-virtual {v6, v15, v5, v12}, Lcom/google/android/gms/internal/ads/zzigi;->zzs(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto :goto_4

    .line 112
    :pswitch_1
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 113
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzq(IJ)V

    goto :goto_4

    .line 114
    :pswitch_2
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 115
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v6, v15, v5}, Lcom/google/android/gms/internal/ads/zzigi;->zzp(II)V

    goto :goto_4

    .line 116
    :pswitch_3
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 117
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzd(IJ)V

    goto :goto_4

    .line 118
    :pswitch_4
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 119
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v6, v15, v5}, Lcom/google/android/gms/internal/ads/zzigi;->zzb(II)V

    goto :goto_4

    .line 120
    :pswitch_5
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 121
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v6, v15, v5}, Lcom/google/android/gms/internal/ads/zzigi;->zzg(II)V

    goto :goto_4

    .line 122
    :pswitch_6
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 123
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v6, v15, v5}, Lcom/google/android/gms/internal/ads/zzigi;->zzo(II)V

    goto :goto_4

    .line 124
    :pswitch_7
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 125
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/gms/internal/ads/zzifx;

    invoke-virtual {v6, v15, v5}, Lcom/google/android/gms/internal/ads/zzigi;->zzn(ILcom/google/android/gms/internal/ads/zzifx;)V

    goto :goto_4

    .line 126
    :pswitch_8
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 127
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 128
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v12

    invoke-virtual {v6, v15, v5, v12}, Lcom/google/android/gms/internal/ads/zzigi;->zzr(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto/16 :goto_4

    .line 129
    :pswitch_9
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 130
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v15, v5, v6}, Lcom/google/android/gms/internal/ads/zziil;->zzS(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzigi;)V

    goto/16 :goto_4

    .line 131
    :pswitch_a
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 132
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    .line 133
    invoke-virtual {v6, v15, v5}, Lcom/google/android/gms/internal/ads/zzigi;->zzl(IZ)V

    goto/16 :goto_4

    .line 134
    :pswitch_b
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 135
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v6, v15, v5}, Lcom/google/android/gms/internal/ads/zzigi;->zzk(II)V

    goto/16 :goto_4

    .line 136
    :pswitch_c
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 137
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzj(IJ)V

    goto/16 :goto_4

    .line 138
    :pswitch_d
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 139
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzF(Ljava/lang/Object;J)I

    move-result v5

    invoke-virtual {v6, v15, v5}, Lcom/google/android/gms/internal/ads/zzigi;->zzi(II)V

    goto/16 :goto_4

    .line 140
    :pswitch_e
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 141
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzh(IJ)V

    goto/16 :goto_4

    .line 142
    :pswitch_f
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 143
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzG(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzc(IJ)V

    goto/16 :goto_4

    .line 144
    :pswitch_10
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 145
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    .line 146
    invoke-virtual {v6, v15, v5}, Lcom/google/android/gms/internal/ads/zzigi;->zze(IF)V

    goto/16 :goto_4

    .line 147
    :pswitch_11
    invoke-direct {v0, v1, v15, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 148
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    .line 149
    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzf(ID)V

    goto/16 :goto_4

    .line 150
    :pswitch_12
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_6

    .line 151
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object v12

    .line 152
    check-cast v12, Lcom/google/android/gms/internal/ads/zziic;

    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zziic;->zze()Lcom/google/android/gms/internal/ads/zziib;

    move-result-object v12

    .line 153
    check-cast v5, Lcom/google/android/gms/internal/ads/zziid;

    .line 154
    invoke-virtual {v6, v15, v12, v5}, Lcom/google/android/gms/internal/ads/zzigi;->zzM(ILcom/google/android/gms/internal/ads/zziib;Ljava/util/Map;)V

    goto/16 :goto_4

    .line 105
    :pswitch_13
    aget v5, v9, v2

    .line 106
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 107
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v13

    .line 108
    invoke-static {v5, v12, v6, v13}, Lcom/google/android/gms/internal/ads/zzija;->zzr(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto/16 :goto_4

    .line 102
    :pswitch_14
    aget v5, v9, v2

    .line 103
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    move/from16 v14, v16

    .line 104
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zze(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_15
    move/from16 v14, v16

    .line 99
    aget v5, v9, v2

    .line 100
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 101
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzj(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_16
    move/from16 v14, v16

    .line 96
    aget v5, v9, v2

    .line 97
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 98
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzg(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_17
    move/from16 v14, v16

    .line 93
    aget v5, v9, v2

    .line 94
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 95
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzl(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_18
    move/from16 v14, v16

    .line 90
    aget v5, v9, v2

    .line 91
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 92
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzm(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_19
    move/from16 v14, v16

    .line 87
    aget v5, v9, v2

    .line 88
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 89
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzi(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_1a
    move/from16 v14, v16

    .line 84
    aget v5, v9, v2

    .line 85
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 86
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzn(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_1b
    move/from16 v14, v16

    .line 81
    aget v5, v9, v2

    .line 82
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 83
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzk(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_1c
    move/from16 v14, v16

    .line 78
    aget v5, v9, v2

    .line 79
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 80
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzf(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_1d
    move/from16 v14, v16

    .line 75
    aget v5, v9, v2

    .line 76
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 77
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzh(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_1e
    move/from16 v14, v16

    .line 72
    aget v5, v9, v2

    .line 73
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 74
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzd(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_1f
    move/from16 v14, v16

    .line 69
    aget v5, v9, v2

    .line 70
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 71
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzc(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_20
    move/from16 v14, v16

    .line 66
    aget v5, v9, v2

    .line 67
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 68
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzb(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    :pswitch_21
    move/from16 v14, v16

    .line 63
    aget v5, v9, v2

    .line 64
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 65
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zza(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_4

    .line 60
    :pswitch_22
    aget v5, v9, v2

    .line 61
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    const/4 v14, 0x0

    .line 62
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zze(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_23
    const/4 v14, 0x0

    .line 57
    aget v5, v9, v2

    .line 58
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 59
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzj(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_24
    const/4 v14, 0x0

    .line 54
    aget v5, v9, v2

    .line 55
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 56
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzg(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_25
    const/4 v14, 0x0

    .line 51
    aget v5, v9, v2

    .line 52
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 53
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzl(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_26
    const/4 v14, 0x0

    .line 48
    aget v5, v9, v2

    .line 49
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 50
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzm(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_27
    const/4 v14, 0x0

    .line 45
    aget v5, v9, v2

    .line 46
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 47
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzi(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    .line 42
    :pswitch_28
    aget v5, v9, v2

    .line 43
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 44
    invoke-static {v5, v12, v6}, Lcom/google/android/gms/internal/ads/zzija;->zzp(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;)V

    goto/16 :goto_4

    .line 38
    :pswitch_29
    aget v5, v9, v2

    .line 39
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 40
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v13

    .line 41
    invoke-static {v5, v12, v6, v13}, Lcom/google/android/gms/internal/ads/zzija;->zzq(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto/16 :goto_4

    .line 35
    :pswitch_2a
    aget v5, v9, v2

    .line 36
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 37
    invoke-static {v5, v12, v6}, Lcom/google/android/gms/internal/ads/zzija;->zzo(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;)V

    goto/16 :goto_4

    .line 32
    :pswitch_2b
    aget v5, v9, v2

    .line 33
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    const/4 v14, 0x0

    .line 34
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzn(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_2c
    const/4 v14, 0x0

    .line 29
    aget v5, v9, v2

    .line 30
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 31
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzk(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_2d
    const/4 v14, 0x0

    .line 26
    aget v5, v9, v2

    .line 27
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 28
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzf(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_2e
    const/4 v14, 0x0

    .line 23
    aget v5, v9, v2

    .line 24
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 25
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzh(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_2f
    const/4 v14, 0x0

    .line 20
    aget v5, v9, v2

    .line 21
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 22
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzd(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_30
    const/4 v14, 0x0

    .line 17
    aget v5, v9, v2

    .line 18
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 19
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzc(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_31
    const/4 v14, 0x0

    .line 14
    aget v5, v9, v2

    .line 15
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 16
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zzb(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_32
    const/4 v14, 0x0

    .line 11
    aget v5, v9, v2

    .line 12
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 13
    invoke-static {v5, v12, v6, v14}, Lcom/google/android/gms/internal/ads/zzija;->zza(ILjava/util/List;Lcom/google/android/gms/internal/ads/zzigi;Z)V

    goto/16 :goto_6

    :pswitch_33
    const/4 v14, 0x0

    .line 155
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 156
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v12

    .line 157
    invoke-virtual {v6, v15, v5, v12}, Lcom/google/android/gms/internal/ads/zzigi;->zzs(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto/16 :goto_6

    :pswitch_34
    const/4 v14, 0x0

    .line 158
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 159
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzq(IJ)V

    goto/16 :goto_5

    :pswitch_35
    const/4 v14, 0x0

    .line 160
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 161
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v6, v15, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzp(II)V

    goto/16 :goto_5

    :pswitch_36
    const/4 v14, 0x0

    .line 162
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 163
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzd(IJ)V

    goto/16 :goto_5

    :pswitch_37
    const/4 v14, 0x0

    .line 164
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 165
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v6, v15, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzb(II)V

    goto/16 :goto_5

    :pswitch_38
    const/4 v14, 0x0

    .line 166
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 167
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v6, v15, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzg(II)V

    goto/16 :goto_5

    :pswitch_39
    const/4 v14, 0x0

    .line 168
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 169
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v6, v15, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzo(II)V

    goto/16 :goto_5

    :pswitch_3a
    const/4 v14, 0x0

    .line 170
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 171
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/internal/ads/zzifx;

    invoke-virtual {v6, v15, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzn(ILcom/google/android/gms/internal/ads/zzifx;)V

    goto/16 :goto_5

    :pswitch_3b
    const/4 v14, 0x0

    .line 172
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 173
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 174
    invoke-direct {v0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v12

    invoke-virtual {v6, v15, v5, v12}, Lcom/google/android/gms/internal/ads/zzigi;->zzr(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;)V

    goto/16 :goto_6

    :pswitch_3c
    const/4 v14, 0x0

    .line 175
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 176
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v15, v0, v6}, Lcom/google/android/gms/internal/ads/zziil;->zzS(ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzigi;)V

    goto :goto_5

    :pswitch_3d
    const/4 v14, 0x0

    .line 177
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 178
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zzijr;->zzf(Ljava/lang/Object;J)Z

    move-result v0

    .line 179
    invoke-virtual {v6, v15, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzl(IZ)V

    goto :goto_5

    :pswitch_3e
    const/4 v14, 0x0

    .line 180
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 181
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v6, v15, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzk(II)V

    goto :goto_5

    :pswitch_3f
    const/4 v14, 0x0

    .line 182
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 183
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzj(IJ)V

    goto :goto_5

    :pswitch_40
    const/4 v14, 0x0

    .line 184
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 185
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v0

    invoke-virtual {v6, v15, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zzi(II)V

    goto :goto_5

    :pswitch_41
    const/4 v14, 0x0

    .line 186
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 187
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzh(IJ)V

    goto :goto_5

    :pswitch_42
    const/4 v14, 0x0

    .line 188
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 189
    invoke-virtual {v10, v1, v12, v13}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    move-result-wide v12

    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzc(IJ)V

    goto :goto_5

    :pswitch_43
    const/4 v14, 0x0

    .line 190
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 191
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zzijr;->zzh(Ljava/lang/Object;J)F

    move-result v0

    .line 192
    invoke-virtual {v6, v15, v0}, Lcom/google/android/gms/internal/ads/zzigi;->zze(IF)V

    :cond_7
    :goto_5
    move-object/from16 v0, p0

    goto :goto_6

    :pswitch_44
    const/4 v14, 0x0

    .line 193
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 194
    invoke-static {v1, v12, v13}, Lcom/google/android/gms/internal/ads/zzijr;->zzj(Ljava/lang/Object;J)D

    move-result-wide v12

    .line 195
    invoke-virtual {v6, v15, v12, v13}, Lcom/google/android/gms/internal/ads/zzigi;->zzf(ID)V

    :cond_8
    :goto_6
    add-int/lit8 v2, v2, 0x3

    move v5, v4

    move v4, v3

    move-object v3, v7

    goto/16 :goto_1

    :cond_9
    :goto_7
    if-eqz v3, :cond_b

    .line 7
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zziil;->zzn:Lcom/google/android/gms/internal/ads/zzign;

    .line 196
    invoke-virtual {v2, v6, v3}, Lcom/google/android/gms/internal/ads/zzign;->zza(Lcom/google/android/gms/internal/ads/zzigi;Ljava/util/Map$Entry;)V

    .line 197
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/util/Map$Entry;

    goto :goto_7

    :cond_a
    const/4 v3, 0x0

    goto :goto_7

    .line 198
    :cond_b
    check-cast v1, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 199
    move-object v2, v1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzijl;

    .line 200
    invoke-virtual {v1, v6}, Lcom/google/android/gms/internal/ads/zzijl;->zzg(Lcom/google/android/gms/internal/ads/zzigi;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final zzg(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzigc;Lcom/google/android/gms/internal/ads/zzigm;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zziil;->zzE(Ljava/lang/Object;)V

    iget-object v5, p0, Lcom/google/android/gms/internal/ads/zziil;->zzm:Lcom/google/android/gms/internal/ads/zzijk;

    const/4 v0, 0x0

    move-object v6, v5

    move-object v5, v0

    .line 3
    :goto_0
    :try_start_0
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzb()I

    move-result v2

    .line 4
    invoke-direct {p0, v2}, Lcom/google/android/gms/internal/ads/zziil;->zzO(I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    const/4 v7, 0x0

    if-gez v1, :cond_7

    const v1, 0x7fffffff

    if-ne v2, v1, :cond_1

    iget p2, p0, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move-object v4, v5

    :goto_1
    iget p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge p2, p3, :cond_0

    iget-object p3, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    .line 198
    aget v3, p3, p2

    move-object v5, v6

    move-object v6, p1

    move-object v1, p0

    move-object v2, p1

    .line 199
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v5

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_0
    move-object v1, p0

    move-object v2, p1

    goto/16 :goto_16

    :cond_1
    move-object v1, p0

    .line 203
    :try_start_1
    iget-boolean v3, v1, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-nez v3, :cond_2

    move-object v2, v0

    goto :goto_2

    .line 199
    :cond_2
    iget-object v3, v1, Lcom/google/android/gms/internal/ads/zziil;->zzg:Lcom/google/android/gms/internal/ads/zziii;

    .line 5
    invoke-virtual {p3, v3, v2}, Lcom/google/android/gms/internal/ads/zzigm;->zzd(Lcom/google/android/gms/internal/ads/zziii;I)Lcom/google/android/gms/internal/ads/zziha;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :goto_2
    if-nez v2, :cond_6

    if-nez v5, :cond_3

    .line 6
    :try_start_2
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zzijm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object p2, v0

    move-object v2, p1

    goto/16 :goto_17

    .line 7
    :cond_3
    :goto_3
    :try_start_3
    invoke-virtual {v6, v5, p2, v7}, Lcom/google/android/gms/internal/ads/zzijk;->zzh(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzigc;I)Z

    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-nez v2, :cond_5

    iget p2, v1, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move-object v4, v5

    :goto_4
    iget p3, v1, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge p2, p3, :cond_4

    iget-object p3, v1, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    .line 198
    aget v3, p3, p2

    move-object v5, v6

    move-object v6, p1

    move-object v2, p1

    .line 199
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object p1, v1

    move-object v3, v2

    move-object v6, v5

    add-int/lit8 p2, p2, 0x1

    move-object p1, v3

    goto :goto_4

    :cond_4
    move-object v3, p1

    move-object v2, v3

    goto/16 :goto_16

    :cond_5
    move-object v3, p1

    move-object p1, v1

    :goto_5
    move-object p1, v3

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v3, p1

    move-object p1, v1

    goto/16 :goto_b

    :goto_6
    move-object v1, p1

    :goto_7
    move-object v2, v3

    goto/16 :goto_17

    :cond_6
    move-object v3, p1

    move-object p1, v1

    .line 200
    :try_start_4
    move-object p2, v3

    check-cast p2, Lcom/google/android/gms/internal/ads/zzigy;

    .line 201
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_2
    move-exception v0

    move-object v3, p1

    move-object p1, v1

    move-object p2, v0

    goto :goto_7

    :cond_7
    move-object v3, p1

    move-object p1, p0

    .line 8
    :try_start_5
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    ushr-int/lit8 v8, v4, 0x14

    and-int/lit16 v8, v8, 0xff

    const v9, 0xfffff

    packed-switch v8, :pswitch_data_0

    move-object v2, v3

    if-nez v5, :cond_10

    .line 194
    :try_start_6
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzijm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v5
    :try_end_6
    .catch Lcom/google/android/gms/internal/ads/zziht; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto/16 :goto_10

    .line 147
    :pswitch_0
    :try_start_7
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzv(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zziii;

    .line 148
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v8

    .line 149
    invoke-virtual {p2, v4, v8, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzp(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    .line 150
    invoke-direct {p0, v3, v2, v1, v4}, Lcom/google/android/gms/internal/ads/zziil;->zzw(Ljava/lang/Object;IILjava/lang/Object;)V

    goto/16 :goto_9

    :pswitch_1
    and-int/2addr v4, v9

    .line 144
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzw()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    int-to-long v9, v4

    .line 145
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 146
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_9

    :pswitch_2
    and-int/2addr v4, v9

    .line 141
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzv()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    int-to-long v9, v4

    .line 142
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 143
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_9

    :pswitch_3
    and-int/2addr v4, v9

    .line 138
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzu()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    int-to-long v9, v4

    .line 139
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 140
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    :pswitch_4
    and-int/2addr v4, v9

    .line 135
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzt()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    int-to-long v9, v4

    .line 136
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 137
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    .line 151
    :pswitch_5
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzs()I

    move-result v8

    .line 152
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v10

    if-eqz v10, :cond_9

    .line 153
    invoke-interface {v10, v8}, Lcom/google/android/gms/internal/ads/zzihi;->zza(I)Z

    move-result v10

    if-eqz v10, :cond_8

    goto :goto_8

    .line 156
    :cond_8
    invoke-static {v3, v2, v8, v5, v6}, Lcom/google/android/gms/internal/ads/zzija;->zzH(Ljava/lang/Object;IILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;)Ljava/lang/Object;

    move-result-object v5

    goto/16 :goto_5

    :cond_9
    :goto_8
    and-int/2addr v4, v9

    .line 154
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    int-to-long v9, v4

    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 155
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    :pswitch_6
    and-int/2addr v4, v9

    .line 132
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzr()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    int-to-long v9, v4

    .line 133
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 134
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    :pswitch_7
    and-int/2addr v4, v9

    .line 130
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzq()Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v8

    int-to-long v9, v4

    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 131
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    .line 157
    :pswitch_8
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzv(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zziii;

    .line 158
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v8

    .line 159
    invoke-virtual {p2, v4, v8, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    .line 160
    invoke-direct {p0, v3, v2, v1, v4}, Lcom/google/android/gms/internal/ads/zziil;->zzw(Ljava/lang/Object;IILjava/lang/Object;)V

    goto :goto_9

    .line 161
    :pswitch_9
    invoke-direct {p0, v3, v4, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzz(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zzigc;)V

    .line 162
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    :goto_9
    move-object v2, v3

    goto/16 :goto_e

    :pswitch_a
    and-int/2addr v4, v9

    .line 127
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzl()Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    int-to-long v9, v4

    .line 128
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 129
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    :pswitch_b
    and-int/2addr v4, v9

    .line 124
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzk()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    int-to-long v9, v4

    .line 125
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 126
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    :pswitch_c
    and-int/2addr v4, v9

    .line 121
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzj()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    int-to-long v9, v4

    .line 122
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 123
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    :pswitch_d
    and-int/2addr v4, v9

    .line 118
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzi()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    int-to-long v9, v4

    .line 119
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 120
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    :pswitch_e
    and-int/2addr v4, v9

    .line 115
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzg()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    int-to-long v9, v4

    .line 116
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 117
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    :pswitch_f
    and-int/2addr v4, v9

    .line 112
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzh()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    int-to-long v9, v4

    .line 113
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 114
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    :pswitch_10
    and-int/2addr v4, v9

    .line 109
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzf()F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    int-to-long v9, v4

    .line 110
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 111
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto :goto_9

    :pswitch_11
    and-int/2addr v4, v9

    .line 106
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zze()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    int-to-long v9, v4

    .line 107
    invoke-static {v3, v9, v10, v8}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 108
    invoke-direct {p0, v3, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzN(Ljava/lang/Object;II)V

    goto/16 :goto_9

    .line 163
    :pswitch_12
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object v2

    .line 164
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v1

    and-int/2addr v1, v9

    int-to-long v8, v1

    .line 165
    invoke-static {v3, v8, v9}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_a

    .line 170
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziid;->zza()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zziid;->zzc()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v1

    .line 171
    invoke-static {v3, v8, v9, v1}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_a

    .line 166
    :cond_a
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zziie;->zza(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 167
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziid;->zza()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zziid;->zzc()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v4

    .line 168
    invoke-static {v4, v1}, Lcom/google/android/gms/internal/ads/zziie;->zzb(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    invoke-static {v3, v8, v9, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v1, v4

    .line 172
    :cond_b
    :goto_a
    check-cast v1, Lcom/google/android/gms/internal/ads/zziid;

    .line 173
    check-cast v2, Lcom/google/android/gms/internal/ads/zziic;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zziic;->zze()Lcom/google/android/gms/internal/ads/zziib;

    move-result-object v2

    .line 174
    invoke-virtual {p2, v1, v2, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzP(Ljava/util/Map;Lcom/google/android/gms/internal/ads/zziib;Lcom/google/android/gms/internal/ads/zzigm;)V

    goto/16 :goto_9

    :catchall_3
    move-exception v0

    :goto_b
    move-object p2, v0

    goto/16 :goto_6

    :catch_0
    move-object v2, v3

    goto/16 :goto_f

    :pswitch_13
    and-int v2, v4, v9

    .line 103
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    int-to-long v8, v2

    .line 104
    invoke-static {v3, v8, v9}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v2

    .line 105
    invoke-virtual {p2, v2, v1, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzH(Ljava/util/List;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    goto/16 :goto_9

    :pswitch_14
    and-int v1, v4, v9

    int-to-long v1, v1

    .line 69
    invoke-static {v3, v1, v2}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 70
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzO(Ljava/util/List;)V

    goto/16 :goto_9

    :pswitch_15
    and-int v1, v4, v9

    int-to-long v1, v1

    .line 67
    invoke-static {v3, v1, v2}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 68
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzN(Ljava/util/List;)V

    goto/16 :goto_9

    :pswitch_16
    and-int v1, v4, v9

    int-to-long v1, v1

    .line 65
    invoke-static {v3, v1, v2}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 66
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzM(Ljava/util/List;)V

    goto/16 :goto_9

    :pswitch_17
    and-int v1, v4, v9

    int-to-long v1, v1

    .line 63
    invoke-static {v3, v1, v2}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 64
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzL(Ljava/util/List;)V
    :try_end_7
    .catch Lcom/google/android/gms/internal/ads/zziht; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto/16 :goto_9

    :pswitch_18
    and-int/2addr v4, v9

    int-to-long v8, v4

    .line 59
    :try_start_8
    invoke-static {v3, v8, v9}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v4

    .line 60
    invoke-virtual {p2, v4}, Lcom/google/android/gms/internal/ads/zzigc;->zzK(Ljava/util/List;)V
    :try_end_8
    .catch Lcom/google/android/gms/internal/ads/zziht; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    move v8, v1

    move-object v1, v3

    move-object v3, v4

    .line 61
    :try_start_9
    invoke-direct {p0, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v4

    .line 62
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzija;->zzG(Ljava/lang/Object;ILjava/util/List;Lcom/google/android/gms/internal/ads/zzihi;Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;)Ljava/lang/Object;

    move-result-object v5
    :try_end_9
    .catch Lcom/google/android/gms/internal/ads/zziht; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    move-object v2, v1

    goto/16 :goto_e

    :catchall_4
    move-exception v0

    move-object v2, v3

    goto/16 :goto_d

    :pswitch_19
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 57
    :try_start_a
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 58
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzJ(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_1a
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 55
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 56
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzE(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_1b
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 53
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 54
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzD(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_1c
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 51
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 52
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzC(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_1d
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 49
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 50
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzB(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_1e
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 47
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 48
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzz(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_1f
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 45
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 46
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzA(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_20
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 43
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 44
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzy(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_21
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 41
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 42
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzx(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_22
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 39
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 40
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzO(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_23
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 37
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 38
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzN(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_24
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 35
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 36
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzM(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_25
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 33
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 34
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzL(Ljava/util/List;)V
    :try_end_a
    .catch Lcom/google/android/gms/internal/ads/zziht; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    goto/16 :goto_e

    :pswitch_26
    move v8, v1

    move-object v1, v3

    and-int v3, v4, v9

    int-to-long v3, v3

    .line 29
    :try_start_b
    invoke-static {v1, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 30
    invoke-virtual {p2, v3}, Lcom/google/android/gms/internal/ads/zzigc;->zzK(Ljava/util/List;)V

    .line 31
    invoke-direct {p0, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v4

    .line 32
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzija;->zzG(Ljava/lang/Object;ILjava/util/List;Lcom/google/android/gms/internal/ads/zzihi;Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;)Ljava/lang/Object;

    move-result-object v5
    :try_end_b
    .catch Lcom/google/android/gms/internal/ads/zziht; {:try_start_b .. :try_end_b} :catch_1
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    move-object v2, v1

    goto/16 :goto_e

    :catchall_5
    move-exception v0

    move-object v2, v1

    goto/16 :goto_d

    :catch_1
    move-object v2, v1

    goto/16 :goto_f

    :pswitch_27
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 27
    :try_start_c
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 28
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzJ(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_28
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 25
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 26
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzI(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_29
    move v8, v1

    move-object v2, v3

    .line 175
    invoke-direct {p0, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    and-int v3, v4, v9

    int-to-long v3, v3

    .line 176
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v3

    .line 177
    invoke-virtual {p2, v3, v1, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzG(Ljava/util/List;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    goto/16 :goto_e

    :pswitch_2a
    move-object v2, v3

    .line 98
    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zziil;->zzC(I)Z

    move-result v1

    if-eqz v1, :cond_c

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 101
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    const/4 v3, 0x1

    .line 102
    invoke-virtual {p2, v1, v3}, Lcom/google/android/gms/internal/ads/zzigc;->zzF(Ljava/util/List;Z)V

    goto/16 :goto_e

    :cond_c
    and-int v1, v4, v9

    int-to-long v3, v1

    .line 99
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 100
    invoke-virtual {p2, v1, v7}, Lcom/google/android/gms/internal/ads/zzigc;->zzF(Ljava/util/List;Z)V

    goto/16 :goto_e

    :pswitch_2b
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 23
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 24
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzE(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_2c
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 21
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 22
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzD(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_2d
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 19
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 20
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzC(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_2e
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 17
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 18
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzB(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_2f
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 15
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 16
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzz(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_30
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 13
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 14
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzA(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_31
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 11
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 12
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzy(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_32
    move-object v2, v3

    and-int v1, v4, v9

    int-to-long v3, v1

    .line 9
    invoke-static {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzihy;->zza(Ljava/lang/Object;J)Ljava/util/List;

    move-result-object v1

    .line 10
    invoke-virtual {p2, v1}, Lcom/google/android/gms/internal/ads/zzigc;->zzx(Ljava/util/List;)V

    goto/16 :goto_e

    :pswitch_33
    move v8, v1

    move-object v2, v3

    .line 178
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzt(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zziii;

    .line 179
    invoke-direct {p0, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v3

    .line 180
    invoke-virtual {p2, v1, v3, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzp(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    .line 181
    invoke-direct {p0, v2, v8, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzu(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_e

    :pswitch_34
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 97
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzw()J

    move-result-wide v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 98
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_e

    :pswitch_35
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 95
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzv()I

    move-result v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 96
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_e

    :pswitch_36
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 93
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzu()J

    move-result-wide v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 94
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_e

    :pswitch_37
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 91
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzt()I

    move-result v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 92
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_e

    :pswitch_38
    move v8, v1

    move v1, v2

    move-object v2, v3

    .line 182
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzs()I

    move-result v3

    .line 183
    invoke-direct {p0, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v10

    if-eqz v10, :cond_e

    .line 184
    invoke-interface {v10, v3}, Lcom/google/android/gms/internal/ads/zzihi;->zza(I)Z

    move-result v10

    if-eqz v10, :cond_d

    goto :goto_c

    .line 187
    :cond_d
    invoke-static {v2, v1, v3, v5, v6}, Lcom/google/android/gms/internal/ads/zzija;->zzH(Ljava/lang/Object;IILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;)Ljava/lang/Object;

    move-result-object v5

    goto/16 :goto_e

    :cond_e
    :goto_c
    and-int v1, v4, v9

    int-to-long v9, v1

    .line 185
    invoke-static {v2, v9, v10, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 186
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_e

    :pswitch_39
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 89
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzr()I

    move-result v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 90
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_e

    :pswitch_3a
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 87
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzq()Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzm(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 88
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_e

    :pswitch_3b
    move v8, v1

    move-object v2, v3

    .line 188
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzt(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zziii;

    .line 189
    invoke-direct {p0, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v3

    .line 190
    invoke-virtual {p2, v1, v3, p3}, Lcom/google/android/gms/internal/ads/zzigc;->zzo(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;Lcom/google/android/gms/internal/ads/zzigm;)V

    .line 191
    invoke-direct {p0, v2, v8, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzu(Ljava/lang/Object;ILjava/lang/Object;)V

    goto/16 :goto_e

    :pswitch_3c
    move v8, v1

    move-object v2, v3

    .line 192
    invoke-direct {p0, v2, v4, p2}, Lcom/google/android/gms/internal/ads/zziil;->zzz(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zzigc;)V

    .line 193
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_e

    :catchall_6
    move-exception v0

    :goto_d
    move-object p2, v0

    move-object v1, p1

    goto/16 :goto_17

    :pswitch_3d
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 85
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzl()Z

    move-result v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzg(Ljava/lang/Object;JZ)V

    .line 86
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_e

    :pswitch_3e
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 83
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzk()I

    move-result v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 84
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto/16 :goto_e

    :pswitch_3f
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 81
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzj()J

    move-result-wide v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 82
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_e

    :pswitch_40
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 79
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzi()I

    move-result v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzc(Ljava/lang/Object;JI)V

    .line 80
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_e

    :pswitch_41
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 77
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzg()J

    move-result-wide v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 78
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_e

    :pswitch_42
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 75
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzh()J

    move-result-wide v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zze(Ljava/lang/Object;JJ)V

    .line 76
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_e

    :pswitch_43
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 73
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zzf()F

    move-result v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3}, Lcom/google/android/gms/internal/ads/zzijr;->zzi(Ljava/lang/Object;JF)V

    .line 74
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V

    goto :goto_e

    :pswitch_44
    move v8, v1

    move-object v2, v3

    and-int v1, v4, v9

    .line 71
    invoke-virtual {p2}, Lcom/google/android/gms/internal/ads/zzigc;->zze()D

    move-result-wide v3

    int-to-long v9, v1

    invoke-static {v2, v9, v10, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzk(Ljava/lang/Object;JD)V

    .line 72
    invoke-direct {p0, v2, v8}, Lcom/google/android/gms/internal/ads/zziil;->zzK(Ljava/lang/Object;I)V
    :try_end_c
    .catch Lcom/google/android/gms/internal/ads/zziht; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :cond_f
    :goto_e
    move-object p1, v2

    goto/16 :goto_0

    :catch_2
    :goto_f
    move-object v1, p1

    goto :goto_13

    .line 195
    :cond_10
    :goto_10
    :try_start_d
    invoke-virtual {v6, v5, p2, v7}, Lcom/google/android/gms/internal/ads/zzijk;->zzh(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzigc;I)Z

    move-result v1
    :try_end_d
    .catch Lcom/google/android/gms/internal/ads/zziht; {:try_start_d .. :try_end_d} :catch_2
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    if-nez v1, :cond_12

    iget p2, p1, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move-object v4, v5

    :goto_11
    iget p3, p1, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge p2, p3, :cond_11

    iget-object p3, p1, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    .line 198
    aget v3, p3, p2

    move-object v5, v6

    move-object v6, v2

    move-object v1, p1

    .line 199
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v5

    add-int/lit8 p2, p2, 0x1

    goto :goto_11

    :cond_11
    move-object v1, p1

    goto :goto_16

    :cond_12
    move-object v1, p1

    goto :goto_e

    :catchall_7
    move-exception v0

    move-object v1, p1

    :goto_12
    move-object p2, v0

    goto :goto_17

    :goto_13
    if-nez v5, :cond_13

    .line 196
    :try_start_e
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zzijm;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object p1

    move-object v5, p1

    goto :goto_14

    :catchall_8
    move-exception v0

    goto :goto_12

    .line 197
    :cond_13
    :goto_14
    invoke-virtual {v6, v5, p2, v7}, Lcom/google/android/gms/internal/ads/zzijk;->zzh(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzigc;I)Z

    move-result p1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    if-nez p1, :cond_f

    iget p1, v1, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move-object v4, v5

    :goto_15
    iget p2, v1, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge p1, p2, :cond_14

    iget-object p2, v1, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    .line 198
    aget v3, p2, p1

    move-object v5, v6

    move-object v6, v2

    .line 199
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v5

    add-int/lit8 p1, p1, 0x1

    goto :goto_15

    :cond_14
    :goto_16
    if-eqz v4, :cond_15

    .line 202
    check-cast v4, Lcom/google/android/gms/internal/ads/zzijl;

    .line 203
    move-object p1, v2

    check-cast p1, Lcom/google/android/gms/internal/ads/zzihc;

    iput-object v4, p1, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    :cond_15
    return-void

    :catchall_9
    move-exception v0

    move-object v1, p1

    move-object v2, v3

    goto :goto_12

    :catchall_a
    move-exception v0

    move-object v1, p0

    move-object v2, p1

    goto :goto_12

    .line 193
    :goto_17
    iget p1, v1, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move-object v4, v5

    :goto_18
    iget p3, v1, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge p1, p3, :cond_16

    iget-object p3, v1, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    .line 198
    aget v3, p3, p1

    move-object v5, v6

    move-object v6, v2

    .line 199
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 p1, p1, 0x1

    move-object v1, p0

    move-object v6, v5

    goto :goto_18

    :cond_16
    if-eqz v4, :cond_17

    .line 202
    check-cast v4, Lcom/google/android/gms/internal/ads/zzijl;

    .line 203
    move-object p1, v2

    check-cast p1, Lcom/google/android/gms/internal/ads/zzihc;

    iput-object v4, p1, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 204
    :cond_17
    throw p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_44
        :pswitch_43
        :pswitch_42
        :pswitch_41
        :pswitch_40
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method final zzi(Ljava/lang/Object;[BIIILcom/google/android/gms/internal/ads/zzifl;)I
    .locals 35
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v7, p2

    move/from16 v8, p4

    move-object/from16 v10, p6

    .line 1
    invoke-static {v2}, Lcom/google/android/gms/internal/ads/zziil;->zzE(Ljava/lang/Object;)V

    sget-object v1, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    move/from16 v3, p3

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v14, 0xfffff

    const/4 v15, 0x0

    :goto_0
    const/16 v16, 0x0

    const-string v11, "Failed to parse the message."

    if-ge v3, v8, :cond_6c

    add-int/lit8 v6, v3, 0x1

    .line 2
    aget-byte v3, v7, v3

    if-gez v3, :cond_0

    .line 3
    invoke-static {v3, v7, v6, v10}, Lcom/google/android/gms/internal/ads/zzifm;->zzb(I[BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v6

    iget v3, v10, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    :cond_0
    move/from16 v34, v6

    move v6, v3

    move/from16 v3, v34

    const v17, 0xfffff

    ushr-int/lit8 v13, v6, 0x3

    const/4 v12, 0x3

    if-le v13, v4, :cond_2

    div-int/2addr v5, v12

    iget v4, v0, Lcom/google/android/gms/internal/ads/zziil;->zze:I

    if-lt v13, v4, :cond_1

    iget v4, v0, Lcom/google/android/gms/internal/ads/zziil;->zzf:I

    if-gt v13, v4, :cond_1

    .line 4
    invoke-direct {v0, v13, v5}, Lcom/google/android/gms/internal/ads/zziil;->zzP(II)I

    move-result v4

    goto :goto_1

    :cond_1
    const/4 v4, -0x1

    goto :goto_1

    .line 5
    :cond_2
    invoke-direct {v0, v13}, Lcom/google/android/gms/internal/ads/zziil;->zzO(I)I

    move-result v4

    :goto_1
    const/4 v5, -0x1

    if-ne v4, v5, :cond_3

    move-object v9, v1

    move/from16 v18, v5

    move-object v1, v7

    move-object/from16 v28, v11

    move v12, v13

    const/16 v31, 0x0

    move/from16 v7, p5

    move v13, v6

    move-object v11, v10

    move-object v10, v2

    goto/16 :goto_4f

    :cond_3
    and-int/lit8 v5, v6, 0x7

    .line 272
    iget-object v12, v0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    add-int/lit8 v19, v4, 0x1

    move/from16 v20, v4

    .line 6
    aget v4, v12, v19

    move/from16 v19, v6

    ushr-int/lit8 v6, v4, 0x14

    and-int v8, v4, v17

    and-int/lit16 v6, v6, 0xff

    move-object/from16 v22, v12

    move/from16 v21, v13

    int-to-long v12, v8

    const-wide/16 v23, 0x1

    const-string v8, ""

    const-wide/16 v26, 0x0

    move-wide/from16 v28, v12

    const/16 v12, 0x11

    const/16 v30, 0x1

    if-gt v6, v12, :cond_13

    add-int/lit8 v12, v20, 0x2

    .line 7
    aget v12, v22, v12

    ushr-int/lit8 v22, v12, 0x14

    shl-int v22, v30, v22

    and-int v12, v12, v17

    if-eq v12, v14, :cond_6

    move/from16 v13, v17

    if-eq v14, v13, :cond_4

    int-to-long v13, v14

    .line 8
    invoke-virtual {v1, v2, v13, v14, v15}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    const v13, 0xfffff

    :cond_4
    if-ne v12, v13, :cond_5

    const/4 v15, 0x0

    goto :goto_2

    :cond_5
    int-to-long v13, v12

    .line 9
    invoke-virtual {v1, v2, v13, v14}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v13

    move v15, v13

    :goto_2
    move v14, v12

    :cond_6
    packed-switch v6, :pswitch_data_0

    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/16 v18, -0x1

    move-object v14, v2

    move v2, v3

    move/from16 v19, v15

    move-object v15, v1

    const/4 v1, 0x3

    if-ne v5, v1, :cond_12

    or-int v8, v19, v22

    .line 10
    invoke-direct {v0, v14, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzt(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    shl-int/lit8 v3, v21, 0x3

    or-int/lit8 v6, v3, 0x4

    move v4, v2

    .line 11
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    move/from16 v5, p4

    move-object v3, v7

    move-object v7, v10

    .line 12
    invoke-static/range {v1 .. v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzl(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;[BIIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    .line 13
    invoke-direct {v0, v14, v12, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzu(Ljava/lang/Object;ILjava/lang/Object;)V

    move-object/from16 v7, p2

    move-object/from16 v10, p6

    move v3, v2

    move v5, v12

    move v6, v13

    move-object v2, v14

    move-object v1, v15

    move/from16 v4, v21

    move/from16 v14, p3

    move v15, v8

    goto/16 :goto_d

    :pswitch_0
    if-nez v5, :cond_7

    or-int v15, v15, v22

    .line 14
    invoke-static {v7, v3, v10}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v8

    iget-wide v3, v10, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 15
    sget v5, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-long v5, v3, v30

    and-long v3, v3, v23

    neg-long v3, v3

    xor-long/2addr v5, v3

    move/from16 v13, v19

    move/from16 v12, v20

    move-wide/from16 v3, v28

    const/16 v18, -0x1

    .line 16
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move-object/from16 v34, v2

    move-object v2, v1

    move-object/from16 v1, v34

    move-object v3, v2

    move-object v2, v1

    move-object v1, v3

    move v3, v8

    goto/16 :goto_c

    :cond_7
    move-object v12, v2

    move-object v2, v1

    move-object v1, v12

    move/from16 v13, v19

    move/from16 v12, v20

    const/16 v18, -0x1

    move/from16 p3, v14

    move/from16 v19, v15

    goto/16 :goto_5

    :pswitch_1
    move-object/from16 p3, v2

    move-object v2, v1

    move-object/from16 v1, p3

    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/16 v18, -0x1

    move/from16 v19, v15

    move-wide/from16 v14, v28

    if-nez v5, :cond_a

    or-int v4, v19, v22

    .line 17
    invoke-static {v7, v3, v10}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v3

    iget v5, v10, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 18
    sget v6, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-int/lit8 v6, v5, 0x1

    and-int/lit8 v5, v5, 0x1

    neg-int v5, v5

    xor-int/2addr v5, v6

    .line 19
    invoke-virtual {v2, v1, v14, v15, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_4

    :pswitch_2
    move-object/from16 p3, v2

    move-object v2, v1

    move-object/from16 v1, p3

    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/16 v18, -0x1

    move/from16 v19, v15

    move-wide/from16 v14, v28

    if-nez v5, :cond_a

    .line 20
    invoke-static {v7, v3, v10}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v3

    iget v5, v10, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 21
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v6

    const/high16 v8, -0x80000000

    and-int/2addr v4, v8

    if-eqz v4, :cond_9

    if-eqz v6, :cond_9

    .line 22
    invoke-interface {v6, v5}, Lcom/google/android/gms/internal/ads/zzihi;->zza(I)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_3

    .line 24
    :cond_8
    invoke-static {v1}, Lcom/google/android/gms/internal/ads/zziil;->zzh(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v4

    int-to-long v5, v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v13, v5}, Lcom/google/android/gms/internal/ads/zzijl;->zzk(ILjava/lang/Object;)V

    move-object v4, v2

    move-object v2, v1

    move-object v1, v4

    move/from16 v14, p3

    move/from16 v8, p4

    move v5, v12

    move v6, v13

    move/from16 v15, v19

    goto/16 :goto_b

    :cond_9
    :goto_3
    or-int v4, v19, v22

    .line 23
    invoke-virtual {v2, v1, v14, v15, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_4

    :pswitch_3
    move-object/from16 p3, v2

    move-object v2, v1

    move-object/from16 v1, p3

    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/4 v6, 0x2

    const/16 v18, -0x1

    move/from16 v19, v15

    move-wide/from16 v14, v28

    if-ne v5, v6, :cond_a

    or-int v4, v19, v22

    .line 25
    invoke-static {v7, v3, v10}, Lcom/google/android/gms/internal/ads/zzifm;->zzh([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v3

    iget-object v5, v10, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    .line 26
    invoke-virtual {v2, v1, v14, v15, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :goto_4
    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    goto/16 :goto_9

    :cond_a
    :goto_5
    move-object v14, v1

    move-object v15, v2

    goto/16 :goto_11

    :pswitch_4
    move-object/from16 p3, v2

    move-object v2, v1

    move-object/from16 v1, p3

    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/4 v6, 0x2

    const/16 v18, -0x1

    move/from16 v19, v15

    if-ne v5, v6, :cond_b

    or-int v15, v19, v22

    move-object v4, v1

    .line 27
    invoke-direct {v0, v4, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzt(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v2

    .line 28
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    move-object v6, v4

    move v4, v3

    move-object v3, v7

    move-object v7, v6

    move-object v6, v10

    move-object v10, v5

    move/from16 v5, p4

    .line 29
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzk(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;[BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    move-object v4, v1

    move-object v1, v3

    move-object v3, v6

    .line 30
    invoke-direct {v0, v7, v12, v4}, Lcom/google/android/gms/internal/ads/zziil;->zzu(Ljava/lang/Object;ILjava/lang/Object;)V

    move-object v4, v7

    move-object v7, v1

    move-object v1, v10

    move-object v10, v3

    move v3, v2

    move-object v2, v4

    move/from16 v14, p3

    move/from16 v8, p4

    goto/16 :goto_a

    :cond_b
    move-object/from16 v34, v7

    move-object v7, v1

    move-object/from16 v1, v34

    move-object/from16 v34, v10

    move-object v10, v2

    move v2, v3

    move-object/from16 v3, v34

    goto/16 :goto_8

    :pswitch_5
    move-object/from16 p3, v10

    move-object v10, v1

    move-object v1, v7

    move-object v7, v2

    move v2, v3

    move-object/from16 v3, p3

    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/4 v6, 0x2

    const/16 v18, -0x1

    move/from16 v19, v15

    move-wide/from16 v14, v28

    if-ne v5, v6, :cond_f

    or-int v5, v19, v22

    invoke-static {v4}, Lcom/google/android/gms/internal/ads/zziil;->zzC(I)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 31
    invoke-static {v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zzg([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    goto :goto_6

    .line 32
    :cond_c
    sget v4, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 33
    array-length v4, v1

    invoke-static {v1, v2, v4, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v4, v3, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v4, :cond_d

    iput-object v8, v3, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    goto :goto_6

    :cond_d
    new-instance v6, Ljava/lang/String;

    .line 34
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v1, v2, v4, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v6, v3, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    add-int/2addr v2, v4

    .line 31
    :goto_6
    iget-object v4, v3, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    .line 35
    invoke-virtual {v10, v7, v14, v15, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v4, v7

    move-object v7, v1

    move-object v1, v10

    move-object v10, v3

    move v3, v2

    move-object v2, v4

    move/from16 v14, p3

    move/from16 v8, p4

    move v15, v5

    goto/16 :goto_a

    :pswitch_6
    move-object/from16 p3, v10

    move-object v10, v1

    move-object v1, v7

    move-object v7, v2

    move v2, v3

    move-object/from16 v3, p3

    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/16 v18, -0x1

    move/from16 v19, v15

    move-wide/from16 v14, v28

    if-nez v5, :cond_f

    or-int v4, v19, v22

    .line 36
    invoke-static {v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget-wide v5, v3, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    cmp-long v5, v5, v26

    if-eqz v5, :cond_e

    move/from16 v5, v30

    goto :goto_7

    :cond_e
    const/4 v5, 0x0

    .line 37
    :goto_7
    invoke-static {v7, v14, v15, v5}, Lcom/google/android/gms/internal/ads/zzijr;->zzg(Ljava/lang/Object;JZ)V

    move-object v5, v7

    move-object v7, v1

    move-object v1, v10

    move-object v10, v3

    move v3, v2

    move-object v2, v5

    goto/16 :goto_9

    :pswitch_7
    move-object/from16 p3, v10

    move-object v10, v1

    move-object v1, v7

    move-object v7, v2

    move v2, v3

    move-object/from16 v3, p3

    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/4 v4, 0x5

    const/16 v18, -0x1

    move/from16 v19, v15

    move-wide/from16 v14, v28

    if-ne v5, v4, :cond_f

    add-int/lit8 v4, v2, 0x4

    or-int v5, v19, v22

    .line 38
    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v2

    invoke-virtual {v10, v7, v14, v15, v2}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move/from16 v14, p3

    move/from16 v8, p4

    move v15, v5

    move-object v2, v7

    move v5, v12

    move v6, v13

    move-object v7, v1

    move-object v1, v10

    move-object v10, v3

    move v3, v4

    goto/16 :goto_b

    :cond_f
    :goto_8
    move v3, v2

    move-object v14, v7

    move-object v15, v10

    goto/16 :goto_11

    :pswitch_8
    move-object/from16 p3, v10

    move-object v10, v1

    move-object v1, v7

    move-object v7, v2

    move v2, v3

    move-object/from16 v3, p3

    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    move/from16 v4, v30

    const/16 v18, -0x1

    move/from16 v19, v15

    move-wide/from16 v14, v28

    if-ne v5, v4, :cond_10

    add-int/lit8 v8, v2, 0x8

    or-int v11, v19, v22

    .line 39
    invoke-static {v1, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v5

    move-object v2, v7

    move-object v7, v1

    move-object v1, v10

    move-object v10, v3

    move-wide v3, v14

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move/from16 v14, p3

    move v3, v8

    move v15, v11

    goto/16 :goto_c

    :cond_10
    move-object/from16 v34, v7

    move-object v7, v1

    move-object/from16 v1, v34

    move-object/from16 v34, v10

    move-object v10, v3

    move-object/from16 v3, v34

    goto/16 :goto_e

    :pswitch_9
    move/from16 p3, v3

    move-object v3, v1

    move-object v1, v2

    move/from16 v2, p3

    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/16 v18, -0x1

    move/from16 v19, v15

    move-wide/from16 v14, v28

    if-nez v5, :cond_11

    or-int v4, v19, v22

    .line 40
    invoke-static {v7, v2, v10}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v5, v10, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 41
    invoke-virtual {v3, v1, v14, v15, v5}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    move v5, v2

    move-object v2, v1

    move-object v1, v3

    move v3, v5

    :goto_9
    move/from16 v14, p3

    move/from16 v8, p4

    move v15, v4

    :goto_a
    move v5, v12

    move v6, v13

    :goto_b
    move/from16 v4, v21

    goto/16 :goto_0

    :pswitch_a
    move/from16 p3, v3

    move-object v3, v1

    move-object v1, v2

    move/from16 v2, p3

    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/16 v18, -0x1

    move/from16 v19, v15

    move-wide/from16 v14, v28

    if-nez v5, :cond_11

    or-int v8, v19, v22

    .line 42
    invoke-static {v7, v2, v10}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v11

    iget-wide v5, v10, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    move-object v2, v1

    move-object v1, v3

    move-wide v3, v14

    .line 43
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    move/from16 v14, p3

    move v15, v8

    move v3, v11

    :goto_c
    move v5, v12

    move v6, v13

    move/from16 v4, v21

    :goto_d
    move/from16 v8, p4

    goto/16 :goto_0

    :cond_11
    :goto_e
    move-object v14, v1

    move-object v15, v3

    goto/16 :goto_10

    :pswitch_b
    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/16 v18, -0x1

    move-object v14, v2

    move v2, v3

    move/from16 v19, v15

    move-wide/from16 v3, v28

    move-object v15, v1

    const/4 v1, 0x5

    if-ne v5, v1, :cond_12

    add-int/lit8 v1, v2, 0x4

    or-int v5, v19, v22

    .line 44
    invoke-static {v7, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    .line 45
    invoke-static {v14, v3, v4, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzi(Ljava/lang/Object;JF)V

    move/from16 v8, p4

    move v3, v1

    goto :goto_f

    :pswitch_c
    move/from16 p3, v14

    move/from16 v13, v19

    move/from16 v12, v20

    const/16 v18, -0x1

    move-object v14, v2

    move v2, v3

    move/from16 v19, v15

    move-wide/from16 v3, v28

    move-object v15, v1

    move/from16 v1, v30

    if-ne v5, v1, :cond_12

    add-int/lit8 v1, v2, 0x8

    or-int v5, v19, v22

    .line 46
    invoke-static {v7, v2}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v19

    move v6, v1

    invoke-static/range {v19 .. v20}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v1

    .line 47
    invoke-static {v14, v3, v4, v1, v2}, Lcom/google/android/gms/internal/ads/zzijr;->zzk(Ljava/lang/Object;JD)V

    move/from16 v8, p4

    move v3, v6

    :goto_f
    move v6, v13

    move-object v2, v14

    move-object v1, v15

    move/from16 v4, v21

    move/from16 v14, p3

    move v15, v5

    move v5, v12

    goto/16 :goto_0

    :cond_12
    :goto_10
    move v3, v2

    :goto_11
    move-object/from16 v1, p2

    move/from16 v7, p5

    move-object/from16 v28, v11

    move/from16 v31, v12

    move-object v10, v14

    move-object v9, v15

    move/from16 v15, v19

    move/from16 v12, v21

    move/from16 v14, p3

    move-object/from16 v11, p6

    goto/16 :goto_4f

    :cond_13
    move-object v10, v2

    move/from16 v13, v19

    move/from16 v12, v20

    const/16 v18, -0x1

    move/from16 v19, v3

    move-wide/from16 v2, v28

    const/16 v7, 0x1b

    if-ne v6, v7, :cond_17

    const/4 v7, 0x2

    if-ne v5, v7, :cond_16

    .line 48
    invoke-virtual {v1, v10, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zziho;

    .line 49
    invoke-interface {v4}, Lcom/google/android/gms/internal/ads/zziho;->zza()Z

    move-result v5

    if-nez v5, :cond_15

    .line 50
    invoke-interface {v4}, Lcom/google/android/gms/internal/ads/zziho;->size()I

    move-result v5

    if-nez v5, :cond_14

    const/16 v5, 0xa

    goto :goto_12

    :cond_14
    add-int/2addr v5, v5

    .line 51
    :goto_12
    invoke-interface {v4, v5}, Lcom/google/android/gms/internal/ads/zziho;->zzh(I)Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v4

    .line 52
    invoke-virtual {v1, v10, v2, v3, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    :cond_15
    move-object v2, v1

    move-object v6, v4

    .line 53
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    move v3, v13

    move-object v13, v2

    move v2, v3

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v7, p6

    move/from16 v4, v19

    .line 54
    invoke-static/range {v1 .. v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzo(Lcom/google/android/gms/internal/ads/zziiz;I[BIILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    move v7, v2

    move/from16 v8, p4

    move v3, v1

    move v6, v7

    move-object v2, v10

    move v5, v12

    move-object v1, v13

    move/from16 v4, v21

    move-object/from16 v7, p2

    goto/16 :goto_51

    :cond_16
    move v7, v13

    move-object v13, v1

    move v1, v14

    move-object v14, v11

    move/from16 v11, v19

    move/from16 v19, v1

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object/from16 v4, p6

    move-object v9, v13

    move/from16 v20, v15

    move v13, v7

    goto/16 :goto_41

    :cond_17
    move-object/from16 v9, p6

    move-object/from16 v28, v11

    move v7, v13

    move/from16 v20, v15

    move/from16 v15, p4

    move-object v13, v1

    move/from16 v1, v19

    move/from16 v19, v14

    move-object/from16 v14, p2

    const/16 v11, 0x31

    move-object/from16 v29, v8

    const-string v8, "Protocol message had invalid UTF-8."

    if-gt v6, v11, :cond_51

    move/from16 v31, v12

    int-to-long v11, v4

    .line 55
    invoke-virtual {v13, v10, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zziho;

    .line 56
    invoke-interface {v4}, Lcom/google/android/gms/internal/ads/zziho;->zza()Z

    move-result v22

    if-nez v22, :cond_18

    .line 57
    invoke-interface {v4}, Lcom/google/android/gms/internal/ads/zziho;->size()I

    move-result v22

    move-wide/from16 v32, v11

    add-int v11, v22, v22

    .line 58
    invoke-interface {v4, v11}, Lcom/google/android/gms/internal/ads/zziho;->zzh(I)Lcom/google/android/gms/internal/ads/zziho;

    move-result-object v4

    .line 59
    invoke-virtual {v13, v10, v2, v3, v4}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_13

    :cond_18
    move-wide/from16 v32, v11

    :goto_13
    move-object v3, v4

    const-string v2, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    packed-switch v6, :pswitch_data_1

    move v11, v1

    move-object v10, v13

    move v4, v15

    move/from16 v12, v31

    const/4 v1, 0x3

    move v13, v7

    move-object v7, v9

    move-object v9, v3

    move-object v3, v14

    if-ne v5, v1, :cond_4f

    and-int/lit8 v1, v13, -0x8

    or-int/lit8 v5, v1, 0x4

    .line 60
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    move-object v2, v3

    move-object v6, v7

    move v3, v11

    .line 61
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzj(Lcom/google/android/gms/internal/ads/zziiz;[BIIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v7

    iget-object v2, v6, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    .line 62
    invoke-interface {v9, v2}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto/16 :goto_39

    :pswitch_d
    const/4 v6, 0x2

    if-ne v5, v6, :cond_1b

    .line 66
    sget v4, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 67
    check-cast v3, Lcom/google/android/gms/internal/ads/zziia;

    .line 68
    array-length v4, v14

    invoke-static {v14, v1, v4, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v4

    iget v5, v9, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int/2addr v5, v4

    :goto_14
    if-ge v4, v5, :cond_19

    .line 69
    invoke-static {v14, v4, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v4

    iget-wide v11, v9, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 70
    sget v6, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    const/16 v30, 0x1

    ushr-long v25, v11, v30

    and-long v11, v11, v23

    neg-long v11, v11

    xor-long v11, v25, v11

    invoke-virtual {v3, v11, v12}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    goto :goto_14

    :cond_19
    if-ne v4, v5, :cond_1a

    goto :goto_17

    .line 292
    :cond_1a
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 273
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 274
    throw v1

    :cond_1b
    if-nez v5, :cond_20

    .line 71
    sget v2, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 72
    check-cast v3, Lcom/google/android/gms/internal/ads/zziia;

    .line 73
    invoke-static {v14, v1, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget-wide v4, v9, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 74
    sget v6, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    const/16 v30, 0x1

    ushr-long v11, v4, v30

    and-long v4, v4, v23

    neg-long v4, v4

    xor-long/2addr v4, v11

    invoke-virtual {v3, v4, v5}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    :goto_15
    if-ge v2, v15, :cond_1f

    .line 75
    invoke-static {v14, v2, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v4

    iget v5, v9, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v7, v5, :cond_1f

    .line 76
    invoke-static {v14, v4, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget-wide v4, v9, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    const/16 v30, 0x1

    ushr-long v11, v4, v30

    and-long v4, v4, v23

    neg-long v4, v4

    xor-long/2addr v4, v11

    .line 77
    invoke-virtual {v3, v4, v5}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    goto :goto_15

    :pswitch_e
    const/4 v6, 0x2

    if-ne v5, v6, :cond_1e

    .line 78
    sget v4, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 79
    check-cast v3, Lcom/google/android/gms/internal/ads/zzihd;

    .line 80
    array-length v4, v14

    invoke-static {v14, v1, v4, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v4

    iget v5, v9, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int/2addr v5, v4

    :goto_16
    if-ge v4, v5, :cond_1c

    .line 81
    invoke-static {v14, v4, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v4

    iget v6, v9, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 82
    sget v8, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-int/lit8 v8, v6, 0x1

    const/16 v30, 0x1

    and-int/lit8 v6, v6, 0x1

    neg-int v6, v6

    xor-int/2addr v6, v8

    invoke-virtual {v3, v6}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    goto :goto_16

    :cond_1c
    if-ne v4, v5, :cond_1d

    :goto_17
    move v11, v1

    move v3, v4

    goto :goto_19

    .line 274
    :cond_1d
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 275
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 276
    throw v1

    :cond_1e
    if-nez v5, :cond_20

    .line 83
    sget v2, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 84
    check-cast v3, Lcom/google/android/gms/internal/ads/zzihd;

    .line 85
    invoke-static {v14, v1, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v4, v9, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 86
    sget v5, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-int/lit8 v5, v4, 0x1

    const/16 v30, 0x1

    and-int/lit8 v4, v4, 0x1

    neg-int v4, v4

    xor-int/2addr v4, v5

    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    :goto_18
    if-ge v2, v15, :cond_1f

    .line 87
    invoke-static {v14, v2, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v4

    iget v5, v9, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v7, v5, :cond_1f

    .line 88
    invoke-static {v14, v4, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v4, v9, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    ushr-int/lit8 v5, v4, 0x1

    const/16 v30, 0x1

    and-int/lit8 v4, v4, 0x1

    neg-int v4, v4

    xor-int/2addr v4, v5

    .line 89
    invoke-virtual {v3, v4}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    goto :goto_18

    :cond_1f
    move v11, v1

    move v3, v2

    :goto_19
    move-object v2, v9

    move-object v10, v13

    move-object v1, v14

    move v14, v15

    move/from16 v12, v31

    move v13, v7

    goto/16 :goto_3d

    :cond_20
    move v11, v1

    move-object v2, v9

    move-object v10, v13

    move-object v1, v14

    move v14, v15

    move/from16 v12, v31

    goto :goto_1d

    :pswitch_f
    const/4 v6, 0x2

    if-ne v5, v6, :cond_21

    .line 90
    invoke-static {v14, v1, v3, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zzn([BILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    move v11, v1

    move-object v5, v3

    move v8, v7

    move v7, v2

    :goto_1a
    move/from16 v12, v31

    goto :goto_1b

    :cond_21
    if-nez v5, :cond_22

    move-object v5, v3

    move-object v6, v9

    move-object v2, v14

    move v4, v15

    move v3, v1

    move v1, v7

    .line 91
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzm(I[BIILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v7

    move v8, v1

    move v11, v3

    goto :goto_1a

    .line 92
    :goto_1b
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v4

    move-object v3, v5

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/google/android/gms/internal/ads/zziil;->zzm:Lcom/google/android/gms/internal/ads/zzijk;

    move-object v1, v10

    move/from16 v2, v21

    .line 93
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzija;->zzG(Ljava/lang/Object;ILjava/util/List;Lcom/google/android/gms/internal/ads/zzihi;Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;)Ljava/lang/Object;

    move v3, v7

    move-object v2, v9

    :goto_1c
    move-object v10, v13

    move-object v1, v14

    move v14, v15

    move v13, v8

    goto/16 :goto_3d

    :cond_22
    move/from16 v12, v31

    move v11, v1

    move-object v2, v9

    move-object v10, v13

    move-object v1, v14

    move v14, v15

    :goto_1d
    move v13, v7

    goto/16 :goto_3c

    :pswitch_10
    move v11, v1

    move v8, v7

    move/from16 v10, v21

    move/from16 v12, v31

    const/4 v6, 0x2

    if-ne v5, v6, :cond_26

    .line 94
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 95
    array-length v1, v14

    invoke-static {v14, v11, v1, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v2, v9, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v2, :cond_23

    .line 96
    sget-object v2, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    invoke-interface {v3, v2}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 97
    :cond_23
    invoke-static {v14, v1, v2}, Lcom/google/android/gms/internal/ads/zzifx;->zzt([BII)Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    :goto_1e
    add-int/2addr v1, v2

    :goto_1f
    if-ge v1, v15, :cond_25

    .line 98
    invoke-static {v14, v1, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v4, v9, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v8, v4, :cond_25

    .line 99
    array-length v1, v14

    invoke-static {v14, v2, v1, v9}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    iget v2, v9, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v2, :cond_24

    sget-object v2, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    .line 100
    invoke-interface {v3, v2}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 101
    :cond_24
    invoke-static {v14, v1, v2}, Lcom/google/android/gms/internal/ads/zzifx;->zzt([BII)Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :cond_25
    move v3, v1

    move-object v2, v9

    move/from16 v21, v10

    goto :goto_1c

    :pswitch_11
    move v11, v1

    move v8, v7

    move/from16 v10, v21

    move/from16 v12, v31

    const/4 v6, 0x2

    if-ne v5, v6, :cond_26

    .line 102
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v1

    move-object v6, v3

    move v2, v8

    move-object v7, v9

    move v4, v11

    move-object v3, v14

    move v5, v15

    .line 103
    invoke-static/range {v1 .. v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzo(Lcom/google/android/gms/internal/ads/zziiz;I[BIILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v1

    move/from16 v34, v2

    move v2, v1

    move/from16 v1, v34

    move v14, v5

    :goto_20
    move/from16 v21, v10

    :goto_21
    move-object v10, v13

    move v13, v1

    move-object v1, v3

    goto/16 :goto_30

    :cond_26
    move-object v2, v9

    move/from16 v21, v10

    move-object v10, v13

    move-object v1, v14

    move v14, v15

    move v13, v8

    goto/16 :goto_3c

    :pswitch_12
    move v11, v1

    move v1, v7

    move-object v7, v9

    move v4, v15

    move/from16 v10, v21

    move/from16 v12, v31

    const/4 v6, 0x2

    move-object v9, v3

    move-object v3, v14

    if-ne v5, v6, :cond_2f

    const-wide/32 v5, 0x20000000

    and-long v5, v32, v5

    cmp-long v2, v5, v26

    if-nez v2, :cond_2a

    .line 104
    sget v2, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 105
    array-length v2, v3

    invoke-static {v3, v11, v2, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v5, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v5, :cond_27

    move-object/from16 v15, v29

    .line 106
    invoke-interface {v9, v15}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_27
    move-object/from16 v15, v29

    .line 113
    new-instance v6, Ljava/lang/String;

    .line 107
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v3, v2, v5, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 108
    invoke-interface {v9, v6}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    :goto_22
    add-int/2addr v2, v5

    :goto_23
    if-ge v2, v4, :cond_29

    .line 109
    invoke-static {v3, v2, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v6, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v1, v6, :cond_29

    .line 110
    array-length v2, v3

    invoke-static {v3, v5, v2, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v5, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v5, :cond_28

    .line 111
    invoke-interface {v9, v15}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_28
    new-instance v6, Ljava/lang/String;

    .line 112
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v3, v2, v5, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 113
    invoke-interface {v9, v6}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_22

    :cond_29
    move v14, v4

    goto :goto_20

    :cond_2a
    move-object/from16 v15, v29

    .line 114
    sget v2, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 115
    array-length v2, v3

    invoke-static {v3, v11, v2, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v5, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v5, :cond_2b

    .line 116
    invoke-interface {v9, v15}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    move/from16 v21, v10

    goto :goto_25

    :cond_2b
    add-int v6, v2, v5

    .line 117
    invoke-static {v3, v2, v6}, Lcom/google/android/gms/internal/ads/zzijw;->zzb([BII)Z

    move-result v21

    if-eqz v21, :cond_2e

    move/from16 p3, v6

    .line 278
    new-instance v6, Ljava/lang/String;

    move/from16 v21, v10

    .line 118
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v3, v2, v5, v10}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 119
    invoke-interface {v9, v6}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    :goto_24
    move/from16 v2, p3

    :goto_25
    if-ge v2, v4, :cond_3b

    .line 120
    invoke-static {v3, v2, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v6, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v1, v6, :cond_3b

    .line 121
    array-length v2, v3

    invoke-static {v3, v5, v2, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v5, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v5, :cond_2c

    .line 122
    invoke-interface {v9, v15}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :cond_2c
    add-int v6, v2, v5

    .line 123
    invoke-static {v3, v2, v6}, Lcom/google/android/gms/internal/ads/zzijw;->zzb([BII)Z

    move-result v10

    if-eqz v10, :cond_2d

    .line 280
    new-instance v10, Ljava/lang/String;

    move/from16 p3, v6

    .line 124
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v10, v3, v2, v5, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 125
    invoke-interface {v9, v10}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    goto :goto_24

    .line 123
    :cond_2d
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 279
    invoke-direct {v1, v8}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 280
    throw v1

    .line 117
    :cond_2e
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 277
    invoke-direct {v1, v8}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 278
    throw v1

    :cond_2f
    move/from16 v21, v10

    :cond_30
    move v14, v4

    move-object v2, v7

    move-object v10, v13

    move v13, v1

    move-object v1, v3

    goto/16 :goto_3c

    :pswitch_13
    move v11, v1

    move v1, v7

    move-object v7, v9

    move v4, v15

    move/from16 v12, v31

    const/4 v6, 0x2

    move-object v9, v3

    move-object v3, v14

    if-ne v5, v6, :cond_34

    .line 126
    sget v5, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 127
    move-object v5, v9

    check-cast v5, Lcom/google/android/gms/internal/ads/zzifn;

    .line 128
    array-length v6, v3

    invoke-static {v3, v11, v6, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v6

    iget v8, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int/2addr v8, v6

    :goto_26
    if-ge v6, v8, :cond_32

    .line 129
    invoke-static {v3, v6, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v6

    iget-wide v9, v7, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    cmp-long v9, v9, v26

    if-eqz v9, :cond_31

    const/4 v9, 0x1

    goto :goto_27

    :cond_31
    const/4 v9, 0x0

    .line 130
    :goto_27
    invoke-virtual {v5, v9}, Lcom/google/android/gms/internal/ads/zzifn;->zzg(Z)V

    goto :goto_26

    :cond_32
    if-ne v6, v8, :cond_33

    goto/16 :goto_2c

    .line 276
    :cond_33
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 281
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 282
    throw v1

    :cond_34
    if-nez v5, :cond_30

    .line 131
    sget v2, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 132
    move-object v2, v9

    check-cast v2, Lcom/google/android/gms/internal/ads/zzifn;

    .line 133
    invoke-static {v3, v11, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget-wide v8, v7, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    cmp-long v6, v8, v26

    if-eqz v6, :cond_35

    const/4 v6, 0x1

    goto :goto_28

    :cond_35
    const/4 v6, 0x0

    .line 134
    :goto_28
    invoke-virtual {v2, v6}, Lcom/google/android/gms/internal/ads/zzifn;->zzg(Z)V

    :goto_29
    if-ge v5, v4, :cond_37

    .line 135
    invoke-static {v3, v5, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v6

    iget v8, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v1, v8, :cond_37

    .line 136
    invoke-static {v3, v6, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget-wide v8, v7, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    cmp-long v6, v8, v26

    if-eqz v6, :cond_36

    const/4 v6, 0x1

    goto :goto_2a

    :cond_36
    const/4 v6, 0x0

    .line 137
    :goto_2a
    invoke-virtual {v2, v6}, Lcom/google/android/gms/internal/ads/zzifn;->zzg(Z)V

    goto :goto_29

    :cond_37
    move v14, v4

    move-object v2, v7

    move-object v10, v13

    move v13, v1

    move-object v1, v3

    move v3, v5

    goto/16 :goto_3d

    :pswitch_14
    move v11, v1

    move v1, v7

    move-object v7, v9

    move v4, v15

    move/from16 v12, v31

    const/4 v6, 0x2

    move-object v9, v3

    move-object v3, v14

    if-ne v5, v6, :cond_3a

    .line 138
    sget v5, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 139
    move-object v5, v9

    check-cast v5, Lcom/google/android/gms/internal/ads/zzihd;

    .line 140
    array-length v6, v3

    invoke-static {v3, v11, v6, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v6

    iget v8, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int v9, v6, v8

    .line 141
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zzihd;->size()I

    move-result v10

    div-int/lit8 v8, v8, 0x4

    add-int/2addr v10, v8

    invoke-virtual {v5, v10}, Lcom/google/android/gms/internal/ads/zzihd;->zzj(I)V

    :goto_2b
    if-ge v6, v9, :cond_38

    .line 142
    invoke-static {v3, v6}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v8

    invoke-virtual {v5, v8}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    add-int/lit8 v6, v6, 0x4

    goto :goto_2b

    :cond_38
    if-ne v6, v9, :cond_39

    :goto_2c
    move v14, v4

    move-object v2, v7

    move-object v10, v13

    move v13, v1

    move-object v1, v3

    move v3, v6

    goto/16 :goto_3d

    .line 282
    :cond_39
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 283
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 284
    throw v1

    :cond_3a
    const/4 v2, 0x5

    if-ne v5, v2, :cond_30

    add-int/lit8 v2, v11, 0x4

    .line 143
    sget v5, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 144
    move-object v5, v9

    check-cast v5, Lcom/google/android/gms/internal/ads/zzihd;

    .line 145
    invoke-static {v3, v11}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    :goto_2d
    if-ge v2, v4, :cond_3b

    .line 146
    invoke-static {v3, v2, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v6

    iget v8, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v1, v8, :cond_3b

    .line 147
    invoke-static {v3, v6}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v2

    invoke-virtual {v5, v2}, Lcom/google/android/gms/internal/ads/zzihd;->zzi(I)V

    add-int/lit8 v2, v6, 0x4

    goto :goto_2d

    :cond_3b
    move v14, v4

    goto/16 :goto_21

    :pswitch_15
    move v11, v1

    move v1, v7

    move-object v7, v9

    move v4, v15

    move/from16 v12, v31

    const/4 v6, 0x2

    move-object v9, v3

    move-object v3, v14

    if-ne v5, v6, :cond_3e

    .line 148
    sget v5, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 149
    move-object v5, v9

    check-cast v5, Lcom/google/android/gms/internal/ads/zziia;

    .line 150
    array-length v6, v3

    invoke-static {v3, v11, v6, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v6

    iget v8, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int v9, v6, v8

    .line 151
    invoke-virtual {v5}, Lcom/google/android/gms/internal/ads/zziia;->size()I

    move-result v10

    div-int/lit8 v8, v8, 0x8

    add-int/2addr v10, v8

    invoke-virtual {v5, v10}, Lcom/google/android/gms/internal/ads/zziia;->zzi(I)V

    :goto_2e
    if-ge v6, v9, :cond_3c

    move-object v10, v13

    .line 152
    invoke-static {v3, v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v13

    invoke-virtual {v5, v13, v14}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    add-int/lit8 v6, v6, 0x8

    move-object v13, v10

    goto :goto_2e

    :cond_3c
    move-object v10, v13

    if-ne v6, v9, :cond_3d

    move v13, v1

    move-object v1, v3

    move v14, v4

    move v3, v6

    goto :goto_31

    .line 284
    :cond_3d
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 285
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 286
    throw v1

    :cond_3e
    move-object v10, v13

    const/4 v2, 0x1

    if-ne v5, v2, :cond_42

    add-int/lit8 v2, v11, 0x8

    .line 153
    sget v5, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 154
    move-object v5, v9

    check-cast v5, Lcom/google/android/gms/internal/ads/zziia;

    .line 155
    invoke-static {v3, v11}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    :goto_2f
    if-ge v2, v4, :cond_3f

    .line 156
    invoke-static {v3, v2, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v6

    iget v8, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v1, v8, :cond_3f

    .line 157
    invoke-static {v3, v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    add-int/lit8 v2, v6, 0x8

    goto :goto_2f

    :pswitch_16
    move v11, v1

    move v1, v7

    move-object v7, v9

    move-object v10, v13

    move v4, v15

    move/from16 v12, v31

    const/4 v6, 0x2

    move-object v9, v3

    move-object v3, v14

    if-ne v5, v6, :cond_41

    .line 158
    invoke-static {v3, v11, v9, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzn([BILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    :cond_3f
    move v13, v1

    :cond_40
    move-object v1, v3

    move v14, v4

    :goto_30
    move v3, v2

    :goto_31
    move-object v2, v7

    goto/16 :goto_3d

    :cond_41
    if-nez v5, :cond_42

    move-object v2, v3

    move-object v6, v7

    move-object v5, v9

    move v3, v11

    .line 159
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzm(I[BIILcom/google/android/gms/internal/ads/zziho;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    move v13, v1

    move-object v1, v2

    move v14, v4

    move v3, v5

    move-object v2, v6

    goto/16 :goto_3d

    :cond_42
    move v13, v1

    goto/16 :goto_3b

    :pswitch_17
    move v11, v1

    move-object v10, v13

    move v4, v15

    move/from16 v12, v31

    const/4 v6, 0x2

    move v13, v7

    move-object v7, v9

    move-object v9, v3

    move-object v3, v14

    if-ne v5, v6, :cond_45

    .line 160
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 161
    move-object v1, v9

    check-cast v1, Lcom/google/android/gms/internal/ads/zziia;

    .line 162
    array-length v5, v3

    invoke-static {v3, v11, v5, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v6, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int/2addr v6, v5

    :goto_32
    if-ge v5, v6, :cond_43

    .line 163
    invoke-static {v3, v5, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget-wide v8, v7, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 164
    invoke-virtual {v1, v8, v9}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    goto :goto_32

    :cond_43
    if-ne v5, v6, :cond_44

    goto/16 :goto_37

    .line 286
    :cond_44
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 287
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 288
    throw v1

    :cond_45
    if-nez v5, :cond_4f

    .line 165
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 166
    move-object v1, v9

    check-cast v1, Lcom/google/android/gms/internal/ads/zziia;

    .line 167
    invoke-static {v3, v11, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget-wide v5, v7, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 168
    invoke-virtual {v1, v5, v6}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    :goto_33
    if-ge v2, v4, :cond_40

    .line 169
    invoke-static {v3, v2, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v6, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v13, v6, :cond_40

    .line 170
    invoke-static {v3, v5, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget-wide v5, v7, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 171
    invoke-virtual {v1, v5, v6}, Lcom/google/android/gms/internal/ads/zziia;->zzd(J)V

    goto :goto_33

    :pswitch_18
    move v11, v1

    move-object v10, v13

    move v4, v15

    move/from16 v12, v31

    const/4 v6, 0x2

    move v13, v7

    move-object v7, v9

    move-object v9, v3

    move-object v3, v14

    if-ne v5, v6, :cond_48

    .line 172
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 173
    move-object v1, v9

    check-cast v1, Lcom/google/android/gms/internal/ads/zzigt;

    .line 174
    array-length v5, v3

    invoke-static {v3, v11, v5, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v6, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int v8, v5, v6

    .line 175
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzigt;->size()I

    move-result v9

    div-int/lit8 v6, v6, 0x4

    add-int/2addr v9, v6

    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzigt;->zzi(I)V

    :goto_34
    if-ge v5, v8, :cond_46

    .line 176
    invoke-static {v3, v5}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 177
    invoke-virtual {v1, v6}, Lcom/google/android/gms/internal/ads/zzigt;->zzg(F)V

    add-int/lit8 v5, v5, 0x4

    goto :goto_34

    :cond_46
    if-ne v5, v8, :cond_47

    goto/16 :goto_37

    .line 5
    :cond_47
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 289
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 290
    throw v1

    :cond_48
    const/4 v1, 0x5

    if-ne v5, v1, :cond_4f

    add-int/lit8 v1, v11, 0x4

    .line 178
    sget v2, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 179
    move-object v2, v9

    check-cast v2, Lcom/google/android/gms/internal/ads/zzigt;

    .line 180
    invoke-static {v3, v11}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 181
    invoke-virtual {v2, v5}, Lcom/google/android/gms/internal/ads/zzigt;->zzg(F)V

    :goto_35
    if-ge v1, v4, :cond_4c

    .line 182
    invoke-static {v3, v1, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v6, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v13, v6, :cond_4c

    .line 183
    invoke-static {v3, v5}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 184
    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/ads/zzigt;->zzg(F)V

    add-int/lit8 v1, v5, 0x4

    goto :goto_35

    :pswitch_19
    move v11, v1

    move-object v10, v13

    move v4, v15

    move/from16 v12, v31

    const/4 v6, 0x2

    move v13, v7

    move-object v7, v9

    move-object v9, v3

    move-object v3, v14

    if-ne v5, v6, :cond_4b

    .line 185
    sget v1, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 186
    move-object v1, v9

    check-cast v1, Lcom/google/android/gms/internal/ads/zzigj;

    .line 187
    array-length v5, v3

    invoke-static {v3, v11, v5, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v6, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int v8, v5, v6

    .line 188
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzigj;->size()I

    move-result v9

    div-int/lit8 v6, v6, 0x8

    add-int/2addr v9, v6

    invoke-virtual {v1, v9}, Lcom/google/android/gms/internal/ads/zzigj;->zzi(I)V

    :goto_36
    if-ge v5, v8, :cond_49

    .line 189
    invoke-static {v3, v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v14

    .line 190
    invoke-virtual {v1, v14, v15}, Lcom/google/android/gms/internal/ads/zzigj;->zzg(D)V

    add-int/lit8 v5, v5, 0x8

    goto :goto_36

    :cond_49
    if-ne v5, v8, :cond_4a

    :goto_37
    move-object v1, v3

    move v14, v4

    move v3, v5

    goto/16 :goto_31

    .line 307
    :cond_4a
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 291
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 292
    throw v1

    :cond_4b
    const/4 v1, 0x1

    if-ne v5, v1, :cond_4f

    add-int/lit8 v1, v11, 0x8

    .line 191
    sget v2, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 192
    move-object v2, v9

    check-cast v2, Lcom/google/android/gms/internal/ads/zzigj;

    .line 193
    invoke-static {v3, v11}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v5

    .line 194
    invoke-virtual {v2, v5, v6}, Lcom/google/android/gms/internal/ads/zzigj;->zzg(D)V

    :goto_38
    if-ge v1, v4, :cond_4c

    .line 195
    invoke-static {v3, v1, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v6, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v13, v6, :cond_4c

    .line 196
    invoke-static {v3, v5}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v8

    .line 197
    invoke-virtual {v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzigj;->zzg(D)V

    add-int/lit8 v1, v5, 0x8

    goto :goto_38

    :cond_4c
    move-object v2, v3

    move v3, v1

    move-object v1, v2

    move v14, v4

    goto/16 :goto_31

    :goto_39
    if-ge v7, v4, :cond_4e

    move-object/from16 v2, p2

    .line 63
    invoke-static {v2, v7, v6}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v3

    iget v8, v6, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-ne v13, v8, :cond_4d

    .line 64
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzj(Lcom/google/android/gms/internal/ads/zziiz;[BIIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v7

    move-object v3, v1

    move-object v1, v2

    move v14, v4

    move-object v2, v6

    iget-object v4, v2, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    .line 65
    invoke-interface {v9, v4}, Lcom/google/android/gms/internal/ads/zziho;->add(Ljava/lang/Object;)Z

    move-object v1, v3

    move v4, v14

    goto :goto_39

    :cond_4d
    move-object v1, v2

    goto :goto_3a

    :cond_4e
    move-object/from16 v1, p2

    :goto_3a
    move v14, v4

    move-object v2, v6

    move v3, v7

    goto :goto_3d

    :cond_4f
    :goto_3b
    move-object v1, v3

    move v14, v4

    move-object v2, v7

    :goto_3c
    move v3, v11

    :goto_3d
    if-eq v3, v11, :cond_50

    move-object v7, v1

    move-object v1, v10

    move v5, v12

    move v6, v13

    move v8, v14

    move/from16 v14, v19

    move/from16 v15, v20

    move/from16 v4, v21

    move-object v10, v2

    move-object/from16 v2, p1

    goto/16 :goto_0

    :cond_50
    move/from16 v7, p5

    move-object v11, v2

    move-object v9, v10

    move/from16 v31, v12

    move/from16 v14, v19

    move/from16 v15, v20

    move/from16 v12, v21

    move-object/from16 v10, p1

    goto/16 :goto_4f

    :cond_51
    move v11, v1

    move-object v10, v13

    move-object v1, v14

    move v14, v15

    move-object/from16 v15, v29

    move v13, v7

    move-object v7, v9

    const/16 v9, 0x32

    if-ne v6, v9, :cond_5c

    const/4 v9, 0x2

    if-ne v5, v9, :cond_5b

    .line 198
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object v4

    move-object v9, v10

    move-object/from16 v10, p1

    .line 199
    invoke-virtual {v9, v10, v2, v3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    .line 200
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zziie;->zza(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_52

    .line 201
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziid;->zza()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v6

    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zziid;->zzc()Lcom/google/android/gms/internal/ads/zziid;

    move-result-object v6

    .line 202
    invoke-static {v6, v5}, Lcom/google/android/gms/internal/ads/zziie;->zzb(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    invoke-virtual {v9, v10, v2, v3, v6}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move-object v5, v6

    .line 204
    :cond_52
    check-cast v4, Lcom/google/android/gms/internal/ads/zziic;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zziic;->zze()Lcom/google/android/gms/internal/ads/zziib;

    move-result-object v8

    .line 205
    move-object v15, v5

    check-cast v15, Lcom/google/android/gms/internal/ads/zziid;

    .line 206
    invoke-static {v1, v11, v14, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    iget v3, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    add-int/2addr v3, v2

    iget-object v4, v8, Lcom/google/android/gms/internal/ads/zziib;->zzb:Ljava/lang/Object;

    iget-object v5, v8, Lcom/google/android/gms/internal/ads/zziib;->zzd:Ljava/lang/Object;

    move-object v6, v5

    :goto_3e
    if-ge v2, v3, :cond_58

    move/from16 p3, v3

    add-int/lit8 v3, v2, 0x1

    .line 207
    aget-byte v2, v1, v2

    if-gez v2, :cond_53

    .line 208
    invoke-static {v2, v1, v3, v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzb(I[BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v3

    iget v2, v7, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    :cond_53
    ushr-int/lit8 v1, v2, 0x3

    move/from16 v22, v3

    and-int/lit8 v3, v2, 0x7

    move-object/from16 v23, v4

    const/4 v4, 0x1

    if-eq v1, v4, :cond_56

    const/4 v4, 0x2

    if-eq v1, v4, :cond_54

    move-object v1, v5

    move v5, v2

    move/from16 v2, v22

    move-object/from16 v22, v1

    move-object/from16 v1, p2

    move-object v4, v7

    move v3, v14

    move-object/from16 v7, v23

    move/from16 v14, p3

    goto/16 :goto_3f

    .line 214
    :cond_54
    iget-object v4, v8, Lcom/google/android/gms/internal/ads/zziib;->zzc:Lcom/google/android/gms/internal/ads/zzijx;

    .line 209
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzijx;->zzb()I

    move-result v1

    if-ne v3, v1, :cond_55

    move-object v1, v5

    .line 210
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    move-object v6, v7

    move v3, v14

    move/from16 v2, v22

    move-object/from16 v7, v23

    move/from16 v14, p3

    move-object/from16 v22, v1

    move-object/from16 v1, p2

    .line 211
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zziil;->zzR([BIILcom/google/android/gms/internal/ads/zzijx;Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    move-object v1, v6

    iget-object v6, v1, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    move-object v4, v7

    move v3, v14

    move-object/from16 v5, v22

    move/from16 v14, p4

    move-object v7, v1

    move-object/from16 v1, p2

    goto :goto_3e

    :cond_55
    move/from16 v14, p3

    move-object v1, v7

    move/from16 v4, v22

    move-object/from16 v7, v23

    move-object/from16 v22, v5

    move/from16 v3, p4

    move v5, v2

    move v2, v4

    move-object v4, v1

    move-object/from16 v1, p2

    goto :goto_3f

    :cond_56
    move-object v1, v5

    move v5, v2

    move/from16 v2, v22

    move-object/from16 v22, v1

    move/from16 v14, p3

    move-object v1, v7

    move-object/from16 v7, v23

    iget-object v4, v8, Lcom/google/android/gms/internal/ads/zziib;->zza:Lcom/google/android/gms/internal/ads/zzijx;

    .line 212
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzijx;->zzb()I

    move-result v1

    if-ne v3, v1, :cond_57

    const/4 v5, 0x0

    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object v7, v6

    move-object/from16 v6, p6

    .line 213
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zziil;->zzR([BIILcom/google/android/gms/internal/ads/zzijx;Ljava/lang/Class;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    move-object v4, v6

    iget-object v5, v4, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    move v6, v14

    move v14, v3

    move v3, v6

    move-object v6, v7

    goto :goto_40

    :cond_57
    move-object/from16 v1, p2

    move/from16 v3, p4

    move-object/from16 v4, p6

    .line 214
    :goto_3f
    invoke-static {v5, v1, v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzifm;->zzq(I[BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    move v5, v14

    move v14, v3

    move v3, v5

    move-object v5, v7

    :goto_40
    move-object v7, v4

    move-object v4, v5

    move-object/from16 v5, v22

    goto/16 :goto_3e

    :cond_58
    move/from16 v34, v14

    move v14, v3

    move/from16 v3, v34

    move-object/from16 v34, v7

    move-object v7, v4

    move-object/from16 v4, v34

    if-ne v2, v14, :cond_5a

    .line 215
    invoke-interface {v15, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eq v14, v11, :cond_59

    move-object v7, v1

    move v8, v3

    move-object v1, v9

    move-object v2, v10

    move v5, v12

    move v6, v13

    move v3, v14

    move/from16 v14, v19

    move/from16 v15, v20

    move-object v10, v4

    goto/16 :goto_b

    :cond_59
    move/from16 v7, p5

    move-object v11, v4

    move/from16 v31, v12

    move v3, v14

    move/from16 v14, v19

    move/from16 v15, v20

    move/from16 v12, v21

    goto/16 :goto_4f

    .line 213
    :cond_5a
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    move-object/from16 v14, v28

    .line 293
    invoke-direct {v1, v14}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 294
    throw v1

    :cond_5b
    move-object v4, v7

    move-object v9, v10

    move v3, v14

    move-object/from16 v14, v28

    move-object/from16 v10, p1

    :goto_41
    move/from16 v7, p5

    move v3, v11

    move/from16 v31, v12

    move-object/from16 v28, v14

    move/from16 v14, v19

    move/from16 v15, v20

    move/from16 v12, v21

    move-object v11, v4

    goto/16 :goto_4f

    :cond_5c
    move-object v9, v10

    move-object/from16 v14, v28

    move-object/from16 v10, p1

    add-int/lit8 v7, v12, 0x2

    .line 216
    aget v7, v22, v7

    const v17, 0xfffff

    and-int v7, v7, v17

    move/from16 v22, v6

    int-to-long v6, v7

    packed-switch v22, :pswitch_data_2

    :goto_42
    move v4, v11

    move/from16 v31, v12

    move-object/from16 v28, v14

    move/from16 v12, v21

    move-object/from16 v11, p6

    goto/16 :goto_4d

    :pswitch_1a
    const/4 v1, 0x3

    if-ne v5, v1, :cond_5d

    and-int/lit8 v1, v13, -0x8

    or-int/lit8 v6, v1, 0x4

    move/from16 v8, v21

    .line 217
    invoke-direct {v0, v10, v8, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzv(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v1

    .line 218
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v7, p6

    move v4, v11

    .line 219
    invoke-static/range {v1 .. v7}, Lcom/google/android/gms/internal/ads/zzifm;->zzl(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;[BIIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    move-object v11, v3

    move-object v3, v1

    move-object v1, v11

    move v11, v4

    move-object v4, v7

    .line 220
    invoke-direct {v0, v10, v8, v12, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzw(Ljava/lang/Object;IILjava/lang/Object;)V

    move v3, v11

    move-object v11, v4

    move v4, v3

    move v3, v2

    move/from16 v31, v12

    move-object/from16 v28, v14

    goto/16 :goto_47

    :cond_5d
    move-object/from16 v1, p2

    goto :goto_42

    :pswitch_1b
    move-object/from16 v4, p6

    move/from16 v8, v21

    if-nez v5, :cond_5e

    .line 221
    invoke-static {v1, v11, v4}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    move-object/from16 v28, v14

    iget-wide v14, v4, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 222
    sget v21, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    const/16 v30, 0x1

    ushr-long v21, v14, v30

    and-long v14, v14, v23

    neg-long v14, v14

    xor-long v14, v21, v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-virtual {v9, v10, v2, v3, v14}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 223
    invoke-virtual {v9, v10, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_44

    :cond_5e
    move-object/from16 v28, v14

    goto/16 :goto_45

    :pswitch_1c
    move-object/from16 v4, p6

    move-object/from16 v28, v14

    move/from16 v8, v21

    if-nez v5, :cond_61

    .line 224
    invoke-static {v1, v11, v4}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v14, v4, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 225
    sget v15, Lcom/google/android/gms/internal/ads/zzigb;->zze:I

    ushr-int/lit8 v15, v14, 0x1

    const/16 v30, 0x1

    and-int/lit8 v14, v14, 0x1

    neg-int v14, v14

    xor-int/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v9, v10, v2, v3, v14}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 226
    invoke-virtual {v9, v10, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_44

    :pswitch_1d
    move-object/from16 v4, p6

    move-object/from16 v28, v14

    move/from16 v8, v21

    if-nez v5, :cond_61

    .line 227
    invoke-static {v1, v11, v4}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v14, v4, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 228
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzs(I)Lcom/google/android/gms/internal/ads/zzihi;

    move-result-object v15

    if-eqz v15, :cond_60

    .line 229
    invoke-interface {v15, v14}, Lcom/google/android/gms/internal/ads/zzihi;->zza(I)Z

    move-result v15

    if-eqz v15, :cond_5f

    goto :goto_43

    .line 232
    :cond_5f
    invoke-static {v10}, Lcom/google/android/gms/internal/ads/zziil;->zzh(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v2

    int-to-long v6, v14

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v13, v3}, Lcom/google/android/gms/internal/ads/zzijl;->zzk(ILjava/lang/Object;)V

    goto :goto_44

    .line 230
    :cond_60
    :goto_43
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v9, v10, v2, v3, v14}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 231
    invoke-virtual {v9, v10, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_44

    :pswitch_1e
    move-object/from16 v4, p6

    move-object/from16 v28, v14

    move/from16 v8, v21

    const/4 v14, 0x2

    if-ne v5, v14, :cond_61

    .line 233
    invoke-static {v1, v11, v4}, Lcom/google/android/gms/internal/ads/zzifm;->zzh([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget-object v14, v4, Lcom/google/android/gms/internal/ads/zzifl;->zzc:Ljava/lang/Object;

    .line 234
    invoke-virtual {v9, v10, v2, v3, v14}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 235
    invoke-virtual {v9, v10, v6, v7, v8}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_44
    move v3, v11

    move-object v11, v4

    move v4, v3

    move v3, v5

    goto :goto_46

    :cond_61
    :goto_45
    move/from16 v31, v11

    move-object v11, v4

    move/from16 v4, v31

    goto :goto_48

    :pswitch_1f
    move-object/from16 v4, p6

    move-object/from16 v28, v14

    move/from16 v8, v21

    const/4 v14, 0x2

    if-ne v5, v14, :cond_62

    .line 236
    invoke-direct {v0, v10, v8, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzv(Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v1

    .line 237
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    move-object/from16 v3, p2

    move/from16 v5, p4

    move-object v6, v4

    move v4, v11

    .line 238
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzk(Ljava/lang/Object;Lcom/google/android/gms/internal/ads/zziiz;[BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v2

    move-object v11, v3

    move-object v3, v1

    move-object v1, v11

    move-object v11, v6

    .line 239
    invoke-direct {v0, v10, v8, v12, v3}, Lcom/google/android/gms/internal/ads/zziil;->zzw(Ljava/lang/Object;IILjava/lang/Object;)V

    move v3, v2

    :goto_46
    move/from16 v31, v12

    :goto_47
    move v12, v8

    goto/16 :goto_4e

    :cond_62
    move/from16 v34, v11

    move-object v11, v4

    move/from16 v4, v34

    :goto_48
    move/from16 v31, v12

    move v12, v8

    goto/16 :goto_4d

    :pswitch_20
    move/from16 p3, v4

    move v4, v11

    move/from16 v31, v12

    move-object/from16 v28, v14

    move/from16 v12, v21

    const/4 v14, 0x2

    move-object/from16 v11, p6

    if-ne v5, v14, :cond_67

    .line 240
    array-length v5, v1

    invoke-static {v1, v4, v5, v11}, Lcom/google/android/gms/internal/ads/zzifm;->zzc([BIILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v14, v11, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    if-nez v14, :cond_63

    .line 241
    invoke-virtual {v9, v10, v2, v3, v15}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_4a

    :cond_63
    add-int v15, v5, v14

    const/high16 v21, 0x20000000

    and-int v21, p3, v21

    if-eqz v21, :cond_65

    .line 242
    invoke-static {v1, v5, v15}, Lcom/google/android/gms/internal/ads/zzijw;->zzb([BII)Z

    move-result v21

    if-eqz v21, :cond_64

    goto :goto_49

    :cond_64
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 295
    invoke-direct {v1, v8}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 296
    throw v1

    :cond_65
    :goto_49
    new-instance v8, Ljava/lang/String;

    move/from16 p3, v15

    .line 243
    sget-object v15, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v1, v5, v14, v15}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 244
    invoke-virtual {v9, v10, v2, v3, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    move/from16 v5, p3

    .line 245
    :goto_4a
    invoke-virtual {v9, v10, v6, v7, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_4c

    :pswitch_21
    move v4, v11

    move/from16 v31, v12

    move-object/from16 v28, v14

    move/from16 v12, v21

    move-object/from16 v11, p6

    if-nez v5, :cond_67

    .line 246
    invoke-static {v1, v4, v11}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget-wide v14, v11, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    cmp-long v8, v14, v26

    if-eqz v8, :cond_66

    const/16 v30, 0x1

    goto :goto_4b

    :cond_66
    const/16 v30, 0x0

    .line 247
    :goto_4b
    invoke-static/range {v30 .. v30}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v9, v10, v2, v3, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 248
    invoke-virtual {v9, v10, v6, v7, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_4c

    :pswitch_22
    move v4, v11

    move/from16 v31, v12

    move-object/from16 v28, v14

    move/from16 v12, v21

    const/4 v8, 0x5

    move-object/from16 v11, p6

    if-ne v5, v8, :cond_67

    add-int/lit8 v5, v4, 0x4

    .line 249
    invoke-static {v1, v4}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v9, v10, v2, v3, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 250
    invoke-virtual {v9, v10, v6, v7, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_4c

    :pswitch_23
    move v4, v11

    move/from16 v31, v12

    move-object/from16 v28, v14

    move/from16 v12, v21

    const/4 v8, 0x1

    move-object/from16 v11, p6

    if-ne v5, v8, :cond_67

    add-int/lit8 v5, v4, 0x8

    .line 251
    invoke-static {v1, v4}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v9, v10, v2, v3, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 252
    invoke-virtual {v9, v10, v6, v7, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto/16 :goto_4c

    :pswitch_24
    move v4, v11

    move/from16 v31, v12

    move-object/from16 v28, v14

    move/from16 v12, v21

    move-object/from16 v11, p6

    if-nez v5, :cond_67

    .line 253
    invoke-static {v1, v4, v11}, Lcom/google/android/gms/internal/ads/zzifm;->zza([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget v8, v11, Lcom/google/android/gms/internal/ads/zzifl;->zza:I

    .line 254
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v9, v10, v2, v3, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 255
    invoke-virtual {v9, v10, v6, v7, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_4c

    :pswitch_25
    move v4, v11

    move/from16 v31, v12

    move-object/from16 v28, v14

    move/from16 v12, v21

    move-object/from16 v11, p6

    if-nez v5, :cond_67

    .line 256
    invoke-static {v1, v4, v11}, Lcom/google/android/gms/internal/ads/zzifm;->zzd([BILcom/google/android/gms/internal/ads/zzifl;)I

    move-result v5

    iget-wide v14, v11, Lcom/google/android/gms/internal/ads/zzifl;->zzb:J

    .line 257
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v9, v10, v2, v3, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 258
    invoke-virtual {v9, v10, v6, v7, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_4c

    :pswitch_26
    move v4, v11

    move/from16 v31, v12

    move-object/from16 v28, v14

    move/from16 v12, v21

    const/4 v8, 0x5

    move-object/from16 v11, p6

    if-ne v5, v8, :cond_67

    add-int/lit8 v5, v4, 0x4

    .line 259
    invoke-static {v1, v4}, Lcom/google/android/gms/internal/ads/zzifm;->zze([BI)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 260
    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-virtual {v9, v10, v2, v3, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 261
    invoke-virtual {v9, v10, v6, v7, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    goto :goto_4c

    :pswitch_27
    move v4, v11

    move/from16 v31, v12

    move-object/from16 v28, v14

    move/from16 v12, v21

    const/4 v8, 0x1

    move-object/from16 v11, p6

    if-ne v5, v8, :cond_67

    add-int/lit8 v5, v4, 0x8

    .line 262
    invoke-static {v1, v4}, Lcom/google/android/gms/internal/ads/zzifm;->zzf([BI)J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v14

    .line 263
    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v9, v10, v2, v3, v8}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 264
    invoke-virtual {v9, v10, v6, v7, v12}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :goto_4c
    move v3, v5

    goto :goto_4e

    :cond_67
    :goto_4d
    move v3, v4

    :goto_4e
    if-eq v3, v4, :cond_68

    move/from16 v8, p4

    move-object v7, v1

    move-object v1, v9

    move-object v2, v10

    move-object v10, v11

    move v4, v12

    move v6, v13

    move/from16 v14, v19

    move/from16 v15, v20

    move/from16 v5, v31

    goto/16 :goto_0

    :cond_68
    move/from16 v7, p5

    move/from16 v14, v19

    move/from16 v15, v20

    :goto_4f
    if-ne v13, v7, :cond_69

    if-eqz v7, :cond_69

    move/from16 v8, p4

    move v6, v3

    const v1, 0xfffff

    goto/16 :goto_52

    .line 305
    :cond_69
    iget-boolean v2, v0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v2, :cond_6b

    iget-object v2, v11, Lcom/google/android/gms/internal/ads/zzifl;->zzd:Lcom/google/android/gms/internal/ads/zzigm;

    .line 265
    sget v4, Lcom/google/android/gms/internal/ads/zzigm;->zzb:I

    .line 266
    sget v4, Lcom/google/android/gms/internal/ads/zzifk;->zza:I

    sget-object v4, Lcom/google/android/gms/internal/ads/zzigm;->zza:Lcom/google/android/gms/internal/ads/zzigm;

    if-eq v2, v4, :cond_6b

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zziil;->zzg:Lcom/google/android/gms/internal/ads/zziii;

    .line 267
    sget v5, Lcom/google/android/gms/internal/ads/zzifm;->zza:I

    .line 268
    invoke-virtual {v2, v4, v12}, Lcom/google/android/gms/internal/ads/zzigm;->zzd(Lcom/google/android/gms/internal/ads/zziii;I)Lcom/google/android/gms/internal/ads/zziha;

    move-result-object v2

    if-nez v2, :cond_6a

    .line 269
    invoke-static {v10}, Lcom/google/android/gms/internal/ads/zziil;->zzh(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v5

    move/from16 v4, p4

    move-object v2, v1

    move-object v6, v11

    move v1, v13

    .line 270
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzp(I[BIILcom/google/android/gms/internal/ads/zzijl;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v3

    move/from16 v8, p4

    goto :goto_50

    .line 306
    :cond_6a
    move-object v1, v10

    check-cast v1, Lcom/google/android/gms/internal/ads/zzigy;

    .line 307
    throw v16

    :cond_6b
    move v1, v13

    .line 271
    invoke-static {v10}, Lcom/google/android/gms/internal/ads/zziil;->zzh(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzijl;

    move-result-object v5

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v6, p6

    .line 272
    invoke-static/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzifm;->zzp(I[BIILcom/google/android/gms/internal/ads/zzijl;Lcom/google/android/gms/internal/ads/zzifl;)I

    move-result v3

    move v8, v4

    :goto_50
    move-object/from16 v7, p2

    move v6, v1

    move-object v1, v9

    move-object v2, v10

    move v4, v12

    move/from16 v5, v31

    :goto_51
    move-object/from16 v10, p6

    goto/16 :goto_0

    :cond_6c
    move/from16 v7, p5

    move-object v9, v1

    move-object v10, v2

    move-object/from16 v28, v11

    move/from16 v19, v14

    move/from16 v20, v15

    move v13, v6

    const v1, 0xfffff

    move v6, v3

    :goto_52
    if-eq v14, v1, :cond_6d

    int-to-long v1, v14

    .line 297
    invoke-virtual {v9, v10, v1, v2, v15}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    :cond_6d
    iget v1, v0, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    move v9, v1

    move-object/from16 v3, v16

    :goto_53
    iget v1, v0, Lcom/google/android/gms/internal/ads/zziil;->zzl:I

    if-ge v9, v1, :cond_6e

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zziil;->zzm:Lcom/google/android/gms/internal/ads/zzijk;

    .line 298
    aget v2, v1, v9

    move-object/from16 v5, p1

    move-object v1, v10

    .line 299
    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/ads/zziil;->zzx(Ljava/lang/Object;ILjava/lang/Object;Lcom/google/android/gms/internal/ads/zzijk;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/google/android/gms/internal/ads/zzijl;

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    goto :goto_53

    :cond_6e
    if-eqz v3, :cond_6f

    .line 300
    move-object v0, v3

    check-cast v0, Lcom/google/android/gms/internal/ads/zzijl;

    .line 301
    move-object/from16 v0, p1

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    iput-object v3, v0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    :cond_6f
    if-nez v7, :cond_71

    if-ne v6, v8, :cond_70

    goto :goto_54

    :cond_70
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    move-object/from16 v14, v28

    .line 302
    invoke-direct {v0, v14}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 303
    throw v0

    :cond_71
    move-object/from16 v14, v28

    if-gt v6, v8, :cond_72

    if-ne v13, v7, :cond_72

    :goto_54
    return v6

    :cond_72
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    .line 304
    invoke-direct {v0, v14}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 305
    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_9
        :pswitch_2
        :pswitch_7
        :pswitch_8
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x12
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_16
        :pswitch_f
        :pswitch_14
        :pswitch_15
        :pswitch_e
        :pswitch_d
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_16
        :pswitch_f
        :pswitch_14
        :pswitch_15
        :pswitch_e
        :pswitch_d
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x33
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_24
        :pswitch_1d
        :pswitch_22
        :pswitch_23
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
    .end packed-switch
.end method

.method public final zzj(Ljava/lang/Object;[BIILcom/google/android/gms/internal/ads/zzifl;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p5

    .line 1
    invoke-virtual/range {v0 .. v6}, Lcom/google/android/gms/internal/ads/zziil;->zzi(Ljava/lang/Object;[BIIILcom/google/android/gms/internal/ads/zzifl;)I

    return-void
.end method

.method public final zzk(Ljava/lang/Object;)V
    .locals 7

    .line 1
    invoke-static {p1}, Lcom/google/android/gms/internal/ads/zziil;->zzD(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    instance-of v0, p1, Lcom/google/android/gms/internal/ads/zzihc;

    if-eqz v0, :cond_1

    .line 2
    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbq()V

    .line 4
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzbb()V

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzihc;->zzaY()V

    :cond_1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    const/4 v1, 0x0

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_5

    .line 6
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v2

    const v3, 0xfffff

    and-int/2addr v3, v2

    ushr-int/lit8 v2, v2, 0x14

    and-int/lit16 v2, v2, 0xff

    int-to-long v3, v3

    const/16 v5, 0x9

    if-eq v2, v5, :cond_3

    const/16 v5, 0x3c

    if-eq v2, v5, :cond_2

    const/16 v5, 0x44

    if-eq v2, v5, :cond_2

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    .line 11
    :pswitch_0
    sget-object v2, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    .line 12
    invoke-virtual {v2, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 13
    move-object v6, v5

    check-cast v6, Lcom/google/android/gms/internal/ads/zziid;

    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zziid;->zzd()V

    .line 14
    invoke-virtual {v2, p1, v3, v4, v5}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    goto :goto_1

    .line 7
    :pswitch_1
    invoke-static {p1, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zziho;

    .line 8
    invoke-interface {v2}, Lcom/google/android/gms/internal/ads/zziho;->zzb()V

    goto :goto_1

    .line 9
    :cond_2
    aget v2, v0, v1

    .line 10
    invoke-direct {p0, p1, v2, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 11
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    sget-object v5, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/google/android/gms/internal/ads/zziiz;->zzk(Ljava/lang/Object;)V

    goto :goto_1

    .line 15
    :cond_3
    :pswitch_2
    invoke-direct {p0, p1, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzJ(Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 16
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v2

    sget-object v5, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    invoke-virtual {v5, p1, v3, v4}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/google/android/gms/internal/ads/zziiz;->zzk(Ljava/lang/Object;)V

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x3

    goto :goto_0

    .line 17
    :cond_5
    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/internal/ads/zzihc;

    iget-object v0, v0, Lcom/google/android/gms/internal/ads/zzihc;->zzt:Lcom/google/android/gms/internal/ads/zzijl;

    .line 18
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzijl;->zzd()V

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz v0, :cond_6

    .line 19
    check-cast p1, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    .line 20
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzigr;->zzb()V

    :cond_6
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x11
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final zzl(Ljava/lang/Object;)Z
    .locals 14

    const/4 v0, 0x0

    const v1, 0xfffff

    move v2, v0

    move v4, v2

    move v3, v1

    .line 1
    :goto_0
    iget v5, p0, Lcom/google/android/gms/internal/ads/zziil;->zzk:I

    const/4 v6, 0x1

    if-ge v2, v5, :cond_c

    iget-object v5, p0, Lcom/google/android/gms/internal/ads/zziil;->zzj:[I

    aget v9, v5, v2

    .line 2
    invoke-direct {p0, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzA(I)I

    move-result v5

    iget-object v13, p0, Lcom/google/android/gms/internal/ads/zziil;->zzc:[I

    add-int/lit8 v7, v9, 0x2

    .line 3
    aget v7, v13, v7

    and-int v8, v7, v1

    ushr-int/lit8 v7, v7, 0x14

    shl-int v12, v6, v7

    if-eq v8, v3, :cond_1

    if-eq v8, v1, :cond_0

    int-to-long v3, v8

    sget-object v6, Lcom/google/android/gms/internal/ads/zziil;->zzb:Lsun/misc/Unsafe;

    .line 4
    invoke-virtual {v6, p1, v3, v4}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    move-result v4

    :cond_0
    move v11, v4

    move v10, v8

    goto :goto_1

    :cond_1
    move v10, v3

    move v11, v4

    :goto_1
    const/high16 v3, 0x10000000

    and-int/2addr v3, v5

    move-object v7, p0

    move-object v8, p1

    if-eqz v3, :cond_3

    .line 5
    invoke-direct/range {v7 .. v12}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    return v0

    :cond_3
    :goto_2
    ushr-int/lit8 p1, v5, 0x14

    and-int/lit16 p1, p1, 0xff

    const/16 v3, 0x9

    if-eq p1, v3, :cond_a

    const/16 v3, 0x11

    if-eq p1, v3, :cond_a

    const/16 v3, 0x1b

    if-eq p1, v3, :cond_8

    const/16 v3, 0x3c

    if-eq p1, v3, :cond_7

    const/16 v3, 0x44

    if-eq p1, v3, :cond_7

    const/16 v3, 0x31

    if-eq p1, v3, :cond_8

    const/16 v3, 0x32

    if-eq p1, v3, :cond_4

    goto/16 :goto_4

    :cond_4
    and-int p1, v5, v1

    int-to-long v3, p1

    .line 12
    invoke-static {v8, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    .line 13
    check-cast p1, Lcom/google/android/gms/internal/ads/zziid;

    .line 14
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    .line 15
    invoke-direct {p0, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzr(I)Ljava/lang/Object;

    move-result-object v3

    .line 16
    check-cast v3, Lcom/google/android/gms/internal/ads/zziic;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zziic;->zze()Lcom/google/android/gms/internal/ads/zziib;

    move-result-object v3

    iget-object v3, v3, Lcom/google/android/gms/internal/ads/zziib;->zzc:Lcom/google/android/gms/internal/ads/zzijx;

    .line 17
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzijx;->zza()Lcom/google/android/gms/internal/ads/zzijy;

    move-result-object v3

    sget-object v4, Lcom/google/android/gms/internal/ads/zzijy;->zzi:Lcom/google/android/gms/internal/ads/zzijy;

    if-ne v3, v4, :cond_b

    .line 18
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v3, 0x0

    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_6

    .line 19
    invoke-static {}, Lcom/google/android/gms/internal/ads/zziis;->zza()Lcom/google/android/gms/internal/ads/zziis;

    move-result-object v3

    move-object v5, v4

    check-cast v5, Lcom/google/android/gms/internal/ads/zzihc;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/google/android/gms/internal/ads/zziis;->zzb(Ljava/lang/Class;)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v3

    .line 20
    :cond_6
    invoke-interface {v3, v4}, Lcom/google/android/gms/internal/ads/zziiz;->zzl(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    return v0

    .line 21
    :cond_7
    aget p1, v13, v9

    .line 22
    invoke-direct {p0, v8, p1, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzL(Ljava/lang/Object;II)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 23
    invoke-direct {p0, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object p1

    invoke-static {v8, v5, p1}, Lcom/google/android/gms/internal/ads/zziil;->zzy(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zziiz;)Z

    move-result p1

    if-nez p1, :cond_b

    return v0

    :cond_8
    and-int p1, v5, v1

    int-to-long v3, p1

    .line 6
    invoke-static {v8, v3, v4}, Lcom/google/android/gms/internal/ads/zzijr;->zzl(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 7
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    .line 8
    invoke-direct {p0, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object v3

    move v4, v0

    .line 9
    :goto_3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_b

    .line 10
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 11
    invoke-interface {v3, v5}, Lcom/google/android/gms/internal/ads/zziiz;->zzl(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    return v0

    :cond_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 24
    :cond_a
    invoke-direct/range {v7 .. v12}, Lcom/google/android/gms/internal/ads/zziil;->zzI(Ljava/lang/Object;IIII)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 25
    invoke-direct {p0, v9}, Lcom/google/android/gms/internal/ads/zziil;->zzq(I)Lcom/google/android/gms/internal/ads/zziiz;

    move-result-object p1

    invoke-static {v8, v5, p1}, Lcom/google/android/gms/internal/ads/zziil;->zzy(Ljava/lang/Object;ILcom/google/android/gms/internal/ads/zziiz;)Z

    move-result p1

    if-nez p1, :cond_b

    return v0

    :cond_b
    :goto_4
    add-int/lit8 v2, v2, 0x1

    move-object p1, v8

    move v3, v10

    move v4, v11

    goto/16 :goto_0

    :cond_c
    move-object v7, p0

    move-object v8, p1

    iget-boolean p1, v7, Lcom/google/android/gms/internal/ads/zziil;->zzh:Z

    if-eqz p1, :cond_d

    .line 26
    move-object p1, v8

    check-cast p1, Lcom/google/android/gms/internal/ads/zzigy;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzigy;->zza:Lcom/google/android/gms/internal/ads/zzigr;

    .line 27
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzigr;->zzd()Z

    move-result p1

    if-nez p1, :cond_d

    return v0

    :cond_d
    return v6
.end method
