.class Lcom/bytedance/sdk/openadsdk/rz/gf$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/rz/gf;->rz(Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/rz/gf;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/rz/gf;)V
    .locals 0

    .line 277
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/gf$4;->kgy:Lcom/bytedance/sdk/openadsdk/rz/gf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/rz/gf$4;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/rz/gf$4;->safedk_gf$4_onClick_5b6bf5e9b10afc62e4d332cb92d2d428(Landroid/view/View;)V

    return-void
.end method

.method public safedk_gf$4_onClick_5b6bf5e9b10afc62e4d332cb92d2d428(Landroid/view/View;)V
    .locals 0
    .param p1, "p0"    # Landroid/view/View;

    .line 280
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/rz/gf$4;->kgy:Lcom/bytedance/sdk/openadsdk/rz/gf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/rz/gf;->kgy()V

    return-void
.end method
