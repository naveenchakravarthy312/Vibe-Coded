.class public Lcom/bytedance/sdk/openadsdk/utils/ct;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static ahm:J

.field private static kgy:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            ">;"
        }
    .end annotation
.end field

.field private static rz:Z


# direct methods
.method public static ahm()V
    .locals 2

    .line 94
    sget-object v0, Lcom/bytedance/sdk/openadsdk/utils/ct;->kgy:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/bytedance/sdk/openadsdk/utils/ct;->rz:Z

    if-nez v0, :cond_0

    .line 95
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/bytedance/sdk/openadsdk/utils/ct;->ahm:J

    :cond_0
    return-void
.end method

.method private static ahm(J)V
    .locals 7

    .line 51
    sget-object v0, Lcom/bytedance/sdk/openadsdk/utils/ct;->kgy:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_2

    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v3, :cond_1

    goto :goto_0

    .line 58
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/bytedance/sdk/openadsdk/utils/ct$1;

    invoke-direct {v6, p0, p1}, Lcom/bytedance/sdk/openadsdk/utils/ct$1;-><init>(J)V

    const-string v5, "store_duration"

    invoke-static/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(JLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/dg/ahm/ahm;)V

    const/4 p0, 0x0

    .line 72
    sput-object p0, Lcom/bytedance/sdk/openadsdk/utils/ct;->kgy:Ljava/lang/ref/WeakReference;

    const/4 p0, 0x0

    .line 73
    sput-boolean p0, Lcom/bytedance/sdk/openadsdk/utils/ct;->rz:Z

    :cond_2
    :goto_0
    return-void
.end method

.method public static kgy()V
    .locals 6

    .line 80
    sget-object v0, Lcom/bytedance/sdk/openadsdk/utils/ct;->kgy:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/bytedance/sdk/openadsdk/utils/ct;->rz:Z

    if-nez v0, :cond_1

    .line 81
    sget-wide v0, Lcom/bytedance/sdk/openadsdk/utils/ct;->ahm:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 82
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v4, Lcom/bytedance/sdk/openadsdk/utils/ct;->ahm:J

    sub-long/2addr v0, v4

    .line 83
    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/ct;->ahm(J)V

    :cond_0
    const/4 v0, 0x0

    .line 85
    sput-object v0, Lcom/bytedance/sdk/openadsdk/utils/ct;->kgy:Ljava/lang/ref/WeakReference;

    .line 86
    sput-wide v2, Lcom/bytedance/sdk/openadsdk/utils/ct;->ahm:J

    :cond_1
    return-void
.end method

.method public static kgy(J)V
    .locals 0

    .line 44
    invoke-static {p0, p1}, Lcom/bytedance/sdk/openadsdk/utils/ct;->ahm(J)V

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 1

    .line 28
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yv()Lcom/bytedance/sdk/openadsdk/core/model/noq;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 33
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/noq;->kgy()Ljava/lang/String;

    move-result-object v0

    .line 34
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 37
    :cond_1
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/utils/ct;->kgy:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static rz()Z
    .locals 1

    .line 105
    sget-object v0, Lcom/bytedance/sdk/openadsdk/utils/ct;->kgy:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 106
    sput-boolean v0, Lcom/bytedance/sdk/openadsdk/utils/ct;->rz:Z

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
