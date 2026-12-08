.class public Lcom/bytedance/sdk/openadsdk/core/gf/ra;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static ahm:Ljava/lang/String;

.field private static final kgy:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static rz:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 62
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->kgy:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public static ahm()V
    .locals 2

    .line 357
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/ra/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->ct()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 360
    :cond_0
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->kgy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 363
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ahm;->kgy()V

    return-void
.end method

.method public static kgy()V
    .locals 2

    .line 64
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->kgy()Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/ra$1;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ra$1;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/kgy/kgy/ahm;)V

    .line 87
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->kgy()Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/ra$2;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ra$2;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/kgy/kgy/rz;)V

    .line 290
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->kgy()Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/ra$3;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ra$3;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/kgy/kgy/uq;)V

    .line 307
    invoke-static {}, Lcom/bytedance/sdk/component/ra/kgy/kgy;->kgy()Lcom/bytedance/sdk/component/ra/kgy/kgy;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/ra$4;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ra$4;-><init>()V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/ra/kgy/ahm;)V

    return-void
.end method

.method public static rz()Ljava/lang/String;
    .locals 4

    .line 387
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->ahm:Ljava/lang/String;

    const-string v1, "js_render_ver"

    const-string v2, "tt_sp"

    if-nez v0, :cond_0

    .line 388
    const-string v0, ""

    invoke-static {v2, v1, v0}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->ahm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->ahm:Ljava/lang/String;

    .line 391
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/fi;->ahm()Lcom/bytedance/sdk/component/adexpress/kgy/rz/kgy;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 393
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/rz/kgy;->rz()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 395
    sget-object v3, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->ahm:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 396
    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->ahm:Ljava/lang/String;

    .line 397
    invoke-static {v2, v1, v0}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    :cond_1
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method public static uq()Ljava/lang/String;
    .locals 4

    .line 408
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->rz:Ljava/lang/String;

    const-string v1, "js_render_v3_ver"

    const-string v2, "tt_sp"

    if-nez v0, :cond_0

    .line 409
    const-string v0, ""

    invoke-static {v2, v1, v0}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->ahm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->rz:Ljava/lang/String;

    .line 412
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/fi;->ahm()Lcom/bytedance/sdk/component/adexpress/kgy/rz/kgy;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 414
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/rz/kgy;->kgy()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 416
    const-string v3, "v3"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/component/adexpress/kgy/rz/kgy;

    if-eqz v0, :cond_1

    .line 418
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/rz/kgy;->rz()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 420
    sget-object v3, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->rz:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 421
    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->rz:Ljava/lang/String;

    .line 422
    invoke-static {v2, v1, v0}, Lcom/bytedance/sdk/openadsdk/fpp/uq/kgy;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    :cond_1
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->rz:Ljava/lang/String;

    return-object v0
.end method
