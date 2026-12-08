.class Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "kgy"
.end annotation


# instance fields
.field ahm:Lcom/bytedance/sdk/openadsdk/core/twf/rz/kgy$kgy;

.field final ct:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;",
            ">;"
        }
    .end annotation
.end field

.field kgy:Ljava/lang/String;

.field final noq:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;",
            ">;"
        }
    .end annotation
.end field

.field rz:Lcom/bytedance/sdk/openadsdk/core/twf/rz/kgy$ahm;

.field uq:Ljava/lang/String;

.field yo:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->ct:Ljava/util/List;

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->noq:Ljava/util/List;

    const/4 v0, 0x1

    .line 194
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->yo:F

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/rz/kgy$kgy;Lcom/bytedance/sdk/openadsdk/core/twf/rz/kgy$ahm;)V
    .locals 1

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->ct:Ljava/util/List;

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->noq:Ljava/util/List;

    const/4 v0, 0x1

    .line 194
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->yo:F

    .line 202
    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/rz/kgy$kgy;Lcom/bytedance/sdk/openadsdk/core/twf/rz/kgy$ahm;)V

    return-void
.end method


# virtual methods
.method public ahm(Ljava/lang/String;)V
    .locals 2

    .line 220
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->noq:Ljava/util/List;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;

    invoke-direct {v1, p1}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 2

    .line 216
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->ct:Ljava/util/List;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;

    invoke-direct {v1, p1}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$kgy;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/rz/kgy$kgy;Lcom/bytedance/sdk/openadsdk/core/twf/rz/kgy$ahm;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->kgy:Ljava/lang/String;

    .line 207
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->ahm:Lcom/bytedance/sdk/openadsdk/core/twf/rz/kgy$kgy;

    .line 208
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/twf/kgy/kgy/ct$kgy;->rz:Lcom/bytedance/sdk/openadsdk/core/twf/rz/kgy$ahm;

    return-void
.end method
