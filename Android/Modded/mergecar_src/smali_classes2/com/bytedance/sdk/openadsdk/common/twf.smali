.class public Lcom/bytedance/sdk/openadsdk/common/twf;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Landroid/widget/RelativeLayout;

.field private ct:Landroid/widget/ImageView;

.field private fi:Z

.field private final kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private final noq:Ljava/lang/String;

.field private final rz:Landroid/content/Context;

.field private uq:Lcom/bytedance/sdk/component/ra/fi;

.field private yo:Lcom/bytedance/sdk/openadsdk/common/ay;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Z)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->rz:Landroid/content/Context;

    .line 34
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 35
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->noq:Ljava/lang/String;

    .line 36
    iput-boolean p4, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->fi:Z

    .line 37
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/common/twf;->ct()V

    return-void
.end method

.method private ct()V
    .locals 8

    .line 70
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->rz:Landroid/content/Context;

    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->fi:Z

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/common/twf;->kgy(Landroid/content/Context;Z)Landroid/widget/RelativeLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->ahm:Landroid/widget/RelativeLayout;

    .line 71
    sget v1, Lcom/bytedance/sdk/openadsdk/utils/xh;->lb:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/component/ra/fi;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->uq:Lcom/bytedance/sdk/component/ra/fi;

    .line 73
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->ahm:Landroid/widget/RelativeLayout;

    sget v1, Lcom/bytedance/sdk/openadsdk/utils/xh;->qi:I

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/RelativeLayout;

    .line 74
    new-instance v1, Lcom/bytedance/sdk/openadsdk/common/ay;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->rz:Landroid/content/Context;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->uq:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->noq:Ljava/lang/String;

    iget-boolean v7, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->fi:Z

    invoke-direct/range {v1 .. v7}, Lcom/bytedance/sdk/openadsdk/common/ay;-><init>(Landroid/content/Context;Landroid/widget/RelativeLayout;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/component/ra/fi;Ljava/lang/String;Z)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->yo:Lcom/bytedance/sdk/openadsdk/common/ay;

    .line 75
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/common/ay;->ct()Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->ct:Landroid/widget/ImageView;

    return-void
.end method

.method private static kgy(Landroid/content/Context;Z)Landroid/widget/RelativeLayout;
    .locals 4

    .line 44
    new-instance v0, Landroid/widget/RelativeLayout;

    invoke-direct {v0, p0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, -0x1

    .line 45
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 46
    new-instance v2, Lcom/bytedance/sdk/openadsdk/common/gf;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/common/gf;-><init>(Landroid/content/Context;)V

    .line 47
    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 49
    new-instance v2, Lcom/bytedance/sdk/component/ra/fi;

    sget-object v3, Lcom/bytedance/sdk/component/ra/fi$rz;->ra:Lcom/bytedance/sdk/component/ra/fi$rz;

    invoke-direct {v2, p0, v3}, Lcom/bytedance/sdk/component/ra/fi;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/ra/fi$rz;)V

    if-eqz p1, :cond_0

    .line 51
    new-instance v2, Lcom/bytedance/sdk/component/ra/fi;

    sget-object v3, Lcom/bytedance/sdk/component/ra/fi$rz;->yo:Lcom/bytedance/sdk/component/ra/fi$rz;

    invoke-direct {v2, p0, v3}, Lcom/bytedance/sdk/component/ra/fi;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/ra/fi$rz;)V

    goto :goto_0

    .line 53
    :cond_0
    new-instance v2, Lcom/bytedance/sdk/component/ra/fi;

    sget-object v3, Lcom/bytedance/sdk/component/ra/fi$rz;->ra:Lcom/bytedance/sdk/component/ra/fi$rz;

    invoke-direct {v2, p0, v3}, Lcom/bytedance/sdk/component/ra/fi;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/ra/fi$rz;)V

    .line 55
    :goto_0
    sget p0, Lcom/bytedance/sdk/openadsdk/utils/xh;->lb:I

    invoke-virtual {v2, p0}, Lcom/bytedance/sdk/component/ra/fi;->setId(I)V

    .line 56
    new-instance p0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xc

    .line 57
    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/4 v1, 0x3

    .line 58
    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->qi:I

    invoke-virtual {p0, v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    if-eqz p1, :cond_1

    .line 61
    invoke-virtual {v0, v2, p0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-object v0
.end method


# virtual methods
.method public ahm()V
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->yo:Lcom/bytedance/sdk/openadsdk/common/ay;

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/ay;->rz()V

    :cond_0
    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->yo:Lcom/bytedance/sdk/openadsdk/common/ay;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/common/ay;->ahm(Ljava/lang/String;)V

    return-void
.end method

.method public kgy()V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->yo:Lcom/bytedance/sdk/openadsdk/common/ay;

    if-eqz v0, :cond_0

    .line 81
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/ay;->ahm()V

    :cond_0
    return-void
.end method

.method public kgy(Landroid/webkit/WebView;Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$kgy;)V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->yo:Lcom/bytedance/sdk/openadsdk/common/ay;

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy(Landroid/webkit/WebView;Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$kgy;)V

    :cond_0
    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->yo:Lcom/bytedance/sdk/openadsdk/common/ay;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy(Ljava/lang/String;)V

    return-void
.end method

.method public kgy(Z)V
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->yo:Lcom/bytedance/sdk/openadsdk/common/ay;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/common/ay;->kgy(Z)V

    return-void
.end method

.method public rz()Lcom/bytedance/sdk/component/ra/fi;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->uq:Lcom/bytedance/sdk/component/ra/fi;

    return-object v0
.end method

.method public uq()Landroid/view/View;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/common/twf;->ahm:Landroid/widget/RelativeLayout;

    return-object v0
.end method
