.class Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;
.super Lcom/bytedance/sdk/component/fi/kgy/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field final synthetic ct:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

.field final synthetic kgy:Ljava/lang/String;

.field final synthetic rz:Ljava/io/File;

.field final synthetic uq:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/io/File;Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;)V
    .locals 0

    .line 399
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ct:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->kgy:Ljava/lang/String;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->rz:Ljava/io/File;

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->uq:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;

    invoke-direct {p0}, Lcom/bytedance/sdk/component/fi/kgy/kgy;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Lcom/bytedance/sdk/component/fi/ahm;)V
    .locals 2

    .line 402
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ct:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->uq(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->kgy:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 403
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ct:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->ct(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->kgy:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 404
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ct:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->noq(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$ahm;

    if-eqz p1, :cond_0

    .line 406
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$ahm;->ahm(J)Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$ahm;

    .line 408
    :cond_0
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->noq()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->ct()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->ct()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 410
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2$1;

    const-string v1, "downloadZip"

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$ahm;Lcom/bytedance/sdk/component/fi/ahm;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->rz(Ljava/lang/Runnable;)V

    return-void

    .line 462
    :cond_1
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->kgy()I

    move-result p1

    if-eqz p1, :cond_2

    .line 463
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->kgy()I

    move-result p1

    goto :goto_0

    :cond_2
    const/16 p1, -0x2bc

    .line 465
    :goto_0
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ILjava/lang/String;)V

    .line 467
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ct:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->uq:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;Z)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Ljava/io/IOException;)V
    .locals 1

    .line 473
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ct:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->uq(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->kgy:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 474
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ct:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->ct(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->kgy:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 475
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ct:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->noq(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 477
    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 478
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/16 v0, -0x2bc

    invoke-static {p2, v0, p1}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ILjava/lang/String;)V

    .line 479
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->ct:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$2;->uq:Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy;Lcom/bytedance/sdk/openadsdk/core/kus/rz/kgy$kgy;Z)V

    return-void
.end method
