.class public Lcom/bytedance/sdk/openadsdk/core/gf/ay;
.super Lcom/bytedance/sdk/openadsdk/core/gf/ioy;
.source "SourceFile"


# instance fields
.field private final ay:Lcom/bytedance/sdk/component/utils/jpc$kgy;

.field protected fi:Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

.field private fpp:Landroid/app/Activity;

.field protected final gf:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final gm:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private sx:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/openadsdk/uq/uq/ct;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/openadsdk/uq/uq/ct;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 28
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 29
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 30
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->gm:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 153
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/gf/ay$1;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ay$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/ay;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ay:Lcom/bytedance/sdk/component/utils/jpc$kgy;

    .line 34
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->gm()V

    return-void
.end method


# virtual methods
.method protected ahm()V
    .locals 2

    .line 50
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->rz()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 51
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->ahm(Lcom/bytedance/sdk/component/ra/fi;)V

    return-void

    .line 53
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy(Lcom/bytedance/sdk/component/ra/fi;)V

    return-void
.end method

.method public ahm(Landroid/app/Activity;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->fpp:Landroid/app/Activity;

    return-void
.end method

.method protected ahm(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)Z
    .locals 1

    .line 121
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->uq()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->xh()Ljava/lang/String;

    move-result-object p1

    const-string v0, "v4"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected ay()V
    .locals 5

    .line 163
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 164
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 166
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ay:Lcom/bytedance/sdk/component/utils/jpc$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/jpc;->kgy(Lcom/bytedance/sdk/component/utils/jpc$kgy;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 167
    const-string v1, "TuA/kAS1etOFWPlYmCOlK17nO5AR"

    const/16 v2, 0xa7

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v4, "buAkkxqLbMW2Q9JKvhSuLF78"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public dg()Z
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public fi()V
    .locals 1

    .line 126
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fi()V

    .line 127
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->fi:Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->noq()V

    .line 128
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ay()V

    return-void
.end method

.method public fpp()V
    .locals 4

    .line 90
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ct:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ct:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-nez v0, :cond_0

    goto :goto_0

    .line 94
    :cond_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ct:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;-><init>(Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/component/ra/fi;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->fi:Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    .line 95
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->yo()V

    .line 96
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->fi:Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ct()V

    .line 98
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->fi:Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/nu;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->fpp:Landroid/app/Activity;

    .line 99
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy(Landroid/app/Activity;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->kus:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    .line 100
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/uq/uq/ct;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->xh:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    .line 101
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->nu:Ljava/lang/String;

    .line 102
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->twf:Lorg/json/JSONObject;

    .line 103
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->dg:Lcom/bytedance/sdk/openadsdk/core/gf/fi;

    .line 104
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    move-result-object v0

    .line 105
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    move-result-object v0

    .line 106
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->uq()V

    :cond_1
    :goto_0
    return-void
.end method

.method public gf()V
    .locals 1

    .line 133
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->gf()V

    .line 134
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->fi:Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    if-eqz v0, :cond_0

    .line 135
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->gf()V

    :cond_0
    return-void
.end method

.method protected gm()V
    .locals 2

    .line 148
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->gf:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 150
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ay:Lcom/bytedance/sdk/component/utils/jpc$kgy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ra:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/jpc;->kgy(Lcom/bytedance/sdk/component/utils/jpc$kgy;Landroid/content/Context;)V

    return-void
.end method

.method protected ioy()V
    .locals 3

    .line 183
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->rz()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 184
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ct:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->vs:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->ahm(Lcom/bytedance/sdk/component/ra/fi;Lcom/bytedance/sdk/component/adexpress/ct/ahm;)V

    return-void

    .line 186
    :cond_0
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ioy()V

    return-void
.end method

.method protected kgy()Lcom/bytedance/sdk/component/ra/fi$rz;
    .locals 1

    .line 45
    sget-object v0, Lcom/bytedance/sdk/component/ra/fi$rz;->rz:Lcom/bytedance/sdk/component/ra/fi$rz;

    return-object v0
.end method

.method protected kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/component/ra/fi;
    .locals 1

    .line 59
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy()Lcom/bytedance/sdk/component/adexpress/ct/ct;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/component/adexpress/ct/ct;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/component/ra/fi;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 2

    .line 111
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    if-eqz p1, :cond_0

    .line 113
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->kgy()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 114
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->gm:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->ahm()Z

    move-result p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_0
    return-void
.end method

.method protected noq()V
    .locals 2

    .line 173
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->ahm()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 174
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ct:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_0

    .line 175
    const-string v0, "TTAD.WebViewRender"

    const-string v1, "refreshWebView: refresh webview by console log "

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ct:Lcom/bytedance/sdk/component/ra/fi;

    const-string v1, "javascript:console.log(\'init engine\');"

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->kgy(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public sx()V
    .locals 1

    .line 141
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->sx()V

    .line 142
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->fi:Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;

    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->fi()V

    :cond_0
    return-void
.end method

.method protected um()V
    .locals 3

    .line 76
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 77
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->twf:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ahm;->ahm(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 78
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    if-eqz v0, :cond_1

    .line 79
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ahm:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "data null is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->twf:Lorg/json/JSONObject;

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x67

    invoke-interface {v0, v2, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 85
    :cond_1
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->um()V

    return-void
.end method

.method public vs()V
    .locals 0

    .line 39
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->vs()V

    return-void
.end method

.method public xh()Z
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->gm:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method
