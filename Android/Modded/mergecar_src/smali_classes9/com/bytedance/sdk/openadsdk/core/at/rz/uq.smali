.class public Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/ahm/nu;
.implements Lcom/bytedance/sdk/openadsdk/core/at/rz/rz;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$kgy;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bytedance/sdk/component/adexpress/ahm/nu;",
        "Lcom/bytedance/sdk/openadsdk/core/at/rz/rz<",
        "Lcom/bytedance/sdk/component/ra/fi;",
        ">;"
    }
.end annotation


# instance fields
.field private ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private ct:Ljava/lang/String;

.field private final fi:Z

.field private gf:Z

.field private kgy:Landroid/content/Context;

.field private noq:Lcom/bytedance/sdk/openadsdk/core/at/rz/kgy;

.field private ra:Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$kgy;

.field private rz:Lcom/bytedance/sdk/component/ra/fi;

.field private uq:Lcom/bytedance/sdk/openadsdk/core/uxe;

.field private yo:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Z)V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 43
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->yo:I

    const/4 v1, 0x0

    .line 183
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->gf:Z

    .line 48
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->kgy:Landroid/content/Context;

    .line 49
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 50
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tpu()I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->yo:I

    .line 51
    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->fi:Z

    if-eqz p3, :cond_1

    .line 53
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/xh;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;

    move-result-object p1

    iget p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->yo:I

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;->kgy(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ct:Ljava/lang/String;

    return-void

    .line 55
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/xh;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;

    move-result-object p1

    iget p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->yo:I

    if-ne p2, v0, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/xh$kgy;->kgy(Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ct:Ljava/lang/String;

    return-void
.end method

.method private fi()V
    .locals 7

    .line 166
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->kgy:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 167
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 168
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 169
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 170
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 171
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tml()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ct(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 172
    invoke-static/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/rz;->kgy(FFZLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/at/yo/rz;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    .line 173
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/nu;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    .line 174
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;)Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$kgy;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ra:Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$kgy;

    return-object p0
.end method

.method private kgy(Lcom/bytedance/sdk/component/ra/fi;)V
    .locals 4

    if-nez p1, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    const/16 v1, 0x2070

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/sx;->kgy(Landroid/webkit/WebView;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setUserAgentString(Ljava/lang/String;)V

    .line 138
    invoke-static {}, Lcom/bytedance/sdk/component/utils/wy;->ahm()Z

    move-result v0

    if-nez v0, :cond_1

    .line 139
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->kgy:Landroid/content/Context;

    invoke-static {v0}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Z)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Landroid/webkit/WebView;)V

    .line 140
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setVerticalScrollBarEnabled(Z)V

    .line 141
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setHorizontalScrollBarEnabled(Z)V

    .line 142
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->kus()V

    .line 146
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setMixedContentMode(I)V

    const/4 v0, 0x1

    .line 148
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setJavaScriptEnabled(Z)V

    .line 149
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 151
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setDomStorageEnabled(Z)V

    .line 152
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setDatabaseEnabled(Z)V

    .line 153
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setAllowFileAccess(Z)V

    .line 154
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setSupportZoom(Z)V

    .line 155
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setBuiltInZoomControls(Z)V

    .line 156
    sget-object v1, Landroid/webkit/WebSettings$LayoutAlgorithm;->NARROW_COLUMNS:Landroid/webkit/WebSettings$LayoutAlgorithm;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setLayoutAlgorithm(Landroid/webkit/WebSettings$LayoutAlgorithm;)V

    .line 157
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setUseWideViewPort(Z)V

    const/4 v0, -0x1

    .line 158
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setCacheMode(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    return-void

    :catch_0
    move-exception p1

    .line 160
    const-string v0, "UuAkgTS5a/GJT8BuiQW0IVXp"

    const/16 v1, 0xa0

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+yqQDfJsxpNTx1E="

    const-string v3, "fu8+jDOwaN6BSNtYuxSiHlLrOqcGsm3Ckg=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private yo()V
    .locals 8

    .line 111
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setBackgroundColor(I)V

    .line 112
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    const v1, 0x106000d

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setBackgroundResource(I)V

    .line 113
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setVisibility(I)V

    .line 114
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->kgy(Lcom/bytedance/sdk/component/ra/fi;)V

    .line 115
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$2;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->kgy:Landroid/content/Context;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/uxe;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/uq/twf;Z)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    goto :goto_0

    :cond_0
    move-object v2, p0

    .line 126
    :goto_0
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, v2, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v3, v2, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v0, v1, v3}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy(Lcom/bytedance/sdk/component/ra/fi;Lcom/bytedance/sdk/component/adexpress/ct/ahm;)V

    .line 128
    iget-object v0, v2, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/uq;

    iget-object v3, v2, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-direct {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/uq;-><init>(Lcom/bytedance/sdk/openadsdk/core/uxe;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    return-void
.end method


# virtual methods
.method public ahm()V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ct:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setVisibility(I)V

    return-void

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ct:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->kgy(Ljava/lang/String;)V

    return-void
.end method

.method public ct()Lcom/bytedance/sdk/openadsdk/core/uxe;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/uxe;

    return-object v0
.end method

.method public kgy()V
    .locals 7

    .line 62
    new-instance v0, Lcom/bytedance/sdk/component/ra/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->kgy:Landroid/content/Context;

    sget-object v2, Lcom/bytedance/sdk/component/ra/fi$rz;->gf:Lcom/bytedance/sdk/component/ra/fi$rz;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/component/ra/fi;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/ra/fi$rz;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    .line 63
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->yo()V

    .line 64
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->fi()V

    .line 67
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->fi:Z

    if-nez v0, :cond_0

    .line 68
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ezq()I

    move-result v3

    new-instance v5, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$1;

    invoke-direct {v5, p0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;)V

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/utils/dta;->kgy(Landroid/view/ViewGroup;ZIZLcom/bytedance/sdk/openadsdk/utils/dta$ahm;Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/view/View;ILcom/bytedance/sdk/component/adexpress/rz;)V
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/rz/kgy;

    if-eqz v0, :cond_0

    .line 240
    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/at/rz/kgy;->kgy(Landroid/view/View;ILcom/bytedance/sdk/component/adexpress/rz;)V

    :cond_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 0

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/at/rz/kgy;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/rz/kgy;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$kgy;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ra:Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$kgy;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)V
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_0

    .line 180
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    :cond_0
    return-void
.end method

.method public kgy(Z)V
    .locals 6

    .line 186
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->gf:Z

    if-ne p1, v0, :cond_0

    return-void

    .line 189
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 191
    :try_start_0
    const-string v1, "visibleState"

    xor-int/lit8 v2, p1, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 192
    const-string v2, "Tec+nAGwbPSUS8NYrxmhJlzr"

    const/16 v3, 0xc0

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+yqQDfJsxpNTx1E="

    const-string v5, "fu8+jDOwaN6BSNtYuxSiHlLrOqcGsm3Ckg=="

    invoke-static {v1, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 193
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    .line 195
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/uxe;

    const-string v2, "visibleStateChange"

    invoke-virtual {v1, v2, v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 196
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->gf:Z

    return-void
.end method

.method public noq()Lcom/bytedance/sdk/component/ra/fi;
    .locals 1

    .line 230
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    return-object v0
.end method

.method public rz()V
    .locals 6

    .line 206
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_0

    .line 207
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->uq()V

    :cond_0
    const/4 v0, 0x0

    .line 209
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->uq:Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 212
    :try_start_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v1, :cond_2

    .line 213
    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ra/fi;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 215
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 217
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->rz:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ra/fi;->dg()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 219
    const-string v2, "X+s+gRGzcA=="

    const/16 v3, 0xdb

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+yqQDfJsxpNTx1E="

    const-string v5, "fu8+jDOwaN6BSNtYuxSiHlLrOqcGsm3Ckg=="

    invoke-static {v1, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 223
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ra:Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$kgy;

    if-eqz v1, :cond_3

    .line 224
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->ra:Lcom/bytedance/sdk/openadsdk/core/at/rz/uq$kgy;

    :cond_3
    return-void
.end method

.method public synthetic uq()Landroid/view/View;
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/uq;->noq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    return-object v0
.end method
