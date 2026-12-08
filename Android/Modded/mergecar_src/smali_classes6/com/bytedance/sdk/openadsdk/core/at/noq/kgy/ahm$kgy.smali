.class public Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/ahm$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/ahm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# direct methods
.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;)Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/ahm;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 37
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ezq()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2

    const/4 v2, 0x7

    if-eq v1, v2, :cond_1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_1

    return-object v0

    .line 41
    :cond_1
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/ct;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/ct;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;)V

    return-object v0

    .line 45
    :cond_2
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/uq;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/uq;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;)V

    return-object v0

    .line 43
    :cond_3
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/kgy;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/kgy;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;)V

    return-object v0
.end method
