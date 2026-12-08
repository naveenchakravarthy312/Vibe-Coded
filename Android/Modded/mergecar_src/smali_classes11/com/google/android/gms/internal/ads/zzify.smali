.class abstract Lcom/google/android/gms/internal/ads/zzify;
.super Lcom/google/android/gms/internal/ads/zzigb;
.source "com.google.android.gms:play-services-ads-api@@25.5.0"


# instance fields
.field private final zzf:[B

.field private final zzg:I

.field private zzh:I

.field private zzi:I

.field private final zzj:I

.field private zzk:I

.field private zzl:I


# direct methods
.method synthetic constructor <init>([BIIZ[B)V
    .locals 0

    const/4 p4, 0x0

    .line 1
    invoke-direct {p0, p4}, Lcom/google/android/gms/internal/ads/zzigb;-><init>([B)V

    const p4, 0x7fffffff

    iput p4, p0, Lcom/google/android/gms/internal/ads/zzify;->zzl:I

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzf:[B

    add-int/2addr p3, p2

    iput p3, p0, Lcom/google/android/gms/internal/ads/zzify;->zzg:I

    iput p3, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzj:I

    return-void
.end method

.method private final zzO(I)V
    .locals 1

    iput p1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzl:I

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzg:I

    if-le p1, v0, :cond_0

    move p1, v0

    :cond_0
    iput p1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    return-void
.end method


# virtual methods
.method public final zzA()J
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1
    iget v1, v0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    iget v2, v0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    sub-int/2addr v2, v1

    const/16 v3, 0x8

    if-lt v2, v3, :cond_0

    .line 2
    iget-object v2, v0, Lcom/google/android/gms/internal/ads/zzify;->zzf:[B

    add-int/lit8 v4, v1, 0x8

    iput v4, v0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    .line 3
    aget-byte v4, v2, v1

    int-to-long v4, v4

    add-int/lit8 v6, v1, 0x1

    aget-byte v6, v2, v6

    int-to-long v6, v6

    const-wide/16 v8, 0xff

    and-long/2addr v6, v8

    and-long/2addr v4, v8

    shl-long/2addr v6, v3

    add-int/lit8 v3, v1, 0x2

    aget-byte v3, v2, v3

    int-to-long v10, v3

    add-int/lit8 v3, v1, 0x3

    aget-byte v3, v2, v3

    int-to-long v12, v3

    add-int/lit8 v3, v1, 0x4

    aget-byte v3, v2, v3

    int-to-long v14, v3

    add-int/lit8 v3, v1, 0x5

    aget-byte v3, v2, v3

    move-wide/from16 v16, v8

    int-to-long v8, v3

    add-int/lit8 v3, v1, 0x6

    aget-byte v3, v2, v3

    move/from16 v18, v1

    int-to-long v0, v3

    add-int/lit8 v3, v18, 0x7

    aget-byte v2, v2, v3

    int-to-long v2, v2

    and-long v10, v10, v16

    or-long/2addr v4, v6

    and-long v6, v12, v16

    const/16 v12, 0x10

    shl-long/2addr v10, v12

    or-long/2addr v4, v10

    and-long v10, v14, v16

    const/16 v12, 0x18

    shl-long/2addr v6, v12

    or-long/2addr v4, v6

    and-long v6, v8, v16

    const/16 v8, 0x20

    shl-long v8, v10, v8

    or-long/2addr v4, v8

    and-long v0, v0, v16

    const/16 v8, 0x28

    shl-long/2addr v6, v8

    or-long/2addr v4, v6

    and-long v2, v2, v16

    const/16 v6, 0x30

    shl-long/2addr v0, v6

    or-long/2addr v0, v4

    const/16 v4, 0x38

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0

    .line 1
    :cond_0
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v1, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 2
    throw v0
.end method

.method public final zzB(I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzihu;
        }
    .end annotation

    if-ltz p1, :cond_3

    .line 2
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    add-int v1, v0, p1

    if-gez v1, :cond_1

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzj:I

    sub-int/2addr v0, v1

    const v1, 0x7fffffff

    sub-int v0, v1, v0

    if-gt p1, v0, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    new-instance p1, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v0, "Protocol message was too large.  May be malicious.  Use CodedInputStream.setSizeLimit() to increase the size limit. If reading multiple messages, consider resetting the counter between each message using CodedInputStream.resetSizeCounter()."

    .line 6
    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 7
    throw p1

    .line 2
    :cond_1
    :goto_0
    iget p1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzl:I

    if-gt v1, p1, :cond_2

    .line 5
    invoke-direct {p0, v1}, Lcom/google/android/gms/internal/ads/zzify;->zzO(I)V

    return p1

    .line 2
    :cond_2
    new-instance p1, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v0, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    .line 3
    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 4
    throw p1

    .line 1
    :cond_3
    new-instance p1, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v0, "CodedInputStream encountered an embedded string or message which claimed to have negative size."

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 2
    throw p1
.end method

.method public final zzC(I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/google/android/gms/internal/ads/zzify;->zzO(I)V

    return-void
.end method

.method public final zzD()I
    .locals 2

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzl:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final zzE()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final zzF()I
    .locals 2

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzj:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public final zzG()B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    if-eq v0, v1, :cond_0

    .line 2
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzf:[B

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    .line 3
    aget-byte v0, v1, v0

    return v0

    .line 1
    :cond_0
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v1, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 2
    throw v0
.end method

.method public final zzH(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 3
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    sub-int/2addr v0, v1

    if-le p1, v0, :cond_0

    goto :goto_0

    :cond_0
    add-int/2addr v1, p1

    .line 2
    iput v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    return-void

    :cond_1
    :goto_0
    if-gez p1, :cond_2

    .line 3
    new-instance p1, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v0, "CodedInputStream encountered an embedded string or message which claimed to have negative size."

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 4
    throw p1

    :cond_2
    new-instance p1, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v0, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    .line 1
    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 2
    throw p1
.end method

.method public final zza()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzE()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzk:I

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzu()I

    move-result v0

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzk:I

    ushr-int/lit8 v1, v0, 0x3

    if-eqz v1, :cond_1

    return v0

    :cond_1
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v1, "Protocol message contained an invalid tag (zero)."

    .line 2
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 3
    throw v0
.end method

.method public final zzb(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzihu;
        }
    .end annotation

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzk:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v0, "Protocol message end-group tag did not match expected tag."

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 2
    throw p1
.end method

.method public final zzc(I)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    and-int/lit8 v0, p1, 0x7

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    if-eq v0, v2, :cond_4

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    const/4 v3, 0x4

    const/4 v4, 0x3

    if-eq v0, v4, :cond_2

    if-eq v0, v3, :cond_1

    const/4 p1, 0x5

    if-ne v0, p1, :cond_0

    .line 9
    invoke-virtual {p0, v3}, Lcom/google/android/gms/internal/ads/zzify;->zzH(I)V

    return v2

    .line 1
    :cond_0
    new-instance p1, Lcom/google/android/gms/internal/ads/zziht;

    const-string v0, "Protocol message tag had invalid wire type."

    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zziht;-><init>(Ljava/lang/String;)V

    .line 2
    throw p1

    .line 10
    :cond_1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzigb;->zzL()V

    return v1

    .line 11
    :cond_2
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzigb;->zzM()V

    ushr-int/2addr p1, v4

    shl-int/2addr p1, v4

    or-int/2addr p1, v3

    .line 12
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzify;->zzb(I)V

    return v2

    .line 13
    :cond_3
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzu()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzify;->zzH(I)V

    return v2

    :cond_4
    const/16 p1, 0x8

    .line 14
    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/ads/zzify;->zzH(I)V

    return v2

    .line 2
    :cond_5
    iget p1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    iget v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    sub-int/2addr p1, v0

    const-string v0, "CodedInputStream encountered a malformed varint."

    const/16 v3, 0xa

    if-lt p1, v3, :cond_8

    :goto_0
    if-ge v1, v3, :cond_7

    iget-object p1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzf:[B

    iget v4, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    .line 3
    aget-byte p1, p1, v4

    if-ltz p1, :cond_6

    goto :goto_2

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 8
    :cond_7
    new-instance p1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 4
    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 5
    throw p1

    :cond_8
    :goto_1
    if-ge v1, v3, :cond_a

    .line 6
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzG()B

    move-result p1

    if-gez p1, :cond_9

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_9
    :goto_2
    return v2

    .line 13
    :cond_a
    new-instance p1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 7
    invoke-direct {p1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 8
    throw p1
.end method

.method public final zzd()D
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzA()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public final zze()F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzz()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public final zzf()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzy()J

    move-result-wide v0

    return-wide v0
.end method

.method public final zzg()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzy()J

    move-result-wide v0

    return-wide v0
.end method

.method public final zzh()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzv()I

    move-result v0

    return v0
.end method

.method public final zzi()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzA()J

    move-result-wide v0

    return-wide v0
.end method

.method public final zzj()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzz()I

    move-result v0

    return v0
.end method

.method public final zzk()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzy()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final zzl()Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzu()I

    move-result v0

    if-lez v0, :cond_1

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    sub-int/2addr v1, v2

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzf:[B

    new-instance v3, Ljava/lang/String;

    .line 6
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v1, v2, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    return-object v3

    :cond_1
    :goto_0
    if-nez v0, :cond_2

    .line 1
    const-string v0, ""

    return-object v0

    :cond_2
    if-gez v0, :cond_3

    .line 3
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v1, "CodedInputStream encountered an embedded string or message which claimed to have negative size."

    .line 4
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 5
    throw v0

    .line 6
    :cond_3
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v1, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    .line 2
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 3
    throw v0
.end method

.method public final zzm()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzu()I

    move-result v0

    if-lez v0, :cond_1

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    sub-int/2addr v1, v2

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzf:[B

    .line 6
    invoke-static {v1, v2, v0}, Lcom/google/android/gms/internal/ads/zzijw;->zze([BII)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    return-object v1

    :cond_1
    :goto_0
    if-nez v0, :cond_2

    .line 1
    const-string v0, ""

    return-object v0

    :cond_2
    if-gtz v0, :cond_3

    .line 3
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v1, "CodedInputStream encountered an embedded string or message which claimed to have negative size."

    .line 4
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 5
    throw v0

    .line 6
    :cond_3
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v1, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    .line 2
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 3
    throw v0
.end method

.method public final zzn()Lcom/google/android/gms/internal/ads/zzifx;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzu()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    iget v3, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    sub-int/2addr v2, v3

    if-gt v0, v2, :cond_0

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzf:[B

    .line 9
    invoke-static {v2, v3, v0, v1}, Lcom/google/android/gms/internal/ads/zzifx;->zzu([BIIZ)Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v1

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    return-object v1

    :cond_0
    if-nez v0, :cond_1

    .line 8
    sget-object v0, Lcom/google/android/gms/internal/ads/zzifx;->zza:Lcom/google/android/gms/internal/ads/zzifx;

    return-object v0

    :cond_1
    if-lez v0, :cond_2

    iget v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    iget v3, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    sub-int/2addr v2, v3

    if-gt v0, v2, :cond_2

    add-int/2addr v0, v3

    iput v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzf:[B

    .line 6
    invoke-static {v2, v3, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 7
    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzifx;->zzw([BZ)Lcom/google/android/gms/internal/ads/zzifx;

    move-result-object v0

    return-object v0

    :cond_2
    if-gtz v0, :cond_3

    .line 3
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v1, "CodedInputStream encountered an embedded string or message which claimed to have negative size."

    .line 4
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 5
    throw v0

    .line 7
    :cond_3
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v1, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    .line 2
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 3
    throw v0
.end method

.method public final zzo()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzu()I

    move-result v0

    return v0
.end method

.method public final zzp()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzv()I

    move-result v0

    return v0
.end method

.method public final zzq()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzz()I

    move-result v0

    return v0
.end method

.method public final zzr()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzA()J

    move-result-wide v0

    return-wide v0
.end method

.method public final zzs()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzu()I

    move-result v0

    ushr-int/lit8 v1, v0, 0x1

    and-int/lit8 v0, v0, 0x1

    neg-int v0, v0

    xor-int/2addr v0, v1

    return v0
.end method

.method public final zzt()J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzy()J

    move-result-wide v0

    const/4 v2, 0x1

    ushr-long v2, v0, v2

    const-wide/16 v4, 0x1

    and-long/2addr v0, v4

    neg-long v0, v0

    xor-long/2addr v0, v2

    return-wide v0
.end method

.method protected abstract zzu()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract zzv()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final zzw()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzv()I

    move-result v0

    return v0
.end method

.method protected final zzx()I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    const-string v0, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    :try_start_0
    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    iget-object v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzf:[B

    add-int/lit8 v3, v1, 0x1

    aget-byte v4, v2, v1

    if-ltz v4, :cond_0

    goto/16 :goto_1

    :cond_0
    add-int/lit8 v5, v1, 0x2

    .line 2
    aget-byte v3, v2, v3

    shl-int/lit8 v3, v3, 0x7

    xor-int/2addr v3, v4

    if-gez v3, :cond_1

    xor-int/lit8 v4, v3, -0x80

    :goto_0
    move v3, v5

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v1, 0x3

    .line 3
    aget-byte v5, v2, v5

    shl-int/lit8 v5, v5, 0xe

    xor-int/2addr v3, v5

    if-ltz v3, :cond_2

    xor-int/lit16 v1, v3, 0x3f80

    move v3, v4

    move v4, v1

    goto :goto_1

    :cond_2
    add-int/lit8 v5, v1, 0x4

    .line 4
    aget-byte v4, v2, v4

    shl-int/lit8 v4, v4, 0x15

    xor-int/2addr v3, v4

    if-gez v3, :cond_3

    const v1, -0x1fc080

    xor-int v4, v3, v1

    goto :goto_0

    :cond_3
    add-int/lit8 v4, v1, 0x5

    .line 5
    aget-byte v5, v2, v5

    shl-int/lit8 v6, v5, 0x1c

    xor-int/2addr v3, v6

    const v6, 0xfe03f80

    xor-int/2addr v3, v6

    if-gez v5, :cond_6

    add-int/lit8 v5, v1, 0x6

    .line 6
    aget-byte v4, v2, v4

    if-gez v4, :cond_5

    add-int/lit8 v4, v1, 0x7

    aget-byte v5, v2, v5

    if-gez v5, :cond_6

    add-int/lit8 v5, v1, 0x8

    aget-byte v4, v2, v4

    if-gez v4, :cond_5

    add-int/lit8 v4, v1, 0x9

    aget-byte v5, v2, v5

    if-gez v5, :cond_6

    add-int/lit8 v1, v1, 0xa

    aget-byte v2, v2, v4

    if-ltz v2, :cond_4

    move v4, v3

    move v3, v1

    goto :goto_1

    .line 12
    :cond_4
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v2, "CodedInputStream encountered a malformed varint."

    .line 7
    invoke-direct {v1, v2}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 8
    throw v1

    :cond_5
    move v4, v3

    goto :goto_0

    :cond_6
    move v7, v4

    move v4, v3

    move v3, v7

    .line 1
    :goto_1
    iput v3, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    if-gt v3, v1, :cond_7

    return v4

    :cond_7
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 9
    invoke-direct {v1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 10
    throw v1
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/google/android/gms/internal/ads/zzihu; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v1

    .line 8
    iget v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    iget v3, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    if-le v2, v3, :cond_8

    .line 13
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 11
    invoke-direct {v1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 12
    throw v1

    .line 13
    :cond_8
    throw v1

    .line 6
    :catch_1
    new-instance v1, Lcom/google/android/gms/internal/ads/zzihu;

    .line 14
    invoke-direct {v1, v0}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 15
    throw v1
.end method

.method public final zzy()J
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    const-wide/16 v2, 0x0

    if-ne v1, v0, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v4, p0, Lcom/google/android/gms/internal/ads/zzify;->zzf:[B

    add-int/lit8 v5, v0, 0x1

    .line 1
    aget-byte v6, v4, v0

    if-ltz v6, :cond_1

    iput v5, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    int-to-long v0, v6

    return-wide v0

    :cond_1
    sub-int/2addr v1, v5

    const/16 v7, 0x9

    if-lt v1, v7, :cond_a

    add-int/lit8 v1, v0, 0x2

    .line 2
    aget-byte v5, v4, v5

    shl-int/lit8 v5, v5, 0x7

    xor-int/2addr v5, v6

    if-gez v5, :cond_2

    xor-int/lit8 v0, v5, -0x80

    int-to-long v2, v0

    goto/16 :goto_3

    :cond_2
    add-int/lit8 v6, v0, 0x3

    .line 3
    aget-byte v1, v4, v1

    shl-int/lit8 v1, v1, 0xe

    xor-int/2addr v1, v5

    if-ltz v1, :cond_3

    xor-int/lit16 v0, v1, 0x3f80

    int-to-long v2, v0

    :goto_0
    move v1, v6

    goto/16 :goto_3

    :cond_3
    add-int/lit8 v5, v0, 0x4

    .line 4
    aget-byte v6, v4, v6

    shl-int/lit8 v6, v6, 0x15

    xor-int/2addr v1, v6

    if-gez v1, :cond_4

    const v0, -0x1fc080

    xor-int/2addr v0, v1

    int-to-long v2, v0

    move v1, v5

    goto/16 :goto_3

    :cond_4
    add-int/lit8 v6, v0, 0x5

    .line 5
    aget-byte v5, v4, v5

    int-to-long v7, v5

    int-to-long v9, v1

    const/16 v1, 0x1c

    shl-long/2addr v7, v1

    xor-long/2addr v7, v9

    cmp-long v1, v7, v2

    if-ltz v1, :cond_5

    const-wide/32 v0, 0xfe03f80

    xor-long v2, v7, v0

    goto :goto_0

    :cond_5
    add-int/lit8 v1, v0, 0x6

    .line 6
    aget-byte v5, v4, v6

    int-to-long v5, v5

    const/16 v9, 0x23

    shl-long/2addr v5, v9

    xor-long/2addr v5, v7

    cmp-long v7, v5, v2

    if-gez v7, :cond_6

    const-wide v2, -0x7f01fc080L

    :goto_1
    xor-long/2addr v2, v5

    goto :goto_3

    :cond_6
    add-int/lit8 v7, v0, 0x7

    .line 7
    aget-byte v1, v4, v1

    int-to-long v8, v1

    const/16 v1, 0x2a

    shl-long/2addr v8, v1

    xor-long/2addr v5, v8

    cmp-long v1, v5, v2

    if-ltz v1, :cond_7

    const-wide v0, 0x3f80fe03f80L

    :goto_2
    xor-long v2, v5, v0

    move v1, v7

    goto :goto_3

    :cond_7
    add-int/lit8 v1, v0, 0x8

    .line 8
    aget-byte v7, v4, v7

    int-to-long v7, v7

    const/16 v9, 0x31

    shl-long/2addr v7, v9

    xor-long/2addr v5, v7

    cmp-long v7, v5, v2

    if-gez v7, :cond_8

    const-wide v2, -0x1fc07f01fc080L

    goto :goto_1

    :cond_8
    add-int/lit8 v7, v0, 0x9

    .line 9
    aget-byte v1, v4, v1

    int-to-long v8, v1

    const/16 v1, 0x38

    shl-long/2addr v8, v1

    xor-long/2addr v5, v8

    cmp-long v1, v5, v2

    if-ltz v1, :cond_9

    const-wide v0, 0xfe03f80fe03f80L

    goto :goto_2

    :cond_9
    add-int/lit8 v1, v0, 0xa

    .line 10
    aget-byte v0, v4, v7

    int-to-long v7, v0

    const/16 v0, 0x3f

    shl-long/2addr v7, v0

    xor-long v4, v5, v7

    cmp-long v0, v4, v2

    if-ltz v0, :cond_a

    const-wide v2, -0x7f01fc07f01fc080L    # -6.838959413692434E-304

    xor-long/2addr v2, v4

    .line 2
    :goto_3
    iput v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    return-wide v2

    :cond_a
    :goto_4
    const/4 v0, 0x0

    :goto_5
    const/16 v1, 0x40

    if-ge v0, v1, :cond_c

    .line 11
    invoke-virtual {p0}, Lcom/google/android/gms/internal/ads/zzify;->zzG()B

    move-result v1

    and-int/lit8 v4, v1, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v0

    or-long/2addr v2, v4

    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_b

    return-wide v2

    :cond_b
    add-int/lit8 v0, v0, 0x7

    goto :goto_5

    .line 10
    :cond_c
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v1, "CodedInputStream encountered a malformed varint."

    .line 12
    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 13
    throw v0
.end method

.method public final zzz()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1
    iget v0, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    iget v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzh:I

    sub-int/2addr v1, v0

    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    .line 2
    iget-object v1, p0, Lcom/google/android/gms/internal/ads/zzify;->zzf:[B

    add-int/lit8 v2, v0, 0x4

    iput v2, p0, Lcom/google/android/gms/internal/ads/zzify;->zzi:I

    .line 3
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v4, v0, 0x2

    aget-byte v4, v1, v4

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v0, v0, 0x3

    aget-byte v0, v1, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v1, v3, 0x8

    or-int/2addr v1, v2

    shl-int/lit8 v2, v4, 0x10

    or-int/2addr v1, v2

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v1

    return v0

    .line 1
    :cond_0
    new-instance v0, Lcom/google/android/gms/internal/ads/zzihu;

    const-string v1, "While parsing a protocol message, the input ended unexpectedly in the middle of a field.  This could mean either that the input has been truncated or that an embedded message misreported its own length."

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/ads/zzihu;-><init>(Ljava/lang/String;)V

    .line 2
    throw v0
.end method
