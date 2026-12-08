.class Lcom/bytedance/sdk/openadsdk/core/at/ahm$4;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy([BLcom/bytedance/sdk/openadsdk/core/at/ahm$kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm$kgy;

.field final synthetic kgy:[B

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/core/at/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm;Ljava/lang/String;[BLcom/bytedance/sdk/openadsdk/core/at/ahm$kgy;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$4;->rz:Lcom/bytedance/sdk/openadsdk/core/at/ahm;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$4;->kgy:[B

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm$kgy;

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 260
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$4;->rz:Lcom/bytedance/sdk/openadsdk/core/at/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$4;->kgy:[B

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/ahm;[B)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 261
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm$kgy;

    if-eqz v1, :cond_0

    .line 262
    invoke-interface {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm$kgy;->kgy(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method
