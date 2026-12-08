.class public Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;
.implements Lcom/bytedance/sdk/openadsdk/twf/gf;


# instance fields
.field private final ahm:Lcom/bytedance/sdk/component/ra/fi;

.field private at:Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;

.field private ct:Lcom/bytedance/sdk/component/adexpress/ahm/nu;

.field private fi:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

.field private gf:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

.field private final kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

.field private noq:Lorg/json/JSONObject;

.field private nu:Landroid/app/Activity;

.field private ra:I

.field private final rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private uq:Ljava/lang/String;

.field private yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/component/ra/fi;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 33
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ra:I

    .line 40
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 41
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    .line 42
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/core/uxe;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;)Lcom/bytedance/sdk/component/ra/fi;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    return-object p0
.end method


# virtual methods
.method public ct()V
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 106
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method public fi()V
    .locals 2

    .line 149
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 152
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->nu(Z)V

    return-void
.end method

.method public gf()V
    .locals 2

    .line 156
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 159
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getVisibility()I

    move-result v0

    .line 160
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->nu(Z)V

    :cond_2
    :goto_1
    return-void
.end method

.method public kgy(Landroid/app/Activity;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->nu:Landroid/app/Activity;

    return-object p0
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/nu;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ct:Lcom/bytedance/sdk/component/adexpress/ahm/nu;

    return-object p0
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->gf:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    return-object p0
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->at:Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;

    return-object p0
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->fi:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    return-object p0
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/uq/uq/ct;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    return-object p0
.end method

.method public kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->uq:Ljava/lang/String;

    return-object p0
.end method

.method public kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->noq:Lorg/json/JSONObject;

    return-object p0
.end method

.method public m_()V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->at:Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;

    if-eqz v0, :cond_0

    .line 167
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;->m_()V

    :cond_0
    return-void
.end method

.method public n_()V
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->at:Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;

    if-eqz v0, :cond_0

    .line 175
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;->n_()V

    :cond_0
    return-void
.end method

.method public noq()V
    .locals 1

    .line 123
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/utils/DeviceUtils$AudioInfoReceiver;->ahm(Lcom/bytedance/sdk/openadsdk/twf/gf;)V

    .line 124
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/DeviceUtils;->yo()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ra:I

    return-void
.end method

.method public o_()V
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->at:Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;

    if-eqz v0, :cond_0

    .line 183
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;->o_()V

    :cond_0
    return-void
.end method

.method public rz(I)V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-nez v0, :cond_0

    return-void

    .line 136
    :cond_0
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ra:I

    if-gtz v1, :cond_1

    if-lez p1, :cond_1

    const/4 v1, 0x0

    .line 139
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ra(Z)V

    goto :goto_0

    :cond_1
    if-lez v1, :cond_2

    if-nez p1, :cond_2

    const/4 v1, 0x1

    .line 143
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ra(Z)V

    .line 145
    :cond_2
    :goto_0
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ra:I

    return-void
.end method

.method public uq()V
    .locals 3

    .line 81
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 84
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    const/4 v1, 0x1

    .line 85
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Z)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 86
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 87
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 88
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->uq:Ljava/lang/String;

    .line 89
    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(I)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 90
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tml()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ct(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/rz;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    invoke-direct {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/rz;-><init>(Landroid/view/View;)V

    .line 91
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/twf/kgy;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ct:Lcom/bytedance/sdk/component/adexpress/ahm/nu;

    .line 92
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/nu;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->noq:Lorg/json/JSONObject;

    .line 93
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->uq:Ljava/lang/String;

    .line 94
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->rz:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 95
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->af()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(I)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->nu:Landroid/app/Activity;

    .line 96
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Landroid/app/Activity;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    .line 97
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    .line 98
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    .line 99
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/uq/uq/ct;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 101
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/uq;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/ahm;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    invoke-direct {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/uq;-><init>(Lcom/bytedance/sdk/component/ra/fi;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/twf/nu;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    :cond_1
    :goto_0
    return-void
.end method

.method public yo()V
    .locals 0

    .line 128
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/utils/DeviceUtils$AudioInfoReceiver;->kgy(Lcom/bytedance/sdk/openadsdk/twf/gf;)V

    return-void
.end method
