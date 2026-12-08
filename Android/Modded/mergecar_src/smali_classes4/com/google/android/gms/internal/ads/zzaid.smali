.class public final Lcom/google/android/gms/internal/ads/zzaid;
.super Ljava/lang/Object;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field public final zza:Ljava/util/List;

.field public final zzb:I

.field public final zzc:Ljava/lang/String;

.field public final zzd:I


# direct methods
.method private constructor <init>(Ljava/util/List;ILjava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/ads/zzaid;->zza:Ljava/util/List;

    iput p2, p0, Lcom/google/android/gms/internal/ads/zzaid;->zzb:I

    iput-object p3, p0, Lcom/google/android/gms/internal/ads/zzaid;->zzc:Ljava/lang/String;

    iput p4, p0, Lcom/google/android/gms/internal/ads/zzaid;->zzd:I

    return-void
.end method

.method public static zza(Lcom/google/android/gms/internal/ads/zzey;)Lcom/google/android/gms/internal/ads/zzaid;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/gms/internal/ads/zzat;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1
    :try_start_0
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzB()I

    move-result v1

    if-nez v1, :cond_a

    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    shr-int/lit8 v2, v1, 0x1

    const/4 v3, 0x1

    and-int/2addr v1, v3

    const-string v4, "L"

    const/4 v5, 0x4

    const/4 v6, 0x0

    if-eqz v1, :cond_3

    .line 4
    :try_start_1
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzey;->zzk(I)V

    .line 5
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v1

    shr-int/2addr v1, v5

    .line 6
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v7

    shr-int/lit8 v7, v7, 0x5

    .line 7
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v8

    and-int/lit8 v8, v8, 0x3f

    .line 8
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v9

    shr-int/lit8 v10, v9, 0x1

    and-int/2addr v9, v3

    if-eqz v9, :cond_0

    const-string v4, "H"

    .line 9
    :cond_0
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v9

    .line 10
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzey;->zzk(I)V

    and-int/lit8 v1, v1, 0x7

    if-le v1, v3, :cond_2

    .line 11
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v8

    move v11, v6

    :goto_0
    add-int/lit8 v12, v1, -0x1

    if-ge v11, v12, :cond_2

    rsub-int/lit8 v12, v11, 0x7

    shr-int v12, v8, v12

    and-int/2addr v12, v3

    if-eqz v12, :cond_1

    .line 12
    invoke-virtual {v0, v3}, Lcom/google/android/gms/internal/ads/zzey;->zzk(I)V

    :cond_1
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 13
    :cond_2
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v1

    mul-int/2addr v1, v5

    .line 14
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzey;->zzk(I)V

    const/4 v1, 0x6

    .line 15
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/ads/zzey;->zzk(I)V

    goto :goto_1

    :cond_3
    move v7, v6

    move v9, v7

    move v10, v9

    .line 16
    :goto_1
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v1

    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzg()I

    move-result v8

    move v11, v6

    move v12, v11

    :goto_2
    const/16 v13, 0xc

    const/16 v14, 0xd

    if-ge v11, v1, :cond_6

    .line 17
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v15

    and-int/lit8 v15, v15, 0x1f

    if-eq v15, v14, :cond_4

    if-eq v15, v13, :cond_4

    .line 18
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzt()I

    move-result v13

    goto :goto_3

    :cond_4
    move v13, v3

    :goto_3
    move v14, v6

    :goto_4
    if-ge v14, v13, :cond_5

    .line 19
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzt()I

    move-result v15

    add-int/lit8 v16, v15, 0x4

    add-int v12, v12, v16

    .line 20
    invoke-virtual {v0, v15}, Lcom/google/android/gms/internal/ads/zzey;->zzk(I)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    :cond_5
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 21
    :cond_6
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/ads/zzey;->zzh(I)V

    .line 22
    new-array v8, v12, [B

    move v11, v6

    move v12, v11

    :goto_5
    if-ge v11, v1, :cond_9

    .line 23
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzs()I

    move-result v15

    and-int/lit8 v15, v15, 0x1f

    if-eq v15, v14, :cond_7

    if-eq v15, v13, :cond_7

    .line 24
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzt()I

    move-result v15

    goto :goto_6

    :cond_7
    move v15, v3

    :goto_6
    move/from16 v16, v3

    move v3, v6

    :goto_7
    if-ge v3, v15, :cond_8

    .line 25
    invoke-virtual {v0}, Lcom/google/android/gms/internal/ads/zzey;->zzt()I

    move-result v13

    .line 26
    sget-object v14, Lcom/google/android/gms/internal/ads/zzgv;->zza:[B

    invoke-static {v14, v6, v8, v12, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v12, v12, 0x4

    .line 27
    invoke-virtual {v0, v8, v12, v13}, Lcom/google/android/gms/internal/ads/zzey;->zzm([BII)V

    add-int/2addr v12, v13

    add-int/lit8 v3, v3, 0x1

    const/16 v13, 0xc

    const/16 v14, 0xd

    goto :goto_7

    :cond_8
    add-int/lit8 v11, v11, 0x1

    move/from16 v3, v16

    const/16 v13, 0xc

    const/16 v14, 0xd

    goto :goto_5

    :cond_9
    move/from16 v16, v3

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "vvc1.%d.%s%d"

    .line 28
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v1, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/internal/ads/zzaid;

    .line 29
    invoke-static {v8}, Lcom/google/android/gms/internal/ads/zzgzb;->zzj(Ljava/lang/Object;)Lcom/google/android/gms/internal/ads/zzgzb;

    move-result-object v3

    and-int/lit8 v2, v2, 0x3

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v7, v7, 0x8

    invoke-direct {v1, v3, v2, v0, v7}, Lcom/google/android/gms/internal/ads/zzaid;-><init>(Ljava/util/List;ILjava/lang/String;I)V

    return-object v1

    .line 1
    :cond_a
    const-string v0, "Unsupported VVC version"

    const/4 v1, 0x0

    .line 2
    invoke-static {v0, v1}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception v0

    .line 29
    const-string v1, "Error parsing VVC configuration"

    .line 30
    invoke-static {v1, v0}, Lcom/google/android/gms/internal/ads/zzat;->zzb(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/google/android/gms/internal/ads/zzat;

    move-result-object v0

    throw v0
.end method
