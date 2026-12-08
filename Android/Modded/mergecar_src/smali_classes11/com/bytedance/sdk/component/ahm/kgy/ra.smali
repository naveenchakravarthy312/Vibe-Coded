.class public Lcom/bytedance/sdk/component/ahm/kgy/ra;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ahm:J

.field public ct:J

.field public fi:J

.field public kgy:J

.field public noq:J

.field public rz:J

.field public uq:J

.field public yo:J


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/component/rz/kgy/kgy;)V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 22
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/rz/kgy/kgy;->uq()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ra;->kgy:J

    .line 23
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/rz/kgy/kgy;->kus()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ra;->ahm:J

    .line 24
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/rz/kgy/kgy;->yo()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ra;->rz:J

    .line 25
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/rz/kgy/kgy;->fi()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ra;->uq:J

    .line 26
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/rz/kgy/kgy;->gf()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ra;->ct:J

    .line 27
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/rz/kgy/kgy;->ra()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ra;->yo:J

    .line 28
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/rz/kgy/kgy;->at()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ra;->fi:J

    .line 29
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/rz/kgy/kgy;->noq()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ra;->noq:J

    :cond_0
    return-void
.end method
