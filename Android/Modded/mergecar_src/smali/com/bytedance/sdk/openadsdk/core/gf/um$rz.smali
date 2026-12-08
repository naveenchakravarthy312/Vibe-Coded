.class final Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/gf/um;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "rz"
.end annotation


# instance fields
.field private ahm:Z

.field private kgy:Z

.field private rz:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 190
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->kgy:Z

    .line 191
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->ahm:Z

    const/4 v0, 0x0

    .line 192
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->rz:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/sdk/openadsdk/core/gf/um$1;)V
    .locals 0

    .line 189
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;-><init>()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;)Z
    .locals 0

    .line 189
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->ahm:Z

    return p0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;Z)Z
    .locals 0

    .line 189
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->kgy:Z

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;ZZZ)V
    .locals 0

    .line 189
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->kgy(ZZZ)V

    return-void
.end method

.method private kgy(ZZZ)V
    .locals 0

    .line 195
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->rz:Z

    .line 196
    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->ahm:Z

    .line 197
    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->kgy:Z

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;)Z
    .locals 0

    .line 189
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->kgy:Z

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;Z)Z
    .locals 0

    .line 189
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->ahm:Z

    return p1
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;)Z
    .locals 0

    .line 189
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->rz:Z

    return p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;Z)Z
    .locals 0

    .line 189
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->rz:Z

    return p1
.end method
