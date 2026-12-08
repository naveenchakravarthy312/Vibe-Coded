.class final Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "kgy"
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

.field private final ct:I

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;

.field private final rz:I

.field private final uq:I


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;Lcom/bytedance/sdk/openadsdk/ioy/kus;III)V
    .locals 0

    .line 553
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 554
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    .line 555
    iput p3, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->rz:I

    .line 556
    iput p4, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->uq:I

    .line 557
    iput p5, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ct:I

    return-void
.end method

.method private kgy()I
    .locals 4

    .line 592
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    sget-object v1, Lcom/bytedance/sdk/openadsdk/ioy/kus;->rz:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf;

    .line 593
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ioy/twf;->ahm(Lcom/bytedance/sdk/openadsdk/ioy/twf;)Lcom/bytedance/sdk/openadsdk/ioy/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/ioy/twf;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->rz:I

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ct:I

    add-int/2addr v3, v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->uq:I

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/ioy/ct;->kgy(Ljava/lang/String;I)[B

    move-result-object v0

    array-length v0, v0

    return v0

    :cond_0
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ct:I

    return v0
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/ioy/fpp;)I
    .locals 7

    .line 564
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/ioy/kus;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/fpp;)I

    move-result p1

    add-int/lit8 v0, p1, 0x4

    .line 565
    sget-object v1, Lcom/bytedance/sdk/openadsdk/ioy/twf$1;->ahm:[I

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/ioy/kus;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_7

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eq v1, v4, :cond_5

    const/4 v5, 0x3

    const/4 v6, 0x4

    if-eq v1, v5, :cond_2

    if-eq v1, v6, :cond_1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 p1, p1, 0xc

    return p1

    .line 579
    :cond_1
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy()I

    move-result p1

    mul-int/lit8 p1, p1, 0x8

    :goto_0
    add-int/2addr v0, p1

    return v0

    .line 574
    :cond_2
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ct:I

    div-int/lit8 v1, p1, 0x3

    mul-int/lit8 v1, v1, 0xa

    add-int/2addr v0, v1

    .line 575
    rem-int/2addr p1, v5

    if-ne p1, v2, :cond_3

    move v3, v6

    goto :goto_1

    :cond_3
    if-ne p1, v4, :cond_4

    const/4 v3, 0x7

    :cond_4
    :goto_1
    add-int/2addr v0, v3

    return v0

    .line 570
    :cond_5
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ct:I

    div-int/lit8 v1, p1, 0x2

    mul-int/lit8 v1, v1, 0xb

    add-int/2addr v0, v1

    .line 571
    rem-int/2addr p1, v4

    if-ne p1, v2, :cond_6

    const/4 v3, 0x6

    :cond_6
    add-int/2addr v0, v3

    return v0

    .line 567
    :cond_7
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ct:I

    mul-int/lit8 p1, p1, 0xd

    goto :goto_0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;Lcom/bytedance/sdk/openadsdk/ioy/fpp;)I
    .locals 0

    .line 546
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/fpp;)I

    move-result p0

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;)Lcom/bytedance/sdk/openadsdk/ioy/kus;
    .locals 0

    .line 546
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    return-object p0
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/ioy/kgy;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/bytedance/sdk/openadsdk/ioy/sx;
        }
    .end annotation

    .line 601
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/ioy/kus;->kgy()I

    move-result v0

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/ioy/kgy;->kgy(II)V

    .line 602
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ct:I

    if-lez v0, :cond_0

    .line 603
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy()I

    move-result v0

    .line 604
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;)Lcom/bytedance/sdk/openadsdk/ioy/fpp;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/ioy/kus;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/fpp;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/ioy/kgy;->kgy(II)V

    .line 606
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    sget-object v1, Lcom/bytedance/sdk/openadsdk/ioy/kus;->uq:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    if-ne v0, v1, :cond_1

    .line 607
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ioy/twf;->ahm(Lcom/bytedance/sdk/openadsdk/ioy/twf;)Lcom/bytedance/sdk/openadsdk/ioy/ct;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->uq:I

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/ioy/ct;->ahm(I)I

    move-result v0

    const/16 v1, 0x8

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/ioy/kgy;->kgy(II)V

    return-void

    .line 608
    :cond_1
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ct:I

    if-lez v0, :cond_2

    .line 610
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ioy/twf;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf;)Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->rz:I

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ct:I

    add-int/2addr v2, v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/ioy/kus;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/ioy/twf;

    .line 611
    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/ioy/twf;->ahm(Lcom/bytedance/sdk/openadsdk/ioy/twf;)Lcom/bytedance/sdk/openadsdk/ioy/ct;

    move-result-object v2

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->uq:I

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/ioy/ct;->kgy(I)Ljava/nio/charset/Charset;

    move-result-object v2

    .line 610
    invoke-static {v0, v1, p1, v2}, Lcom/bytedance/sdk/openadsdk/ioy/yo;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/ioy/kus;Lcom/bytedance/sdk/openadsdk/ioy/kgy;Ljava/nio/charset/Charset;)V

    :cond_2
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;Lcom/bytedance/sdk/openadsdk/ioy/kgy;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/bytedance/sdk/openadsdk/ioy/sx;
        }
    .end annotation

    .line 546
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/ioy/twf$ahm$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/ioy/kgy;)V

    return-void
.end method
