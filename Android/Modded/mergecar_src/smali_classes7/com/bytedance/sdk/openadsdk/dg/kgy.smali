.class public Lcom/bytedance/sdk/openadsdk/dg/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static synthetic ahm()V
    .locals 0

    .line 12
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/dg/kgy;->rz()V

    return-void
.end method

.method public static kgy()V
    .locals 2

    .line 15
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mw;->noq()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 16
    new-instance v0, Lcom/bytedance/sdk/openadsdk/dg/kgy$1;

    const-string v1, "DailyTaskHelper"

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/dg/kgy$1;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Lcom/bytedance/sdk/component/gf/ahm/rz;)V

    return-void

    .line 23
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/dg/kgy;->rz()V

    return-void
.end method

.method private static rz()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/fpz;->kgy()V

    return-void
.end method
