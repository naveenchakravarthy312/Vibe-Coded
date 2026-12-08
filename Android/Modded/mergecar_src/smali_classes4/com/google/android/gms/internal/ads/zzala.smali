.class public final Lcom/google/android/gms/internal/ads/zzala;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"

# interfaces
.implements Lcom/google/android/gms/internal/ads/zzago;


# static fields
.field public static final synthetic zza:I

.field private static final zzb:[B

.field private static final zzc:[B

.field private static final zzd:[B

.field private static final zze:[B

.field private static final zzf:Ljava/util/UUID;

.field private static final zzg:Ljava/util/Map;


# instance fields
.field private zzA:J

.field private zzB:J

.field private zzC:J

.field private zzD:J

.field private zzE:Z

.field private zzF:Z

.field private zzG:Lcom/google/android/gms/internal/ads/zzaku;

.field private zzH:Lcom/google/android/gms/internal/ads/zzakz;

.field private zzI:Z

.field private zzJ:I

.field private zzK:J

.field private final zzL:Landroid/util/SparseArray;

.field private zzM:Z

.field private zzN:J

.field private zzO:I

.field private zzP:J

.field private zzQ:J

.field private zzR:I

.field private zzS:Z

.field private zzT:J

.field private zzU:J

.field private zzV:J

.field private zzW:Z

.field private zzX:J

.field private zzY:Z

.field private zzZ:J

.field private zzaa:Z

.field private zzab:I

.field private zzac:J

.field private zzad:J

.field private zzae:I

.field private zzaf:I

.field private zzag:[I

.field private zzah:I

.field private zzai:I

.field private zzaj:I

.field private zzak:I

.field private zzal:Z

.field private zzam:J

.field private zzan:I

.field private zzao:I

.field private zzap:I

.field private zzaq:Z

.field private zzar:Z

.field private zzas:Z

.field private zzat:I

.field private zzau:B

.field private zzav:Z

.field private zzaw:Lcom/google/android/gms/internal/ads/zzagr;

.field private final zzax:Lcom/google/android/gms/internal/ads/zzaks;

.field private final zzh:Lcom/google/android/gms/internal/ads/zzalc;

.field private final zzi:Landroid/util/SparseArray;

.field private final zzj:Landroid/util/LongSparseArray;

.field private final zzk:Z

.field private final zzl:Z

.field private final zzm:Z

.field private final zzn:Lcom/google/android/gms/internal/ads/zzaof;

.field private final zzo:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzp:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzq:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzr:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzs:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzt:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzu:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzv:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzw:Lcom/google/android/gms/internal/ads/zzey;

.field private final zzx:Lcom/google/android/gms/internal/ads/zzey;

.field private zzy:Ljava/nio/ByteBuffer;

.field private zzz:J


# direct methods
.method static constructor <clinit>()V
    .locals 5

    sget v0, Lcom/google/android/gms/internal/ads/zzakw;->zza:I

    const/16 v0, 0x20

    .line 1
    new-array v1, v0, [B

    fill-array-data v1, :array_0

    sput-object v1, Lcom/google/android/gms/internal/ads/zzala;->zzb:[B

    sget-object v1, Lcom/google/android/gms/internal/ads/zzfq;->zza:Ljava/lang/String;

    .line 2
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v2, "Format: Start, End, ReadOrder, Layer, Style, Name, MarginL, MarginR, MarginV, Effect, Text"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/google/android/gms/internal/ads/zzala;->zzc:[B

    new-array v0, v0, [B

    fill-array-data v0, :array_1

    sput-object v0, Lcom/google/android/gms/internal/ads/zzala;->zzd:[B

    const/16 v0, 0x26

    new-array v0, v0, [B

    fill-array-data v0, :array_2

    sput-object v0, Lcom/google/android/gms/internal/ads/zzala;->zze:[B

    new-instance v0, Ljava/util/UUID;

    const-wide v1, 0x100000000001000L

    const-wide v3, -0x7fffff55ffc7648fL    # -3.607411173533E-312

    .line 3
    invoke-direct {v0, v1, v2, v3, v4}, Ljava/util/UUID;-><init>(JJ)V

    sput-object v0, Lcom/google/android/gms/internal/ads/zzala;->zzf:Ljava/util/UUID;

    new-instance v0, Ljava/util/HashMap;

    .line 4
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    .line 5
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "htc_video_rotA-000"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x5a

    .line 6
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "htc_video_rotA-090"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0xb4

    .line 7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "htc_video_rotA-180"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x10e

    .line 8
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "htc_video_rotA-270"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/ads/zzala;->zzg:Ljava/util/Map;

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0xat
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
        0x30t
        0x30t
        0x30t
        0x20t
        0x2dt
        0x2dt
        0x3et
        0x20t
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
        0x30t
        0x30t
        0x30t
        0xat
    .end array-data

    :array_1
    .array-data 1
        0x44t
        0x69t
        0x61t
        0x6ct
        0x6ft
        0x67t
        0x75t
        0x65t
        0x3at
        0x20t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
    .end array-data

    :array_2
    .array-data 1
        0x57t
        0x45t
        0x42t
        0x56t
        0x54t
        0x54t
        0xat
        0xat
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2et
        0x30t
        0x30t
        0x30t
        0x20t
        0x2dt
        0x2dt
        0x3et
        0x20t
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2et
        0x30t
        0x30t
        0x30t
        0xat
    .end array-data
.end method

.method public constructor <init>()V
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzaks;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzaks;-><init>()V

    const/4 v1, 0x2

    sget-object v2, Lcom/google/android/gms/internal/ads/zzaof;->zza:Lcom/google/android/gms/internal/ads/zzaof;

    invoke-direct {p0, v0, v1, v2}, Lcom/google/android/gms/internal/ads/zzala;-><init>(Lcom/google/android/gms/internal/ads/zzaks;ILcom/google/android/gms/internal/ads/zzaof;)V

    return-void
.end method

.method constructor <init>(Lcom/google/android/gms/internal/ads/zzaks;ILcom/google/android/gms/internal/ads/zzaof;)V
    .locals 5

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzA:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzB:J

    iput-wide v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzC:J

    iput-wide v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzD:J

    iput-wide v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzN:J

    const/4 v4, -0x1

    iput v4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzO:I

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzP:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzQ:J

    iput v4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzR:I

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzT:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzU:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzV:J

    iput-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzX:J

    iput-wide v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzZ:J

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzax:Lcom/google/android/gms/internal/ads/zzaks;

    new-instance v0, Lcom/google/android/gms/internal/ads/zzakv;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/google/android/gms/internal/ads/zzakv;-><init>(Lcom/google/android/gms/internal/ads/zzala;[B)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/ads/zzaks;->zza(Lcom/google/android/gms/internal/ads/zzakt;)V

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzala;->zzn:Lcom/google/android/gms/internal/ads/zzaof;

    new-instance p1, Landroid/util/SparseArray;

    .line 3
    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzL:Landroid/util/SparseArray;

    and-int/lit8 p1, p2, 0x1

    const/4 p3, 0x1

    xor-int/2addr p1, p3

    const/4 v0, 0x0

    if-eq p3, p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    move p1, p3

    :goto_0
    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzk:Z

    and-int/lit8 p1, p2, 0x2

    if-nez p1, :cond_1

    move v0, p3

    :cond_1
    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzm:Z

    iput-boolean p3, p0, Lcom/google/android/gms/internal/ads/zzala;->zzl:Z

    .line 4
    new-instance p1, Lcom/google/android/gms/internal/ads/zzalc;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzalc;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzh:Lcom/google/android/gms/internal/ads/zzalc;

    new-instance p1, Landroid/util/LongSparseArray;

    .line 5
    invoke-direct {p1}, Landroid/util/LongSparseArray;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzj:Landroid/util/LongSparseArray;

    new-instance p1, Landroid/util/SparseArray;

    .line 6
    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzi:Landroid/util/SparseArray;

    .line 7
    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    const/4 p2, 0x4

    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/ads/zzey;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzq:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    .line 8
    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzey;-><init>([B)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzr:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    .line 9
    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/ads/zzey;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzs:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    .line 10
    sget-object v0, Lcom/google/android/gms/internal/ads/zzgv;->zza:[B

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzey;-><init>([B)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzo:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    .line 11
    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/ads/zzey;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzp:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    .line 12
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzey;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzt:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    .line 13
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzey;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzu:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    const/16 p2, 0x8

    .line 14
    invoke-direct {p1, p2}, Lcom/google/android/gms/internal/ads/zzey;-><init>(I)V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzv:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    .line 15
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzey;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzw:Lcom/google/android/gms/internal/ads/zzey;

    new-instance p1, Lcom/google/android/gms/internal/ads/zzey;

    .line 16
    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzey;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzx:Lcom/google/android/gms/internal/ads/zzey;

    new-array p1, p3, [I

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    iput-boolean p3, p0, Lcom/google/android/gms/internal/ads/zzala;->zzF:Z

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/internal/ads/zzaof;I)V
    .locals 1

    .line 17
    new-instance p2, Lcom/google/android/gms/internal/ads/zzaks;

    invoke-direct {p2}, Lcom/google/android/gms/internal/ads/zzaks;-><init>()V

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0, p1}, Lcom/google/android/gms/internal/ads/zzala;-><init>(Lcom/google/android/gms/internal/ads/zzaks;ILcom/google/android/gms/internal/ads/zzaof;)V

    return-void
.end method

.method private final zzA(J)J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    .line 1
    iget-wide v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzB:J

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v2, v0

    if-eqz v0, :cond_0

    const-wide/16 v4, 0x3e8

    sget-object v6, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    move-wide v0, p1

    .line 2
    invoke-static/range {v0 .. v6}, Lcom/google/android/gms/internal/ads/zzfq;->zzw(JJJLjava/math/RoundingMode;)J

    move-result-wide p1

    return-wide p1

    .line 1
    :cond_0
    const-string p1, "Can\'t scale timecode prior to timecodeScale being set."

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1
.end method

.method private static zzB([II)[I
    .locals 1

    if-nez p0, :cond_0

    new-array p0, p1, [I

    return-object p0

    :cond_0
    array-length v0, p0

    if-lt v0, p1, :cond_1

    return-object p0

    :cond_1
    add-int/2addr v0, v0

    .line 1
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    new-array p0, p0, [I

    return-object p0
.end method

.method private final zzC()V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzF:Z

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzV:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzY:Z

    if-eqz v0, :cond_2

    :cond_1
    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzi:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v0, v3, :cond_3

    .line 2
    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/ads/zzakz;

    iget-boolean v2, v2, Lcom/google/android/gms/internal/ads/zzakz;->zzW:Z

    if-nez v2, :cond_2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void

    :cond_3
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaw:Lcom/google/android/gms/internal/ads/zzagr;

    .line 4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    move-object v2, v0

    check-cast v2, Lcom/google/android/gms/internal/ads/zzagr;

    invoke-interface {v0}, Lcom/google/android/gms/internal/ads/zzagr;->zzw()V

    iput-boolean v1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzF:Z

    return-void
.end method

.method private final zzD(Lcom/google/android/gms/internal/ads/zzakz;)V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzj:Landroid/util/LongSparseArray;

    invoke-virtual {p1, v0}, Lcom/google/android/gms/internal/ads/zzakz;->zzc(Landroid/util/LongSparseArray;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzL:Landroid/util/SparseArray;

    iget-wide v3, p0, Lcom/google/android/gms/internal/ads/zzala;->zzD:J

    iget-wide v5, p0, Lcom/google/android/gms/internal/ads/zzala;->zzA:J

    iget-wide v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzz:J

    move-object v1, p1

    .line 2
    invoke-virtual/range {v1 .. v8}, Lcom/google/android/gms/internal/ads/zzakz;->zzb(Landroid/util/SparseArray;JJJ)V

    return-void
.end method

.method static synthetic zzn()[B
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzala;->zzc:[B

    return-object v0
.end method

.method static synthetic zzo()Ljava/util/UUID;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzala;->zzf:Ljava/util/UUID;

    return-object v0
.end method

.method static synthetic zzp()Ljava/util/Map;
    .locals 1

    sget-object v0, Lcom/google/android/gms/internal/ads/zzala;->zzg:Ljava/util/Map;

    return-object v0
.end method

.method private final zzq(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "currentChapter"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x23

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "Element "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " must be in an EditionEntry"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1
.end method

.method private final zzr(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "currentTrack"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x20

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "Element "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " must be in a TrackEntry"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1
.end method

.method private final zzs(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    .line 1
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzM:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1a

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "Element "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " must be in a Cues"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1
.end method

.method private final zzt(Lcom/google/android/gms/internal/ads/zzakz;JIII)V
    .locals 17
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "#1.output"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzV:Lcom/google/android/gms/internal/ads/zzaib;

    const/4 v9, 0x1

    if-eqz v2, :cond_0

    move-object v3, v2

    .line 2
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzZ:Lcom/google/android/gms/internal/ads/zzaia;

    iget-object v8, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzk:Lcom/google/android/gms/internal/ads/zzahz;

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object v1, v3

    move-wide/from16 v3, p2

    invoke-virtual/range {v1 .. v8}, Lcom/google/android/gms/internal/ads/zzaib;->zzc(Lcom/google/android/gms/internal/ads/zzaia;JIIILcom/google/android/gms/internal/ads/zzahz;)V

    goto/16 :goto_8

    .line 3
    :cond_0
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzc:Ljava/lang/String;

    const-string v3, "S_TEXT/UTF8"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "S_TEXT/WEBVTT"

    const-string v6, "S_TEXT/SSA"

    const-string v7, "S_TEXT/ASS"

    const/4 v8, 0x0

    const/4 v10, 0x2

    if-nez v4, :cond_1

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    :cond_1
    iget v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaf:I

    const-string v11, "MatroskaExtractor"

    if-le v4, v9, :cond_2

    const-string v2, "Skipping subtitle sample in laced block."

    .line 4
    invoke-static {v11, v2}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 19
    :cond_2
    iget-wide v12, v0, Lcom/google/android/gms/internal/ads/zzala;->zzad:J

    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v12, v14

    if-nez v4, :cond_4

    const-string v2, "Skipping subtitle sample with no duration."

    .line 5
    invoke-static {v11, v2}, Lcom/google/android/gms/internal/ads/zzeh;->zzc(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    move/from16 v2, p5

    goto/16 :goto_6

    :cond_4
    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzu:Lcom/google/android/gms/internal/ads/zzey;

    .line 6
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v11

    .line 7
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v14

    const/4 v15, 0x3

    sparse-switch v14, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    move v2, v8

    goto :goto_2

    :sswitch_1
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    move v2, v15

    goto :goto_2

    :sswitch_2
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    move v2, v10

    goto :goto_2

    :sswitch_3
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    move v2, v9

    goto :goto_2

    :cond_5
    :goto_1
    const/4 v2, -0x1

    :goto_2
    const-wide/16 v5, 0x3e8

    if-eqz v2, :cond_8

    if-eq v2, v9, :cond_7

    if-eq v2, v10, :cond_7

    if-ne v2, v15, :cond_6

    const-string v2, "%02d:%02d:%02d.%03d"

    .line 8
    invoke-static {v12, v13, v2, v5, v6}, Lcom/google/android/gms/internal/ads/zzala;->zzy(JLjava/lang/String;J)[B

    move-result-object v2

    const/16 v3, 0x19

    goto :goto_3

    .line 7
    :cond_6
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 21
    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1

    .line 16
    :cond_7
    const-string v2, "%01d:%02d:%02d:%02d"

    const-wide/16 v5, 0x2710

    .line 9
    invoke-static {v12, v13, v2, v5, v6}, Lcom/google/android/gms/internal/ads/zzala;->zzy(JLjava/lang/String;J)[B

    move-result-object v2

    const/16 v3, 0x15

    goto :goto_3

    :cond_8
    const-string v2, "%02d:%02d:%02d,%03d"

    .line 10
    invoke-static {v12, v13, v2, v5, v6}, Lcom/google/android/gms/internal/ads/zzala;->zzy(JLjava/lang/String;J)[B

    move-result-object v2

    const/16 v3, 0x13

    .line 11
    :goto_3
    array-length v5, v2

    invoke-static {v2, v8, v11, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 12
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzey;->zzg()I

    move-result v2

    :goto_4
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzey;->zze()I

    move-result v3

    if-ge v2, v3, :cond_a

    .line 13
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v3

    aget-byte v3, v3, v2

    if-nez v3, :cond_9

    .line 14
    invoke-virtual {v4, v2}, Lcom/google/android/gms/internal/ads/zzey;->zzf(I)V

    goto :goto_5

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 15
    :cond_a
    :goto_5
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzZ:Lcom/google/android/gms/internal/ads/zzaia;

    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzey;->zze()I

    move-result v3

    invoke-interface {v2, v4, v3}, Lcom/google/android/gms/internal/ads/zzaia;->zzc(Lcom/google/android/gms/internal/ads/zzey;I)V

    .line 16
    invoke-virtual {v4}, Lcom/google/android/gms/internal/ads/zzey;->zze()I

    move-result v2

    add-int v2, p5, v2

    :goto_6
    const/high16 v3, 0x10000000

    and-int v3, p4, v3

    if-eqz v3, :cond_c

    .line 4
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaf:I

    if-le v3, v9, :cond_b

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzx:Lcom/google/android/gms/internal/ads/zzey;

    .line 17
    invoke-virtual {v3, v8}, Lcom/google/android/gms/internal/ads/zzey;->zza(I)V

    goto :goto_7

    .line 20
    :cond_b
    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzx:Lcom/google/android/gms/internal/ads/zzey;

    .line 18
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzey;->zze()I

    move-result v4

    .line 19
    iget-object v5, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzZ:Lcom/google/android/gms/internal/ads/zzaia;

    invoke-interface {v5, v3, v4, v10}, Lcom/google/android/gms/internal/ads/zzaia;->zzd(Lcom/google/android/gms/internal/ads/zzey;II)V

    add-int/2addr v2, v4

    :cond_c
    :goto_7
    move v14, v2

    .line 20
    iget-object v10, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzZ:Lcom/google/android/gms/internal/ads/zzaia;

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzk:Lcom/google/android/gms/internal/ads/zzahz;

    move-wide/from16 v11, p2

    move/from16 v13, p4

    move/from16 v15, p6

    move-object/from16 v16, v1

    invoke-interface/range {v10 .. v16}, Lcom/google/android/gms/internal/ads/zzaia;->zze(JIIILcom/google/android/gms/internal/ads/zzahz;)V

    .line 2
    :goto_8
    iput-boolean v9, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaa:Z

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x2c0618eb -> :sswitch_3
        0x2c065c6b -> :sswitch_2
        0x3e4ca2d8 -> :sswitch_1
        0x54c61e47 -> :sswitch_0
    .end sparse-switch
.end method

.method private final zzu(Lcom/google/android/gms/internal/ads/zzagp;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzq:Lcom/google/android/gms/internal/ads/zzey;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zze()I

    move-result v1

    if-lt v1, p2, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzj()I

    move-result v1

    if-ge v1, p2, :cond_1

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzj()I

    move-result v1

    add-int/2addr v1, v1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzey;->zzc(I)V

    .line 4
    :cond_1
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v1

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zze()I

    move-result v2

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zze()I

    move-result v3

    sub-int v3, p2, v3

    invoke-interface {p1, v1, v2, v3}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    .line 5
    invoke-virtual {v0, p2}, Lcom/google/android/gms/internal/ads/zzey;->zzf(I)V

    return-void
.end method

.method private final zzv(Lcom/google/android/gms/internal/ads/zzagp;Lcom/google/android/gms/internal/ads/zzakz;IZ)I
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "#2.output"
        }
    .end annotation

    .line 1
    iget-object v0, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzc:Ljava/lang/String;

    const-string v1, "S_TEXT/UTF8"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object p2, Lcom/google/android/gms/internal/ads/zzala;->zzb:[B

    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zzala;->zzx(Lcom/google/android/gms/internal/ads/zzagp;[BI)V

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    .line 2
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzala;->zzw()V

    return p1

    :cond_0
    const-string v1, "S_TEXT/ASS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    const-string v1, "S_TEXT/SSA"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_b

    .line 66
    :cond_1
    const-string v1, "S_TEXT/WEBVTT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object p2, Lcom/google/android/gms/internal/ads/zzala;->zze:[B

    .line 3
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zzala;->zzx(Lcom/google/android/gms/internal/ads/zzagp;[BI)V

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    .line 4
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzala;->zzw()V

    return p1

    :cond_2
    iget-boolean v0, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzW:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzaa:Lcom/google/android/gms/internal/ads/zzv;

    .line 8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    invoke-static {p1, p3, v0}, Lcom/google/android/gms/internal/ads/zzagn;->zzi(Lcom/google/android/gms/internal/ads/zzagp;ILcom/google/android/gms/internal/ads/zzv;)Lcom/google/android/gms/internal/ads/zzv;

    move-result-object v0

    iput-object v0, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzaa:Lcom/google/android/gms/internal/ads/zzv;

    iget-object v0, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzZ:Lcom/google/android/gms/internal/ads/zzaia;

    iget-object v2, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzaa:Lcom/google/android/gms/internal/ads/zzv;

    .line 6
    invoke-interface {v0, v2}, Lcom/google/android/gms/internal/ads/zzaia;->zzD(Lcom/google/android/gms/internal/ads/zzv;)V

    iput-boolean v1, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzW:Z

    .line 7
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzala;->zzC()V

    :cond_3
    iget-object v0, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzZ:Lcom/google/android/gms/internal/ads/zzaia;

    iget-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaq:Z

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x1

    if-nez v2, :cond_12

    iget-boolean v2, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzi:Z

    if-eqz v2, :cond_e

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaj:I

    const v6, -0x40000001    # -1.9999999f

    and-int/2addr v2, v6

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaj:I

    iget-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzar:Z

    const/16 v6, 0x80

    if-nez v2, :cond_5

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzq:Lcom/google/android/gms/internal/ads/zzey;

    .line 9
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v7

    invoke-interface {p1, v7, v1, v5}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    iget v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    add-int/2addr v7, v5

    iput v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    .line 10
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v7

    aget-byte v7, v7, v1

    and-int/2addr v7, v6

    if-eq v7, v6, :cond_4

    .line 12
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v2

    aget-byte v2, v2, v1

    iput-byte v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzau:B

    iput-boolean v5, p0, Lcom/google/android/gms/internal/ads/zzala;->zzar:Z

    goto :goto_0

    .line 10
    :cond_4
    const-string p1, "Extension bit is set in signal byte"

    const/4 p2, 0x0

    .line 11
    invoke-static {p1, p2}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1

    .line 12
    :cond_5
    :goto_0
    iget-byte v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzau:B

    and-int/lit8 v7, v2, 0x1

    if-ne v7, v5, :cond_f

    and-int/2addr v2, v3

    iget v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaj:I

    const/high16 v8, 0x40000000    # 2.0f

    or-int/2addr v7, v8

    iput v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaj:I

    iget-boolean v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzav:Z

    if-nez v7, :cond_7

    iget-object v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzv:Lcom/google/android/gms/internal/ads/zzey;

    .line 13
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v8

    const/16 v9, 0x8

    invoke-interface {p1, v8, v1, v9}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    iget v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    add-int/2addr v8, v9

    iput v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    iput-boolean v5, p0, Lcom/google/android/gms/internal/ads/zzala;->zzav:Z

    iget-object v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzq:Lcom/google/android/gms/internal/ads/zzey;

    if-ne v2, v3, :cond_6

    goto :goto_1

    :cond_6
    move v6, v1

    :goto_1
    or-int/2addr v6, v9

    .line 14
    invoke-virtual {v8}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v10

    int-to-byte v6, v6

    .line 15
    aput-byte v6, v10, v1

    .line 16
    invoke-virtual {v8, v1}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 17
    invoke-interface {v0, v8, v5, v5}, Lcom/google/android/gms/internal/ads/zzaia;->zzd(Lcom/google/android/gms/internal/ads/zzey;II)V

    iget v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    add-int/2addr v6, v5

    iput v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    .line 18
    invoke-virtual {v7, v1}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 19
    invoke-interface {v0, v7, v9, v5}, Lcom/google/android/gms/internal/ads/zzaia;->zzd(Lcom/google/android/gms/internal/ads/zzey;II)V

    iget v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    add-int/2addr v6, v9

    iput v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    :cond_7
    if-ne v2, v3, :cond_f

    iget-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzas:Z

    if-nez v2, :cond_8

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzq:Lcom/google/android/gms/internal/ads/zzey;

    .line 20
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v6

    invoke-interface {p1, v6, v1, v5}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    iget v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    add-int/2addr v6, v5

    iput v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    .line 21
    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 22
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzat:I

    iput-boolean v5, p0, Lcom/google/android/gms/internal/ads/zzala;->zzas:Z

    :cond_8
    iget v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzat:I

    mul-int/2addr v2, v4

    iget-object v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzq:Lcom/google/android/gms/internal/ads/zzey;

    .line 23
    invoke-virtual {v6, v2}, Lcom/google/android/gms/internal/ads/zzey;->zza(I)V

    .line 24
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v7

    invoke-interface {p1, v7, v1, v2}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    iget v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    add-int/2addr v7, v2

    iput v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzat:I

    shr-int/2addr v2, v5

    add-int/2addr v2, v5

    mul-int/lit8 v7, v2, 0x6

    add-int/2addr v7, v3

    iget-object v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzy:Ljava/nio/ByteBuffer;

    if-eqz v8, :cond_9

    .line 25
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v8

    if-ge v8, v7, :cond_a

    .line 26
    :cond_9
    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    iput-object v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzy:Ljava/nio/ByteBuffer;

    :cond_a
    int-to-short v2, v2

    iget-object v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzy:Ljava/nio/ByteBuffer;

    .line 27
    invoke-virtual {v8, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzy:Ljava/nio/ByteBuffer;

    .line 28
    invoke-virtual {v8, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move v2, v1

    move v8, v2

    :goto_2
    iget v9, p0, Lcom/google/android/gms/internal/ads/zzala;->zzat:I

    if-ge v2, v9, :cond_c

    .line 29
    invoke-virtual {v6}, Lcom/google/android/gms/internal/ads/zzey;->zzH()I

    move-result v9

    sub-int v8, v9, v8

    rem-int/lit8 v10, v2, 0x2

    if-nez v10, :cond_b

    iget-object v10, p0, Lcom/google/android/gms/internal/ads/zzala;->zzy:Ljava/nio/ByteBuffer;

    int-to-short v8, v8

    .line 30
    invoke-virtual {v10, v8}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    goto :goto_3

    :cond_b
    iget-object v10, p0, Lcom/google/android/gms/internal/ads/zzala;->zzy:Ljava/nio/ByteBuffer;

    .line 31
    invoke-virtual {v10, v8}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :goto_3
    add-int/lit8 v2, v2, 0x1

    move v8, v9

    goto :goto_2

    :cond_c
    iget v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    sub-int v2, p3, v2

    sub-int/2addr v2, v8

    and-int/lit8 v6, v9, 0x1

    if-ne v6, v5, :cond_d

    iget-object v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzy:Ljava/nio/ByteBuffer;

    .line 32
    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_4

    .line 48
    :cond_d
    iget-object v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzy:Ljava/nio/ByteBuffer;

    int-to-short v2, v2

    .line 33
    invoke-virtual {v6, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzy:Ljava/nio/ByteBuffer;

    .line 34
    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 32
    :goto_4
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzw:Lcom/google/android/gms/internal/ads/zzey;

    iget-object v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzy:Ljava/nio/ByteBuffer;

    .line 35
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v6

    invoke-virtual {v2, v6, v7}, Lcom/google/android/gms/internal/ads/zzey;->zzb([BI)V

    .line 36
    invoke-interface {v0, v2, v7, v5}, Lcom/google/android/gms/internal/ads/zzaia;->zzd(Lcom/google/android/gms/internal/ads/zzey;II)V

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    add-int/2addr v2, v7

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    goto :goto_5

    .line 34
    :cond_e
    iget-object v2, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzj:[B

    if-eqz v2, :cond_f

    .line 8
    iget-object v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzt:Lcom/google/android/gms/internal/ads/zzey;

    array-length v7, v2

    .line 37
    invoke-virtual {v6, v2, v7}, Lcom/google/android/gms/internal/ads/zzey;->zzb([BI)V

    .line 36
    :cond_f
    :goto_5
    iget-object v2, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzc:Ljava/lang/String;

    const-string v6, "A_OPUS"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    if-eqz p4, :cond_11

    goto :goto_6

    .line 48
    :cond_10
    iget p4, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzh:I

    if-lez p4, :cond_11

    .line 36
    :goto_6
    iget p4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaj:I

    const/high16 v2, 0x10000000

    or-int/2addr p4, v2

    iput p4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaj:I

    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzx:Lcom/google/android/gms/internal/ads/zzey;

    .line 38
    invoke-virtual {p4, v1}, Lcom/google/android/gms/internal/ads/zzey;->zza(I)V

    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzt:Lcom/google/android/gms/internal/ads/zzey;

    .line 39
    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzey;->zze()I

    move-result p4

    add-int/2addr p4, p3

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    sub-int/2addr p4, v2

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzq:Lcom/google/android/gms/internal/ads/zzey;

    .line 40
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzey;->zza(I)V

    shr-int/lit8 v6, p4, 0x18

    .line 41
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v7

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v7, v1

    .line 42
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v6

    shr-int/lit8 v7, p4, 0x10

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v6, v5

    shr-int/lit8 v6, p4, 0x8

    .line 43
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v7

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v7, v3

    .line 44
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v6

    and-int/lit16 p4, p4, 0xff

    int-to-byte p4, p4

    const/4 v7, 0x3

    aput-byte p4, v6, v7

    .line 45
    invoke-interface {v0, v2, v4, v3}, Lcom/google/android/gms/internal/ads/zzaia;->zzd(Lcom/google/android/gms/internal/ads/zzey;II)V

    iget p4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    add-int/2addr p4, v4

    iput p4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    :cond_11
    iput-boolean v5, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaq:Z

    :cond_12
    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzt:Lcom/google/android/gms/internal/ads/zzey;

    .line 46
    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzey;->zze()I

    move-result v2

    add-int/2addr p3, v2

    iget-object v2, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzc:Ljava/lang/String;

    const-string v6, "V_MPEG4/ISO/AVC"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_16

    const-string v6, "V_MPEGH/ISO/HEVC"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    goto :goto_9

    .line 64
    :cond_13
    iget-object v2, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzV:Lcom/google/android/gms/internal/ads/zzaib;

    if-nez v2, :cond_14

    goto :goto_8

    .line 47
    :cond_14
    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzey;->zze()I

    move-result p4

    if-nez p4, :cond_15

    goto :goto_7

    :cond_15
    move v5, v1

    :goto_7
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzgvz;->zzh(Z)V

    iget-object p4, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzV:Lcom/google/android/gms/internal/ads/zzaib;

    .line 48
    invoke-virtual {p4, p1}, Lcom/google/android/gms/internal/ads/zzaib;->zzb(Lcom/google/android/gms/internal/ads/zzagp;)V

    .line 64
    :goto_8
    iget p4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    if-ge p4, p3, :cond_19

    sub-int p4, p3, p4

    .line 49
    invoke-direct {p0, p1, v0, p4}, Lcom/google/android/gms/internal/ads/zzala;->zzz(Lcom/google/android/gms/internal/ads/zzagp;Lcom/google/android/gms/internal/ads/zzaia;I)I

    move-result p4

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    add-int/2addr v2, p4

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    add-int/2addr v2, p4

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    goto :goto_8

    .line 46
    :cond_16
    :goto_9
    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzp:Lcom/google/android/gms/internal/ads/zzey;

    .line 50
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v6

    .line 51
    aput-byte v1, v6, v1

    .line 52
    aput-byte v1, v6, v5

    .line 53
    aput-byte v1, v6, v3

    iget v3, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzab:I

    rsub-int/lit8 v5, v3, 0x4

    :goto_a
    iget v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    if-ge v7, p3, :cond_19

    iget v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzap:I

    if-nez v7, :cond_18

    .line 54
    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzey;->zzd()I

    move-result v7

    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    add-int v8, v5, v7

    sub-int v9, v3, v7

    .line 55
    invoke-interface {p1, v6, v8, v9}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    if-lez v7, :cond_17

    .line 56
    invoke-virtual {p4, v6, v5, v7}, Lcom/google/android/gms/internal/ads/zzey;->zzm([BII)V

    :cond_17
    iget v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    add-int/2addr v7, v3

    iput v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    .line 57
    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 58
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzH()I

    move-result v7

    iput v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzap:I

    iget-object v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzo:Lcom/google/android/gms/internal/ads/zzey;

    .line 59
    invoke-virtual {v7, v1}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 60
    invoke-interface {v0, v7, v4}, Lcom/google/android/gms/internal/ads/zzaia;->zzc(Lcom/google/android/gms/internal/ads/zzey;I)V

    iget v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    add-int/2addr v7, v4

    iput v7, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    goto :goto_a

    .line 61
    :cond_18
    invoke-direct {p0, p1, v0, v7}, Lcom/google/android/gms/internal/ads/zzala;->zzz(Lcom/google/android/gms/internal/ads/zzagp;Lcom/google/android/gms/internal/ads/zzaia;I)I

    move-result v7

    iget v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    add-int/2addr v8, v7

    iput v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    iget v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    add-int/2addr v8, v7

    iput v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    iget v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzap:I

    sub-int/2addr v8, v7

    iput v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzap:I

    goto :goto_a

    :cond_19
    iget-object p1, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzc:Ljava/lang/String;

    const-string p2, "A_VORBIS"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzr:Lcom/google/android/gms/internal/ads/zzey;

    .line 62
    invoke-virtual {p1, v1}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 63
    invoke-interface {v0, p1, v4}, Lcom/google/android/gms/internal/ads/zzaia;->zzc(Lcom/google/android/gms/internal/ads/zzey;I)V

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    add-int/2addr p1, v4

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    :cond_1a
    iget p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    .line 64
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzala;->zzw()V

    return p1

    .line 2
    :cond_1b
    :goto_b
    sget-object p2, Lcom/google/android/gms/internal/ads/zzala;->zzd:[B

    .line 65
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/internal/ads/zzala;->zzx(Lcom/google/android/gms/internal/ads/zzagp;[BI)V

    iget p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    .line 66
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzala;->zzw()V

    return p1
.end method

.method private final zzw()V
    .locals 2

    const/4 v0, 0x0

    .line 1
    iput v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzan:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzao:I

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzap:I

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaq:Z

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzar:Z

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzas:Z

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzat:I

    iput-byte v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzau:B

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzav:Z

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzt:Lcom/google/android/gms/internal/ads/zzey;

    invoke-virtual {v1, v0}, Lcom/google/android/gms/internal/ads/zzey;->zza(I)V

    return-void
.end method

.method private final zzx(Lcom/google/android/gms/internal/ads/zzagp;[BI)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    array-length v0, p2

    add-int v1, v0, p3

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzu:Lcom/google/android/gms/internal/ads/zzey;

    .line 2
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzj()I

    move-result v3

    const/4 v4, 0x0

    if-ge v3, v1, :cond_0

    add-int v3, v1, p3

    .line 3
    invoke-static {p2, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p2

    .line 4
    array-length v3, p2

    invoke-virtual {v2, p2, v3}, Lcom/google/android/gms/internal/ads/zzey;->zzb([BI)V

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v3

    invoke-static {p2, v4, v3, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 6
    :goto_0
    invoke-virtual {v2}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object p2

    invoke-interface {p1, p2, v0, p3}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    .line 7
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 8
    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/ads/zzey;->zzf(I)V

    return-void
.end method

.method private static zzy(JLjava/lang/String;J)[B
    .locals 9

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p0, v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1
    :goto_0
    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zzgvz;->zza(Z)V

    const-wide v0, 0xd693a400L

    div-long v2, p0, v0

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-int v2, v2

    .line 2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    int-to-long v5, v2

    mul-long/2addr v5, v0

    sub-long/2addr p0, v5

    const-wide/32 v0, 0x3938700

    div-long v5, p0, v0

    long-to-int v2, v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    int-to-long v6, v2

    mul-long/2addr v6, v0

    sub-long/2addr p0, v6

    const-wide/32 v0, 0xf4240

    div-long v6, p0, v0

    long-to-int v2, v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    int-to-long v7, v2

    mul-long/2addr v7, v0

    sub-long/2addr p0, v7

    div-long/2addr p0, p3

    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v3, v5, v6, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v4, p2, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 3
    sget-object p1, Lcom/google/android/gms/internal/ads/zzfq;->zza:Ljava/lang/String;

    .line 4
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method private final zzz(Lcom/google/android/gms/internal/ads/zzagp;Lcom/google/android/gms/internal/ads/zzaia;I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzt:Lcom/google/android/gms/internal/ads/zzey;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzd()I

    move-result v1

    if-lez v1, :cond_0

    .line 2
    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 3
    invoke-interface {p2, v0, p1}, Lcom/google/android/gms/internal/ads/zzaia;->zzc(Lcom/google/android/gms/internal/ads/zzey;I)V

    return p1

    :cond_0
    const/4 v0, 0x0

    .line 4
    invoke-interface {p2, p1, p3, v0}, Lcom/google/android/gms/internal/ads/zzaia;->zza(Lcom/google/android/gms/internal/ads/zzj;IZ)I

    move-result p1

    return p1
.end method


# virtual methods
.method public final zza(Lcom/google/android/gms/internal/ads/zzagp;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzalb;

    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzalb;-><init>()V

    invoke-virtual {v0, p1}, Lcom/google/android/gms/internal/ads/zzalb;->zza(Lcom/google/android/gms/internal/ads/zzagp;)Z

    move-result p1

    return p1
.end method

.method public final zzc(Lcom/google/android/gms/internal/ads/zzagr;)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzm:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzn:Lcom/google/android/gms/internal/ads/zzaof;

    new-instance v1, Lcom/google/android/gms/internal/ads/zzaoi;

    invoke-direct {v1, p1, v0}, Lcom/google/android/gms/internal/ads/zzaoi;-><init>(Lcom/google/android/gms/internal/ads/zzagr;Lcom/google/android/gms/internal/ads/zzaof;)V

    move-object p1, v1

    :cond_0
    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaw:Lcom/google/android/gms/internal/ads/zzagr;

    return-void
.end method

.method public final zzd(Lcom/google/android/gms/internal/ads/zzagp;Lcom/google/android/gms/internal/ads/zzaho;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1
    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaa:Z

    :cond_0
    iget-boolean v1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaa:Z

    if-nez v1, :cond_7

    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzax:Lcom/google/android/gms/internal/ads/zzaks;

    invoke-virtual {v1, p1}, Lcom/google/android/gms/internal/ads/zzaks;->zzc(Lcom/google/android/gms/internal/ads/zzagp;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzagp;->zzn()J

    move-result-wide v2

    iget-boolean v4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzW:Z

    if-eqz v4, :cond_1

    iput-wide v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzX:J

    iget-wide v1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzV:J

    iput-wide v1, p2, Lcom/google/android/gms/internal/ads/zzaho;->zza:J

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzW:Z

    goto :goto_0

    :cond_1
    iget-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzY:Z

    const-wide/16 v3, -0x1

    if-eqz v2, :cond_2

    iget-wide v5, p0, Lcom/google/android/gms/internal/ads/zzala;->zzX:J

    cmp-long v2, v5, v3

    if-eqz v2, :cond_2

    iput-wide v5, p2, Lcom/google/android/gms/internal/ads/zzaho;->zza:J

    iput-wide v3, p0, Lcom/google/android/gms/internal/ads/zzala;->zzX:J

    goto :goto_0

    :cond_2
    invoke-interface {p1}, Lcom/google/android/gms/internal/ads/zzagp;->zzn()J

    move-result-wide v5

    iget-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzS:Z

    if-eqz v2, :cond_3

    iput-wide v5, p0, Lcom/google/android/gms/internal/ads/zzala;->zzU:J

    iget-wide v1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzT:J

    iput-wide v1, p2, Lcom/google/android/gms/internal/ads/zzaho;->zza:J

    iput-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzS:Z

    goto :goto_0

    :cond_3
    iget-boolean v2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-eqz v2, :cond_4

    iget-wide v5, p0, Lcom/google/android/gms/internal/ads/zzala;->zzU:J

    cmp-long v2, v5, v3

    if-eqz v2, :cond_4

    iput-wide v5, p2, Lcom/google/android/gms/internal/ads/zzaho;->zza:J

    iput-wide v3, p0, Lcom/google/android/gms/internal/ads/zzala;->zzU:J

    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_4
    if-nez v1, :cond_0

    :goto_1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzi:Landroid/util/SparseArray;

    .line 2
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p2

    if-ge v0, p2, :cond_6

    .line 3
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/ads/zzakz;

    .line 4
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzakz;->zzd()V

    iget-object p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzV:Lcom/google/android/gms/internal/ads/zzaib;

    if-eqz p2, :cond_5

    iget-object v1, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzZ:Lcom/google/android/gms/internal/ads/zzaia;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzk:Lcom/google/android/gms/internal/ads/zzahz;

    .line 5
    invoke-virtual {p2, v1, p1}, Lcom/google/android/gms/internal/ads/zzaib;->zzd(Lcom/google/android/gms/internal/ads/zzaia;Lcom/google/android/gms/internal/ads/zzahz;)V

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_6
    const/4 p1, -0x1

    return p1

    :cond_7
    return v0
.end method

.method public final zze(JJ)V
    .locals 0

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 1
    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzZ:J

    const/4 p3, 0x0

    iput p3, p0, Lcom/google/android/gms/internal/ads/zzala;->zzab:I

    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzax:Lcom/google/android/gms/internal/ads/zzaks;

    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzaks;->zzb()V

    iget-object p4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzh:Lcom/google/android/gms/internal/ads/zzalc;

    .line 2
    invoke-virtual {p4}, Lcom/google/android/gms/internal/ads/zzalc;->zza()V

    .line 3
    invoke-direct {p0}, Lcom/google/android/gms/internal/ads/zzala;->zzw()V

    iput-boolean p3, p0, Lcom/google/android/gms/internal/ads/zzala;->zzM:Z

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzN:J

    const/4 p1, -0x1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzO:I

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzP:J

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzQ:J

    iget-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzL:Landroid/util/SparseArray;

    .line 4
    invoke-virtual {p1}, Landroid/util/SparseArray;->clear()V

    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzi:Landroid/util/SparseArray;

    .line 5
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p2

    if-ge p3, p2, :cond_2

    .line 6
    invoke-virtual {p1, p3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/ads/zzakz;

    iget-object p1, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzV:Lcom/google/android/gms/internal/ads/zzaib;

    if-eqz p1, :cond_1

    .line 7
    invoke-virtual {p1}, Lcom/google/android/gms/internal/ads/zzaib;->zza()V

    :cond_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final zzf()V
    .locals 0

    return-void
.end method

.method protected final zzh(IJJ)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzaw:Lcom/google/android/gms/internal/ads/zzagr;

    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v1, 0x80

    const/4 v2, 0x0

    if-eq p1, v1, :cond_f

    const/16 v1, 0xa0

    const-wide/16 v3, 0x0

    if-eq p1, v1, :cond_e

    const/16 v1, 0xae

    if-eq p1, v1, :cond_d

    const/16 v1, 0xbb

    if-eq p1, v1, :cond_b

    const/16 v1, 0x4dbb

    const/4 v5, -0x1

    const-wide/16 v6, -0x1

    if-eq p1, v1, :cond_a

    const/16 v1, 0x5035

    const/4 v8, 0x1

    if-eq p1, v1, :cond_9

    const v1, 0x18538067

    if-eq p1, v1, :cond_6

    const p2, 0x1c53bb6b

    if-eq p1, p2, :cond_5

    const p2, 0x1f43b675

    if-eq p1, p2, :cond_2

    const/16 p2, 0xb6

    if-eq p1, p2, :cond_1

    const/16 p2, 0xb7

    if-eq p1, p2, :cond_0

    goto/16 :goto_1

    .line 8
    :cond_0
    iget-boolean p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-nez p2, :cond_c

    .line 11
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzs(I)V

    iput v5, p0, Lcom/google/android/gms/internal/ads/zzala;->zzO:I

    iput-wide v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzP:J

    iput-wide v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzQ:J

    return-void

    .line 10
    :cond_1
    new-instance p1, Lcom/google/android/gms/internal/ads/zzaku;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzaku;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    return-void

    .line 9
    :cond_2
    iget-wide p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzV:J

    cmp-long p1, p1, v6

    if-eqz p1, :cond_3

    iget-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzY:Z

    if-nez p1, :cond_3

    iput-boolean v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzW:Z

    :cond_3
    iget-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-nez p1, :cond_c

    iget-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzk:Z

    if-eqz p1, :cond_4

    iget-wide p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzT:J

    cmp-long p1, p1, v6

    if-eqz p1, :cond_4

    iput-boolean v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzS:Z

    return-void

    :cond_4
    new-instance p1, Lcom/google/android/gms/internal/ads/zzahq;

    iget-wide p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzD:J

    .line 7
    invoke-direct {p1, p2, p3, v3, v4}, Lcom/google/android/gms/internal/ads/zzahq;-><init>(JJ)V

    .line 8
    invoke-interface {v0, p1}, Lcom/google/android/gms/internal/ads/zzagr;->zzx(Lcom/google/android/gms/internal/ads/zzahr;)V

    iput-boolean v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    return-void

    :cond_5
    iget-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-nez p1, :cond_c

    iput-boolean v8, p0, Lcom/google/android/gms/internal/ads/zzala;->zzM:Z

    return-void

    .line 6
    :cond_6
    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzA:J

    cmp-long p1, v0, v6

    if-eqz p1, :cond_8

    cmp-long p1, v0, p2

    if-nez p1, :cond_7

    goto :goto_0

    :cond_7
    const-string p1, "Multiple Segment elements not supported"

    .line 9
    invoke-static {p1, v2}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1

    :cond_8
    :goto_0
    iput-wide p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzA:J

    iput-wide p4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzz:J

    return-void

    .line 5
    :cond_9
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 6
    iput-boolean v8, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzi:Z

    return-void

    .line 8
    :cond_a
    iput v5, p0, Lcom/google/android/gms/internal/ads/zzala;->zzJ:I

    iput-wide v6, p0, Lcom/google/android/gms/internal/ads/zzala;->zzK:J

    return-void

    .line 11
    :cond_b
    iget-boolean p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-nez p2, :cond_c

    .line 10
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzs(I)V

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzN:J

    :cond_c
    :goto_1
    return-void

    :cond_d
    new-instance p1, Lcom/google/android/gms/internal/ads/zzakz;

    invoke-direct {p1}, Lcom/google/android/gms/internal/ads/zzakz;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    iget-boolean p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzE:Z

    .line 12
    iput-boolean p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zza:Z

    return-void

    :cond_e
    const/4 p1, 0x0

    .line 13
    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzal:Z

    iput-wide v3, p0, Lcom/google/android/gms/internal/ads/zzala;->zzam:J

    return-void

    .line 1
    :cond_f
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzq(I)V

    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    .line 2
    iput-object v2, p2, Lcom/google/android/gms/internal/ads/zzaku;->zzh:Ljava/lang/String;

    .line 3
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzq(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    .line 4
    iput-object v2, p1, Lcom/google/android/gms/internal/ads/zzaku;->zzi:Ljava/lang/String;

    return-void
.end method

.method protected final zzi(I)V
    .locals 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 1
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaw:Lcom/google/android/gms/internal/ads/zzagr;

    .line 77
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v2, 0x80

    if-eq v1, v2, :cond_2d

    const/16 v2, 0xa0

    const/16 v3, 0x8

    .line 1
    const-string v4, "A_OPUS"

    const-wide/16 v5, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eq v1, v2, :cond_27

    const/16 v2, 0xae

    const/4 v10, 0x0

    const/4 v11, -0x1

    if-eq v1, v2, :cond_24

    const/16 v2, 0x45b9

    if-eq v1, v2, :cond_23

    const/16 v2, 0x4dbb

    const v3, 0x1c53bb6b

    const v4, 0x1654ae6b

    const-wide/16 v12, -0x1

    if-eq v1, v2, :cond_20

    const/16 v2, 0x6240

    if-eq v1, v2, :cond_1e

    const/16 v2, 0x6d80

    if-eq v1, v2, :cond_1c

    const v2, 0x1549a966

    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    if-eq v1, v2, :cond_1a

    if-eq v1, v4, :cond_b

    if-eq v1, v3, :cond_4

    const/16 v2, 0xb6

    if-eq v1, v2, :cond_2

    const/16 v2, 0xb7

    if-eq v1, v2, :cond_0

    goto/16 :goto_11

    .line 75
    :cond_0
    iget-boolean v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-nez v2, :cond_2e

    .line 49
    invoke-direct/range {p0 .. p1}, Lcom/google/android/gms/internal/ads/zzala;->zzs(I)V

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzN:J

    cmp-long v1, v1, v14

    if-eqz v1, :cond_2e

    iget v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzO:I

    if-eq v1, v11, :cond_2e

    iget-wide v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzP:J

    cmp-long v2, v2, v12

    if-eqz v2, :cond_2e

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzL:Landroid/util/SparseArray;

    .line 50
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_1

    new-instance v1, Ljava/util/ArrayList;

    .line 51
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzO:I

    .line 52
    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1
    new-instance v2, Lcom/google/android/gms/internal/ads/zzakx;

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzN:J

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzala;->zzA:J

    iget-wide v7, v0, Lcom/google/android/gms/internal/ads/zzala;->zzP:J

    add-long/2addr v5, v7

    iget-wide v7, v0, Lcom/google/android/gms/internal/ads/zzala;->zzQ:J

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lcom/google/android/gms/internal/ads/zzakx;-><init>(JJJ[B)V

    .line 53
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_2
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    .line 56
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    move-object v2, v1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzaku;

    iget-wide v2, v1, Lcom/google/android/gms/internal/ads/zzaku;->zza:J

    cmp-long v4, v2, v5

    if-eqz v4, :cond_3

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzj:Landroid/util/LongSparseArray;

    .line 55
    invoke-virtual {v4, v2, v3, v1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    :cond_3
    iput-object v10, v0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    return-void

    .line 45
    :cond_4
    iget-boolean v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-nez v1, :cond_2e

    move v1, v9

    :goto_0
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzL:Landroid/util/SparseArray;

    .line 3
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_8

    .line 4
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzD:J

    cmp-long v1, v3, v14

    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    move v1, v9

    .line 5
    :goto_1
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_6

    .line 6
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_6
    new-instance v16, Lcom/google/android/gms/internal/ads/zzaky;

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzD:J

    iget v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzR:I

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzala;->zzA:J

    iget-wide v10, v0, Lcom/google/android/gms/internal/ads/zzala;->zzz:J

    move/from16 v20, v1

    move-object/from16 v17, v2

    move-wide/from16 v18, v3

    move-wide/from16 v21, v5

    move-wide/from16 v23, v10

    .line 7
    invoke-direct/range {v16 .. v24}, Lcom/google/android/gms/internal/ads/zzaky;-><init>(Landroid/util/SparseArray;JIJJ)V

    move-object/from16 v1, v16

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaw:Lcom/google/android/gms/internal/ads/zzagr;

    .line 8
    invoke-interface {v2, v1}, Lcom/google/android/gms/internal/ads/zzagr;->zzx(Lcom/google/android/gms/internal/ads/zzahr;)V

    goto :goto_3

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4
    :cond_8
    :goto_2
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaw:Lcom/google/android/gms/internal/ads/zzagr;

    new-instance v2, Lcom/google/android/gms/internal/ads/zzahq;

    iget-wide v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzD:J

    .line 9
    invoke-direct {v2, v3, v4, v5, v6}, Lcom/google/android/gms/internal/ads/zzahq;-><init>(JJ)V

    .line 10
    invoke-interface {v1, v2}, Lcom/google/android/gms/internal/ads/zzagr;->zzx(Lcom/google/android/gms/internal/ads/zzahr;)V

    :goto_3
    iput-boolean v8, v0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    iput-boolean v9, v0, Lcom/google/android/gms/internal/ads/zzala;->zzM:Z

    :goto_4
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzi:Landroid/util/SparseArray;

    .line 11
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v9, v2, :cond_a

    .line 12
    invoke-virtual {v1, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzakz;

    .line 13
    iget-boolean v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzW:Z

    if-nez v2, :cond_9

    .line 14
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzala;->zzD(Lcom/google/android/gms/internal/ads/zzakz;)V

    .line 15
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzakz;->zzd()V

    .line 16
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzZ:Lcom/google/android/gms/internal/ads/zzaia;

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzaa:Lcom/google/android/gms/internal/ads/zzv;

    .line 17
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    move-object v3, v1

    check-cast v3, Lcom/google/android/gms/internal/ads/zzv;

    invoke-interface {v2, v1}, Lcom/google/android/gms/internal/ads/zzaia;->zzD(Lcom/google/android/gms/internal/ads/zzv;)V

    :cond_9
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    .line 18
    :cond_a
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzala;->zzC()V

    return-void

    .line 8
    :cond_b
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzi:Landroid/util/SparseArray;

    .line 19
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-eqz v2, :cond_19

    .line 20
    iget-boolean v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzk:Z

    if-eqz v2, :cond_d

    iget-wide v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzT:J

    cmp-long v2, v2, v12

    if-eqz v2, :cond_d

    iget-boolean v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-eqz v2, :cond_c

    goto :goto_5

    :cond_c
    move v2, v9

    goto :goto_6

    :cond_d
    :goto_5
    move v2, v8

    :goto_6
    move v3, v9

    move v4, v11

    move v5, v4

    move v6, v5

    move v10, v6

    .line 21
    :goto_7
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v12

    if-ge v3, v12, :cond_13

    .line 22
    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/google/android/gms/internal/ads/zzakz;

    .line 23
    iget v13, v12, Lcom/google/android/gms/internal/ads/zzakz;->zzf:I

    if-ne v13, v7, :cond_f

    .line 24
    iget-boolean v13, v12, Lcom/google/android/gms/internal/ads/zzakz;->zzY:Z

    if-eqz v13, :cond_e

    .line 25
    iget v4, v12, Lcom/google/android/gms/internal/ads/zzakz;->zzd:I

    :cond_e
    if-ne v5, v11, :cond_11

    .line 26
    iget v5, v12, Lcom/google/android/gms/internal/ads/zzakz;->zzd:I

    goto :goto_8

    :cond_f
    if-ne v13, v8, :cond_11

    .line 27
    iget-boolean v13, v12, Lcom/google/android/gms/internal/ads/zzakz;->zzY:Z

    if-eqz v13, :cond_10

    .line 28
    iget v6, v12, Lcom/google/android/gms/internal/ads/zzakz;->zzd:I

    :cond_10
    if-ne v10, v11, :cond_11

    .line 29
    iget v10, v12, Lcom/google/android/gms/internal/ads/zzakz;->zzd:I

    :cond_11
    :goto_8
    if-eqz v2, :cond_12

    .line 30
    iget-boolean v13, v12, Lcom/google/android/gms/internal/ads/zzakz;->zzW:Z

    if-nez v13, :cond_12

    .line 31
    invoke-direct {v0, v12}, Lcom/google/android/gms/internal/ads/zzala;->zzD(Lcom/google/android/gms/internal/ads/zzakz;)V

    .line 32
    invoke-virtual {v12}, Lcom/google/android/gms/internal/ads/zzakz;->zzd()V

    .line 33
    iget-object v13, v12, Lcom/google/android/gms/internal/ads/zzakz;->zzZ:Lcom/google/android/gms/internal/ads/zzaia;

    iget-object v12, v12, Lcom/google/android/gms/internal/ads/zzakz;->zzaa:Lcom/google/android/gms/internal/ads/zzv;

    .line 34
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    move-object v14, v12

    check-cast v14, Lcom/google/android/gms/internal/ads/zzv;

    invoke-interface {v13, v12}, Lcom/google/android/gms/internal/ads/zzaia;->zzD(Lcom/google/android/gms/internal/ads/zzv;)V

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_13
    if-eq v4, v11, :cond_14

    .line 29
    iput v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzR:I

    goto :goto_9

    :cond_14
    if-eq v5, v11, :cond_15

    .line 36
    iput v5, v0, Lcom/google/android/gms/internal/ads/zzala;->zzR:I

    goto :goto_9

    :cond_15
    if-eq v6, v11, :cond_16

    iput v6, v0, Lcom/google/android/gms/internal/ads/zzala;->zzR:I

    goto :goto_9

    :cond_16
    if-eq v10, v11, :cond_17

    iput v10, v0, Lcom/google/android/gms/internal/ads/zzala;->zzR:I

    goto :goto_9

    .line 35
    :cond_17
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-lez v3, :cond_18

    invoke-virtual {v1, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzakz;

    iget v11, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzd:I

    :cond_18
    iput v11, v0, Lcom/google/android/gms/internal/ads/zzala;->zzR:I

    .line 29
    :goto_9
    iput-boolean v8, v0, Lcom/google/android/gms/internal/ads/zzala;->zzY:Z

    if-eqz v2, :cond_2e

    .line 36
    invoke-direct {v0}, Lcom/google/android/gms/internal/ads/zzala;->zzC()V

    return-void

    .line 19
    :cond_19
    const-string v1, "No valid tracks were found"

    .line 20
    invoke-static {v1, v10}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 35
    :cond_1a
    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzB:J

    cmp-long v1, v1, v14

    if-nez v1, :cond_1b

    const-wide/32 v1, 0xf4240

    iput-wide v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzB:J

    :cond_1b
    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzC:J

    cmp-long v3, v1, v14

    if-eqz v3, :cond_2e

    .line 37
    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/internal/ads/zzala;->zzA(J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzD:J

    return-void

    .line 38
    :cond_1c
    invoke-direct/range {p0 .. p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 39
    iget-boolean v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzi:Z

    if-eqz v2, :cond_2e

    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzj:[B

    if-nez v1, :cond_1d

    goto/16 :goto_11

    :cond_1d
    const-string v1, "Combining encryption and compression is not supported"

    .line 40
    invoke-static {v1, v10}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 41
    :cond_1e
    invoke-direct/range {p0 .. p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 42
    iget-boolean v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzi:Z

    if-eqz v2, :cond_2e

    .line 43
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzk:Lcom/google/android/gms/internal/ads/zzahz;

    if-eqz v2, :cond_1f

    .line 44
    new-instance v2, Lcom/google/android/gms/internal/ads/zzq;

    new-array v3, v8, [Lcom/google/android/gms/internal/ads/zzp;

    new-instance v4, Lcom/google/android/gms/internal/ads/zzp;

    .line 45
    sget-object v5, Lcom/google/android/gms/internal/ads/zzg;->zza:Ljava/util/UUID;

    iget-object v6, v0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    iget-object v6, v6, Lcom/google/android/gms/internal/ads/zzakz;->zzk:Lcom/google/android/gms/internal/ads/zzahz;

    iget-object v6, v6, Lcom/google/android/gms/internal/ads/zzahz;->zzb:[B

    const-string v7, "video/webm"

    .line 46
    invoke-direct {v4, v5, v10, v7, v6}, Lcom/google/android/gms/internal/ads/zzp;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    aput-object v4, v3, v9

    .line 47
    invoke-direct {v2, v10, v3}, Lcom/google/android/gms/internal/ads/zzq;-><init>(Ljava/lang/String;[Lcom/google/android/gms/internal/ads/zzp;)V

    .line 45
    iput-object v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzm:Lcom/google/android/gms/internal/ads/zzq;

    return-void

    .line 43
    :cond_1f
    const-string v1, "Encrypted Track found but ContentEncKeyID was not found"

    .line 44
    invoke-static {v1, v10}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 40
    :cond_20
    iget v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzJ:I

    if-eq v1, v11, :cond_22

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzala;->zzK:J

    cmp-long v2, v5, v12

    if-eqz v2, :cond_22

    if-ne v1, v3, :cond_21

    .line 48
    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzala;->zzT:J

    return-void

    :cond_21
    if-ne v1, v4, :cond_2e

    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzala;->zzV:J

    return-void

    .line 40
    :cond_22
    const-string v1, "Mandatory element SeekID or SeekPosition not found"

    .line 48
    invoke-static {v1, v10}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 1
    :cond_23
    :goto_a
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzi:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v9, v2, :cond_2e

    .line 2
    invoke-virtual {v1, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzakz;

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzala;->zzD(Lcom/google/android/gms/internal/ads/zzakz;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_a

    .line 55
    :cond_24
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 62
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    move-object v2, v1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzakz;

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzc:Ljava/lang/String;

    if-eqz v2, :cond_26

    .line 58
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_0

    goto/16 :goto_b

    .line 61
    :sswitch_0
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0xb

    goto/16 :goto_c

    :sswitch_1
    const-string v3, "A_FLAC"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x16

    goto/16 :goto_c

    :sswitch_2
    const-string v3, "A_EAC3"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x11

    goto/16 :goto_c

    :sswitch_3
    const-string v3, "A_ALAC"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x17

    goto/16 :goto_c

    :sswitch_4
    const-string v3, "V_MPEG2"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/4 v3, 0x3

    goto/16 :goto_c

    :sswitch_5
    const-string v3, "S_TEXT/UTF8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x1c

    goto/16 :goto_c

    :sswitch_6
    const-string v3, "S_TEXT/WEBVTT"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x1f

    goto/16 :goto_c

    :sswitch_7
    const-string v4, "V_MPEGH/ISO/HEVC"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    goto/16 :goto_c

    :sswitch_8
    const-string v3, "S_TEXT/SSA"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x1e

    goto/16 :goto_c

    :sswitch_9
    const-string v3, "S_TEXT/ASS"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x1d

    goto/16 :goto_c

    :sswitch_a
    const-string v3, "A_PCM/INT/LIT"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x19

    goto/16 :goto_c

    :sswitch_b
    const-string v3, "A_PCM/INT/BIG"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x1a

    goto/16 :goto_c

    :sswitch_c
    const-string v3, "A_PCM/FLOAT/IEEE"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x1b

    goto/16 :goto_c

    :sswitch_d
    const-string v3, "A_DTS/EXPRESS"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x14

    goto/16 :goto_c

    :sswitch_e
    const-string v3, "V_THEORA"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0xa

    goto/16 :goto_c

    :sswitch_f
    const-string v3, "S_HDMV/PGS"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x21

    goto/16 :goto_c

    :sswitch_10
    const-string v3, "V_VP9"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    move v3, v8

    goto/16 :goto_c

    :sswitch_11
    const-string v3, "V_VP8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    move v3, v9

    goto/16 :goto_c

    :sswitch_12
    const-string v3, "V_AV1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    move v3, v7

    goto/16 :goto_c

    :sswitch_13
    const-string v3, "A_DTS"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x13

    goto/16 :goto_c

    :sswitch_14
    const-string v3, "A_AC3"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x10

    goto/16 :goto_c

    :sswitch_15
    const-string v3, "A_AAC"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0xd

    goto/16 :goto_c

    :sswitch_16
    const-string v3, "A_DTS/LOSSLESS"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x15

    goto/16 :goto_c

    :sswitch_17
    const-string v3, "S_VOBSUB"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x20

    goto/16 :goto_c

    :sswitch_18
    const-string v3, "V_MPEG4/ISO/AVC"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/4 v3, 0x7

    goto/16 :goto_c

    :sswitch_19
    const-string v3, "V_MPEG4/ISO/ASP"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/4 v3, 0x5

    goto/16 :goto_c

    :sswitch_1a
    const-string v3, "S_DVBSUB"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x22

    goto :goto_c

    :sswitch_1b
    const-string v3, "V_MS/VFW/FOURCC"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x9

    goto :goto_c

    :sswitch_1c
    const-string v3, "A_MPEG/L3"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0xf

    goto :goto_c

    :sswitch_1d
    const-string v3, "A_MPEG/L2"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0xe

    goto :goto_c

    :sswitch_1e
    const-string v3, "A_VORBIS"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0xc

    goto :goto_c

    :sswitch_1f
    const-string v3, "A_TRUEHD"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x12

    goto :goto_c

    :sswitch_20
    const-string v3, "A_MS/ACM"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/16 v3, 0x18

    goto :goto_c

    :sswitch_21
    const-string v3, "V_MPEG4/ISO/SP"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/4 v3, 0x4

    goto :goto_c

    :sswitch_22
    const-string v3, "V_MPEG4/ISO/AP"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    const/4 v3, 0x6

    goto :goto_c

    :cond_25
    :goto_b
    move v3, v11

    :goto_c
    packed-switch v3, :pswitch_data_0

    goto :goto_d

    .line 58
    :pswitch_0
    iget v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzd:I

    .line 59
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzakz;->zza(I)V

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaw:Lcom/google/android/gms/internal/ads/zzagr;

    iget v3, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzd:I

    iget v4, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzf:I

    .line 60
    invoke-interface {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzagr;->zzt(II)Lcom/google/android/gms/internal/ads/zzaia;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzZ:Lcom/google/android/gms/internal/ads/zzaia;

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzi:Landroid/util/SparseArray;

    iget v3, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzd:I

    .line 61
    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :goto_d
    iput-object v10, v0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    return-void

    .line 57
    :cond_26
    const-string v1, "CodecId is missing in TrackEntry element"

    .line 58
    invoke-static {v1, v10}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 61
    :cond_27
    iget v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzab:I

    if-ne v1, v7, :cond_2e

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzi:Landroid/util/SparseArray;

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzah:I

    .line 63
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzakz;

    .line 64
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzakz;->zzd()V

    iget-wide v10, v0, Lcom/google/android/gms/internal/ads/zzala;->zzam:J

    cmp-long v2, v10, v5

    if-lez v2, :cond_28

    .line 65
    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzc:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzx:Lcom/google/android/gms/internal/ads/zzey;

    .line 66
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 67
    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzam:J

    .line 68
    invoke-virtual {v3, v4, v5}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 69
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    .line 70
    array-length v4, v3

    invoke-virtual {v2, v3, v4}, Lcom/google/android/gms/internal/ads/zzey;->zzb([BI)V

    :cond_28
    move v2, v9

    move v3, v2

    :goto_e
    iget v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaf:I

    if-ge v2, v4, :cond_29

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    .line 71
    aget v4, v4, v2

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_29
    move v2, v9

    :goto_f
    iget v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaf:I

    if-ge v2, v4, :cond_2c

    iget-wide v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzac:J

    .line 72
    iget v6, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzg:I

    mul-int/2addr v6, v2

    div-int/lit16 v6, v6, 0x3e8

    int-to-long v6, v6

    add-long/2addr v4, v6

    iget v6, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaj:I

    if-nez v2, :cond_2b

    iget-boolean v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzal:Z

    if-nez v2, :cond_2a

    or-int/lit8 v6, v6, 0x1

    :cond_2a
    move v7, v9

    goto :goto_10

    :cond_2b
    move v7, v2

    :goto_10
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    .line 73
    aget v2, v2, v7

    sub-int/2addr v3, v2

    move-wide/from16 v25, v4

    move v5, v2

    move v4, v6

    move v6, v3

    move-wide/from16 v2, v25

    .line 74
    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/internal/ads/zzala;->zzt(Lcom/google/android/gms/internal/ads/zzakz;JIII)V

    add-int/lit8 v2, v7, 0x1

    move v3, v6

    goto :goto_f

    :cond_2c
    iput v9, v0, Lcom/google/android/gms/internal/ads/zzala;->zzab:I

    return-void

    .line 48
    :cond_2d
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    .line 76
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 75
    move-object v2, v1

    check-cast v2, Lcom/google/android/gms/internal/ads/zzaku;

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzaku;->zzf:Ljava/lang/String;

    if-nez v2, :cond_2e

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzaku;->zzh:Ljava/lang/String;

    if-eqz v2, :cond_2e

    iput-object v2, v1, Lcom/google/android/gms/internal/ads/zzaku;->zzf:Ljava/lang/String;

    iget-object v2, v1, Lcom/google/android/gms/internal/ads/zzaku;->zzi:Ljava/lang/String;

    if-eqz v2, :cond_2e

    iput-object v2, v1, Lcom/google/android/gms/internal/ads/zzaku;->zzg:Ljava/lang/String;

    :cond_2e
    :goto_11
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x7ce7f5de -> :sswitch_22
        -0x7ce7f3b0 -> :sswitch_21
        -0x76567dc0 -> :sswitch_20
        -0x6a615338 -> :sswitch_1f
        -0x672350af -> :sswitch_1e
        -0x585f4fce -> :sswitch_1d
        -0x585f4fcd -> :sswitch_1c
        -0x51dc40b2 -> :sswitch_1b
        -0x37a9c464 -> :sswitch_1a
        -0x2016c535 -> :sswitch_19
        -0x2016c4e5 -> :sswitch_18
        -0x19552dbd -> :sswitch_17
        -0x1538b2ba -> :sswitch_16
        0x3c02325 -> :sswitch_15
        0x3c02353 -> :sswitch_14
        0x3c030c5 -> :sswitch_13
        0x4e81333 -> :sswitch_12
        0x4e86155 -> :sswitch_11
        0x4e86156 -> :sswitch_10
        0x5e8da3e -> :sswitch_f
        0x1a8350d6 -> :sswitch_e
        0x2056f406 -> :sswitch_d
        0x25e26ee2 -> :sswitch_c
        0x2b45174d -> :sswitch_b
        0x2b453ce4 -> :sswitch_a
        0x2c0618eb -> :sswitch_9
        0x2c065c6b -> :sswitch_8
        0x32fdf009 -> :sswitch_7
        0x3e4ca2d8 -> :sswitch_6
        0x54c61e47 -> :sswitch_5
        0x6bd6c624 -> :sswitch_4
        0x74446acb -> :sswitch_3
        0x7446132a -> :sswitch_2
        0x7446b0a6 -> :sswitch_1
        0x744ad97d -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

.method protected final zzj(IJ)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    const/16 v0, 0x88

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const/4 v4, 0x1

    if-eq p1, v0, :cond_21

    const/16 v0, 0x89

    if-eq p1, v0, :cond_20

    const/16 v0, 0x91

    if-eq p1, v0, :cond_1f

    const/16 v0, 0x92

    if-eq p1, v0, :cond_1e

    const/16 v0, 0xf0

    const-wide/16 v5, -0x1

    if-eq p1, v0, :cond_1c

    const/16 v0, 0xf1

    if-eq p1, v0, :cond_1b

    const/16 v0, 0x5031

    const/4 v5, 0x0

    .line 1
    const-string v6, " not supported"

    if-eq p1, v0, :cond_19

    const/16 v0, 0x5032

    if-eq p1, v0, :cond_17

    const/16 v0, 0x73c4

    if-eq p1, v0, :cond_16

    const/16 v0, 0x73c5

    if-eq p1, v0, :cond_15

    const/16 v0, 0x21

    const/4 v7, -0x1

    const/4 v8, 0x3

    const/4 v9, 0x2

    sparse-switch p1, :sswitch_data_0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    long-to-int p2, p2

    .line 31
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 32
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzD:I

    return-void

    :pswitch_1
    long-to-int p2, p2

    .line 29
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 30
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzC:I

    return-void

    :pswitch_2
    long-to-int p2, p2

    .line 52
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    .line 53
    invoke-static {p2}, Lcom/google/android/gms/internal/ads/zzi;->zzb(I)I

    move-result p1

    if-eq p1, v7, :cond_1d

    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 54
    iput p1, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzz:I

    return-void

    :pswitch_3
    long-to-int p2, p2

    .line 55
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    .line 56
    invoke-static {p2}, Lcom/google/android/gms/internal/ads/zzi;->zzc(I)I

    move-result p1

    if-eq p1, v7, :cond_1d

    iget-object p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 57
    iput p1, p2, Lcom/google/android/gms/internal/ads/zzakz;->zzA:I

    return-void

    :pswitch_4
    long-to-int p2, p2

    .line 58
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    if-eq p2, v4, :cond_1

    if-eq p2, v9, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 59
    iput v4, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzB:I

    return-void

    :cond_1
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 60
    iput v9, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzB:I

    return-void

    .line 57
    :sswitch_0
    iput-wide p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzB:J

    return-void

    :sswitch_1
    long-to-int p2, p2

    .line 45
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 46
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzg:I

    return-void

    :sswitch_2
    long-to-int p2, p2

    .line 47
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    if-eqz p2, :cond_5

    if-eq p2, v4, :cond_4

    if-eq p2, v9, :cond_3

    if-eq p2, v8, :cond_2

    goto/16 :goto_0

    :cond_2
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 48
    iput v8, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzt:I

    return-void

    :cond_3
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 49
    iput v9, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzt:I

    return-void

    :cond_4
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 50
    iput v4, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzt:I

    return-void

    :cond_5
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 51
    iput v1, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzt:I

    return-void

    :sswitch_3
    iput-wide p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzam:J

    return-void

    :sswitch_4
    long-to-int p2, p2

    .line 39
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 40
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzQ:I

    return-void

    .line 37
    :sswitch_5
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 38
    iput-wide p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzU:J

    return-void

    .line 35
    :sswitch_6
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 36
    iput-wide p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzT:J

    return-void

    :sswitch_7
    long-to-int p2, p2

    .line 33
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 34
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzh:I

    return-void

    :sswitch_8
    long-to-int p2, p2

    .line 61
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 62
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzp:I

    return-void

    :sswitch_9
    cmp-long p2, p2, v2

    if-nez p2, :cond_6

    move v1, v4

    .line 27
    :cond_6
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 28
    iput-boolean v1, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzX:Z

    return-void

    :sswitch_a
    long-to-int p2, p2

    .line 25
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 26
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzr:I

    return-void

    :sswitch_b
    long-to-int p2, p2

    .line 23
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 24
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzs:I

    return-void

    :sswitch_c
    long-to-int p2, p2

    .line 21
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 22
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzq:I

    return-void

    :sswitch_d
    long-to-int p2, p2

    .line 63
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    if-eqz p2, :cond_a

    if-eq p2, v4, :cond_9

    if-eq p2, v8, :cond_8

    const/16 p1, 0xf

    if-eq p2, p1, :cond_7

    goto/16 :goto_0

    :cond_7
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 64
    iput v8, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzy:I

    return-void

    :cond_8
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 65
    iput v4, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzy:I

    return-void

    :cond_9
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 66
    iput v9, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzy:I

    return-void

    :cond_a
    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 67
    iput v1, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzy:I

    return-void

    :sswitch_e
    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzA:J

    add-long/2addr p2, v0

    iput-wide p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzK:J

    return-void

    :sswitch_f
    cmp-long p1, p2, v2

    if-nez p1, :cond_b

    goto/16 :goto_0

    .line 70
    :cond_b
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x24

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p1, "AESSettingsCipherMode "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1

    :sswitch_10
    const-wide/16 v0, 0x5

    cmp-long p1, p2, v0

    if-nez p1, :cond_c

    goto/16 :goto_0

    .line 71
    :cond_c
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1d

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p1, "ContentEncAlgo "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1

    :sswitch_11
    cmp-long p1, p2, v2

    if-nez p1, :cond_d

    goto/16 :goto_0

    .line 72
    :cond_d
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x1e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p1, "EBMLReadVersion "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1

    :sswitch_12
    cmp-long p1, p2, v2

    if-ltz p1, :cond_e

    const-wide/16 v1, 0x2

    cmp-long p1, p2, v1

    if-gtz p1, :cond_e

    goto/16 :goto_0

    .line 73
    :cond_e
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    add-int/2addr p1, v0

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p1, "DocTypeReadVersion "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1

    :sswitch_13
    const-wide/16 v0, 0x3

    cmp-long p1, p2, v0

    if-nez p1, :cond_f

    goto/16 :goto_0

    .line 74
    :cond_f
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x1e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p1, "ContentCompAlgo "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1

    :sswitch_14
    long-to-int p2, p2

    .line 19
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 20
    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/ads/zzakz;->zzf(I)V

    return-void

    .line 73
    :sswitch_15
    iput-boolean v4, p0, Lcom/google/android/gms/internal/ads/zzala;->zzal:Z

    return-void

    .line 77
    :sswitch_16
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-nez v0, :cond_1d

    long-to-int p2, p2

    .line 75
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzs(I)V

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzO:I

    return-void

    :sswitch_17
    long-to-int p1, p2

    .line 78
    iput p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzak:I

    return-void

    :sswitch_18
    invoke-direct {p0, p2, p3}, Lcom/google/android/gms/internal/ads/zzala;->zzA(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzZ:J

    return-void

    :sswitch_19
    long-to-int p2, p2

    .line 17
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 18
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzd:I

    return-void

    :sswitch_1a
    long-to-int p2, p2

    .line 15
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 16
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzo:I

    return-void

    .line 78
    :sswitch_1b
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-nez v0, :cond_1d

    .line 79
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzs(I)V

    .line 80
    invoke-direct {p0, p2, p3}, Lcom/google/android/gms/internal/ads/zzala;->zzA(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzN:J

    return-void

    :sswitch_1c
    long-to-int p2, p2

    .line 13
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 14
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzn:I

    return-void

    :sswitch_1d
    long-to-int p2, p2

    .line 11
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 12
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzP:I

    return-void

    .line 81
    :sswitch_1e
    invoke-direct {p0, p2, p3}, Lcom/google/android/gms/internal/ads/zzala;->zzA(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzad:J

    return-void

    :sswitch_1f
    cmp-long p2, p2, v2

    if-nez p2, :cond_10

    move v1, v4

    .line 9
    :cond_10
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzq(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    .line 10
    iput-boolean v1, p1, Lcom/google/android/gms/internal/ads/zzaku;->zzd:Z

    return-void

    :sswitch_20
    long-to-int p2, p2

    if-eq p2, v4, :cond_14

    if-eq p2, v9, :cond_13

    const/16 p3, 0x11

    if-eq p2, p3, :cond_12

    if-eq p2, v0, :cond_11

    .line 82
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 83
    iput v7, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzf:I

    return-void

    .line 90
    :cond_11
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    const/4 p2, 0x5

    .line 91
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzf:I

    return-void

    .line 88
    :cond_12
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 89
    iput v8, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzf:I

    return-void

    .line 86
    :cond_13
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 87
    iput v4, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzf:I

    return-void

    .line 84
    :cond_14
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 85
    iput v9, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzf:I

    return-void

    .line 43
    :cond_15
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 44
    iput-wide p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zze:J

    return-void

    .line 41
    :cond_16
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzq(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    .line 42
    iput-wide p2, p1, Lcom/google/android/gms/internal/ads/zzaku;->zza:J

    return-void

    :cond_17
    cmp-long p1, p2, v2

    if-nez p1, :cond_18

    goto :goto_0

    .line 68
    :cond_18
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x23

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p1, "ContentEncodingScope "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1

    :cond_19
    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-nez p1, :cond_1a

    goto :goto_0

    .line 69
    :cond_1a
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x23

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p1, "ContentEncodingOrder "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1

    .line 75
    :cond_1b
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-nez v0, :cond_1d

    .line 76
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzs(I)V

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzP:J

    cmp-long p1, v0, v5

    if-nez p1, :cond_1d

    iput-wide p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzP:J

    return-void

    .line 73
    :cond_1c
    iget-boolean v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzI:Z

    if-nez v0, :cond_1d

    .line 77
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzs(I)V

    iget-wide v0, p0, Lcom/google/android/gms/internal/ads/zzala;->zzQ:J

    cmp-long p1, v0, v5

    if-nez p1, :cond_1d

    iput-wide p2, p0, Lcom/google/android/gms/internal/ads/zzala;->zzQ:J

    :cond_1d
    :goto_0
    return-void

    .line 7
    :cond_1e
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzq(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    .line 8
    iput-wide p2, p1, Lcom/google/android/gms/internal/ads/zzaku;->zzc:J

    return-void

    .line 5
    :cond_1f
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzq(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    .line 6
    iput-wide p2, p1, Lcom/google/android/gms/internal/ads/zzaku;->zzb:J

    return-void

    .line 3
    :cond_20
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzq(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    .line 4
    iput-wide p2, p1, Lcom/google/android/gms/internal/ads/zzaku;->zze:J

    return-void

    :cond_21
    cmp-long p2, p2, v2

    if-nez p2, :cond_22

    move v1, v4

    .line 1
    :cond_22
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 2
    iput-boolean v1, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzY:Z

    return-void

    :sswitch_data_0
    .sparse-switch
        0x83 -> :sswitch_20
        0x98 -> :sswitch_1f
        0x9b -> :sswitch_1e
        0x9f -> :sswitch_1d
        0xb0 -> :sswitch_1c
        0xb3 -> :sswitch_1b
        0xba -> :sswitch_1a
        0xd7 -> :sswitch_19
        0xe7 -> :sswitch_18
        0xee -> :sswitch_17
        0xf7 -> :sswitch_16
        0xfb -> :sswitch_15
        0x41e7 -> :sswitch_14
        0x4254 -> :sswitch_13
        0x4285 -> :sswitch_12
        0x42f7 -> :sswitch_11
        0x47e1 -> :sswitch_10
        0x47e8 -> :sswitch_f
        0x53ac -> :sswitch_e
        0x53b8 -> :sswitch_d
        0x54b0 -> :sswitch_c
        0x54b2 -> :sswitch_b
        0x54ba -> :sswitch_a
        0x55aa -> :sswitch_9
        0x55b2 -> :sswitch_8
        0x55ee -> :sswitch_7
        0x56aa -> :sswitch_6
        0x56bb -> :sswitch_5
        0x6264 -> :sswitch_4
        0x75a2 -> :sswitch_3
        0x7671 -> :sswitch_2
        0x23e383 -> :sswitch_1
        0x2ad7b1 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x55b9
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected final zzk(ID)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    const/16 v0, 0xb5

    if-eq p1, v0, :cond_1

    const/16 v0, 0x4489

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    return-void

    :pswitch_0
    double-to-float p2, p2

    .line 27
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 28
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzw:F

    return-void

    :pswitch_1
    double-to-float p2, p2

    .line 25
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 26
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzv:F

    return-void

    :pswitch_2
    double-to-float p2, p2

    .line 23
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 24
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzu:F

    return-void

    :pswitch_3
    double-to-float p2, p2

    .line 21
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 22
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzN:F

    return-void

    :pswitch_4
    double-to-float p2, p2

    .line 19
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 20
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzM:F

    return-void

    :pswitch_5
    double-to-float p2, p2

    .line 17
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 18
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzL:F

    return-void

    :pswitch_6
    double-to-float p2, p2

    .line 15
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 16
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzK:F

    return-void

    :pswitch_7
    double-to-float p2, p2

    .line 13
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 14
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzJ:F

    return-void

    :pswitch_8
    double-to-float p2, p2

    .line 11
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 12
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzI:F

    return-void

    :pswitch_9
    double-to-float p2, p2

    .line 9
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 10
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzH:F

    return-void

    :pswitch_a
    double-to-float p2, p2

    .line 7
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 8
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzG:F

    return-void

    :pswitch_b
    double-to-float p2, p2

    .line 5
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 6
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzF:F

    return-void

    :pswitch_c
    double-to-float p2, p2

    .line 3
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 4
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzE:F

    return-void

    :cond_0
    double-to-long p1, p2

    .line 28
    iput-wide p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzC:J

    return-void

    .line 1
    :cond_1
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    double-to-int p2, p2

    .line 2
    iput p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzS:I

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x55d1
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
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7673
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected final zzl(ILjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    const/16 v0, 0x85

    if-eq p1, v0, :cond_7

    const/16 v0, 0x86

    if-eq p1, v0, :cond_6

    const/16 v0, 0x4282

    if-eq p1, v0, :cond_3

    const/16 v0, 0x437c

    if-eq p1, v0, :cond_2

    const/16 v0, 0x536e

    if-eq p1, v0, :cond_1

    const v0, 0x22b59c

    if-eq p1, v0, :cond_0

    return-void

    .line 9
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 10
    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/ads/zzakz;->zzg(Ljava/lang/String;)V

    return-void

    .line 7
    :cond_1
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 8
    iput-object p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzb:Ljava/lang/String;

    return-void

    .line 5
    :cond_2
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzq(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    .line 6
    iput-object p2, p1, Lcom/google/android/gms/internal/ads/zzaku;->zzi:Ljava/lang/String;

    return-void

    .line 8
    :cond_3
    const-string p1, "webm"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "matroska"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x16

    .line 11
    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p1, "DocType "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not supported"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object p1

    throw p1

    .line 12
    :cond_5
    :goto_0
    invoke-static {p2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzE:Z

    return-void

    .line 3
    :cond_6
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 4
    iput-object p2, p1, Lcom/google/android/gms/internal/ads/zzakz;->zzc:Ljava/lang/String;

    return-void

    .line 1
    :cond_7
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzala;->zzq(I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzala;->zzG:Lcom/google/android/gms/internal/ads/zzaku;

    .line 2
    iput-object p2, p1, Lcom/google/android/gms/internal/ads/zzaku;->zzh:Ljava/lang/String;

    return-void
.end method

.method protected final zzm(IILcom/google/android/gms/internal/ads/zzagp;)V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v7, p3

    const/16 v3, 0xa1

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x2

    const/16 v8, 0xa3

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eq v1, v3, :cond_b

    if-eq v1, v8, :cond_b

    const/16 v3, 0xa5

    if-eq v1, v3, :cond_8

    const/16 v3, 0x41ed

    if-eq v1, v3, :cond_5

    const/16 v3, 0x4255

    if-eq v1, v3, :cond_4

    const/16 v3, 0x47e2

    if-eq v1, v3, :cond_3

    const/16 v3, 0x53ab

    if-eq v1, v3, :cond_2

    const/16 v3, 0x63a2

    if-eq v1, v3, :cond_1

    const/16 v3, 0x7672

    if-ne v1, v3, :cond_0

    .line 6
    invoke-direct/range {p0 .. p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 7
    new-array v3, v2, [B

    iput-object v3, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzx:[B

    .line 8
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzx:[B

    invoke-interface {v7, v1, v10, v2}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    return-void

    .line 71
    :cond_0
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0xf

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "Unexpected id: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 9
    :cond_1
    invoke-direct/range {p0 .. p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 10
    new-array v3, v2, [B

    iput-object v3, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzl:[B

    .line 11
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzl:[B

    invoke-interface {v7, v1, v10, v2}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    return-void

    .line 3
    :cond_2
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzs:Lcom/google/android/gms/internal/ads/zzey;

    .line 12
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v3

    invoke-static {v3, v10}, Ljava/util/Arrays;->fill([BB)V

    rsub-int/lit8 v3, v2, 0x4

    .line 13
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v4

    invoke-interface {v7, v4, v3, v2}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    .line 14
    invoke-virtual {v1, v10}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 15
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzey;->zzz()J

    move-result-wide v1

    long-to-int v1, v1

    iput v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzJ:I

    return-void

    .line 16
    :cond_3
    new-array v3, v2, [B

    .line 17
    invoke-interface {v7, v3, v10, v2}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    .line 18
    invoke-direct/range {p0 .. p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    new-instance v2, Lcom/google/android/gms/internal/ads/zzahz;

    invoke-direct {v2, v9, v3, v10, v10}, Lcom/google/android/gms/internal/ads/zzahz;-><init>(I[BII)V

    .line 19
    iput-object v2, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzk:Lcom/google/android/gms/internal/ads/zzahz;

    return-void

    .line 20
    :cond_4
    invoke-direct/range {p0 .. p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 21
    new-array v3, v2, [B

    iput-object v3, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzj:[B

    .line 22
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzj:[B

    invoke-interface {v7, v1, v10, v2}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    return-void

    .line 1
    :cond_5
    invoke-direct/range {p0 .. p1}, Lcom/google/android/gms/internal/ads/zzala;->zzr(I)V

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzH:Lcom/google/android/gms/internal/ads/zzakz;

    .line 2
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzakz;->zze()I

    move-result v3

    const v4, 0x64767643

    if-eq v3, v4, :cond_7

    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzakz;->zze()I

    move-result v3

    const v4, 0x64766343

    if-ne v3, v4, :cond_6

    goto :goto_0

    .line 3
    :cond_6
    invoke-interface {v7, v2}, Lcom/google/android/gms/internal/ads/zzagp;->zzf(I)V

    return-void

    .line 4
    :cond_7
    :goto_0
    new-array v3, v2, [B

    iput-object v3, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzO:[B

    .line 5
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzO:[B

    invoke-interface {v7, v1, v10, v2}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    return-void

    .line 22
    :cond_8
    iget v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzab:I

    if-eq v1, v6, :cond_9

    goto/16 :goto_e

    :cond_9
    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzi:Landroid/util/SparseArray;

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzah:I

    .line 23
    invoke-virtual {v1, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/ads/zzakz;

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzak:I

    if-ne v3, v5, :cond_a

    .line 24
    iget-object v1, v1, Lcom/google/android/gms/internal/ads/zzakz;->zzc:Ljava/lang/String;

    const-string v3, "V_VP9"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzx:Lcom/google/android/gms/internal/ads/zzey;

    .line 25
    invoke-virtual {v1, v2}, Lcom/google/android/gms/internal/ads/zzey;->zza(I)V

    .line 26
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v3

    invoke-interface {v7, v3, v10, v2}, Lcom/google/android/gms/internal/ads/zzagp;->zzc([BII)V

    iget-boolean v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzl:Z

    if-nez v3, :cond_22

    .line 27
    invoke-virtual {v1}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v3

    .line 28
    invoke-static {v3, v2}, Lcom/google/android/gms/internal/ads/zzdr;->zzj([BI)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 29
    invoke-virtual {v1, v10}, Lcom/google/android/gms/internal/ads/zzey;->zza(I)V

    return-void

    .line 30
    :cond_a
    invoke-interface {v7, v2}, Lcom/google/android/gms/internal/ads/zzagp;->zzf(I)V

    return-void

    :cond_b
    iget v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzab:I

    const/16 v11, 0x8

    if-nez v3, :cond_c

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzh:Lcom/google/android/gms/internal/ads/zzalc;

    .line 31
    invoke-virtual {v3, v7, v10, v9, v11}, Lcom/google/android/gms/internal/ads/zzalc;->zzb(Lcom/google/android/gms/internal/ads/zzagp;ZZI)J

    move-result-wide v12

    long-to-int v12, v12

    iput v12, v0, Lcom/google/android/gms/internal/ads/zzala;->zzah:I

    .line 32
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzalc;->zzc()I

    move-result v3

    iput v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzai:I

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v12, v0, Lcom/google/android/gms/internal/ads/zzala;->zzad:J

    iput v9, v0, Lcom/google/android/gms/internal/ads/zzala;->zzab:I

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzq:Lcom/google/android/gms/internal/ads/zzey;

    .line 33
    invoke-virtual {v3, v10}, Lcom/google/android/gms/internal/ads/zzey;->zza(I)V

    :cond_c
    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzi:Landroid/util/SparseArray;

    iget v12, v0, Lcom/google/android/gms/internal/ads/zzala;->zzah:I

    .line 34
    invoke-virtual {v3, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/internal/ads/zzakz;

    if-nez v3, :cond_d

    iget v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzai:I

    sub-int v1, v2, v1

    .line 35
    invoke-interface {v7, v1}, Lcom/google/android/gms/internal/ads/zzagp;->zzf(I)V

    iput v10, v0, Lcom/google/android/gms/internal/ads/zzala;->zzab:I

    return-void

    .line 36
    :cond_d
    invoke-virtual {v3}, Lcom/google/android/gms/internal/ads/zzakz;->zzd()V

    iget v12, v0, Lcom/google/android/gms/internal/ads/zzala;->zzab:I

    if-ne v12, v9, :cond_1f

    const/4 v12, 0x3

    .line 37
    invoke-direct {v0, v7, v12}, Lcom/google/android/gms/internal/ads/zzala;->zzu(Lcom/google/android/gms/internal/ads/zzagp;I)V

    iget-object v13, v0, Lcom/google/android/gms/internal/ads/zzala;->zzq:Lcom/google/android/gms/internal/ads/zzey;

    .line 38
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v14

    aget-byte v14, v14, v6

    and-int/lit8 v14, v14, 0x6

    shr-int/2addr v14, v9

    const/16 v15, 0xff

    if-nez v14, :cond_e

    iput v9, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaf:I

    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    .line 39
    invoke-static {v4, v9}, Lcom/google/android/gms/internal/ads/zzala;->zzB([II)[I

    move-result-object v4

    iput-object v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    iget v5, v0, Lcom/google/android/gms/internal/ads/zzala;->zzai:I

    sub-int/2addr v2, v5

    add-int/lit8 v2, v2, -0x3

    .line 40
    aput v2, v4, v10

    :goto_1
    move/from16 v21, v6

    move/from16 v17, v10

    move/from16 v19, v11

    goto/16 :goto_8

    .line 41
    :cond_e
    invoke-direct {v0, v7, v5}, Lcom/google/android/gms/internal/ads/zzala;->zzu(Lcom/google/android/gms/internal/ads/zzagp;I)V

    .line 42
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v16

    aget-byte v5, v16, v12

    and-int/2addr v5, v15

    add-int/2addr v5, v9

    iput v5, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaf:I

    iget-object v8, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    .line 43
    invoke-static {v8, v5}, Lcom/google/android/gms/internal/ads/zzala;->zzB([II)[I

    move-result-object v5

    iput-object v5, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    if-ne v14, v6, :cond_f

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzai:I

    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, -0x4

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaf:I

    .line 44
    div-int/2addr v2, v4

    .line 45
    invoke-static {v5, v10, v4, v2}, Ljava/util/Arrays;->fill([IIII)V

    goto :goto_1

    :cond_f
    if-ne v14, v9, :cond_12

    move v4, v10

    move v8, v4

    const/4 v5, 0x4

    :goto_2
    iget v12, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaf:I

    add-int/lit8 v12, v12, -0x1

    if-ge v4, v12, :cond_11

    iget-object v12, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    .line 46
    aput v10, v12, v4

    :goto_3
    add-int/lit8 v12, v5, 0x1

    .line 47
    invoke-direct {v0, v7, v12}, Lcom/google/android/gms/internal/ads/zzala;->zzu(Lcom/google/android/gms/internal/ads/zzagp;I)V

    .line 48
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v14

    aget-byte v5, v14, v5

    and-int/2addr v5, v15

    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    .line 49
    aget v17, v14, v4

    add-int v17, v17, v5

    aput v17, v14, v4

    if-eq v5, v15, :cond_10

    add-int v8, v8, v17

    add-int/lit8 v4, v4, 0x1

    move v5, v12

    goto :goto_2

    :cond_10
    move v5, v12

    goto :goto_3

    :cond_11
    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    iget v14, v0, Lcom/google/android/gms/internal/ads/zzala;->zzai:I

    sub-int/2addr v2, v14

    sub-int/2addr v2, v5

    sub-int/2addr v2, v8

    .line 50
    aput v2, v4, v12

    goto :goto_1

    :cond_12
    if-ne v14, v12, :cond_1e

    move v8, v10

    move v12, v8

    const/4 v5, 0x4

    :goto_4
    iget v14, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaf:I

    add-int/lit8 v14, v14, -0x1

    if-ge v8, v14, :cond_1a

    iget-object v14, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    .line 51
    aput v10, v14, v8

    add-int/lit8 v14, v5, 0x1

    .line 52
    invoke-direct {v0, v7, v14}, Lcom/google/android/gms/internal/ads/zzala;->zzu(Lcom/google/android/gms/internal/ads/zzagp;I)V

    .line 53
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v17

    aget-byte v17, v17, v5

    if-eqz v17, :cond_19

    move/from16 v17, v10

    :goto_5
    if-ge v10, v11, :cond_15

    rsub-int/lit8 v18, v10, 0x7

    move/from16 v19, v11

    shl-int v11, v9, v18

    .line 54
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v18

    aget-byte v18, v18, v5

    and-int v18, v18, v11

    if-eqz v18, :cond_14

    add-int/2addr v14, v10

    .line 55
    invoke-direct {v0, v7, v14}, Lcom/google/android/gms/internal/ads/zzala;->zzu(Lcom/google/android/gms/internal/ads/zzagp;I)V

    .line 56
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v18

    add-int/lit8 v20, v5, 0x1

    aget-byte v5, v18, v5

    and-int/2addr v5, v15

    not-int v11, v11

    and-int/2addr v5, v11

    move v11, v6

    int-to-long v6, v5

    :goto_6
    move/from16 v5, v20

    if-ge v5, v14, :cond_13

    shl-long v6, v6, v19

    .line 57
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v18

    add-int/lit8 v20, v5, 0x1

    aget-byte v5, v18, v5

    and-int/2addr v5, v15

    move/from16 v21, v11

    move/from16 v18, v12

    int-to-long v11, v5

    or-long/2addr v6, v11

    move/from16 v12, v18

    move/from16 v11, v21

    goto :goto_6

    :cond_13
    move/from16 v21, v11

    move/from16 v18, v12

    if-lez v8, :cond_16

    mul-int/lit8 v10, v10, 0x7

    add-int/lit8 v10, v10, 0x6

    const-wide/16 v11, 0x1

    shl-long v10, v11, v10

    const-wide/16 v22, -0x1

    add-long v10, v10, v22

    sub-long/2addr v6, v10

    goto :goto_7

    :cond_14
    move/from16 v21, v6

    move/from16 v18, v12

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v7, p3

    move/from16 v11, v19

    goto :goto_5

    :cond_15
    move/from16 v21, v6

    move/from16 v19, v11

    move/from16 v18, v12

    const-wide/16 v6, 0x0

    :cond_16
    :goto_7
    move v5, v14

    const-wide/32 v10, -0x80000000

    cmp-long v10, v6, v10

    if-ltz v10, :cond_18

    const-wide/32 v10, 0x7fffffff

    cmp-long v10, v6, v10

    if-gtz v10, :cond_18

    .line 59
    iget-object v10, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    long-to-int v6, v6

    if-eqz v8, :cond_17

    add-int/lit8 v7, v8, -0x1

    .line 58
    aget v7, v10, v7

    add-int/2addr v6, v7

    :cond_17
    aput v6, v10, v8

    add-int v12, v18, v6

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v7, p3

    move/from16 v10, v17

    move/from16 v11, v19

    move/from16 v6, v21

    goto/16 :goto_4

    .line 57
    :cond_18
    const-string v1, "EBML lacing sample size out of range."

    .line 59
    invoke-static {v1, v4}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    .line 61
    :cond_19
    const-string v1, "No valid varint length mask found"

    .line 60
    invoke-static {v1, v4}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    :cond_1a
    move/from16 v21, v6

    move/from16 v17, v10

    move/from16 v19, v11

    move/from16 v18, v12

    .line 58
    iget-object v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    iget v6, v0, Lcom/google/android/gms/internal/ads/zzala;->zzai:I

    sub-int/2addr v2, v6

    sub-int/2addr v2, v5

    sub-int v2, v2, v18

    .line 61
    aput v2, v4, v14

    .line 62
    :goto_8
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v2

    aget-byte v2, v2, v17

    shl-int/lit8 v2, v2, 0x8

    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v4

    aget-byte v4, v4, v9

    and-int/2addr v4, v15

    iget-wide v5, v0, Lcom/google/android/gms/internal/ads/zzala;->zzZ:J

    or-int/2addr v2, v4

    int-to-long v7, v2

    .line 63
    invoke-direct {v0, v7, v8}, Lcom/google/android/gms/internal/ads/zzala;->zzA(J)J

    move-result-wide v7

    add-long/2addr v5, v7

    iput-wide v5, v0, Lcom/google/android/gms/internal/ads/zzala;->zzac:J

    iget v2, v3, Lcom/google/android/gms/internal/ads/zzakz;->zzf:I

    if-eq v2, v9, :cond_1d

    const/16 v2, 0xa3

    if-ne v1, v2, :cond_1c

    .line 64
    invoke-virtual {v13}, Lcom/google/android/gms/internal/ads/zzey;->zzi()[B

    move-result-object v1

    aget-byte v1, v1, v21

    const/16 v2, 0x80

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_1b

    move v2, v9

    goto :goto_9

    :cond_1b
    move/from16 v2, v17

    :goto_9
    const/16 v1, 0xa3

    goto :goto_a

    :cond_1c
    move/from16 v2, v17

    goto :goto_a

    :cond_1d
    move v2, v9

    :goto_a
    iput v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaj:I

    move/from16 v11, v21

    iput v11, v0, Lcom/google/android/gms/internal/ads/zzala;->zzab:I

    move/from16 v2, v17

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzae:I

    const/16 v2, 0xa3

    goto :goto_b

    .line 71
    :cond_1e
    const-string v1, "Unexpected lacing value: 2"

    .line 65
    invoke-static {v1, v4}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v1

    throw v1

    :cond_1f
    move v2, v8

    :goto_b
    if-ne v1, v2, :cond_21

    .line 64
    :goto_c
    iget v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzae:I

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaf:I

    if-ge v1, v2, :cond_20

    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    .line 68
    aget v1, v2, v1

    move-object/from16 v7, p3

    const/4 v2, 0x0

    .line 69
    invoke-direct {v0, v7, v3, v1, v2}, Lcom/google/android/gms/internal/ads/zzala;->zzv(Lcom/google/android/gms/internal/ads/zzagp;Lcom/google/android/gms/internal/ads/zzakz;IZ)I

    move-result v5

    iget-wide v1, v0, Lcom/google/android/gms/internal/ads/zzala;->zzac:J

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzae:I

    iget v6, v3, Lcom/google/android/gms/internal/ads/zzakz;->zzg:I

    mul-int/2addr v4, v6

    div-int/lit16 v4, v4, 0x3e8

    int-to-long v10, v4

    add-long/2addr v1, v10

    iget v4, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaj:I

    const/4 v6, 0x0

    move-wide/from16 v24, v1

    move-object v1, v3

    move-wide/from16 v2, v24

    .line 70
    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/internal/ads/zzala;->zzt(Lcom/google/android/gms/internal/ads/zzakz;JIII)V

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzae:I

    add-int/2addr v2, v9

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzae:I

    move-object v3, v1

    goto :goto_c

    :cond_20
    const/4 v2, 0x0

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzab:I

    return-void

    :cond_21
    move-object/from16 v7, p3

    move-object v1, v3

    :goto_d
    iget v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzae:I

    iget v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzaf:I

    if-ge v2, v3, :cond_22

    iget-object v3, v0, Lcom/google/android/gms/internal/ads/zzala;->zzag:[I

    .line 66
    aget v4, v3, v2

    .line 67
    invoke-direct {v0, v7, v1, v4, v9}, Lcom/google/android/gms/internal/ads/zzala;->zzv(Lcom/google/android/gms/internal/ads/zzagp;Lcom/google/android/gms/internal/ads/zzakz;IZ)I

    move-result v4

    aput v4, v3, v2

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzae:I

    add-int/2addr v2, v9

    iput v2, v0, Lcom/google/android/gms/internal/ads/zzala;->zzae:I

    goto :goto_d

    :cond_22
    :goto_e
    return-void
.end method
