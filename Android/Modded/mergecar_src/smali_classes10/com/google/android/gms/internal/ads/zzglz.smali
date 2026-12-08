.class final Lcom/google/android/gms/internal/ads/zzglz;
.super Lcom/google/android/gms/internal/ads/zzglw;
.source "com.google.android.gms:play-services-ads@@25.5.0"


# instance fields
.field private final zza:Ljava/util/Map;

.field private final zzb:Lcom/google/android/gms/internal/ads/zzgko;

.field private final zzc:Landroid/util/DisplayMetrics;


# direct methods
.method constructor <init>(Lcom/google/android/gms/internal/ads/zzayj;Lcom/google/android/gms/internal/ads/zzgko;Ljava/util/Map;Landroid/util/DisplayMetrics;Lcom/google/android/gms/internal/ads/zzgsw;)V
    .locals 7

    const/16 v0, 0x7b

    .line 1
    invoke-virtual {p5, v0}, Lcom/google/android/gms/internal/ads/zzgsw;->zza(I)Lcom/google/android/gms/internal/ads/zzgsu;

    move-result-object v6

    const-string v2, "c0TU4lHC6C/bYaxtEE8QAGFBQIOX7tyE0z3SjGdPT1bW1Qfj9M5EcfzuP8CVO/cl"

    const-string v3, "GjUHf8W4qgMpLi/PmWNPmz4KkSyD9W0awPw3Lg5XxT0="

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    .line 2
    invoke-direct/range {v1 .. v6}, Lcom/google/android/gms/internal/ads/zzglw;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/internal/ads/zzayj;Lcom/google/android/gms/internal/ads/zzgko;Lcom/google/android/gms/internal/ads/zzgsu;)V

    iput-object v5, v1, Lcom/google/android/gms/internal/ads/zzglz;->zzb:Lcom/google/android/gms/internal/ads/zzgko;

    iput-object p3, v1, Lcom/google/android/gms/internal/ads/zzglz;->zza:Ljava/util/Map;

    iput-object p4, v1, Lcom/google/android/gms/internal/ads/zzglz;->zzc:Landroid/util/DisplayMetrics;

    return-void
.end method

.method private static zzb(DLandroid/util/DisplayMetrics;)J
    .locals 2

    .line 1
    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    float-to-double v0, p2

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    return-wide p0
.end method

