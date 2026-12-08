.class public Lcom/bytedance/sdk/component/fi/rz/uq;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/component/fi/rz/uq$rz;,
        Lcom/bytedance/sdk/component/fi/rz/uq$ahm;,
        Lcom/bytedance/sdk/component/fi/rz/uq$kgy;
    }
.end annotation


# instance fields
.field private ahm:Lcom/bytedance/sdk/component/fi/rz/uq$ahm;

.field private kgy:Lcom/bytedance/sdk/component/fi/rz/uq$kgy;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    sget-object v0, Lcom/bytedance/sdk/component/fi/rz/uq$kgy;->uq:Lcom/bytedance/sdk/component/fi/rz/uq$kgy;

    iput-object v0, p0, Lcom/bytedance/sdk/component/fi/rz/uq;->kgy:Lcom/bytedance/sdk/component/fi/rz/uq$kgy;

    .line 30
    new-instance v0, Lcom/bytedance/sdk/component/fi/rz/ahm;

    invoke-direct {v0}, Lcom/bytedance/sdk/component/fi/rz/ahm;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/fi/rz/uq;->ahm:Lcom/bytedance/sdk/component/fi/rz/uq$ahm;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/sdk/component/fi/rz/uq$1;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/bytedance/sdk/component/fi/rz/uq;-><init>()V

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/component/fi/rz/uq$kgy;)V
    .locals 2

    .line 54
    const-class v0, Lcom/bytedance/sdk/component/fi/rz/uq;

    monitor-enter v0

    .line 55
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/component/fi/rz/uq$rz;->kgy()Lcom/bytedance/sdk/component/fi/rz/uq;

    move-result-object v1

    iput-object p0, v1, Lcom/bytedance/sdk/component/fi/rz/uq;->kgy:Lcom/bytedance/sdk/component/fi/rz/uq$kgy;

    .line 56
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method
