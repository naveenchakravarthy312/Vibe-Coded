.class public Lcom/bytedance/sdk/component/yo/kgy/noq/uq;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final ahm:Ljava/lang/String;

.field private at:Z

.field private final ct:I

.field private fi:Ljava/lang/String;

.field private gf:I

.field private final kgy:Ljava/lang/String;

.field private final noq:Ljava/lang/String;

.field private nu:Z

.field private ra:Ljava/lang/String;

.field private final rz:Z

.field private uq:I

.field private yo:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 19
    iput v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->uq:I

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->gf:I

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->ra:Ljava/lang/String;

    .line 42
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->kgy:Ljava/lang/String;

    .line 43
    iput-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->ahm:Ljava/lang/String;

    .line 44
    iput-boolean p3, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->rz:Z

    .line 45
    iput p4, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->ct:I

    .line 46
    iput-object p5, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->noq:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method public ahm(I)V
    .locals 1

    .line 84
    iput p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->gf:I

    if-nez p1, :cond_0

    return-void

    .line 88
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->yo:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 89
    iget p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->gf:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->yo:Ljava/lang/String;

    return-void

    .line 91
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->yo:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->gf:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->yo:Ljava/lang/String;

    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->fi:Ljava/lang/String;

    return-void
.end method

.method public ahm(Z)V
    .locals 0

    .line 141
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->at:Z

    return-void
.end method

.method public at()Z
    .locals 1

    .line 145
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->at:Z

    return v0
.end method

.method public ct()I
    .locals 1

    .line 70
    iget v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->ct:I

    return v0
.end method

.method public fi()I
    .locals 1

    .line 95
    iget v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->gf:I

    return v0
.end method

.method public gf()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->fi:Ljava/lang/String;

    return-object v0
.end method

.method public kgy(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Runnable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Runnable;"
        }
    .end annotation

    .line 133
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/noq/kgy;->kgy()Lcom/bytedance/sdk/component/yo/kgy/noq/ahm;

    move-result-object v0

    invoke-interface {v0, p0, p1, p2}, Lcom/bytedance/sdk/component/yo/kgy/noq/ahm;->kgy(Lcom/bytedance/sdk/component/yo/kgy/noq/uq;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Runnable;

    move-result-object p1

    return-object p1
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public kgy(I)V
    .locals 0

    .line 66
    iput p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->uq:I

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->yo:Ljava/lang/String;

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 125
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->nu:Z

    return-void
.end method

.method public noq()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->noq:Ljava/lang/String;

    return-object v0
.end method

.method public nu()Z
    .locals 2

    .line 137
    iget v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->uq:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public ra()Z
    .locals 1

    .line 129
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->nu:Z

    return v0
.end method

.method public rz(Ljava/lang/String;)V
    .locals 1

    .line 107
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->ra:Ljava/lang/String;

    .line 108
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 111
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->fi:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 112
    iget-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->ra:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->fi:Ljava/lang/String;

    return-void

    .line 114
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->fi:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->ra:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->fi:Ljava/lang/String;

    return-void
.end method

.method public rz()Z
    .locals 1

    .line 58
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->rz:Z

    return v0
.end method

.method public uq()I
    .locals 1

    .line 62
    iget v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->uq:I

    return v0
.end method

.method public yo()Ljava/lang/String;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/noq/uq;->yo:Ljava/lang/String;

    return-object v0
.end method
