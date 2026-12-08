.class public Lcom/bytedance/sdk/openadsdk/core/gf/uq;
.super Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;
.source "SourceFile"


# instance fields
.field private ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

.field private final kgy:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

.field private final rz:Lcom/bytedance/sdk/component/gf/ahm/rz;

.field private final uq:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLcom/bytedance/sdk/component/adexpress/dynamic/ct/fi;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/component/adexpress/dynamic/noq/kgy;)V
    .locals 0

    .line 35
    invoke-direct/range {p0 .. p5}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;-><init>(Landroid/content/Context;ZLcom/bytedance/sdk/component/adexpress/dynamic/ct/fi;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/component/adexpress/dynamic/noq/kgy;)V

    move-object p1, p0

    .line 17
    new-instance p2, Lcom/bytedance/sdk/openadsdk/core/gf/uq$1;

    const-string p3, "dynamic_render_template"

    invoke-direct {p2, p0, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/uq$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/uq;Ljava/lang/String;)V

    iput-object p2, p1, Lcom/bytedance/sdk/openadsdk/core/gf/uq;->rz:Lcom/bytedance/sdk/component/gf/ahm/rz;

    .line 25
    new-instance p2, Lcom/bytedance/sdk/openadsdk/core/gf/uq$2;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/uq$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/uq;)V

    iput-object p2, p1, Lcom/bytedance/sdk/openadsdk/core/gf/uq;->uq:Ljava/lang/Runnable;

    .line 36
    iput-object p4, p1, Lcom/bytedance/sdk/openadsdk/core/gf/uq;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/gf/uq;)Ljava/lang/Runnable;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/uq;->uq:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/uq;)Lcom/bytedance/sdk/component/adexpress/ahm/twf;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/uq;->kgy:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/uq;Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V
    .locals 0

    .line 14
    invoke-super {p0, p1}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/gf/uq;)Lcom/bytedance/sdk/component/adexpress/ahm/yo;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/uq;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    return-object p0
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 48
    invoke-super {p0}, Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;->ahm()V

    .line 49
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->rz()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/uq;->uq:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/uq;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    .line 43
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/uq;->rz:Lcom/bytedance/sdk/component/gf/ahm/rz;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/mw;->rz(Ljava/lang/Runnable;)V

    return-void
.end method
