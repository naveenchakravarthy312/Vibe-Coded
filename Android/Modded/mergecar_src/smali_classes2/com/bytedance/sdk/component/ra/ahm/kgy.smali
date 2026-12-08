.class public Lcom/bytedance/sdk/component/ra/ahm/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public ahm:Ljava/lang/String;

.field private ct:I

.field public kgy:I

.field public rz:Ljava/lang/String;

.field private uq:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 19
    iget v0, p0, Lcom/bytedance/sdk/component/ra/ahm/kgy;->kgy:I

    return v0
.end method

.method public ahm(I)V
    .locals 0

    .line 23
    iput p1, p0, Lcom/bytedance/sdk/component/ra/ahm/kgy;->kgy:I

    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/bytedance/sdk/component/ra/ahm/kgy;->rz:Ljava/lang/String;

    return-void
.end method

.method public ct()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/bytedance/sdk/component/ra/ahm/kgy;->uq:Ljava/lang/String;

    return-object v0
.end method

.method public kgy()I
    .locals 1

    .line 11
    iget v0, p0, Lcom/bytedance/sdk/component/ra/ahm/kgy;->ct:I

    return v0
.end method

.method public kgy(I)V
    .locals 0

    .line 15
    iput p1, p0, Lcom/bytedance/sdk/component/ra/ahm/kgy;->ct:I

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/bytedance/sdk/component/ra/ahm/kgy;->ahm:Ljava/lang/String;

    return-void
.end method

.method public rz()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/bytedance/sdk/component/ra/ahm/kgy;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method public rz(Ljava/lang/String;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/bytedance/sdk/component/ra/ahm/kgy;->uq:Ljava/lang/String;

    return-void
.end method

.method public uq()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/bytedance/sdk/component/ra/ahm/kgy;->rz:Ljava/lang/String;

    return-object v0
.end method
