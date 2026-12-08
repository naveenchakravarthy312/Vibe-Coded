.class public Lcom/bytedance/sdk/openadsdk/core/gf/ioy;
.super Lcom/bytedance/sdk/component/adexpress/ct/kgy;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;


# static fields
.field private static jpc:Ljava/lang/Integer;


# instance fields
.field protected at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;

.field protected dg:Lcom/bytedance/sdk/openadsdk/core/gf/fi;

.field private fi:Ljava/lang/String;

.field private fpp:Lcom/bytedance/sdk/openadsdk/uq/twf;

.field private final fpz:Ljava/lang/Runnable;

.field private ft:Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;

.field private final gf:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private gm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

.field private volatile ioy:I

.field protected kus:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

.field private final lqi:Lcom/bytedance/sdk/component/gf/ahm/rz;

.field protected nu:Ljava/lang/String;

.field protected ra:Landroid/content/Context;

.field private final sx:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;",
            ">;"
        }
    .end annotation
.end field

.field protected twf:Lorg/json/JSONObject;

.field um:Lcom/bytedance/sdk/openadsdk/utils/kgy;

.field protected vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

.field protected xh:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/openadsdk/uq/uq/ct;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 2

    .line 129
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;)V

    .line 78
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 81
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 82
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->sx:Ljava/util/Map;

    .line 90
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ioy:I

    .line 93
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;

    const-string v1, "webviewrender_template"

    invoke-direct {v0, p0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->lqi:Lcom/bytedance/sdk/component/gf/ahm/rz;

    .line 112
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fpz:Ljava/lang/Runnable;

    .line 130
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    if-nez v0, :cond_0

    return-void

    .line 133
    :cond_0
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ra:Landroid/content/Context;

    .line 134
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/adexpress/ahm/twf;->uq()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->nu:Ljava/lang/String;

    .line 135
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 136
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kus:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    .line 137
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->dg()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->xh()V

    return-void
.end method

.method public static ahm(Ljava/lang/String;)Z
    .locals 1

    .line 465
    const-string v0, "banner_call"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "banner_ad"

    .line 466
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "slide_banner_ad"

    .line 467
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "banner_ad_landingpage"

    .line 468
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)Ljava/lang/Runnable;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fpz:Ljava/lang/Runnable;

    return-object p0
.end method

.method private dg()V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/mw;->noq()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 142
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->gm()V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 144
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ioy:I

    .line 145
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$3;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic fi(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->gm()V

    return-void
.end method

.method public static ft()I
    .locals 2

    .line 514
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->jpc:Ljava/lang/Integer;

    if-nez v0, :cond_2

    .line 515
    const-string v0, "webview_ads_refresh"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_1

    if-le v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    .line 519
    :cond_1
    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->jpc:Ljava/lang/Integer;

    .line 521
    :cond_2
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->jpc:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method static synthetic gf(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)Lcom/bytedance/sdk/component/ra/fi;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    return-object p0
.end method

.method private gm()V
    .locals 3

    .line 180
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 183
    :cond_0
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ioy:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 186
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fi:Ljava/lang/String;

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "initWebViewRender: url = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fi:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "TTAD.WebViewRender"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fi:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/vrj;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kgy(Ljava/lang/String;)V

    .line 191
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->lqi()V

    .line 192
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ra:Landroid/content/Context;

    invoke-direct {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/uxe;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    const/4 v2, 0x1

    .line 193
    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->yo(Z)V

    .line 194
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs()V

    .line 195
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ioy:I

    :cond_2
    :goto_0
    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    .line 204
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->mh()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 205
    const-string p0, "v3"

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 208
    :goto_0
    invoke-static {p0}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ahm;->uq(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->yo:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method private kgy(Lcom/bytedance/sdk/component/ra/fi;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 296
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/component/utils/wy;->ahm()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 297
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setDisplayZoomControls(Z)V

    .line 298
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ra:Landroid/content/Context;

    invoke-static {v1}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Z)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v1

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Landroid/webkit/WebView;)V

    .line 299
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setVerticalScrollBarEnabled(Z)V

    .line 300
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setHorizontalScrollBarEnabled(Z)V

    .line 301
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->kus()V

    .line 304
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setMixedContentMode(I)V

    const/4 v1, 0x1

    .line 306
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setJavaScriptEnabled(Z)V

    .line 307
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 309
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setDomStorageEnabled(Z)V

    .line 310
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setDatabaseEnabled(Z)V

    .line 311
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setAllowFileAccess(Z)V

    .line 312
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setSupportZoom(Z)V

    .line 313
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setBuiltInZoomControls(Z)V

    .line 314
    sget-object v0, Landroid/webkit/WebSettings$LayoutAlgorithm;->NARROW_COLUMNS:Landroid/webkit/WebSettings$LayoutAlgorithm;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setLayoutAlgorithm(Landroid/webkit/WebSettings$LayoutAlgorithm;)V

    .line 315
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setUseWideViewPort(Z)V

    const/4 v0, -0x1

    .line 316
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setCacheMode(I)V

    .line 319
    :cond_1
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    const/16 v1, 0x2070

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/sx;->kgy(Landroid/webkit/WebView;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setUserAgentString(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 320
    const-string v0, "UuAkgTS5a/GJT8BuiQW0IVXp"

    const/16 v1, 0x140

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v3, "bOsvowq5fvWFRNNYng=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 321
    const-string v0, "TTAD.WebViewRender"

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V
    .locals 0

    .line 63
    invoke-super {p0, p1}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V

    return-void
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->yo:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)I
    .locals 0

    .line 63
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ioy:I

    return p0
.end method

.method private rz(Z)V
    .locals 4

    .line 444
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    if-nez v0, :cond_0

    goto :goto_0

    .line 448
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 449
    const-string v1, "adVisible"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 450
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    const-string v2, "expressAdShow"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 451
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Z)Lcom/bytedance/sdk/openadsdk/core/uxe;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 452
    const-string v0, "SOsjkSakedWFWcR8iCKoJ0w="

    const/16 v1, 0x1c4

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v3, "bOsvowq5fvWFRNNYng=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static uf()Z
    .locals 2

    .line 529
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ft()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->dg()V

    return-void
.end method

.method public static wy()Z
    .locals 2

    .line 525
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ft()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private xh()V
    .locals 3

    .line 156
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 160
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->twf:Lorg/json/JSONObject;

    if-nez v0, :cond_1

    goto :goto_0

    .line 164
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->rz:Z

    if-nez v0, :cond_2

    .line 166
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 167
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->twf:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lorg/json/JSONObject;)V

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)Lcom/bytedance/sdk/component/adexpress/ahm/yo;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->gm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    return-object p0
.end method