.method private static zzc(Landroid/util/DisplayMetrics;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 1
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/4 v0, 0x0

    cmpl-float p0, p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method protected final zza(Ljava/lang/reflect/Method;Lcom/google/android/gms/internal/ads/zzayj;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/reflect/InvocationTargetException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    .line 1
    iget-object v0, v1, Lcom/google/android/gms/internal/ads/zzglz;->zza:Ljava/util/Map;

    const-string v3, "nv"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/MotionEvent;

    :try_start_0
    const-string v4, ""

    iget-object v5, v1, Lcom/google/android/gms/internal/ads/zzglz;->zzc:Landroid/util/DisplayMetrics;

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v7, p1

    .line 2
    invoke-virtual {v7, v4, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    if-eqz v4, :cond_1e

    check-cast v4, [Ljava/lang/Object;

    .line 3
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzazh;->zza()Lcom/google/android/gms/internal/ads/zzazg;

    move-result-object v7

    const/4 v8, 0x0

    .line 4
    aget-object v9, v4, v8

    const/4 v10, 0x1

    if-eqz v9, :cond_0

    aget-object v11, v4, v10

    if-eqz v11, :cond_0

    .line 5
    check-cast v9, Ljava/lang/Long;

    .line 6
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Lcom/google/android/gms/internal/ads/zzazg;->zza(J)Lcom/google/android/gms/internal/ads/zzazg;

    aget-object v9, v4, v10

    check-cast v9, Ljava/lang/Long;

    .line 7
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Lcom/google/android/gms/internal/ads/zzazg;->zzb(J)Lcom/google/android/gms/internal/ads/zzazg;

    :cond_0
    const/4 v9, 0x2

    .line 8
    aget-object v11, v4, v9

    if-eqz v11, :cond_1

    .line 9
    check-cast v11, Ljava/lang/Long;

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    invoke-virtual {v7, v11, v12}, Lcom/google/android/gms/internal/ads/zzazg;->zzi(J)Lcom/google/android/gms/internal/ads/zzazg;

    :cond_1
    const/4 v11, 0x3

    .line 10
    aget-object v12, v4, v11

    if-eqz v12, :cond_2

    .line 11
    check-cast v12, Ljava/lang/Long;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    invoke-virtual {v7, v12, v13}, Lcom/google/android/gms/internal/ads/zzazg;->zzf(J)Lcom/google/android/gms/internal/ads/zzazg;

    :cond_2
    const/4 v12, 0x4

    .line 12
    aget-object v13, v4, v12

    if-eqz v13, :cond_3

    .line 13
    check-cast v13, Ljava/lang/Long;

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-virtual {v7, v13, v14}, Lcom/google/android/gms/internal/ads/zzazg;->zzc(J)Lcom/google/android/gms/internal/ads/zzazg;

    :cond_3
    const/4 v13, 0x5

    .line 14
    aget-object v13, v4, v13

    const-wide/16 v14, 0x0

    if-eqz v13, :cond_5

    .line 15
    check-cast v13, Ljava/lang/Long;

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    cmp-long v13, v16, v14

    if-eqz v13, :cond_4

    sget-object v13, Lcom/google/android/gms/internal/ads/zzazv;->zzb:Lcom/google/android/gms/internal/ads/zzazv;

    goto :goto_0

    .line 43
    :cond_4
    sget-object v13, Lcom/google/android/gms/internal/ads/zzazv;->zza:Lcom/google/android/gms/internal/ads/zzazv;

    .line 16
    :goto_0
    invoke-virtual {v7, v13}, Lcom/google/android/gms/internal/ads/zzazg;->zzh(Lcom/google/android/gms/internal/ads/zzazv;)Lcom/google/android/gms/internal/ads/zzazg;

    :cond_5
    const/4 v13, 0x6

    .line 17
    aget-object v13, v4, v13

    if-eqz v13, :cond_6

    .line 18
    check-cast v13, Ljava/lang/Long;

    move/from16 p1, v8

    move/from16 v16, v9

    invoke-virtual {v13}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Lcom/google/android/gms/internal/ads/zzazg;->zzk(J)Lcom/google/android/gms/internal/ads/zzazg;

    goto :goto_1

    :cond_6
    move/from16 p1, v8

    move/from16 v16, v9

    :goto_1
    const/4 v8, 0x7

    .line 19
    aget-object v8, v4, v8

    if-eqz v8, :cond_7

    .line 20
    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Lcom/google/android/gms/internal/ads/zzazg;->zzj(J)Lcom/google/android/gms/internal/ads/zzazg;

    :cond_7
    const/16 v8, 0x8

    .line 21
    aget-object v4, v4, v8

    if-eqz v4, :cond_9

    .line 22
    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v4, v8, v14

    if-eqz v4, :cond_8

    sget-object v4, Lcom/google/android/gms/internal/ads/zzazv;->zzb:Lcom/google/android/gms/internal/ads/zzazv;

    goto :goto_2

    .line 43
    :cond_8
    sget-object v4, Lcom/google/android/gms/internal/ads/zzazv;->zza:Lcom/google/android/gms/internal/ads/zzazv;

    .line 23
    :goto_2
    invoke-virtual {v7, v4}, Lcom/google/android/gms/internal/ads/zzazg;->zzl(Lcom/google/android/gms/internal/ads/zzazv;)Lcom/google/android/gms/internal/ads/zzazg;

    .line 24
    :cond_9
    monitor-enter p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v4, v1, Lcom/google/android/gms/internal/ads/zzglz;->zzb:Lcom/google/android/gms/internal/ads/zzgko;

    const-string v8, "pDhnvyaBDukinBXEI62QosMjGrhZA5oC5BLbshq7BPBaZdUQ+Zk6vmntKPHVJRvU"

    const-string v9, "qKXwzXGF9Ij9Y7Vc/UEAIoTV3WJcIgBae3Cihs9xPIc="

    .line 25
    invoke-interface {v4, v8, v9}, Lcom/google/android/gms/internal/ads/zzgko;->zzc(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v4

    if-eqz v4, :cond_1d

    .line 26
    move-object v8, v4

    check-cast v8, Ljava/lang/reflect/Method;

    const-string v8, "nv"

    .line 27
    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/MotionEvent;

    const-string v9, ""

    filled-new-array {v8, v5}, [Ljava/lang/Object;

    move-result-object v8

    .line 28
    invoke-virtual {v4, v9, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/Object;

    if-eqz v4, :cond_1c

    check-cast v4, [Ljava/lang/Object;

    .line 29
    aget-object v8, v4, p1

    if-eqz v8, :cond_a

    .line 30
    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzayj;->zzh(J)Lcom/google/android/gms/internal/ads/zzayj;

    .line 31
    :cond_a
    aget-object v8, v4, v10

    if-eqz v8, :cond_b

    .line 32
    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzayj;->zzi(J)Lcom/google/android/gms/internal/ads/zzayj;

    .line 33
    :cond_b
    aget-object v8, v4, v16

    if-eqz v8, :cond_c

    .line 34
    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzayj;->zzj(J)Lcom/google/android/gms/internal/ads/zzayj;

    .line 35
    :cond_c
    aget-object v8, v4, v11

    if-eqz v8, :cond_d

    .line 36
    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzayj;->zzv(J)Lcom/google/android/gms/internal/ads/zzayj;

    .line 37
    :cond_d
    aget-object v4, v4, v12

    if-eqz v4, :cond_e

    .line 38
    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzayj;->zzw(J)Lcom/google/android/gms/internal/ads/zzayj;

    :cond_e
    const-string v4, "oe"

    .line 39
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zzgjg;

    if-nez v4, :cond_f

    goto :goto_3

    .line 60
    :cond_f
    iget-wide v8, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zza:J

    cmp-long v10, v8, v14

    if-lez v10, :cond_10

    .line 40
    invoke-virtual {v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzayj;->zzz(J)Lcom/google/android/gms/internal/ads/zzayj;

    :cond_10
    iget-wide v8, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzb:J

    cmp-long v10, v8, v14

    if-lez v10, :cond_11

    .line 41
    invoke-virtual {v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzayj;->zzy(J)Lcom/google/android/gms/internal/ads/zzayj;

    :cond_11
    iget-wide v8, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzc:J

    cmp-long v10, v8, v14

    if-lez v10, :cond_12

    .line 42
    invoke-virtual {v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzayj;->zzx(J)Lcom/google/android/gms/internal/ads/zzayj;

    :cond_12
    iget-wide v8, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzd:J

    cmp-long v4, v8, v14

    if-lez v4, :cond_13

    .line 43
    invoke-virtual {v2, v8, v9}, Lcom/google/android/gms/internal/ads/zzayj;->zzA(J)Lcom/google/android/gms/internal/ads/zzayj;

    .line 39
    :cond_13
    :goto_3
    const-string v4, "oe"

    .line 44
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zzgjg;

    if-nez v4, :cond_14

    goto/16 :goto_4

    .line 70
    :cond_14
    iget-wide v8, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zza:J

    cmp-long v8, v8, v14

    if-eqz v8, :cond_17

    .line 45
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzglz;->zzc(Landroid/util/DisplayMetrics;)Z

    move-result v8

    if-eqz v8, :cond_17

    iget-wide v8, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zze:D

    if-eqz v5, :cond_16

    .line 46
    move-object v10, v5

    check-cast v10, Landroid/util/DisplayMetrics;

    invoke-static {v8, v9, v5}, Lcom/google/android/gms/internal/ads/zzglz;->zzb(DLandroid/util/DisplayMetrics;)J

    move-result-wide v8

    .line 47
    invoke-virtual {v7, v8, v9}, Lcom/google/android/gms/internal/ads/zzazg;->zzn(J)Lcom/google/android/gms/internal/ads/zzazg;

    iget v8, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzh:F

    iget v9, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzf:F

    sub-float/2addr v8, v9

    float-to-double v8, v8

    .line 48
    invoke-static {v8, v9, v5}, Lcom/google/android/gms/internal/ads/zzglz;->zzb(DLandroid/util/DisplayMetrics;)J

    move-result-wide v8

    .line 49
    invoke-virtual {v7, v8, v9}, Lcom/google/android/gms/internal/ads/zzazg;->zzo(J)Lcom/google/android/gms/internal/ads/zzazg;

    iget v8, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzi:F

    iget v9, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzg:F

    sub-float/2addr v8, v9

    float-to-double v8, v8

    .line 50
    invoke-static {v8, v9, v5}, Lcom/google/android/gms/internal/ads/zzglz;->zzb(DLandroid/util/DisplayMetrics;)J

    move-result-wide v8

    .line 51
    invoke-virtual {v7, v8, v9}, Lcom/google/android/gms/internal/ads/zzazg;->zzp(J)Lcom/google/android/gms/internal/ads/zzazg;

    iget v8, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzf:F

    float-to-double v8, v8

    .line 52
    invoke-static {v8, v9, v5}, Lcom/google/android/gms/internal/ads/zzglz;->zzb(DLandroid/util/DisplayMetrics;)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Lcom/google/android/gms/internal/ads/zzazg;->zzs(J)Lcom/google/android/gms/internal/ads/zzazg;

    iget v8, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzg:F

    float-to-double v8, v8

    .line 53
    invoke-static {v8, v9, v5}, Lcom/google/android/gms/internal/ads/zzglz;->zzb(DLandroid/util/DisplayMetrics;)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Lcom/google/android/gms/internal/ads/zzazg;->zzt(J)Lcom/google/android/gms/internal/ads/zzazg;

    const-string v8, "nv"

    .line 54
    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/MotionEvent;

    if-eqz v8, :cond_17

    iget v9, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzf:F

    iget v10, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzh:F

    sub-float/2addr v9, v10

    .line 55
    invoke-virtual {v8}, Landroid/view/MotionEvent;->getRawX()F

    move-result v10

    add-float/2addr v9, v10

    invoke-virtual {v8}, Landroid/view/MotionEvent;->getX()F

    move-result v10

    sub-float/2addr v9, v10

    float-to-double v9, v9

    .line 56
    invoke-static {v9, v10, v5}, Lcom/google/android/gms/internal/ads/zzglz;->zzb(DLandroid/util/DisplayMetrics;)J

    move-result-wide v9

    cmp-long v11, v9, v14

    if-eqz v11, :cond_15

    .line 57
    invoke-virtual {v7, v9, v10}, Lcom/google/android/gms/internal/ads/zzazg;->zzq(J)Lcom/google/android/gms/internal/ads/zzazg;

    :cond_15
    iget v9, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzg:F

    iget v4, v4, Lcom/google/android/gms/internal/ads/zzgjg;->zzi:F

    sub-float/2addr v9, v4

    .line 58
    invoke-virtual {v8}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    add-float/2addr v9, v4

    invoke-virtual {v8}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    sub-float/2addr v9, v4

    float-to-double v8, v9

    .line 59
    invoke-static {v8, v9, v5}, Lcom/google/android/gms/internal/ads/zzglz;->zzb(DLandroid/util/DisplayMetrics;)J

    move-result-wide v8

    cmp-long v4, v8, v14

    if-eqz v4, :cond_17

    .line 60
    invoke-virtual {v7, v8, v9}, Lcom/google/android/gms/internal/ads/zzazg;->zzr(J)Lcom/google/android/gms/internal/ads/zzazg;

    goto :goto_4

    .line 61
    :cond_16
    throw v6

    .line 62
    :cond_17
    :goto_4
    invoke-virtual {v2, v7}, Lcom/google/android/gms/internal/ads/zzayj;->zzM(Lcom/google/android/gms/internal/ads/zzazg;)Lcom/google/android/gms/internal/ads/zzayj;

    const-string v4, "ro"

    .line 63
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/internal/ads/zzgjh;

    if-eqz v0, :cond_1a

    .line 64
    invoke-static {v5}, Lcom/google/android/gms/internal/ads/zzglz;->zzc(Landroid/util/DisplayMetrics;)Z

    move-result v4

    if-nez v4, :cond_18

    goto :goto_6

    :cond_18
    move/from16 v8, p1

    .line 73
    :goto_5
    array-length v4, v0

    add-int/lit8 v4, v4, -0x2

    if-gt v8, v4, :cond_1a

    .line 65
    aget-object v4, v0, v8

    .line 66
    invoke-static {}, Lcom/google/android/gms/internal/ads/zzazh;->zza()Lcom/google/android/gms/internal/ads/zzazg;

    move-result-object v7

    iget v9, v4, Lcom/google/android/gms/internal/ads/zzgjh;->zza:F

    float-to-double v9, v9

    if-eqz v5, :cond_19

    .line 67
    move-object v11, v5

    check-cast v11, Landroid/util/DisplayMetrics;

    invoke-static {v9, v10, v5}, Lcom/google/android/gms/internal/ads/zzglz;->zzb(DLandroid/util/DisplayMetrics;)J

    move-result-wide v9

    invoke-virtual {v7, v9, v10}, Lcom/google/android/gms/internal/ads/zzazg;->zza(J)Lcom/google/android/gms/internal/ads/zzazg;

    iget v4, v4, Lcom/google/android/gms/internal/ads/zzgjh;->zzb:F

    float-to-double v9, v4

    .line 68
    invoke-static {v9, v10, v5}, Lcom/google/android/gms/internal/ads/zzglz;->zzb(DLandroid/util/DisplayMetrics;)J

    move-result-wide v9

    invoke-virtual {v7, v9, v10}, Lcom/google/android/gms/internal/ads/zzazg;->zzb(J)Lcom/google/android/gms/internal/ads/zzazg;

    .line 69
    invoke-virtual {v7}, Lcom/google/android/gms/internal/ads/zzigw;->zzbm()Lcom/google/android/gms/internal/ads/zzihc;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/internal/ads/zzazh;

    .line 70
    invoke-virtual {v2, v4}, Lcom/google/android/gms/internal/ads/zzayj;->zzN(Lcom/google/android/gms/internal/ads/zzazh;)Lcom/google/android/gms/internal/ads/zzayj;

    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 71
    :cond_19
    throw v6

    .line 72
    :cond_1a
    :goto_6
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1b

    .line 73
    invoke-virtual {v3}, Landroid/view/MotionEvent;->recycle()V

    :cond_1b
    return-void

    .line 74
    :cond_1c
    :try_start_2
    throw v6

    .line 75
    :cond_1d
    throw v6

    :catchall_0
    move-exception v0

    .line 72
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v0

    .line 76
    :cond_1e
    throw v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    if-eqz v3, :cond_1f

    .line 73
    invoke-virtual {v3}, Landroid/view/MotionEvent;->recycle()V

    .line 77
    :cond_1f
    throw v0
.end method
