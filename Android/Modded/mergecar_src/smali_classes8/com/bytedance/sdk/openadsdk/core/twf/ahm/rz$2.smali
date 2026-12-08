.class final Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;
.super Lcom/bytedance/sdk/component/fi/kgy/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Z

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

.field final synthetic rz:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;ZLjava/lang/String;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->ahm:Z

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->rz:Ljava/lang/String;

    invoke-direct {p0}, Lcom/bytedance/sdk/component/fi/kgy/kgy;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Lcom/bytedance/sdk/component/fi/ahm;)V
    .locals 9

    .line 149
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

    if-eqz p1, :cond_4

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 p1, 0x0

    if-eqz p2, :cond_1

    .line 154
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->noq()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p2, 0x1

    move-object v4, p1

    move v3, p2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    if-eqz p2, :cond_3

    .line 158
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->kgy()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->ahm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 159
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->ahm:Z

    if-nez v1, :cond_3

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->kgy()I

    move-result v1

    const/16 v2, 0x12c

    if-le v1, v2, :cond_2

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->kgy()I

    move-result p2

    const/16 v1, 0x190

    if-lt p2, v1, :cond_3

    .line 160
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->ct()Ljava/util/Map;

    move-result-object p2

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->rz:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

    invoke-interface {p2, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    move-object v4, p1

    move v3, v0

    .line 164
    :goto_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uju()I

    move-result p1

    .line 165
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->rz(I)Ljava/lang/String;

    move-result-object v5

    .line 166
    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->rz:Ljava/lang/String;

    iget-boolean v8, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->ahm:Z

    invoke-static/range {v3 .. v8}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy(ZLjava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;Ljava/lang/String;Z)V

    if-eqz v3, :cond_4

    .line 167
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->ct()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 168
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->noq()V

    :cond_4
    :goto_1
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Ljava/io/IOException;)V
    .locals 6

    .line 174
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

    if-eqz p1, :cond_1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_1

    .line 175
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uju()I

    move-result p1

    .line 176
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->rz(I)Ljava/lang/String;

    move-result-object v2

    if-eqz p2, :cond_0

    .line 177
    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    move-object v1, p1

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->rz:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->ahm:Z

    const/4 v0, 0x0

    invoke-static/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->kgy(ZLjava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;Ljava/lang/String;Z)V

    .line 179
    :cond_1
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->ahm:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

    if-eqz p1, :cond_2

    .line 180
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz;->ct()Ljava/util/Map;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->rz:Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/twf/ahm/rz$ahm;

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void
.end method
