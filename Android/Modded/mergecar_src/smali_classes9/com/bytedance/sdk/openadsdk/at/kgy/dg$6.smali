.class Lcom/bytedance/sdk/openadsdk/at/kgy/dg$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/um/uq;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/at/kgy/dg;->kgy(Lcom/bytedance/sdk/component/fi/ahm;Ljava/lang/String;Ljava/lang/Boolean;Lcom/bytedance/sdk/openadsdk/twf/noq;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/at/kgy/dg;

.field final synthetic kgy:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/at/kgy/dg;Ljava/lang/String;)V
    .locals 0

    .line 492
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/dg$6;->ahm:Lcom/bytedance/sdk/openadsdk/at/kgy/dg;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/dg$6;->kgy:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;
    .locals 2

    .line 495
    new-instance v0, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;-><init>()V

    .line 496
    const-string v1, "jsb_request"

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->ahm(Ljava/lang/String;)V

    .line 497
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/dg$6;->kgy:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 498
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/dg$6;->kgy:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/um/ahm/kgy;->yo(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method
