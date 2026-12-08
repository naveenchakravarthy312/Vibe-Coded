.class public Lcom/bytedance/sdk/openadsdk/at/rz;
.super Lcom/bytedance/sdk/component/kgy/sx;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/sx;-><init>()V

    return-void
.end method


# virtual methods
.method protected rz()V
    .locals 3

    .line 20
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/at/rz;->gf:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 21
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->wy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 26
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/at/rz;->gf:Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/at/rz;->fi:Ljava/lang/String;

    invoke-virtual {v0, v1, p0, v2}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->ahm(Landroid/webkit/WebView;Lcom/bytedance/sdk/component/kgy/sx;Ljava/lang/String;)V

    return-void

    .line 28
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/at/rz;->gf:Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/at/rz;->fi:Ljava/lang/String;

    invoke-virtual {v0, v1, p0, v2}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy(Landroid/webkit/WebView;Lcom/bytedance/sdk/component/kgy/sx;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method protected uq()V
    .locals 3

    .line 35
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->wy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 40
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/at/rz;->gf:Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/at/rz;->fi:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->ahm(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void

    .line 42
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/at/rz;->gf:Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/at/rz;->fi:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method
