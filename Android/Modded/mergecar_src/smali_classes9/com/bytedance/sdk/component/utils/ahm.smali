.class public Lcom/bytedance/sdk/component/utils/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/component/utils/ahm$ahm;,
        Lcom/bytedance/sdk/component/utils/ahm$kgy;
    }
.end annotation


# static fields
.field private static kgy:Lcom/bytedance/sdk/component/utils/ahm$kgy;


# direct methods
.method static synthetic ahm(Landroid/content/Context;Landroid/content/Intent;Lcom/bytedance/sdk/component/utils/ahm$ahm;)Z
    .locals 0

    .line 14
    invoke-static {p0, p1, p2}, Lcom/bytedance/sdk/component/utils/ahm;->rz(Landroid/content/Context;Landroid/content/Intent;Lcom/bytedance/sdk/component/utils/ahm$ahm;)Z

    move-result p0

    return p0
.end method

.method public static kgy(Landroid/view/View;)Landroid/app/Activity;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 85
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 86
    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_1

    .line 87
    check-cast v1, Landroid/app/Activity;

    return-object v1

    .line 90
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    :cond_2
    const v1, 0x1020002

    .line 94
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_3

    return-object v0

    .line 98
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_4

    return-object v0

    .line 102
    :cond_4
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_5

    .line 103
    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 106
    :cond_5
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_6

    .line 107
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    .line 108
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_6

    .line 109
    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_6
    return-object v0
.end method

.method public static kgy(Landroid/content/Context;Landroid/content/Intent;Lcom/bytedance/sdk/component/utils/ahm$ahm;)V
    .locals 2

    .line 22
    sget-object v0, Lcom/bytedance/sdk/component/utils/ahm;->kgy:Lcom/bytedance/sdk/component/utils/ahm$kgy;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/bytedance/sdk/component/utils/ahm$kgy;->ahm()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 23
    sget-object v0, Lcom/bytedance/sdk/component/utils/ahm;->kgy:Lcom/bytedance/sdk/component/utils/ahm$kgy;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/utils/ahm$kgy;->rz()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 25
    new-instance v1, Lcom/bytedance/sdk/component/utils/ahm$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/bytedance/sdk/component/utils/ahm$1;-><init>(Landroid/content/Context;Landroid/content/Intent;Lcom/bytedance/sdk/component/utils/ahm$ahm;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 34
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/bytedance/sdk/component/utils/ahm;->rz(Landroid/content/Context;Landroid/content/Intent;Lcom/bytedance/sdk/component/utils/ahm$ahm;)Z

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/component/utils/ahm$kgy;)V
    .locals 0

    .line 18
    sput-object p0, Lcom/bytedance/sdk/component/utils/ahm;->kgy:Lcom/bytedance/sdk/component/utils/ahm$kgy;

    return-void
.end method

.method public static kgy(Landroid/app/Activity;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 131
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static kgy(Landroid/content/Context;Landroid/content/Intent;Lcom/bytedance/sdk/component/utils/ahm$ahm;Z)Z
    .locals 1

    if-eqz p3, :cond_0

    .line 41
    sget-object p3, Lcom/bytedance/sdk/component/utils/ahm;->kgy:Lcom/bytedance/sdk/component/utils/ahm$kgy;

    if-eqz p3, :cond_0

    invoke-interface {p3}, Lcom/bytedance/sdk/component/utils/ahm$kgy;->kgy()Z

    move-result p3

    if-eqz p3, :cond_0

    .line 42
    sget-object p3, Lcom/bytedance/sdk/component/utils/ahm;->kgy:Lcom/bytedance/sdk/component/utils/ahm$kgy;

    invoke-interface {p3}, Lcom/bytedance/sdk/component/utils/ahm$kgy;->rz()Ljava/util/concurrent/ExecutorService;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 44
    new-instance v0, Lcom/bytedance/sdk/component/utils/ahm$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/bytedance/sdk/component/utils/ahm$2;-><init>(Landroid/content/Context;Landroid/content/Intent;Lcom/bytedance/sdk/component/utils/ahm$ahm;)V

    invoke-interface {p3, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    const/4 p0, 0x1

    return p0

    .line 53
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/bytedance/sdk/component/utils/ahm;->rz(Landroid/content/Context;Landroid/content/Intent;Lcom/bytedance/sdk/component/utils/ahm$ahm;)Z

    move-result p0

    return p0
.end method

.method private static rz(Landroid/content/Context;Landroid/content/Intent;Lcom/bytedance/sdk/component/utils/ahm$ahm;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 59
    :cond_0
    :try_start_0
    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_1

    const/high16 v1, 0x10000000

    .line 60
    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 62
    :cond_1
    invoke-static {p0, p1}, Lcom/bytedance/sdk/component/utils/ahm;->safedk_Context_startActivity_97cb3195734cf5c9cc3418feeafa6dd6(Landroid/content/Context;Landroid/content/Intent;)V

    if-eqz p2, :cond_2

    .line 64
    invoke-interface {p2}, Lcom/bytedance/sdk/component/utils/ahm$ahm;->kgy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 67
    const-string p1, "X+EegQKufeaDXt5LhQW5"

    const/16 v1, 0x43

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE5kFqSRI"

    const-string v3, "eu05nBW1fd61Xt5R"

    invoke-static {p0, v2, v3, p1, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    if-eqz p2, :cond_3

    .line 69
    invoke-interface {p2, p0}, Lcom/bytedance/sdk/component/utils/ahm$ahm;->kgy(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    return v0
.end method

.method public static safedk_Context_startActivity_97cb3195734cf5c9cc3418feeafa6dd6(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1
    .param p0, "p0"    # Landroid/content/Context;
    .param p1, "p1"    # Landroid/content/Intent;

    const-string v0, "SafeDK-Special|SafeDK: Call> Landroid/content/Context;->startActivity(Landroid/content/Intent;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "com.bytedance.sdk"

    invoke-static {p1, v0}, Lcom/safedk/android/analytics/brandsafety/BrandSafetyUtils;->detectAdClick(Landroid/content/Intent;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
