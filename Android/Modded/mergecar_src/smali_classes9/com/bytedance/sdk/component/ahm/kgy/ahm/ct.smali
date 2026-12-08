.class final Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field ahm:I

.field ct:Z

.field final kgy:[B

.field noq:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

.field rz:I

.field uq:Z

.field yo:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2000

    .line 24
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->kgy:[B

    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->ct:Z

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->uq:Z

    return-void
.end method

.method constructor <init>([BIIZZ)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->kgy:[B

    .line 31
    iput p2, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->ahm:I

    .line 32
    iput p3, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->rz:I

    .line 33
    iput-boolean p4, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->uq:Z

    .line 34
    iput-boolean p5, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->ct:Z

    return-void
.end method


# virtual methods
.method public final ahm()Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;
    .locals 4

    .line 43
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->noq:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    const/4 v1, 0x0

    if-eq v0, p0, :cond_0

    move-object v2, v0

    goto :goto_0

    :cond_0
    move-object v2, v1

    .line 44
    :goto_0
    iget-object v3, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->yo:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    if-eqz v3, :cond_1

    .line 45
    iput-object v0, v3, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->noq:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    .line 47
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->noq:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    if-eqz v0, :cond_2

    .line 48
    iput-object v3, v0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->yo:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    .line 50
    :cond_2
    iput-object v1, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->noq:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    .line 51
    iput-object v1, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->yo:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    return-object v2
.end method

.method final kgy()Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;
    .locals 7

    const/4 v0, 0x1

    .line 38
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->uq:Z

    .line 39
    new-instance v1, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    iget-object v2, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->kgy:[B

    iget v3, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->ahm:I

    iget v4, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->rz:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;-><init>([BIIZZ)V

    return-object v1
.end method

.method public final kgy(Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;)Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;
    .locals 1

    .line 56
    iput-object p0, p1, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->yo:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    .line 57
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->noq:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    iput-object v0, p1, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->noq:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    .line 58
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->noq:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    iput-object p1, v0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->yo:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    .line 59
    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;->noq:Lcom/bytedance/sdk/component/ahm/kgy/ahm/ct;

    return-object p1
.end method
