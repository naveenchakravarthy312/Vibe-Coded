.class public Lcom/bytedance/sdk/component/kgy/sx;
.super Lcom/bytedance/sdk/component/kgy/kgy;
.source "SourceFile"


# static fields
.field static final synthetic ra:Z = true


# instance fields
.field protected fi:Ljava/lang/String;

.field protected gf:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/kgy;-><init>()V

    return-void
.end method

.method private kgy(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 97
    iget-boolean p1, p0, Lcom/bytedance/sdk/component/kgy/sx;->noq:Z

    if-eqz p1, :cond_0

    goto :goto_0

    .line 100
    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    :goto_0
    return-void

    .line 106
    :cond_1
    new-instance p1, Lcom/bytedance/sdk/component/kgy/sx$1;

    invoke-direct {p1, p0, p2}, Lcom/bytedance/sdk/component/kgy/sx$1;-><init>(Lcom/bytedance/sdk/component/kgy/sx;Ljava/lang/String;)V

    .line 126
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-eq p2, v0, :cond_2

    .line 128
    iget-object p2, p0, Lcom/bytedance/sdk/component/kgy/sx;->uq:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 130
    :cond_2
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method protected ahm()V
    .locals 0

    .line 65
    invoke-super {p0}, Lcom/bytedance/sdk/component/kgy/kgy;->ahm()V

    .line 66
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/kgy/sx;->uq()V

    return-void
.end method

.method protected ahm(Lcom/bytedance/sdk/component/kgy/gf;)V
    .locals 1

    .line 44
    iget-object v0, p1, Lcom/bytedance/sdk/component/kgy/gf;->kgy:Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/sx;->gf:Landroid/webkit/WebView;

    .line 45
    iget-object v0, p1, Lcom/bytedance/sdk/component/kgy/gf;->rz:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/sdk/component/kgy/sx;->fi:Ljava/lang/String;

    .line 46
    iget-boolean p1, p1, Lcom/bytedance/sdk/component/kgy/gf;->twf:Z

    if-nez p1, :cond_0

    .line 47
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/kgy/sx;->rz()V

    :cond_0
    return-void
.end method

.method public invokeMethod(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 60
    invoke-super {p0, p1}, Lcom/bytedance/sdk/component/kgy/kgy;->invokeMethod(Ljava/lang/String;)V

    return-void
.end method

.method protected kgy(Lcom/bytedance/sdk/component/kgy/gf;)Landroid/content/Context;
    .locals 1

    .line 28
    iget-object v0, p1, Lcom/bytedance/sdk/component/kgy/gf;->ct:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 29
    iget-object p1, p1, Lcom/bytedance/sdk/component/kgy/gf;->ct:Landroid/content/Context;

    return-object p1

    .line 30
    :cond_0
    iget-object v0, p1, Lcom/bytedance/sdk/component/kgy/gf;->kgy:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 31
    iget-object p1, p1, Lcom/bytedance/sdk/component/kgy/gf;->kgy:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    return-object p1

    .line 33
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "WebView cannot be null!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected kgy()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/sx;->gf:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected kgy(Ljava/lang/String;)V
    .locals 2

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "javascript:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/sdk/component/kgy/sx;->fi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "._handleMessageFromToutiao("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-direct {p0, p1, v0}, Lcom/bytedance/sdk/component/kgy/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/kus;)V
    .locals 3

    if-eqz p2, :cond_0

    .line 75
    iget-object v0, p2, Lcom/bytedance/sdk/component/kgy/kus;->fi:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 76
    iget-object p2, p2, Lcom/bytedance/sdk/component/kgy/kus;->fi:Ljava/lang/String;

    .line 77
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    .line 78
    const-string v2, "iframe[src=\"%s\""

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v2, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-static {p2, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p2

    .line 79
    const-string v1, "javascript:(function(){   const iframe = document.querySelector(atob(\'%s\'));   if (iframe && iframe.contentWindow) {        iframe.contentWindow.postMessage(%s, atob(\'%s\'));   }})()"

    filled-new-array {p2, p1, v0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/component/kgy/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 86
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/component/kgy/kgy;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/kgy/kus;)V

    return-void
.end method

.method protected rz()V
    .locals 2

    .line 53
    sget-boolean v0, Lcom/bytedance/sdk/component/kgy/sx;->ra:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/sx;->gf:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    .line 54
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/sx;->gf:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/bytedance/sdk/component/kgy/sx;->fi:Ljava/lang/String;

    invoke-static {v0, p0, v1}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->webviewAddJavascriptInterface(Landroid/webkit/WebView;Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method protected uq()V
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/bytedance/sdk/component/kgy/sx;->gf:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/bytedance/sdk/component/kgy/sx;->fi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    return-void
.end method
