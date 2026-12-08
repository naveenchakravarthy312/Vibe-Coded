.class public abstract Lcom/bytedance/sdk/component/kgy/rz;
.super Lcom/bytedance/sdk/component/kgy/ahm;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/component/kgy/rz$kgy;,
        Lcom/bytedance/sdk/component/kgy/rz$ahm;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/bytedance/sdk/component/kgy/ahm<",
        "TP;TR;>;"
    }
.end annotation


# instance fields
.field private ahm:Lcom/bytedance/sdk/component/kgy/rz$kgy;

.field private kgy:Z

.field private rz:Lcom/bytedance/sdk/component/kgy/ct;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/ahm;-><init>()V

    const/4 v0, 0x1

    .line 11
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/rz;->kgy:Z

    return-void
.end method

.method private noq()Z
    .locals 3

    .line 92
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/rz;->kgy:Z

    if-nez v0, :cond_0

    .line 93
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Jsb async call already finished: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/sdk/component/kgy/rz;->kgy()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", hashcode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 94
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 93
    invoke-static {v0}, Lcom/bytedance/sdk/component/kgy/fi;->kgy(Ljava/lang/RuntimeException;)V

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method ct()V
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/kgy/rz;->uq()V

    return-void
.end method

.method public bridge synthetic kgy()Ljava/lang/String;
    .locals 1

    .line 5
    invoke-super {p0}, Lcom/bytedance/sdk/component/kgy/ahm;->kgy()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected final kgy(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/rz;->noq()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 34
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/rz;->ahm:Lcom/bytedance/sdk/component/kgy/rz$kgy;

    invoke-interface {v0, p1}, Lcom/bytedance/sdk/component/kgy/rz$kgy;->kgy(Ljava/lang/Object;)V

    .line 35
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/kgy/rz;->uq()V

    :cond_0
    return-void
.end method

.method protected abstract kgy(Ljava/lang/Object;Lcom/bytedance/sdk/component/kgy/ct;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;",
            "Lcom/bytedance/sdk/component/kgy/ct;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method kgy(Ljava/lang/Object;Lcom/bytedance/sdk/component/kgy/ct;Lcom/bytedance/sdk/component/kgy/rz$kgy;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;",
            "Lcom/bytedance/sdk/component/kgy/ct;",
            "Lcom/bytedance/sdk/component/kgy/rz$kgy;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    iput-object p2, p0, Lcom/bytedance/sdk/component/kgy/rz;->rz:Lcom/bytedance/sdk/component/kgy/ct;

    .line 82
    iput-object p3, p0, Lcom/bytedance/sdk/component/kgy/rz;->ahm:Lcom/bytedance/sdk/component/kgy/rz$kgy;

    .line 83
    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/component/kgy/rz;->kgy(Ljava/lang/Object;Lcom/bytedance/sdk/component/kgy/ct;)V

    return-void
.end method

.method protected final kgy(Ljava/lang/Throwable;)V
    .locals 1

    .line 50
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/rz;->noq()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 51
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/rz;->ahm:Lcom/bytedance/sdk/component/kgy/rz$kgy;

    invoke-interface {v0, p1}, Lcom/bytedance/sdk/component/kgy/rz$kgy;->kgy(Ljava/lang/Throwable;)V

    .line 52
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/kgy/rz;->uq()V

    :cond_0
    return-void
.end method

.method protected final rz()V
    .locals 1

    const/4 v0, 0x0

    .line 60
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/component/kgy/rz;->kgy(Ljava/lang/Throwable;)V

    return-void
.end method

.method protected uq()V
    .locals 1

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/kgy/rz;->kgy:Z

    const/4 v0, 0x0

    .line 77
    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/rz;->rz:Lcom/bytedance/sdk/component/kgy/ct;

    return-void
.end method
