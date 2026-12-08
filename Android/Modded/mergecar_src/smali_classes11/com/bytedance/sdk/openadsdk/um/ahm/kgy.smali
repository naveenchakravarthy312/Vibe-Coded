.class public Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Ljava/lang/String;

.field private at:I

.field private ct:I

.field private fi:Ljava/lang/String;

.field private gf:Ljava/lang/String;

.field private kgy:J

.field private noq:I

.field private nu:Ljava/lang/String;

.field private ra:J

.field private rz:Ljava/lang/String;

.field private twf:Ljava/lang/String;

.field private uq:I

.field private yo:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 10
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->kgy:J

    .line 11
    const-string v0, ""

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->ahm:Ljava/lang/String;

    .line 12
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->rz:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->yo:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->fi:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->gf:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->nu:Ljava/lang/String;

    const/4 v1, 0x0

    .line 25
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->at:I

    .line 27
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->twf:Ljava/lang/String;

    .line 30
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/um/uq/kgy;->kgy()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->ra:J

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method public ahm(I)V
    .locals 0

    .line 70
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->ct:I

    return-void
.end method

.method public ahm(J)V
    .locals 0

    .line 110
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->ra:J

    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->rz:Ljava/lang/String;

    return-void
.end method

.method public at()I
    .locals 1

    .line 122
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->at:I

    return v0
.end method

.method public ct()I
    .locals 1

    .line 66
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->ct:I

    return v0
.end method

.method public ct(Ljava/lang/String;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->gf:Ljava/lang/String;

    return-void
.end method

.method public fi()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->fi:Ljava/lang/String;

    return-object v0
.end method

.method public gf()Ljava/lang/String;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->gf:Ljava/lang/String;

    return-object v0
.end method

.method public kgy()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->kgy:J

    return-wide v0
.end method

.method public kgy(I)V
    .locals 0

    .line 62
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->uq:I

    return-void
.end method

.method public kgy(J)V
    .locals 0

    .line 38
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->kgy:J

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->ahm:Ljava/lang/String;

    return-void
.end method

.method public noq()I
    .locals 1

    .line 74
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->noq:I

    return v0
.end method

.method public noq(Ljava/lang/String;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->nu:Ljava/lang/String;

    return-void
.end method

.method public nu()Ljava/lang/String;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->nu:Ljava/lang/String;

    return-object v0
.end method

.method public ra()J
    .locals 2

    .line 106
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->ra:J

    return-wide v0
.end method

.method public rz()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->rz:Ljava/lang/String;

    return-object v0
.end method

.method public rz(I)V
    .locals 0

    .line 78
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->noq:I

    return-void
.end method

.method public rz(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->yo:Ljava/lang/String;

    return-void
.end method

.method public twf()Ljava/lang/String;
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->twf:Ljava/lang/String;

    return-object v0
.end method

.method public uq()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->uq:I

    return v0
.end method

.method public uq(I)V
    .locals 0

    .line 126
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->at:I

    return-void
.end method

.method public uq(Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->fi:Ljava/lang/String;

    return-void
.end method

.method public yo()Ljava/lang/String;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->yo:Ljava/lang/String;

    return-object v0
.end method

.method public yo(Ljava/lang/String;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->twf:Ljava/lang/String;

    return-void
.end method