# virtual methods
.method public ahm(I)V
    .locals 4

    .line 402
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-nez v0, :cond_0

    return-void

    .line 406
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 407
    const-string v1, "zoom_type"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 408
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    const-string v1, "expressAdViewWillZoom"

    invoke-virtual {p1, v1, v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 409
    const-string v0, "VeE5nAWlXs6MRu1Sgxw="

    const/16 v1, 0x199

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v3, "bOsvowq5fvWFRNNYng=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 410
    const-string v0, "TTAD.WebViewRender"

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected at()V
    .locals 1

    .line 267
    invoke-super {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->at()V

    .line 268
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/vs;->kgy()Lcom/bytedance/sdk/openadsdk/core/vs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/vs;->ct()Lcom/bytedance/sdk/openadsdk/utils/kgy;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->um:Lcom/bytedance/sdk/openadsdk/utils/kgy;

    .line 269
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/utils/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/kgy;)V

    return-void
.end method

.method public fi()V
    .locals 2

    .line 340
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->yo:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 343
    :cond_0
    invoke-super {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->fi()V

    .line 344
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_1

    .line 345
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->uq()V

    .line 346
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kus()V

    const/4 v0, 0x0

    .line 347
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 349
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fpp:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 350
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/twf;->uq(Z)V

    .line 352
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->rz()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fpz:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 353
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->sx:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public fpp()V
    .locals 3

    .line 213
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-nez v0, :cond_0

    goto :goto_1

    .line 216
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    .line 217
    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ra/fi;->getScene()Lcom/bytedance/sdk/component/ra/fi$rz;

    move-result-object v1

    sget-object v2, Lcom/bytedance/sdk/component/ra/fi$rz;->ahm:Lcom/bytedance/sdk/component/ra/fi$rz;

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->gf(Z)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 218
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 219
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 220
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->nu:Ljava/lang/String;

    .line 222
    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(I)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 223
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tml()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ct(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    .line 224
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/nu;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->twf:Lorg/json/JSONObject;

    .line 225
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    .line 226
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    .line 227
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kus:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    .line 228
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/uq/uq/ct;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    :cond_2
    :goto_1
    return-void
.end method

.method public fpz()Lcom/bytedance/sdk/openadsdk/core/gf/fi;
    .locals 1

    .line 326
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->dg:Lcom/bytedance/sdk/openadsdk/core/gf/fi;

    return-object v0
.end method

.method public gf()V
    .locals 5

    .line 363
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 371
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->resumeTimers()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 372
    const-string v1, "VOAfkBCpZMI="

    const/16 v2, 0x174

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v4, "bOsvowq5fvWFRNNYng=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method protected ioy()V
    .locals 3

    .line 261
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy(Lcom/bytedance/sdk/component/ra/fi;Lcom/bytedance/sdk/component/adexpress/ct/ahm;)V

    return-void
.end method

.method public jpc()Lcom/bytedance/sdk/openadsdk/core/uxe;
    .locals 1

    .line 460
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    return-object v0
.end method

.method public kgy(I)V
    .locals 1

    .line 436
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->noq:I

    if-ne p1, v0, :cond_0

    return-void

    .line 439
    :cond_0
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->noq:I

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 440
    :goto_0
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->rz(Z)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 3

    .line 473
    invoke-super {p0, p1}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    .line 475
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->uq:Z

    if-nez p1, :cond_0

    return-void

    .line 480
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/utils/gf;->ahm()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$4;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;)V

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->gm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    .line 283
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->lqi:Lcom/bytedance/sdk/component/gf/ahm/rz;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/mw;->rz(Ljava/lang/Runnable;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V
    .locals 1

    .line 493
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->xh:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    .line 494
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_0

    .line 495
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;)V
    .locals 0

    .line 556
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ft:Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;

    return-void
.end method

.method public lqi()V
    .locals 1

    .line 233
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vz()Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 234
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vz()Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ay:Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;

    :cond_0
    return-void
.end method

.method public m_()V
    .locals 1

    .line 534
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ft:Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;

    if-eqz v0, :cond_0

    .line 535
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;->m_()V

    :cond_0
    return-void
.end method

.method public n_()V
    .locals 1

    .line 541
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ft:Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;

    if-eqz v0, :cond_0

    .line 542
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;->n_()V

    :cond_0
    return-void
.end method

.method protected noq()V
    .locals 2

    .line 506
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getScene()Lcom/bytedance/sdk/component/ra/fi$rz;

    move-result-object v0

    sget-object v1, Lcom/bytedance/sdk/component/ra/fi$rz;->ahm:Lcom/bytedance/sdk/component/ra/fi$rz;

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->uf()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 507
    const-string v0, "TTAD.WebViewRender"

    const-string v1, "refreshWebView: refresh webview by console log "

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 508
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    const-string v1, "javascript:console.log(\'init engine\');"

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->kgy(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public nu()V
    .locals 5

    .line 377
    const-string v0, "expressShow"

    invoke-super {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->nu()V

    .line 381
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-nez v1, :cond_0

    return-void

    .line 385
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/4 v2, 0x1

    .line 386
    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 387
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 388
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->rz(Z)Lcom/bytedance/sdk/openadsdk/core/uxe;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 389
    const-string v1, "VeE5nAWlSMOzQthK"

    const/16 v2, 0x185

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v4, "bOsvowq5fvWFRNNYng=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public o_()V
    .locals 1

    .line 548
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ft:Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;

    if-eqz v0, :cond_0

    .line 549
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;->o_()V

    :cond_0
    return-void
.end method

.method public ra()V
    .locals 3

    .line 428
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-nez v0, :cond_0

    return-void

    .line 431
    :cond_0
    const-string v1, "expressWebviewRecycle"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public rz()I
    .locals 1

    .line 358
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->idg()I

    move-result v0

    return v0
.end method

.method public sx()V
    .locals 0

    return-void
.end method

.method protected twf()V
    .locals 1

    .line 274
    invoke-super {p0}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->twf()V

    .line 275
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->um:Lcom/bytedance/sdk/openadsdk/utils/kgy;

    if-eqz v0, :cond_0

    .line 276
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/utils/kgy;->ahm(Lcom/bytedance/sdk/component/adexpress/kgy;)Z

    :cond_0
    return-void
.end method

.method protected um()V
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->gm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    if-eqz v0, :cond_0

    .line 174
    invoke-static {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/ioy;Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V

    :cond_0
    return-void
.end method

.method public uq()Lcom/bytedance/sdk/component/ra/fi;
    .locals 1

    .line 331
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    return-object v0
.end method

.method public vs()V
    .locals 8

    .line 240
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 243
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setBackgroundColor(I)V

    .line 244
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    const v2, 0x106000d

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/ra/fi;->setBackgroundResource(I)V

    .line 245
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kgy(Lcom/bytedance/sdk/component/ra/fi;)V

    .line 246
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 247
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/twf;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/twf;->ahm(Z)Lcom/bytedance/sdk/openadsdk/uq/twf;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fpp:Lcom/bytedance/sdk/openadsdk/uq/twf;

    .line 249
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fpp:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kus:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Lcom/bytedance/sdk/openadsdk/uq/uq/ct;)V

    .line 250
    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/gf/fi;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ra:Landroid/content/Context;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fpp:Lcom/bytedance/sdk/openadsdk/uq/twf;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kus()Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    move-result-object v7

    invoke-direct/range {v2 .. v7}, Lcom/bytedance/sdk/openadsdk/core/gf/fi;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/uq/twf;Lcom/bytedance/sdk/component/adexpress/ahm/twf;)V

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->dg:Lcom/bytedance/sdk/openadsdk/core/gf/fi;

    .line 251
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->twf:Lorg/json/JSONObject;

    if-eqz v0, :cond_2

    .line 252
    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/fi;->kgy(Lorg/json/JSONObject;)V

    .line 254
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->dg:Lcom/bytedance/sdk/openadsdk/core/gf/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 255
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ct:Lcom/bytedance/sdk/component/ra/fi;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/uq;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fpp:Lcom/bytedance/sdk/openadsdk/uq/twf;

    invoke-direct {v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/uq;-><init>(Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/uq/twf;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 256
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ioy()V

    :cond_3
    :goto_0
    return-void
.end method
