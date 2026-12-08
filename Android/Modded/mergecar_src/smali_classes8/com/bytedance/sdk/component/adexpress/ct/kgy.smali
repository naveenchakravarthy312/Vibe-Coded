.class public abstract Lcom/bytedance/sdk/component/adexpress/ct/kgy;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/ahm/nu;
.implements Lcom/bytedance/sdk/component/adexpress/ahm/uq;
.implements Lcom/bytedance/sdk/component/adexpress/kgy;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bytedance/sdk/component/adexpress/ahm/nu;",
        "Lcom/bytedance/sdk/component/adexpress/ahm/uq<",
        "Lcom/bytedance/sdk/component/ra/fi;",
        ">;",
        "Lcom/bytedance/sdk/component/adexpress/kgy;"
    }
.end annotation


# instance fields
.field protected volatile ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

.field private at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

.field protected ct:Lcom/bytedance/sdk/component/ra/fi;

.field private fi:Landroid/content/Context;

.field private gf:Ljava/lang/String;

.field protected kgy:Lorg/json/JSONObject;

.field private kus:I

.field protected noq:I

.field private nu:Lcom/bytedance/sdk/component/adexpress/ahm/fi;

.field private ra:Ljava/lang/String;

.field protected rz:Z

.field private twf:Z

.field protected uq:Z

.field private vs:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected yo:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;)V
    .locals 2

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->rz:Z

    const/16 v1, 0x8

    .line 70
    iput v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->noq:I

    .line 72
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->yo:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 74
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->vs:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 77
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->fi:Landroid/content/Context;

    .line 78
    iput-object p2, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    .line 79
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->uq()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->gf:Ljava/lang/String;

    .line 80
    invoke-direct {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->vs()V

    return-void
.end method

.method private ahm(Landroid/app/Activity;)I
    .locals 0

    .line 390
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    return p1
.end method

.method private kgy(FF)V
    .locals 2

    .line 329
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/gf;->ct()V

    .line 330
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->rz()I

    move-result v0

    const/16 v1, 0x9

    if-eq v0, v1, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->rz()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 339
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->fi:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/adexpress/uq/yo;->kgy(Landroid/content/Context;F)F

    move-result p1

    float-to-int p1, p1

    .line 340
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->fi:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/bytedance/sdk/component/adexpress/uq/yo;->kgy(Landroid/content/Context;F)F

    move-result p2

    float-to-int p2, p2

    .line 341
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v0, :cond_1

    .line 343
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 345
    :cond_1
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 346
    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 347
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 331
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x1

    if-nez p1, :cond_3

    .line 333
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 335
    :cond_3
    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 336
    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 337
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/component/ra/fi;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private kgy(ILjava/lang/String;)V
    .locals 1

    .line 353
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    if-eqz v0, :cond_0

    .line 354
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;FF)V
    .locals 2

    .line 298
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->at()I

    .line 299
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq:Z

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->twf:Z

    if-nez v1, :cond_1

    .line 300
    invoke-direct {p0, p2, p3}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy(FF)V

    .line 302
    iget p2, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->noq:I

    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy(I)V

    .line 303
    iget-object p2, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    if-eqz p2, :cond_0

    .line 304
    iget-object p2, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(Landroid/view/View;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    :cond_0
    return-void

    :cond_1
    if-nez v0, :cond_2

    .line 307
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object p2

    iget-object p3, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {p2, p3}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->noq(Lcom/bytedance/sdk/component/ra/fi;)Z

    .line 310
    :cond_2
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->at()I

    move-result p2

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->nu()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/adexpress/ct/kgy;Lcom/bytedance/sdk/component/adexpress/ahm/kus;FF)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;FF)V

    return-void
.end method

.method private vs()V
    .locals 3

    .line 84
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->fi:Landroid/content/Context;

    if-nez v0, :cond_0

    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/uq;->kgy()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 85
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/uq;->kgy()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->fi:Landroid/content/Context;

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->fi:Landroid/content/Context;

    if-eqz v0, :cond_2

    .line 88
    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->gf:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    .line 89
    const-string v1, "WebViewRender"

    if-nez v0, :cond_1

    .line 90
    const-string v0, "initWebView: create WebView by act"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    new-instance v0, Lcom/bytedance/sdk/component/ra/fi;

    new-instance v1, Landroid/content/MutableContextWrapper;

    iget-object v2, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->fi:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/MutableContextWrapper;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy()Lcom/bytedance/sdk/component/ra/fi$rz;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/component/ra/fi;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/ra/fi$rz;)V

    iput-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 94
    iput-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->rz:Z

    .line 95
    const-string v0, "initWebView: reuse WebView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void
