.class Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/dg/ahm/rz;


# static fields
.field private static volatile kgy:Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static kgy()Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;
    .locals 2

    .line 13
    sget-object v0, Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;->kgy:Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;

    if-nez v0, :cond_1

    .line 14
    const-class v0, Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;

    monitor-enter v0

    .line 15
    :try_start_0
    sget-object v1, Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;->kgy:Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;

    if-nez v1, :cond_0

    .line 16
    new-instance v1, Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;-><init>()V

    sput-object v1, Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;->kgy:Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;

    .line 18
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 20
    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;->kgy:Lcom/bytedance/sdk/openadsdk/dg/ahm/ct;

    return-object v0
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/openadsdk/dg/ahm;)V
    .locals 0

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/dg/ahm;Z)V
    .locals 0

    return-void
.end method
