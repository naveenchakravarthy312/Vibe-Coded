.class public Lcom/bytedance/sdk/openadsdk/core/model/fpp;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static ahm:I = 0x2

.field public static kgy:I = 0x1


# instance fields
.field private ct:I

.field private fi:I

.field private gf:I

.field private noq:I

.field private ra:I

.field private rz:I

.field private uq:I

.field private yo:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    .line 23
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->rz:I

    const/16 v0, 0x1e

    .line 24
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->uq:I

    const/16 v0, 0x46

    .line 25
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->ct:I

    const/4 v0, 0x1

    .line 26
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->noq:I

    .line 27
    sget v0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->kgy:I

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->yo:I

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->fi:I

    .line 47
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->gf:I

    const/4 v0, 0x3

    .line 48
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->ra:I

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->gf:I

    return v0
.end method

.method public ahm(I)V
    .locals 0

    .line 63
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->gf:I

    return-void
.end method

.method public ct()I
    .locals 1

    .line 83
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->uq:I

    return v0
.end method

.method public ct(I)V
    .locals 0

    .line 87
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->uq:I

    return-void
.end method

.method public fi()I
    .locals 1

    .line 107
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->yo:I

    return v0
.end method

.method public fi(I)V
    .locals 0

    .line 111
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->yo:I

    return-void
.end method

.method public kgy()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->ra:I

    return v0
.end method

.method public kgy(I)V
    .locals 0

    .line 55
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->ra:I

    return-void
.end method

.method public kgy(Z)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eqz p1, :cond_2

    .line 116
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->fi:I

    if-eq p1, v2, :cond_1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    return v0

    :cond_1
    :goto_0
    return v2

    .line 119
    :cond_2
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->fi:I

    if-eq p1, v1, :cond_4

    const/4 v1, 0x2

    if-ne p1, v1, :cond_3

    goto :goto_1

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v2
.end method

.method public noq()I
    .locals 1

    .line 91
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->ct:I

    return v0
.end method

.method public noq(I)V
    .locals 0

    .line 95
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->ct:I

    return-void
.end method

.method public rz()I
    .locals 1

    .line 67
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->fi:I

    return v0
.end method

.method public rz(I)V
    .locals 0

    .line 71
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->fi:I

    return-void
.end method

.method public uq()I
    .locals 1

    .line 75
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->rz:I

    return v0
.end method

.method public uq(I)V
    .locals 0

    .line 79
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->rz:I

    return-void
.end method

.method public yo()I
    .locals 1

    .line 99
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->noq:I

    return v0
.end method

.method public yo(I)V
    .locals 0

    .line 103
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->noq:I

    return-void
.end method
