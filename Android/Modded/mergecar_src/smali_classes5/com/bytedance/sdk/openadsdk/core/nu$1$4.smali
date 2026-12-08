.class Lcom/bytedance/sdk/openadsdk/core/nu$1$4;
.super Lcom/bytedance/sdk/component/fi/kgy/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/nu$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Ljava/util/List;

.field final synthetic ct:Lcom/bytedance/sdk/openadsdk/core/nu$1;

.field final synthetic kgy:Ljava/lang/String;

.field final synthetic rz:Lcom/bytedance/sdk/component/fi/ahm/uq;

.field final synthetic uq:Z


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/nu$1;Ljava/lang/String;Ljava/util/List;Lcom/bytedance/sdk/component/fi/ahm/uq;Z)V
    .locals 0

    .line 190
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->ct:Lcom/bytedance/sdk/openadsdk/core/nu$1;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->kgy:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->ahm:Ljava/util/List;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->rz:Lcom/bytedance/sdk/component/fi/ahm/uq;

    iput-boolean p5, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->uq:Z

    invoke-direct {p0}, Lcom/bytedance/sdk/component/fi/kgy/kgy;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Lcom/bytedance/sdk/component/fi/ahm;)V
    .locals 9

    .line 194
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->noq()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 195
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->uq()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->kgy:Ljava/lang/String;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->ahm:Ljava/util/List;

    invoke-static {p2, v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/core/nu;->kgy(Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/component/fi/ahm/rz;Ljava/util/List;)V

    return-void

    .line 197
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->kgy:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->kgy()I

    move-result v0

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->ahm()Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-static {v2, p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(ILjava/lang/String;ILjava/lang/String;)V

    .line 198
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->kgy:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->kgy()I

    move-result v5

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->ahm()Ljava/lang/String;

    move-result-object v6

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->rz:Lcom/bytedance/sdk/component/fi/ahm/uq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/uq;->rz()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->ahm:Ljava/util/List;

    const-string v3, "ipv6"

    invoke-static/range {v3 .. v8}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ct;->kgy(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 199
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->uq:Z

    if-nez p1, :cond_1

    .line 200
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/nu$1$4$1;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/nu$1$4$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/nu$1$4;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    .line 209
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/nu;->kgy()V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Ljava/io/IOException;)V
    .locals 9

    if-eqz p2, :cond_0

    .line 216
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->kgy:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-static {v2, p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(ILjava/lang/String;ILjava/lang/String;)V

    .line 217
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->kgy:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->rz:Lcom/bytedance/sdk/component/fi/ahm/uq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/fi/ahm/uq;->rz()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->ahm:Ljava/util/List;

    const-string v3, "ipv6"

    const/4 v5, -0x1

    invoke-static/range {v3 .. v8}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ct;->kgy(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 218
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/nu$1$4;->uq:Z

    if-nez p1, :cond_0

    .line 219
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/nu$1$4$2;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/nu$1$4$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/nu$1$4;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/um/rz;->rz(Lcom/bytedance/sdk/openadsdk/um/uq;)V

    .line 229
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/nu;->kgy()V

    return-void
.end method
