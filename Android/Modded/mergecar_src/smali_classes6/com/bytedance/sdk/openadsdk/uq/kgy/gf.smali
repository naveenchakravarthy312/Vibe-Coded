.class Lcom/bytedance/sdk/openadsdk/uq/kgy/gf;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/dg/ahm/rz;


# static fields
.field public static final kgy:Lcom/bytedance/sdk/openadsdk/uq/kgy/gf;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/gf;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/gf;-><init>()V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/gf;->kgy:Lcom/bytedance/sdk/openadsdk/uq/kgy/gf;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/component/gf/ahm/rz;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 110
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mw;->yo()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x5

    .line 111
    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->ahm(Lcom/bytedance/sdk/component/gf/ahm/rz;I)V

    return-void

    .line 113
    :cond_1
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/gf/ahm/rz;->run()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/openadsdk/dg/ahm;)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p0, p1, v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/gf;->kgy(Lcom/bytedance/sdk/openadsdk/dg/ahm;Z)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/dg/ahm;Z)V
    .locals 2

    .line 45
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/gf$1;

    const-string v1, "uploadLogEvent"

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/bytedance/sdk/openadsdk/uq/kgy/gf$1;-><init>(Lcom/bytedance/sdk/openadsdk/uq/kgy/gf;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/dg/ahm;Z)V

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/uq/kgy/gf;->kgy(Lcom/bytedance/sdk/component/gf/ahm/rz;)V

    return-void
.end method
