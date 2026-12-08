.class public Lcom/bytedance/sdk/openadsdk/core/vs;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/vs$kgy;
    }
.end annotation


# instance fields
.field private ahm:Z

.field private final kgy:Lcom/bytedance/sdk/openadsdk/utils/kgy;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Lcom/bytedance/sdk/openadsdk/utils/kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/utils/kgy;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/vs;->kgy:Lcom/bytedance/sdk/openadsdk/utils/kgy;

    return-void
.end method

.method public static kgy()Lcom/bytedance/sdk/openadsdk/core/vs;
    .locals 1

    .line 18
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/vs$kgy;->kgy()Lcom/bytedance/sdk/openadsdk/core/vs;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public ahm()V
    .locals 3

    .line 30
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    .line 31
    instance-of v1, v0, Landroid/app/Application;

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 32
    check-cast v0, Landroid/app/Application;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/vs;->kgy:Lcom/bytedance/sdk/openadsdk/utils/kgy;

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 33
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/core/vs;->ahm:Z

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 35
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 36
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 37
    check-cast v0, Landroid/app/Application;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/vs;->kgy:Lcom/bytedance/sdk/openadsdk/utils/kgy;

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 38
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/core/vs;->ahm:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    .line 42
    const-string v1, "registerActivityLifecycleError"

    const-string v2, "registerActivityLifecycle"

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/openadsdk/ApmHelper;->reportCustomError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public ct()Lcom/bytedance/sdk/openadsdk/utils/kgy;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/vs;->kgy:Lcom/bytedance/sdk/openadsdk/utils/kgy;

    return-object v0
.end method

.method public kgy(Z)Z
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/vs;->kgy:Lcom/bytedance/sdk/openadsdk/utils/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/kgy;->kgy(Z)Z

    move-result p1

    return p1
.end method

.method public rz()Z
    .locals 1

    .line 47
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/vs;->ahm:Z

    return v0
.end method

.method public uq()Z
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/vs;->kgy:Lcom/bytedance/sdk/openadsdk/utils/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/utils/kgy;->kgy()Z

    move-result v0

    return v0
.end method
