.class public Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/rz;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/ahm/kgy/fi$kgy;


# instance fields
.field ahm:Lcom/bytedance/sdk/component/ahm/kgy/at;

.field kgy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/ahm/kgy/fi;",
            ">;"
        }
    .end annotation
.end field

.field rz:I


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/bytedance/sdk/component/ahm/kgy/at;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/ahm/kgy/fi;",
            ">;",
            "Lcom/bytedance/sdk/component/ahm/kgy/at;",
            ")V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/rz;->rz:I

    .line 16
    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/rz;->kgy:Ljava/util/List;

    .line 17
    iput-object p2, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/rz;->ahm:Lcom/bytedance/sdk/component/ahm/kgy/at;

    return-void
.end method


# virtual methods
.method public kgy()Lcom/bytedance/sdk/component/ahm/kgy/at;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/rz;->ahm:Lcom/bytedance/sdk/component/ahm/kgy/at;

    return-object v0
.end method

.method public kgy(Lcom/bytedance/sdk/component/ahm/kgy/at;)Lcom/bytedance/sdk/component/ahm/kgy/kus;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/rz;->ahm:Lcom/bytedance/sdk/component/ahm/kgy/at;

    .line 28
    iget p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/rz;->rz:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/rz;->rz:I

    .line 29
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/rz;->kgy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 32
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/rz;->kgy:Ljava/util/List;

    iget v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/rz;->rz:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/sdk/component/ahm/kgy/fi;

    invoke-interface {p1, p0}, Lcom/bytedance/sdk/component/ahm/kgy/fi;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/fi$kgy;)Lcom/bytedance/sdk/component/ahm/kgy/kus;

    move-result-object p1

    return-object p1
.end method
