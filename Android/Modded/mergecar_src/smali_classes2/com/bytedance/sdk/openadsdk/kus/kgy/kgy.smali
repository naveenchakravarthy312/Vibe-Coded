.class public Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Ljava/lang/String;

.field private ct:Ljava/lang/String;

.field private kgy:Ljava/lang/String;

.field private noq:I

.field private rz:Ljava/lang/String;

.field private uq:Ljava/lang/String;

.field private yo:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 74
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->yo:I

    return v0
.end method

.method public ahm(I)V
    .locals 0

    .line 78
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->yo:I

    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->uq:Ljava/lang/String;

    return-void
.end method

.method public ct()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method public ct(Ljava/lang/String;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->ahm:Ljava/lang/String;

    return-void
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 21
    const-string v0, "8.3.0.4"

    return-object v0
.end method

.method public kgy(I)V
    .locals 0

    .line 70
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->noq:I

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->ct:Ljava/lang/String;

    return-void
.end method

.method public noq()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->rz:Ljava/lang/String;

    return-object v0
.end method

.method public rz()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->ct:Ljava/lang/String;

    return-object v0
.end method

.method public rz(Ljava/lang/String;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->rz:Ljava/lang/String;

    return-void
.end method

.method public uq()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public uq(Ljava/lang/String;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->kgy:Ljava/lang/String;

    return-void
.end method

.method public yo()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/kgy;->uq:Ljava/lang/String;

    return-object v0
.end method
