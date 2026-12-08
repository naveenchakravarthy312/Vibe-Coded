.class public abstract Lcom/inmobi/media/j30;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static a:I = -0x80000000

.field public static b:Ljava/lang/Boolean; = null

.field public static c:Ljava/lang/String; = null

.field public static d:Ljava/lang/String; = null

.field public static e:Ljava/lang/String; = null

.field public static f:Ljava/lang/String; = null

.field public static g:Ljava/lang/String; = null

.field public static h:Ljava/lang/String; = null

.field public static i:I = -0x80000000

.field public static j:Ljava/lang/String;

.field public static k:Ljava/lang/String;

.field public static l:Ljava/lang/String;

.field public static m:Ljava/lang/String;

.field public static n:Landroid/location/Location;


# direct methods
.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/16 v0, 0x20

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p0, :cond_c

    .line 437
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    move v4, v1

    move v5, v4

    :goto_0
    if-gt v4, v3, :cond_5

    if-nez v5, :cond_0

    move v6, v4

    goto :goto_1

    :cond_0
    move v6, v3

    .line 442
    :goto_1
    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 443
    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v6

    if-gtz v6, :cond_1

    move v6, v2

    goto :goto_2

    :cond_1
    move v6, v1

    :goto_2
    if-nez v5, :cond_3

    if-nez v6, :cond_2

    move v5, v2

    goto :goto_0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-nez v6, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_5
    :goto_3
    add-int/2addr v3, v2

    .line 718
    invoke-virtual {p0, v4, v3}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    .line 719
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 720
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_c

    .line 998
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    move v4, v1

    move v5, v4

    :goto_4
    if-gt v4, v3, :cond_b

    if-nez v5, :cond_6

    move v6, v4

    goto :goto_5

    :cond_6
    move v6, v3

    .line 1003
    :goto_5
    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 1004
    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v6

    if-gtz v6, :cond_7

    move v6, v2

    goto :goto_6

    :cond_7
    move v6, v1

    :goto_6
    if-nez v5, :cond_9

    if-nez v6, :cond_8

    move v5, v2

    goto :goto_4

    :cond_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_9
    if-nez v6, :cond_a

    goto :goto_7

    :cond_a
    add-int/lit8 v3, v3, -0x1

    goto :goto_4

    :cond_b
    :goto_7
    add-int/2addr v3, v2

    .line 1301
    invoke-virtual {p0, v4, v3}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    .line 1302
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_8

    :cond_c
    const-string p0, ""

    :goto_8
    const-string v3, "-"

    if-eqz p1, :cond_19

    .line 1327
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v2

    move v5, v1

    move v6, v5

    :goto_9
    if-gt v5, v4, :cond_12

    if-nez v6, :cond_d

    move v7, v5

    goto :goto_a

    :cond_d
    move v7, v4

    .line 1332
    :goto_a
    invoke-virtual {p1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 1333
    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v7

    if-gtz v7, :cond_e

    move v7, v2

    goto :goto_b

    :cond_e
    move v7, v1

    :goto_b
    if-nez v6, :cond_10

    if-nez v7, :cond_f

    move v6, v2

    goto :goto_9

    :cond_f
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    :cond_10
    if-nez v7, :cond_11

    goto :goto_c

    :cond_11
    add-int/lit8 v4, v4, -0x1

    goto :goto_9

    :cond_12
    :goto_c
    add-int/2addr v4, v2

    .line 1651
    invoke-virtual {p1, v5, v4}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v4

    .line 1652
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1653
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_19

    .line 1974
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v2

    move v5, v1

    move v6, v5

    :goto_d
    if-gt v5, v4, :cond_18

    if-nez v6, :cond_13

    move v7, v5

    goto :goto_e

    :cond_13
    move v7, v4

    .line 1979
    :goto_e
    invoke-virtual {p1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 1980
    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v7

    if-gtz v7, :cond_14

    move v7, v2

    goto :goto_f

    :cond_14
    move v7, v1

    :goto_f
    if-nez v6, :cond_16

    if-nez v7, :cond_15

    move v6, v2

    goto :goto_d

    :cond_15
    add-int/lit8 v5, v5, 0x1

    goto :goto_d

    :cond_16
    if-nez v7, :cond_17

    goto :goto_10

    :cond_17
    add-int/lit8 v4, v4, -0x1

    goto :goto_d

    :cond_18
    :goto_10
    add-int/2addr v4, v2

    .line 2320
    invoke-virtual {p1, v5, v4}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    .line 2321
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_19
    if-eqz p2, :cond_26

    .line 2346
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v2

    move v4, v1

    move v5, v4

    :goto_11
    if-gt v4, p1, :cond_1f

    if-nez v5, :cond_1a

    move v6, v4

    goto :goto_12

    :cond_1a
    move v6, p1

    .line 2351
    :goto_12
    invoke-virtual {p2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 2352
    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v6

    if-gtz v6, :cond_1b

    move v6, v2

    goto :goto_13

    :cond_1b
    move v6, v1

    :goto_13
    if-nez v5, :cond_1d

    if-nez v6, :cond_1c

    move v5, v2

    goto :goto_11

    :cond_1c
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_1d
    if-nez v6, :cond_1e

    goto :goto_14

    :cond_1e
    add-int/lit8 p1, p1, -0x1

    goto :goto_11

    :cond_1f
    :goto_14
    add-int/2addr p1, v2

    .line 2713
    invoke-virtual {p2, v4, p1}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    .line 2714
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2715
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_26

    .line 3079
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, v2

    move v4, v1

    move v5, v4

    :goto_15
    if-gt v4, p1, :cond_25

    if-nez v5, :cond_20

    move v6, v4

    goto :goto_16

    :cond_20
    move v6, p1

    .line 3084
    :goto_16
    invoke-virtual {p2, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 3085
    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v6

    if-gtz v6, :cond_21

    move v6, v2

    goto :goto_17

    :cond_21
    move v6, v1

    :goto_17
    if-nez v5, :cond_23

    if-nez v6, :cond_22

    move v5, v2

    goto :goto_15

    :cond_22
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    :cond_23
    if-nez v6, :cond_24

    goto :goto_18

    :cond_24
    add-int/lit8 p1, p1, -0x1

    goto :goto_15

    :cond_25
    :goto_18
    add-int/2addr p1, v2

    .line 3468
    invoke-virtual {p2, v4, p1}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    .line 3469
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_26
    return-object p0
.end method

.method public static final a(I)Lkotlin/Unit;
    .locals 3

    .line 164
    sput p0, Lcom/inmobi/media/j30;->a:I

    .line 165
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 166
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 167
    const-string v1, "user_age"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;IZ)V

    .line 168
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Landroid/location/Location;)Lkotlin/Unit;
    .locals 3

    .line 174
    sput-object p0, Lcom/inmobi/media/j30;->n:Landroid/location/Location;

    .line 175
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 176
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 178
    invoke-static {p0}, Lcom/inmobi/media/j30;->b(Landroid/location/Location;)Ljava/lang/String;

    move-result-object p0

    .line 179
    const-string v1, "user_location"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 180
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    .line 169
    sput-object p0, Lcom/inmobi/media/j30;->c:Ljava/lang/String;

    .line 170
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 171
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 172
    const-string v1, "user_age_group"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 173
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static a()V
    .locals 4

    const/4 v0, 0x0

    .line 3470
    sput-object v0, Lcom/inmobi/media/j30;->f:Ljava/lang/String;

    .line 3471
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const-string v2, "user_info_store"

    if-eqz v1, :cond_0

    .line 3472
    sget-object v3, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    const-string v3, "user_city_code"

    invoke-virtual {v1, v3}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 3473
    :cond_0
    sput-object v0, Lcom/inmobi/media/j30;->g:Ljava/lang/String;

    .line 3474
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v1, :cond_1

    .line 3475
    sget-object v3, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    const-string v3, "user_state_code"

    invoke-virtual {v1, v3}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    .line 3476
    :cond_1
    sput-object v0, Lcom/inmobi/media/j30;->h:Ljava/lang/String;

    .line 3477
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_2

    .line 3478
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v0, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    const-string v1, "user_country_code"

    invoke-virtual {v0, v1}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    :cond_2
    return-void
.end method

.method public static final a(Landroid/content/Context;Z)V
    .locals 1

    .line 162
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "user_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    .line 163
    const-string v0, "user_age_restricted"

    invoke-static {p0, v0, p1}, Lcom/inmobi/media/lp;->a(Lcom/inmobi/media/lp;Ljava/lang/String;Z)V

    return-void
.end method

.method public static a(Z)V
    .locals 2

    .line 1
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/j30;->b:Ljava/lang/Boolean;

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 3
    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Z)V

    .line 161
    sget-object p0, Lcom/inmobi/media/k80;->i:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_0
    return-void
.end method

.method public static b(Landroid/location/Location;)Ljava/lang/String;
    .locals 7

    .line 639
    invoke-virtual {p0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    invoke-virtual {p0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-virtual {p0}, Landroid/location/Location;->getAccuracy()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {p0}, Landroid/location/Location;->getTime()J

    move-result-wide v5

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b()Ljava/util/HashMap;
    .locals 11

    .line 11
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 12
    sget v1, Lcom/inmobi/media/j30;->a:I

    const-string v2, "user_info_store"

    const/high16 v3, -0x80000000

    if-eq v1, v3, :cond_0

    goto :goto_1

    .line 13
    :cond_0
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_1

    move v1, v3

    goto :goto_0

    .line 14
    :cond_1
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 15
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v4, "user_age"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 16
    :goto_0
    sput v1, Lcom/inmobi/media/j30;->a:I

    :goto_1
    if-lez v1, :cond_2

    .line 17
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "u-age"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    :cond_2
    sget v1, Lcom/inmobi/media/j30;->i:I

    if-eq v1, v3, :cond_3

    goto :goto_3

    .line 19
    :cond_3
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_4

    goto :goto_2

    .line 20
    :cond_4
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 21
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v4, "user_yob"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 22
    :goto_2
    sput v3, Lcom/inmobi/media/j30;->i:I

    move v1, v3

    :goto_3
    if-lez v1, :cond_5

    .line 23
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "u-yearofbirth"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    :cond_5
    sget-object v1, Lcom/inmobi/media/j30;->f:Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v1, :cond_6

    goto :goto_5

    .line 25
    :cond_6
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_7

    move-object v1, v3

    goto :goto_4

    .line 26
    :cond_7
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 27
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v4, "user_city_code"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 28
    :goto_4
    sput-object v1, Lcom/inmobi/media/j30;->f:Ljava/lang/String;

    .line 29
    :goto_5
    sget-object v4, Lcom/inmobi/media/j30;->g:Ljava/lang/String;

    if-eqz v4, :cond_8

    goto :goto_7

    .line 30
    :cond_8
    sget-object v4, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v4, :cond_9

    move-object v4, v3

    goto :goto_6

    .line 31
    :cond_9
    sget-object v5, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v4

    .line 32
    iget-object v4, v4, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v5, "user_state_code"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 33
    :goto_6
    sput-object v4, Lcom/inmobi/media/j30;->g:Ljava/lang/String;

    .line 34
    :goto_7
    sget-object v5, Lcom/inmobi/media/j30;->h:Ljava/lang/String;

    if-eqz v5, :cond_a

    goto :goto_9

    .line 35
    :cond_a
    sget-object v5, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v5, :cond_b

    move-object v5, v3

    goto :goto_8

    .line 36
    :cond_b
    sget-object v6, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v5, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v5

    .line 37
    iget-object v5, v5, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v6, "user_country_code"

    invoke-interface {v5, v6, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 38
    :goto_8
    sput-object v5, Lcom/inmobi/media/j30;->h:Ljava/lang/String;

    .line 39
    :goto_9
    invoke-static {v1, v4, v5}, Lcom/inmobi/media/j30;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 300
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    :goto_a
    if-gt v7, v4, :cond_11

    if-nez v8, :cond_c

    move v9, v7

    goto :goto_b

    :cond_c
    move v9, v4

    .line 305
    :goto_b
    invoke-virtual {v1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x20

    .line 306
    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v9

    if-gtz v9, :cond_d

    move v9, v5

    goto :goto_c

    :cond_d
    move v9, v6

    :goto_c
    if-nez v8, :cond_f

    if-nez v9, :cond_e

    move v8, v5

    goto :goto_a

    :cond_e
    add-int/lit8 v7, v7, 0x1

    goto :goto_a

    :cond_f
    if-nez v9, :cond_10

    goto :goto_d

    :cond_10
    add-int/lit8 v4, v4, -0x1

    goto :goto_a

    :cond_11
    :goto_d
    add-int/2addr v4, v5

    .line 586
    invoke-virtual {v1, v7, v4}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v4

    .line 587
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 588
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_12

    .line 589
    const-string v4, "u-location"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    :cond_12
    sget-object v1, Lcom/inmobi/media/j30;->c:Ljava/lang/String;

    if-eqz v1, :cond_13

    goto :goto_f

    .line 591
    :cond_13
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_14

    move-object v1, v3

    goto :goto_e

    .line 592
    :cond_14
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 593
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v4, "user_age_group"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 594
    :goto_e
    sput-object v1, Lcom/inmobi/media/j30;->c:Ljava/lang/String;

    :goto_f
    if-eqz v1, :cond_15

    .line 595
    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "u-agegroup"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 596
    :cond_15
    sget-object v1, Lcom/inmobi/media/j30;->d:Ljava/lang/String;

    if-eqz v1, :cond_16

    goto :goto_11

    .line 597
    :cond_16
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_17

    move-object v1, v3

    goto :goto_10

    .line 598
    :cond_17
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 599
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v4, "user_area_code"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 600
    :goto_10
    sput-object v1, Lcom/inmobi/media/j30;->d:Ljava/lang/String;

    :goto_11
    if-eqz v1, :cond_18

    .line 601
    const-string v4, "u-areacode"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 602
    :cond_18
    sget-object v1, Lcom/inmobi/media/j30;->e:Ljava/lang/String;

    if-eqz v1, :cond_19

    goto :goto_13

    .line 603
    :cond_19
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_1a

    move-object v1, v3

    goto :goto_12

    .line 604
    :cond_1a
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 605
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v4, "user_post_code"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 606
    :goto_12
    sput-object v1, Lcom/inmobi/media/j30;->e:Ljava/lang/String;

    :goto_13
    if-eqz v1, :cond_1b

    .line 607
    const-string v4, "u-postalcode"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 608
    :cond_1b
    sget-object v1, Lcom/inmobi/media/j30;->j:Ljava/lang/String;

    if-eqz v1, :cond_1c

    goto :goto_15

    .line 609
    :cond_1c
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_1d

    move-object v1, v3

    goto :goto_14

    .line 610
    :cond_1d
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 611
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v4, "user_gender"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 612
    :goto_14
    sput-object v1, Lcom/inmobi/media/j30;->j:Ljava/lang/String;

    :goto_15
    if-eqz v1, :cond_1e

    .line 613
    const-string v4, "u-gender"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 614
    :cond_1e
    sget-object v1, Lcom/inmobi/media/j30;->k:Ljava/lang/String;

    if-eqz v1, :cond_1f

    goto :goto_17

    .line 615
    :cond_1f
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_20

    move-object v1, v3

    goto :goto_16

    .line 616
    :cond_20
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 617
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v4, "user_education"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 618
    :goto_16
    sput-object v1, Lcom/inmobi/media/j30;->k:Ljava/lang/String;

    :goto_17
    if-eqz v1, :cond_21

    .line 619
    const-string v4, "u-education"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 620
    :cond_21
    sget-object v1, Lcom/inmobi/media/j30;->l:Ljava/lang/String;

    if-eqz v1, :cond_22

    goto :goto_19

    .line 621
    :cond_22
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_23

    move-object v1, v3

    goto :goto_18

    .line 622
    :cond_23
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 623
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v4, "user_language"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 624
    :goto_18
    sput-object v1, Lcom/inmobi/media/j30;->l:Ljava/lang/String;

    :goto_19
    if-eqz v1, :cond_24

    .line 625
    const-string v4, "u-language"

    invoke-virtual {v0, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 626
    :cond_24
    sget-object v1, Lcom/inmobi/media/j30;->m:Ljava/lang/String;

    if-eqz v1, :cond_25

    goto :goto_1b

    .line 627
    :cond_25
    sget-object v1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-nez v1, :cond_26

    goto :goto_1a

    .line 628
    :cond_26
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v1, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v1

    .line 629
    iget-object v1, v1, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v2, "user_interest"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 630
    :goto_1a
    sput-object v3, Lcom/inmobi/media/j30;->m:Ljava/lang/String;

    move-object v1, v3

    :goto_1b
    if-eqz v1, :cond_27

    .line 631
    const-string v2, "u-interests"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 632
    :cond_27
    invoke-static {}, Lcom/inmobi/media/j30;->d()Z

    move-result v1

    if-eqz v1, :cond_28

    .line 633
    const-string v1, "1"

    goto :goto_1c

    .line 635
    :cond_28
    const-string v1, "0"

    .line 636
    :goto_1c
    const-string v2, "u-age-restricted"

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 637
    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    .line 638
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method public static final b(I)Lkotlin/Unit;
    .locals 3

    .line 6
    sput p0, Lcom/inmobi/media/j30;->i:I

    .line 7
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 8
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 9
    const-string v1, "user_yob"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;IZ)V

    .line 10
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final b(Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    .line 1
    sput-object p0, Lcom/inmobi/media/j30;->d:Ljava/lang/String;

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 3
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 4
    const-string v1, "user_area_code"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 5
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static c()Landroid/location/Location;
    .locals 5

    .line 585
    sget-object v0, Lcom/inmobi/media/j30;->n:Landroid/location/Location;

    if-eqz v0, :cond_0

    return-object v0

    .line 586
    :cond_0
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    .line 587
    :cond_1
    sget-object v2, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "user_info_store"

    invoke-static {v0, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 588
    iget-object v0, v0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v2, "user_location"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v1

    .line 589
    :cond_2
    new-instance v2, Landroid/location/Location;

    const-string v3, ""

    invoke-direct {v2, v3}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 591
    :try_start_0
    new-instance v3, Lkotlin/text/Regex;

    const-string v4, ","

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v0, v4}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v0

    .line 899
    new-array v3, v4, [Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    .line 900
    check-cast v0, [Ljava/lang/String;

    .line 901
    aget-object v3, v0, v4

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/location/Location;->setLatitude(D)V

    const/4 v3, 0x1

    .line 902
    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/location/Location;->setLongitude(D)V

    const/4 v3, 0x2

    .line 903
    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/location/Location;->setAccuracy(F)V

    const/4 v3, 0x3

    .line 904
    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/location/Location;->setTime(J)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    .line 910
    :catch_0
    sput-object v1, Lcom/inmobi/media/j30;->n:Landroid/location/Location;

    return-object v1
.end method

.method public static final c(Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    .line 580
    sput-object p0, Lcom/inmobi/media/j30;->f:Ljava/lang/String;

    .line 581
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 582
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 583
    const-string v1, "user_city_code"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 584
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static c(I)V
    .locals 3

    const/high16 v0, -0x80000000

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string v1, "u-age"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/inmobi/media/j30$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda13;-><init>(I)V

    .line 576
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v1, v2}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 577
    sput v0, Lcom/inmobi/media/j30;->a:I

    .line 578
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_1

    .line 579
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "user_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    const-string v0, "user_age"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static c(Landroid/location/Location;)V
    .locals 3

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x4

    .line 911
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "u-latlong-accu"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "u-latlong-accu-fine"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "u-ll-ts"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "u-ll-ts-fine"

    aput-object v2, v0, v1

    .line 912
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 913
    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda7;-><init>(Landroid/location/Location;)V

    .line 1207
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v0, v1}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 1208
    sput-object p0, Lcom/inmobi/media/j30;->n:Landroid/location/Location;

    .line 1209
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_1

    .line 1210
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "user_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    const-string v0, "user_location"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static final d(Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    .line 11
    sput-object p0, Lcom/inmobi/media/j30;->h:Ljava/lang/String;

    .line 12
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 13
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 14
    const-string v1, "user_country_code"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 15
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static d(I)V
    .locals 3

    const/high16 v0, -0x80000000

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 16
    :cond_0
    const-string v1, "u-yearofbirth"

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 17
    new-instance v2, Lcom/inmobi/media/j30$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda3;-><init>(I)V

    .line 435
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v1, v2}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 436
    sput v0, Lcom/inmobi/media/j30;->i:I

    .line 437
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_1

    .line 438
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "user_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    const-string v0, "user_yob"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static d()Z
    .locals 3

    .line 1
    sget-object v0, Lcom/inmobi/media/j30;->b:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 2
    :cond_0
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 3
    sget-object v2, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v2, "user_info_store"

    invoke-static {v0, v2}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 4
    iget-object v0, v0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    const-string v2, "user_age_restricted"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 5
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 6
    sput-object v0, Lcom/inmobi/media/j30;->b:Ljava/lang/Boolean;

    .line 10
    :cond_1
    sget-object v0, Lcom/inmobi/media/j30;->b:Ljava/lang/Boolean;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :cond_2
    return v1
.end method

.method public static final e(Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    .line 1
    sput-object p0, Lcom/inmobi/media/j30;->k:Ljava/lang/String;

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 3
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 4
    const-string v1, "user_education"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 5
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final f(Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    .line 1
    sput-object p0, Lcom/inmobi/media/j30;->j:Ljava/lang/String;

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 3
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 4
    const-string v1, "user_gender"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 5
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final g(Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    .line 1
    sput-object p0, Lcom/inmobi/media/j30;->m:Ljava/lang/String;

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 3
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 4
    const-string v1, "user_interest"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 5
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final h(Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    .line 1
    sput-object p0, Lcom/inmobi/media/j30;->l:Ljava/lang/String;

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 3
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 4
    const-string v1, "user_language"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 5
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final i(Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    .line 1
    sput-object p0, Lcom/inmobi/media/j30;->e:Ljava/lang/String;

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 3
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 4
    const-string v1, "user_post_code"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 5
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final j(Ljava/lang/String;)Lkotlin/Unit;
    .locals 3

    .line 1
    sput-object p0, Lcom/inmobi/media/j30;->g:Ljava/lang/String;

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 3
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "user_info_store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    .line 4
    const-string v1, "user_state_code"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 5
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static k(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string v0, "u-agegroup"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    .line 556
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v0, v1}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 557
    sput-object p0, Lcom/inmobi/media/j30;->c:Ljava/lang/String;

    .line 558
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_1

    .line 559
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "user_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    const-string v0, "user_age_group"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static l(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string v0, "u-areacode"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda9;-><init>(Ljava/lang/String;)V

    .line 533
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v0, v1}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 534
    sput-object p0, Lcom/inmobi/media/j30;->d:Ljava/lang/String;

    .line 535
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_1

    .line 536
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "user_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    const-string v0, "user_area_code"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static m(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string v0, "u-location"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    .line 488
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v0, v1}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 489
    invoke-static {}, Lcom/inmobi/media/j30;->a()V

    :cond_1
    :goto_0
    return-void
.end method

.method public static n(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string v0, "u-location"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;)V

    .line 442
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v0, v1}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 443
    invoke-static {}, Lcom/inmobi/media/j30;->a()V

    :cond_1
    :goto_0
    return-void
.end method

.method public static o(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string v0, "u-education"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda6;-><init>(Ljava/lang/String;)V

    .line 367
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v0, v1}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 368
    sput-object p0, Lcom/inmobi/media/j30;->k:Ljava/lang/String;

    .line 369
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_1

    .line 370
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "user_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    const-string v0, "user_education"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static p(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string v0, "u-gender"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda10;-><init>(Ljava/lang/String;)V

    .line 390
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v0, v1}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 391
    sput-object p0, Lcom/inmobi/media/j30;->j:Ljava/lang/String;

    .line 392
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_1

    .line 393
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "user_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    const-string v0, "user_gender"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static q(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string v0, "u-interests"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;)V

    .line 321
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v0, v1}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 322
    sput-object p0, Lcom/inmobi/media/j30;->m:Ljava/lang/String;

    .line 323
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_1

    .line 324
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "user_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    const-string v0, "user_interest"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static r(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string v0, "u-language"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;)V

    .line 344
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v0, v1}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 345
    sput-object p0, Lcom/inmobi/media/j30;->l:Ljava/lang/String;

    .line 346
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_1

    .line 347
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "user_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    const-string v0, "user_language"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static s(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string v0, "u-postalcode"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;)V

    .line 510
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v0, v1}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 511
    sput-object p0, Lcom/inmobi/media/j30;->e:Ljava/lang/String;

    .line 512
    sget-object p0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz p0, :cond_1

    .line 513
    sget-object v0, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v0, "user_info_store"

    invoke-static {p0, v0}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    const-string v0, "user_post_code"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/lp;->a(Ljava/lang/String;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static t(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    const-string v0, "u-location"

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lcom/inmobi/media/j30$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/inmobi/media/j30$$ExternalSyntheticLambda12;-><init>(Ljava/lang/String;)V

    .line 465
    sget-object p0, Lcom/inmobi/media/r4;->a:Lcom/inmobi/media/r4;

    invoke-static {v0, v1}, Lcom/inmobi/media/r4;->a(Ljava/util/List;Lkotlin/jvm/functions/Function0;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 466
    invoke-static {}, Lcom/inmobi/media/j30;->a()V

    :cond_1
    :goto_0
    return-void
.end method
