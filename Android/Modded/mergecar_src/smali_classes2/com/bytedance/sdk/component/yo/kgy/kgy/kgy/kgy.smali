.class public Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;
.super Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/ahm;
.source "SourceFile"


# static fields
.field private static volatile kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/ahm;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static kgy(Landroid/content/Context;)Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;
    .locals 2

    .line 17
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;

    if-nez v0, :cond_1

    .line 18
    const-class v0, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;

    monitor-enter v0

    .line 19
    :try_start_0
    sget-object v1, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;

    if-nez v1, :cond_0

    .line 20
    new-instance v1, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;

    .line 22
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 24
    :cond_1
    :goto_0
    sget-object p0, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;->kgy:Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/kgy;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic kgy()Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/ahm$ahm;
    .locals 1

    .line 11
    invoke-super {p0}, Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/ahm;->kgy()Lcom/bytedance/sdk/component/yo/kgy/kgy/kgy/ahm$ahm;

    move-result-object v0

    return-object v0
.end method