.end method


# virtual methods
.method protected ahm()V
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ioy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 114
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->uq(Lcom/bytedance/sdk/component/ra/fi;)V

    return-void

    .line 116
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->ct(Lcom/bytedance/sdk/component/ra/fi;)V

    return-void
.end method

.method public ahm(Z)V
    .locals 1

    .line 435
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->vs:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method protected ahm(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)Z
    .locals 0

    .line 294
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->uq()Z

    move-result p1

    return p1
.end method

.method protected at()V
    .locals 0

    return-void
.end method

.method public synthetic ct()Landroid/view/View;
    .locals 1

    .line 45
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->yo()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    return-object v0
.end method

.method public fi()V
    .locals 2

    .line 216
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->yo:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 219
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->yo:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 220
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ra()V

    .line 221
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 222
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 224
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "release: webview success = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; is click backup close button = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->vs:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebViewRender"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->vs:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 226
    const-string v0, "release: recycle webview for pool"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm()V

    return-void

    .line 229
    :cond_2
    const-string v0, "release: direct destroy webview"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->noq(Lcom/bytedance/sdk/component/ra/fi;)Z

    return-void
.end method

.method public gf()V
    .locals 5

    .line 240
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 248
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->resumeTimers()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 249
    const-string v1, "VOAfkBCpZMI="

    const/16 v2, 0xf9

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE40VpTBL/CiGEPJ+woJc3lib"

    const-string v4, "ee8+kDS5a/GJT8BviR+kLUk="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method protected kgy()Lcom/bytedance/sdk/component/ra/fi$rz;
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ioy()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/bytedance/sdk/component/ra/fi$rz;->ahm:Lcom/bytedance/sdk/component/ra/fi$rz;

    return-object v0

    :cond_0
    sget-object v0, Lcom/bytedance/sdk/component/ra/fi$rz;->kgy:Lcom/bytedance/sdk/component/ra/fi$rz;

    return-object v0
.end method

