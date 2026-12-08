.class public Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final ahm:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;",
            ">;"
        }
    .end annotation
.end field

.field private final kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/ahm;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/ahm;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/ahm;",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;",
            ">;)V"
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/kgy;->kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/ahm;

    .line 16
    iput-object p2, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/kgy;->ahm:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public ahm()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;",
            ">;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/kgy;->ahm:Ljava/util/List;

    return-object v0
.end method

.method public kgy()Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/ahm;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/kgy;->kgy:Lcom/bytedance/sdk/component/yo/kgy/ahm/ahm/ahm;

    return-object v0
.end method
