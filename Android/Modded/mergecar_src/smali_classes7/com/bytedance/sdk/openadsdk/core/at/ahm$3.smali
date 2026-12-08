.class Lcom/bytedance/sdk/openadsdk/core/at/ahm$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/at/ahm$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy([BLandroid/widget/ImageView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm;

.field final synthetic kgy:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm;Landroid/widget/ImageView;)V
    .locals 0

    .line 235
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$3;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$3;->kgy:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 238
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$3$1;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm$3$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm$3;Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    return-void
.end method
