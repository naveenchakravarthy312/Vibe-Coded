.class final Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/ioy/twf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "kgy"
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

.field private final ct:I

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf;

.field private final noq:Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;

.field private final rz:I

.field private final uq:I

.field private final yo:I


# direct methods
.method private constructor <init>(Lcom/bytedance/sdk/openadsdk/ioy/twf;Lcom/bytedance/sdk/openadsdk/ioy/kus;IIILcom/bytedance/sdk/openadsdk/ioy/twf$kgy;Lcom/bytedance/sdk/openadsdk/ioy/fpp;)V
    .locals 5

    .line 400
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 401
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    .line 402
    iput p3, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->rz:I

    .line 403
    sget-object v0, Lcom/bytedance/sdk/openadsdk/ioy/kus;->rz:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    if-eq p2, v0, :cond_1

    if-nez p6, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p6, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->uq:I

    goto :goto_1

    :cond_1
    :goto_0
    move v0, p4

    :goto_1
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->uq:I

    .line 405
    iput p5, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->ct:I

    .line 406
    iput-object p6, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->noq:Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;

    const/4 v1, 0x0

    if-eqz p6, :cond_2

    .line 408
    iget v2, p6, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->yo:I

    goto :goto_2

    :cond_2
    move v2, v1

    .line 410
    :goto_2
    sget-object v3, Lcom/bytedance/sdk/openadsdk/ioy/kus;->rz:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    const/4 v4, 0x1

    if-ne p2, v3, :cond_3

    if-nez p6, :cond_3

    if-nez v0, :cond_4

    :cond_3
    if-eqz p6, :cond_5

    iget v3, p6, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->uq:I

    if-eq v0, v3, :cond_5

    :cond_4
    move v1, v4

    :cond_5
    const/4 v0, 0x4

    if-eqz p6, :cond_6

    .line 414
    iget-object p6, p6, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    if-ne p2, p6, :cond_6

    if-eqz v1, :cond_7

    .line 415
    :cond_6
    invoke-virtual {p2, p7}, Lcom/bytedance/sdk/openadsdk/ioy/kus;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/fpp;)I

    move-result p6

    add-int/2addr p6, v0

    add-int/2addr v2, p6

    .line 417
    :cond_7
    sget-object p6, Lcom/bytedance/sdk/openadsdk/ioy/twf$1;->ahm:[I

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/ioy/kus;->ordinal()I

    move-result p2

    aget p2, p6, p2

    if-eq p2, v4, :cond_e

    const/4 p6, 0x2

    if-eq p2, p6, :cond_c

    const/4 p7, 0x3

    if-eq p2, p7, :cond_9

    if-eq p2, v0, :cond_8

    goto :goto_5

    .line 428
    :cond_8
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/ioy/twf;->ahm(Lcom/bytedance/sdk/openadsdk/ioy/twf;)Lcom/bytedance/sdk/openadsdk/ioy/ct;

    move-result-object p2

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/ioy/twf;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf;)Ljava/lang/String;

    move-result-object p1

    add-int/2addr p5, p3

    invoke-virtual {p1, p3, p5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1, p4}, Lcom/bytedance/sdk/openadsdk/ioy/ct;->kgy(Ljava/lang/String;I)[B

    move-result-object p1

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x8

    add-int/2addr v2, p1

    if-eqz v1, :cond_f

    add-int/lit8 v2, v2, 0xc

    goto :goto_5

    :cond_9
    if-ne p5, v4, :cond_a

    goto :goto_3

    :cond_a
    if-ne p5, p6, :cond_b

    const/4 v0, 0x7

    goto :goto_3

    :cond_b
    const/16 v0, 0xa

    :goto_3
    add-int/2addr v2, v0

    goto :goto_5

    :cond_c
    if-ne p5, v4, :cond_d

    const/4 p1, 0x6

    goto :goto_4

    :cond_d
    const/16 p1, 0xb

    :goto_4
    add-int/2addr v2, p1

    goto :goto_5

    :cond_e
    add-int/lit8 v2, v2, 0xd

    .line 435
    :cond_f
    :goto_5
    iput v2, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->yo:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/sdk/openadsdk/ioy/twf;Lcom/bytedance/sdk/openadsdk/ioy/kus;IIILcom/bytedance/sdk/openadsdk/ioy/twf$kgy;Lcom/bytedance/sdk/openadsdk/ioy/fpp;Lcom/bytedance/sdk/openadsdk/ioy/twf$1;)V
    .locals 0

    .line 391
    invoke-direct/range {p0 .. p7}, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/ioy/twf;Lcom/bytedance/sdk/openadsdk/ioy/kus;IIILcom/bytedance/sdk/openadsdk/ioy/twf$kgy;Lcom/bytedance/sdk/openadsdk/ioy/fpp;)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I
    .locals 0

    .line 391
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->uq:I

    return p0
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;
    .locals 0

    .line 391
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->noq:Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I
    .locals 0

    .line 391
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->ct:I

    return p0
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I
    .locals 0

    .line 391
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->rz:I

    return p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)Lcom/bytedance/sdk/openadsdk/ioy/kus;
    .locals 0

    .line 391
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    return-object p0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;)I
    .locals 0

    .line 391
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$kgy;->yo:I

    return p0
.end method
