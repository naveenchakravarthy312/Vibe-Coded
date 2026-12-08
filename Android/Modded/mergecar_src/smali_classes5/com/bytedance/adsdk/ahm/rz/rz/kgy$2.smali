.class synthetic Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ahm/rz/rz/kgy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic ahm:[I

.field static final synthetic kgy:[I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 417
    invoke-static {}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->values()[Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->ahm:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->uq:Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->ahm:[I

    sget-object v3, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->ahm:Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

    invoke-virtual {v3}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->ahm:[I

    sget-object v4, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

    invoke-virtual {v4}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    const/4 v3, 0x4

    :try_start_3
    sget-object v4, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->ahm:[I

    sget-object v5, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->kgy:Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;

    invoke-virtual {v5}, Lcom/bytedance/adsdk/ahm/rz/ahm/fi$kgy;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    .line 60
    :catch_3
    invoke-static {}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->values()[Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;

    move-result-object v4

    array-length v4, v4

    new-array v4, v4, [I

    sput-object v4, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->kgy:[I

    :try_start_4
    sget-object v5, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->ct:Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;

    invoke-virtual {v5}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->ordinal()I

    move-result v5

    aput v1, v4, v5
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v1, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->kgy:[I

    sget-object v4, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->kgy:Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;

    invoke-virtual {v4}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->ordinal()I

    move-result v4

    aput v0, v1, v4
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->kgy:[I

    sget-object v1, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->ahm:Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->kgy:[I

    sget-object v1, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->kgy:[I

    sget-object v1, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->uq:Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->kgy:[I

    sget-object v1, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->noq:Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$2;->kgy:[I

    sget-object v1, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->yo:Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$kgy;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    return-void
.end method
