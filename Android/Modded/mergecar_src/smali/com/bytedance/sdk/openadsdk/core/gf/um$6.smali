.class Lcom/bytedance/sdk/openadsdk/core/gf/um$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/ahm/ct;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/gf/um;->vs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

.field final synthetic kgy:Z


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;Z)V
    .locals 0

    .line 540
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->kgy:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()Lorg/json/JSONObject;
    .locals 8

    const/4 v1, 0x0

    .line 545
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_0

    .line 546
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    const-string v2, "material is null"

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    .line 549
    :cond_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->kgy:Z

    if-eqz v0, :cond_1

    .line 551
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/gf/sx;

    invoke-direct {v2}, Lcom/bytedance/sdk/openadsdk/core/gf/sx;-><init>()V

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/gf/sx;)Lcom/bytedance/sdk/openadsdk/core/gf/sx;

    .line 552
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz(Lcom/bytedance/sdk/openadsdk/core/gf/um;)F

    move-result v2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    .line 553
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uq(Lcom/bytedance/sdk/openadsdk/core/gf/um;)F

    move-result v3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iget-boolean v4, v0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vs:Z

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iget-object v5, v0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iget-object v6, v0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct(Lcom/bytedance/sdk/openadsdk/core/gf/um;)Lcom/bytedance/sdk/openadsdk/core/gf/sx;

    move-result-object v7

    .line 552
    invoke-static/range {v2 .. v7}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/rz;->kgy(FFZLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/at/yo/rz;)Lorg/json/JSONObject;

    move-result-object v1

    .line 554
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/rz;->kgy()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    .line 556
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 557
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/gf/sx;

    invoke-direct {v2}, Lcom/bytedance/sdk/openadsdk/core/gf/sx;-><init>()V

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/gf/sx;)Lcom/bytedance/sdk/openadsdk/core/gf/sx;

    .line 558
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct(Lcom/bytedance/sdk/openadsdk/core/gf/um;)Lcom/bytedance/sdk/openadsdk/core/gf/sx;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/at/yo/rz;)Lorg/json/JSONObject;

    move-result-object v1

    .line 559
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->kgy()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    .line 561
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz(Lcom/bytedance/sdk/openadsdk/core/gf/um;)F

    move-result v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    .line 562
    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uq(Lcom/bytedance/sdk/openadsdk/core/gf/um;)F

    move-result v2

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iget-boolean v3, v3, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vs:Z

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iget-object v4, v4, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 561
    invoke-static {v0, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/rz;->kgy(FFZLcom/bytedance/sdk/openadsdk/core/model/ioy;)Lorg/json/JSONObject;

    move-result-object v1

    .line 563
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;->ahm:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz(Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception v0

    .line 566
    const-string v2, "XOs5oQaxecuBXtJ0ghc="

    const/16 v3, 0x236

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v5, "de85nBW5TN+QWNJOnyepLUyqeA=="

    invoke-static {v0, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v1
.end method