.method protected kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/component/ra/fi;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ioy()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 106
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->ahm(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object p1

    return-object p1

    .line 108
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->rz(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object p1

    return-object p1
.end method

.method public abstract kgy(I)V
.end method

.method public kgy(Landroid/app/Activity;)V
    .locals 1

    .line 411
    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kus:I

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 414
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    iget v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kus:I

    if-ne p1, v0, :cond_1

    .line 416
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->fi()V

    .line 417
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->twf()V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Landroid/view/View;ILcom/bytedance/sdk/component/adexpress/rz;)V
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->nu:Lcom/bytedance/sdk/component/adexpress/ahm/fi;

    if-eqz v0, :cond_0

    .line 321
    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/sdk/component/adexpress/ahm/fi;->kgy(Landroid/view/View;ILcom/bytedance/sdk/component/adexpress/rz;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/fi;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->nu:Lcom/bytedance/sdk/component/adexpress/ahm/fi;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 6

    const/16 v0, 0x69

    if-nez p1, :cond_0

    .line 264
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    if-eqz p1, :cond_2

    .line 265
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    const-string v1, "renderResult is null"

    invoke-interface {p1, v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 269
    :cond_0
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)Z

    move-result v1

    .line 270
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->ct()D

    move-result-wide v2

    double-to-float v2, v2

    .line 271
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->noq()D

    move-result-wide v3

    double-to-float v3, v3

    .line 273
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->rz()I

    move-result v4

    if-nez v4, :cond_3

    const/4 v4, 0x0

    cmpg-float v5, v2, v4

    if-lez v5, :cond_1

    cmpg-float v4, v3, v4

    if-gtz v4, :cond_3

    .line 274
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    if-eqz p1, :cond_2

    .line 275
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "width is "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "height is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    :cond_2
    return-void

    .line 279
    :cond_3
    iput-boolean v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq:Z

    .line 281
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_4

    .line 282
    invoke-direct {p0, p1, v2, v3}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;FF)V

    return-void

    .line 284
    :cond_4
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/bytedance/sdk/component/adexpress/ct/kgy$1;

    invoke-direct {v1, p0, p1, v2, v3}, Lcom/bytedance/sdk/component/adexpress/ct/kgy$1;-><init>(Lcom/bytedance/sdk/component/adexpress/ct/kgy;Lcom/bytedance/sdk/component/adexpress/ahm/kus;FF)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V
    .locals 6

    .line 144
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    .line 145
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object p1

    const/16 v0, 0x66

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 155
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ra:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 156
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    const-string v1, "url is empty"

    invoke-interface {p1, v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 160
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->uf()Z

    move-result p1

    if-nez p1, :cond_5

    .line 161
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ioy()Z

    move-result p1

    const-string v3, "data null is "

    const/16 v4, 0x67

    if-nez p1, :cond_3

    .line 162
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy:Lorg/json/JSONObject;

    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ahm;->kgy(Lorg/json/JSONObject;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 163
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy:Lorg/json/JSONObject;

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v4, v0}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 166
    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->rz()I

    move-result p1

    const/16 v5, 0x9

    if-ne p1, v5, :cond_5

    .line 167
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy:Lorg/json/JSONObject;

    invoke-static {p1}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ahm;->ahm(Lorg/json/JSONObject;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 168
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy:Lorg/json/JSONObject;

    if-nez v3, :cond_4

    goto :goto_1

    :cond_4
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v4, v0}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 174
    :cond_5
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object p1

    .line 175
    instance-of v3, p1, Lcom/bytedance/sdk/component/ra/noq;

    if-eqz v3, :cond_6

    check-cast p1, Lcom/bytedance/sdk/component/ra/noq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/noq;->getReuseCount()I

    move-result v2

    .line 176
    :cond_6
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    move-result-object p1

    iget-boolean v3, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->rz:Z

    invoke-interface {p1, v3, v2}, Lcom/bytedance/sdk/component/adexpress/ahm/gf;->kgy(ZI)V

    .line 178
    iget-boolean p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->rz:Z

    if-eqz p1, :cond_8

    .line 181
    :try_start_0
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->fpz()I

    move-result p1

    .line 182
    iget-object v2, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ioy()Z

    move-result v2

    if-eqz v2, :cond_7

    if-ne p1, v1, :cond_7

    .line 183
    const-string p1, "trigger SDK_INJECT_DATA in reuse, templateInfo is\uff1a"

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->rz()Lorg/json/JSONObject;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    .line 184
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "window.SDK_INJECT_DATA="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->rz()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ";"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "javascript:window.SDK_RESET_RENDER();"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "window.SDK_TRIGGER_RENDER();"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 187
    :cond_7
    const-string p1, "javascript:window.SDK_RESET_RENDER();window.SDK_TRIGGER_RENDER();"

    .line 189
    :goto_2
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->noq()V

    .line 190
    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ra/fi;->xh()V

    .line 191
    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    .line 192
    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/bytedance/sdk/component/utils/kus;->kgy(Landroid/webkit/WebView;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 193
    const-string v1, "SesjkQau"

    const/16 v2, 0xc1

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE40VpTBL/CiGEPJ+woJc3lib"

    const-string v4, "ee8+kDS5a/GJT8BviR+kLUk="

    invoke-static {p1, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 195
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->noq(Lcom/bytedance/sdk/component/ra/fi;)Z

    .line 196
    iget-object v1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "load exception is "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 199
    :cond_8
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->xh()V

    .line 200
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    .line 201
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ra:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->kgy(Ljava/lang/String;)V

    return-void

    .line 146
    :cond_9
    :goto_3
    iget-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SSWebview null is "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v4

    if-nez v4, :cond_a

    goto :goto_4

    :cond_a
    move v1, v2

    :goto_4
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " or Webview is null"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ra:Ljava/lang/String;

    return-void
.end method

.method public kgy(Lorg/json/JSONObject;)V
    .locals 0

    .line 427
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy:Lorg/json/JSONObject;

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 258
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->twf:Z

    return-void
.end method

.method public kus()Lcom/bytedance/sdk/component/adexpress/ahm/twf;
    .locals 1

    .line 431
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    return-object v0
.end method

.method protected noq()V
    .locals 0

    return-void
.end method

.method public nu()V
    .locals 1

    .line 394
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at()V

    .line 395
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/ahm;->kgy(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 397
    invoke-direct {p0, v0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm(Landroid/app/Activity;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kus:I

    :cond_0
    return-void
.end method

.method public abstract ra()V
.end method

.method public rz()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected twf()V
    .locals 0

    return-void
.end method

.method public uq()Lcom/bytedance/sdk/component/ra/fi;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    return-object v0
.end method

.method public yo()Lcom/bytedance/sdk/component/ra/fi;
    .locals 1

    .line 211
    invoke-virtual {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    return-object v0
.end method
