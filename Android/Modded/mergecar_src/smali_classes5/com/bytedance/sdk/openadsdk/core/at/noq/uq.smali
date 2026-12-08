.class public Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ugeno/core/dg;
.implements Lcom/bytedance/adsdk/ugeno/core/vs;
.implements Lcom/bytedance/sdk/component/adexpress/ahm/uq;
.implements Lcom/bytedance/sdk/component/adexpress/dynamic/uq;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bytedance/adsdk/ugeno/core/dg;",
        "Lcom/bytedance/adsdk/ugeno/core/vs;",
        "Lcom/bytedance/sdk/component/adexpress/ahm/uq<",
        "Landroid/view/View;",
        ">;",
        "Lcom/bytedance/sdk/component/adexpress/dynamic/uq;"
    }
.end annotation


# static fields
.field protected static gm:I = 0x18


# instance fields
.field protected ahm:Landroid/content/Context;

.field protected at:Lcom/bytedance/adsdk/ugeno/ahm/rz;

.field protected ay:Ljava/lang/String;

.field private bmz:F

.field protected ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field protected dg:F

.field protected fi:Lcom/bytedance/sdk/component/adexpress/ahm/fi;

.field protected fpp:J

.field private fpz:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

.field private ft:J

.field protected gf:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

.field private ikw:Lcom/bytedance/sdk/openadsdk/core/gf/um;

.field public ioy:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;",
            ">;"
        }
    .end annotation
.end field

.field private jpc:Z

.field protected kgy:Lcom/bytedance/adsdk/ugeno/core/at;

.field protected kus:F

.field protected lqi:Lorg/json/JSONObject;

.field private final muf:Lcom/bytedance/sdk/component/gf/ahm/rz;

.field private mw:Z

.field protected noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

.field protected nu:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected ra:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

.field protected rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ugeno/ahm/rz<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field protected sx:Z

.field protected twf:Lcom/bytedance/adsdk/ugeno/ahm/rz;

.field private uf:F

.field protected um:J

.field protected uq:Lorg/json/JSONObject;

.field private uxe:Ljava/lang/String;

.field private vg:F

.field private final vrj:Ljava/lang/Runnable;

.field protected vs:F

.field private wy:F

.field protected xh:F

.field protected yo:Landroid/widget/FrameLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 119
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 120
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->ahm()I

    move-result v0

    sput v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->gm:I

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/core/at/noq/kgy;Landroid/view/ViewGroup;)V
    .locals 2

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 86
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->sx:Z

    const-wide/16 v0, 0x0

    .line 88
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ft:J

    const/4 v0, 0x0

    .line 89
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->wy:F

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->uf:F

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->vg:F

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->bmz:F

    .line 91
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ioy:Landroid/util/SparseArray;

    .line 94
    const-string v0, ""

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->uxe:Ljava/lang/String;

    .line 97
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq$1;

    const-string v1, "ugen_render_template"

    invoke-direct {v0, p0, v1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->muf:Lcom/bytedance/sdk/component/gf/ahm/rz;

    .line 110
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->vrj:Ljava/lang/Runnable;

    const/4 v0, 0x0

    .line 449
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->mw:Z

    .line 124
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ahm:Landroid/content/Context;

    .line 125
    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->jpc:Z

    .line 126
    new-instance p3, Lcom/bytedance/adsdk/ugeno/core/at;

    invoke-direct {p3, p1}, Lcom/bytedance/adsdk/ugeno/core/at;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy:Lcom/bytedance/adsdk/ugeno/core/at;

    .line 127
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 128
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    .line 129
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo:Landroid/widget/FrameLayout;

    .line 130
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->nu:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 131
    instance-of p1, p5, Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz p1, :cond_0

    .line 132
    check-cast p5, Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ikw:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    .line 134
    :cond_0
    invoke-virtual {p4}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->uq()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ay:Ljava/lang/String;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;)Ljava/lang/Runnable;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->vrj:Ljava/lang/Runnable;

    return-object p0
.end method

.method private ahm(Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V
    .locals 7

    .line 155
    instance-of v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/noq;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 156
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->ct()Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/gf;->yo(I)V

    goto :goto_0

    .line 158
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->uxe()Lcom/bytedance/adsdk/ugeno/core/um;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/core/um;->kgy()V

    .line 160
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->uq:Lorg/json/JSONObject;

    const/16 v2, 0x85

    if-nez v0, :cond_1

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ugen template is null real reason is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->uxe:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v2, v0}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 164
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->lqi:Lorg/json/JSONObject;

    if-nez v0, :cond_2

    .line 165
    const-string v0, "ugen data is null"

    invoke-interface {p1, v2, v0}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 169
    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->uq()I

    move-result v0

    .line 170
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy:Lcom/bytedance/adsdk/ugeno/core/at;

    invoke-virtual {v2}, Lcom/bytedance/adsdk/ugeno/core/at;->kgy()Z

    move-result v2

    const/16 v3, 0x8a

    if-eqz v2, :cond_4

    .line 171
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy:Lcom/bytedance/adsdk/ugeno/core/at;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/core/at;->ahm()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_3

    .line 174
    const-string v0, "unknow widget"

    invoke-interface {p1, v3, v0}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 176
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unknow widget;"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v3, v0}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    :cond_4
    if-eqz v0, :cond_5

    .line 181
    const-string v1, "ugen render fail"

    invoke-interface {p1, v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 184
    :cond_5
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-eqz v0, :cond_e

    .line 185
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ra:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    .line 186
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->rz(Z)V

    .line 187
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ra:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->kgy(I)V

    .line 188
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->jpc:Z

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->setSoundMute(Z)V

    .line 189
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->nu()V

    .line 190
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->fi()Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->at:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-eqz v0, :cond_6

    .line 191
    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/ahm;

    if-eqz v1, :cond_6

    .line 192
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ra:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo/ahm;->uq()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;->kgy(Landroid/widget/FrameLayout;)V

    .line 194
    :cond_6
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq()Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->twf:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-eqz v0, :cond_7

    .line 195
    instance-of v1, v0, Lcom/bytedance/adsdk/ugeno/ra/ahm/ahm;

    if-eqz v1, :cond_7

    .line 196
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ra:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->nu()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;->ahm(Landroid/widget/FrameLayout;)V

    .line 199
    :cond_7
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 200
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo()Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    .line 201
    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/ahm;

    if-eqz v1, :cond_8

    .line 202
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ra:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/uq/ahm;->uq()Lcom/bytedance/adsdk/ugeno/ra/ahm/kgy;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/ahm;->rz(Landroid/widget/FrameLayout;)V

    .line 206
    :cond_8
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->vrj()I

    move-result v0

    .line 207
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->mw()I

    move-result v1

    .line 209
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 210
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    invoke-virtual {v3}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->nu()Landroid/view/View;

    move-result-object v3

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->vg()F

    move-result v0

    .line 212
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->bmz()F

    move-result v1

    .line 214
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ahm:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    .line 215
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ahm:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    .line 224
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz()I

    move-result v4

    const/4 v5, 0x7

    const/4 v6, 0x0

    if-ne v4, v5, :cond_a

    cmpg-float v4, v1, v6

    if-gtz v4, :cond_9

    .line 226
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    float-to-int v2, v2

    const/4 v5, -0x2

    invoke-direct {v4, v2, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 228
    :cond_9
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    float-to-int v2, v2

    float-to-int v3, v3

    invoke-direct {v5, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 231
    :cond_a
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_1
    cmpg-float v2, v1, v6

    const/4 v3, 0x0

    if-lez v2, :cond_c

    cmpg-float v2, v0, v6

    if-gtz v2, :cond_b

    goto :goto_2

    .line 244
    :cond_b
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ra:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    float-to-double v4, v0

    invoke-virtual {v2, v4, v5}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->kgy(D)V

    .line 245
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ra:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    float-to-double v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->ahm(D)V

    goto :goto_3

    .line 235
    :cond_c
    :goto_2
    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 236
    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 237
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->measure(II)V

    .line 238
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ahm:Landroid/content/Context;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->rz(Landroid/content/Context;F)I

    move-result v0

    .line 239
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ahm:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->rz(Landroid/content/Context;F)I

    move-result v1

    .line 241
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ra:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    int-to-double v4, v0

    invoke-virtual {v2, v4, v5}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->kgy(D)V

    .line 242
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ra:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    int-to-double v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->ahm(D)V

    .line 247
    :goto_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->nu:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_d

    const/16 v0, 0x89

    .line 248
    const-string v1, "ugen render timeout"

    invoke-interface {p1, v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void

    .line 250
    :cond_d
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy:Lcom/bytedance/adsdk/ugeno/core/at;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    const-string v2, "renderDidFinish"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/adsdk/ugeno/core/at;->kgy(Lcom/bytedance/adsdk/ugeno/ahm/rz;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 251
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ra:Lcom/bytedance/sdk/component/adexpress/ahm/kus;

    invoke-interface {p1, v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(Landroid/view/View;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V

    return-void

    .line 254
    :cond_e
    const-string v0, "ugen render error"

    invoke-interface {p1, v3, v0}, Lcom/bytedance/sdk/component/adexpress/ahm/yo;->kgy(ILjava/lang/String;)V

    return-void
.end method

.method private ahm(Ljava/lang/CharSequence;ZIZ)V
    .locals 0

    .line 495
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-nez p1, :cond_0

    goto :goto_0

    .line 498
    :cond_0
    const-string p3, "skip"

    invoke-virtual {p1, p3}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->ct(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 502
    :cond_1
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->nu()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_2

    :goto_0
    return-void

    :cond_2
    const/4 p3, 0x0

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_3
    if-eqz p4, :cond_4

    goto :goto_1

    :cond_4
    const/16 p3, 0x8

    .line 509
    :goto_1
    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;)Lcom/bytedance/sdk/openadsdk/core/gf/um;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ikw:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->uxe:Ljava/lang/String;

    return-object p1
.end method

.method private kgy(Lcom/bytedance/adsdk/ugeno/core/twf;)V
    .locals 9

    .line 353
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->fi:Lcom/bytedance/sdk/component/adexpress/ahm/fi;

    if-nez v0, :cond_0

    return-void

    .line 357
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->rz()Lorg/json/JSONObject;

    move-result-object v0

    .line 358
    const-string v1, "type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 359
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x5

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "creative"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move v8, v2

    goto :goto_0

    :sswitch_1
    const-string v1, "video"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    move v8, v3

    goto :goto_0

    :sswitch_2
    const-string v1, "skip"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    move v8, v4

    goto :goto_0

    :sswitch_3
    const-string v1, "mute"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    move v8, v5

    goto :goto_0

    :sswitch_4
    const-string v1, "feedback"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    move v8, v6

    goto :goto_0

    :sswitch_5
    const-string v1, "privacy"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    move v8, v7

    :goto_0
    packed-switch v8, :pswitch_data_0

    move v2, v7

    goto :goto_1

    :pswitch_0
    move v2, v5

    goto :goto_1

    :pswitch_1
    move v2, v3

    goto :goto_1

    :pswitch_2
    const/4 v2, 0x6

    goto :goto_1

    :pswitch_3
    move v2, v4

    goto :goto_1

    :pswitch_4
    const/4 v2, 0x7

    .line 379
    :goto_1
    :pswitch_5
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->kgy()Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    .line 380
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;-><init>()V

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kus:F

    .line 381
    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;->uq(F)Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;

    move-result-object v1

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->vs:F

    .line 382
    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;->rz(F)Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;

    move-result-object v1

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->dg:F

    .line 383
    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;->ahm(F)Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;

    move-result-object v1

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->xh:F

    .line 384
    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;->kgy(F)Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;

    move-result-object v1

    iget-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->um:J

    .line 385
    invoke-virtual {v1, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;->ahm(J)Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;

    move-result-object v1

    iget-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->fpp:J

    .line 386
    invoke-virtual {v1, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;->kgy(J)Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;

    move-result-object v1

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ioy:Landroid/util/SparseArray;

    .line 387
    invoke-virtual {v1, v3}, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;->kgy(Landroid/util/SparseArray;)Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;

    move-result-object v1

    .line 389
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->ahm()I

    move-result v3

    if-ne v3, v6, :cond_8

    iget-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->sx:Z

    if-eqz v3, :cond_7

    goto :goto_2

    :cond_7
    move v6, v7

    :cond_8
    :goto_2
    invoke-virtual {v1, v6}, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;->kgy(Z)Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;

    move-result-object v1

    if-nez v0, :cond_9

    const-string v0, ""

    goto :goto_3

    :cond_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 390
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->muf()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->uxe()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;

    move-result-object v0

    .line 391
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/dg$kgy;->kgy()Lcom/bytedance/sdk/openadsdk/core/model/dg;

    move-result-object v0

    .line 392
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->fi:Lcom/bytedance/sdk/component/adexpress/ahm/fi;

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->kgy()Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->nu()Landroid/view/View;

    move-result-object p1

    invoke-interface {v1, p1, v2, v0}, Lcom/bytedance/sdk/component/adexpress/ahm/fi;->kgy(Landroid/view/View;ILcom/bytedance/sdk/component/adexpress/rz;)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x12bedc78 -> :sswitch_5
        -0xb6a147b -> :sswitch_4
        0x335219 -> :sswitch_3
        0x35e57f -> :sswitch_2
        0x6b0147b -> :sswitch_1
        0x6c816faf -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_5
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ahm(Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V

    return-void
.end method

.method private kgy(Ljava/lang/CharSequence;ZIZ)V
    .locals 7

    .line 458
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-nez v0, :cond_0

    goto :goto_0

    .line 461
    :cond_0
    const-string v1, "countdown"

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->ct(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 465
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->nu()Landroid/view/View;

    move-result-object v0

    .line 466
    instance-of v1, v0, Landroid/widget/TextView;

    if-nez v1, :cond_2

    :goto_0
    return-void

    :cond_2
    const/4 v1, 0x0

    .line 471
    :try_start_0
    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 472
    const-string v3, "Tv4plBe5Xc6NT/hImA=="

    const/16 v4, 0x1d8

    const-string v5, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+yqQDfJs35BY0k6f"

    const-string v6, "bskomzG5Z8OFWA=="

    invoke-static {v2, v5, v6, v3, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 473
    const-string v2, "parse duration exception"

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "UGenRender"

    invoke-static {v3, v2}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;[Ljava/lang/Object;)V

    move v2, v1

    :goto_1
    const/16 v3, 0x8

    if-nez p4, :cond_6

    if-lez v2, :cond_6

    .line 475
    iget-boolean p4, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->mw:Z

    if-eqz p4, :cond_3

    goto :goto_2

    .line 479
    :cond_3
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    if-nez p2, :cond_4

    .line 480
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->kgy()Z

    move-result p2

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->uq()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/bytedance/sdk/component/adexpress/uq/noq;->ahm(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 481
    check-cast v0, Landroid/widget/TextView;

    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/uq;->kgy()Landroid/content/Context;

    move-result-object p1

    const-string p2, "tt_reward_full_skip"

    invoke-static {p1, p2}, Lcom/bytedance/sdk/component/utils/ay;->kgy(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 482
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 481
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 485
    :cond_4
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->uq()Ljava/lang/String;

    move-result-object p2

    const-string p3, "open_ad"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->kgy()Z

    move-result p2

    if-eqz p2, :cond_5

    const/4 p1, 0x1

    .line 486
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->mw:Z

    .line 487
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 491
    :cond_5
    check-cast v0, Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 476
    :cond_6
    :goto_2
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private kgy(Lorg/json/JSONObject;)V
    .locals 2

    .line 331
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    goto :goto_0

    .line 337
    :cond_1
    const-string v0, "type"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 338
    const-string v1, "nodeId"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 339
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 342
    :cond_2
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    invoke-virtual {v1, p1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->ct(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 344
    const-string v1, "onShow"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x0

    .line 345
    invoke-virtual {p1, v0}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->rz(I)V

    return-void

    .line 346
    :cond_3
    const-string v1, "onDismiss"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0x8

    .line 347
    invoke-virtual {p1, v0}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->rz(I)V

    :cond_4
    :goto_0
    return-void
.end method

.method private nu()V
    .locals 3

    .line 514
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-nez v0, :cond_0

    goto :goto_0

    .line 518
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fij()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 519
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    const-string v1, "tvskip"

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->ct(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    if-eqz v0, :cond_1

    const/16 v1, 0x8

    .line 521
    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->rz(I)V

    .line 525
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    const-string v1, "skip"

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->ct(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 529
    :cond_2
    instance-of v1, v0, Lcom/bytedance/adsdk/ugeno/ra/uq/rz;

    if-eqz v1, :cond_4

    .line 530
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ws()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vs(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 531
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result v1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_3

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 532
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result v1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_3

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 533
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ezq()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_4

    .line 534
    :cond_3
    move-object v1, v0

    check-cast v1, Lcom/bytedance/adsdk/ugeno/ra/uq/rz;

    const-string v2, "local://tt_close_btn"

    invoke-virtual {v1, v2}, Lcom/bytedance/adsdk/ugeno/ra/uq/rz;->vs(Ljava/lang/String;)V

    .line 535
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->ahm()V

    :cond_4
    :goto_0
    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;)Lcom/bytedance/sdk/component/adexpress/ahm/yo;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->fpz:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    return-object p0
.end method


# virtual methods
.method protected ahm()Lorg/json/JSONObject;
    .locals 1

    .line 264
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->ikw()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public ct()Landroid/view/View;
    .locals 1

    .line 604
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->yo:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method protected fi()Lcom/bytedance/adsdk/ugeno/ahm/rz;
    .locals 2

    .line 541
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 544
    :cond_0
    const-string v1, "video"

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->ct(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    return-object v0
.end method

.method public gf()V
    .locals 0

    return-void
.end method

.method protected kgy()Lorg/json/JSONObject;
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->rz()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public kgy(JJ)V
    .locals 0

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/ahm/rz;Landroid/view/MotionEvent;)V
    .locals 9

    .line 398
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_8

    if-eq p1, v1, :cond_5

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    goto/16 :goto_1

    .line 413
    :cond_0
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->vg:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->wy:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr p1, v3

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->vg:F

    .line 414
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->bmz:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->uf:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    add-float/2addr p1, v3

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->bmz:F

    .line 415
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->wy:F

    .line 416
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->uf:F

    .line 417
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ft:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0xc8

    cmp-long p1, v3, v5

    if-lez p1, :cond_1

    .line 418
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->vg:F

    sget v3, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->gm:I

    int-to-float v4, v3

    cmpl-float p1, p1, v4

    if-gtz p1, :cond_2

    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->bmz:F

    int-to-float v3, v3

    cmpl-float p1, p1, v3

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 424
    :cond_2
    :goto_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kus:F

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sget v2, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->gm:I

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-gez p1, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->vs:F

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sget v2, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->gm:I

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-ltz p1, :cond_4

    .line 425
    :cond_3
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->sx:Z

    :cond_4
    move v2, v1

    goto :goto_3

    .line 429
    :cond_5
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->dg:F

    .line 430
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->xh:F

    .line 431
    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->dg:F

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kus:F

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sget v1, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->gm:I

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-gez p1, :cond_6

    iget p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->xh:F

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->vs:F

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    sget v1, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->gm:I

    int-to-float v1, v1

    cmpl-float p1, p1, v1

    if-ltz p1, :cond_7

    .line 432
    :cond_6
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->sx:Z

    .line 434
    :cond_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->fpp:J

    :goto_1
    const/4 v0, -0x1

    :goto_2
    move v2, v0

    goto :goto_3

    .line 400
    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->um:J

    .line 401
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kus:F

    .line 402
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->vs:F

    .line 403
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->sx:Z

    const/4 p1, 0x0

    .line 405
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->vg:F

    .line 406
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->bmz:F

    .line 407
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ft:J

    .line 408
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/nu/rz;->kgy(Landroid/view/MotionEvent;)V

    .line 409
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->wy:F

    .line 410
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->uf:F

    goto :goto_2

    .line 437
    :goto_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ioy:Landroid/util/SparseArray;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getSize()F

    move-result v3

    float-to-double v3, v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPressure()F

    move-result p2

    float-to-double v5, p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-direct/range {v1 .. v8}, Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;-><init>(IDDJ)V

    invoke-virtual {p1, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/ahm/rz;Ljava/lang/String;Lcom/bytedance/adsdk/ugeno/ct/yo$kgy;)V
    .locals 0

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/core/twf;Lcom/bytedance/adsdk/ugeno/core/vs$ahm;Lcom/bytedance/adsdk/ugeno/core/vs$kgy;)V
    .locals 1

    if-nez p1, :cond_0

    goto :goto_0

    .line 310
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->ahm()I

    move-result p3

    const/4 v0, 0x1

    if-eq p3, v0, :cond_1

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->ahm()I

    move-result p3

    const/4 v0, 0x4

    if-ne p3, v0, :cond_2

    .line 311
    :cond_1
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy(Lcom/bytedance/adsdk/ugeno/core/twf;)V

    .line 313
    :cond_2
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->ahm()I

    move-result p3

    const/16 v0, 0xa

    if-ne p3, v0, :cond_3

    .line 314
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->rz()Lorg/json/JSONObject;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy(Lorg/json/JSONObject;)V

    :cond_3
    if-eqz p2, :cond_4

    .line 316
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->uq()Lcom/bytedance/adsdk/ugeno/core/twf;

    move-result-object p3

    if-eqz p3, :cond_4

    .line 317
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/twf;->uq()Lcom/bytedance/adsdk/ugeno/core/twf;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/bytedance/adsdk/ugeno/core/vs$ahm;->kgy(Lcom/bytedance/adsdk/ugeno/core/twf;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/fi;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->fi:Lcom/bytedance/sdk/component/adexpress/ahm/fi;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/yo;)V
    .locals 0

    .line 150
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->fpz:Lcom/bytedance/sdk/component/adexpress/ahm/yo;

    .line 151
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->muf:Lcom/bytedance/sdk/component/gf/ahm/rz;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/mw;->rz(Ljava/lang/Runnable;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)V
    .locals 0

    .line 287
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->gf:Lcom/bytedance/sdk/openadsdk/core/gf/twf;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/core/at/noq/kgy;Landroid/view/ViewGroup;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 139
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    .line 140
    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->uq()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ay:Ljava/lang/String;

    .line 142
    instance-of p1, p4, Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz p1, :cond_0

    .line 143
    check-cast p4, Lcom/bytedance/sdk/openadsdk/core/gf/um;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ikw:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    .line 145
    :cond_0
    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->jpc:Z

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/widget/noq;)V
    .locals 0

    return-void
.end method

.method public kgy(Z)V
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->nu:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public noq()Lcom/bytedance/adsdk/ugeno/ahm/rz;
    .locals 2

    .line 295
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 298
    :cond_0
    const-string v1, "PlayableComponent"

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->noq(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    return-object v0
.end method

.method public onvideoComplate()V
    .locals 0

    return-void
.end method

.method public ra()V
    .locals 0

    return-void
.end method

.method public rz()I
    .locals 1

    .line 614
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ct:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->idg()I

    move-result v0

    return v0
.end method

.method public setSoundMute(Z)V
    .locals 2

    .line 550
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-nez v0, :cond_0

    goto :goto_1

    .line 553
    :cond_0
    const-string v1, "mute"

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->ct(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    .line 556
    move-object p1, v0

    check-cast p1, Lcom/bytedance/adsdk/ugeno/ra/uq/rz;

    const-string v1, "local://tt_reward_full_mute"

    invoke-virtual {p1, v1}, Lcom/bytedance/adsdk/ugeno/ra/uq/rz;->vs(Ljava/lang/String;)V

    goto :goto_0

    .line 558
    :cond_1
    move-object p1, v0

    check-cast p1, Lcom/bytedance/adsdk/ugeno/ra/uq/rz;

    const-string v1, "local://tt_reward_full_unmute"

    invoke-virtual {p1, v1}, Lcom/bytedance/adsdk/ugeno/ra/uq/rz;->vs(Ljava/lang/String;)V

    .line 560
    :goto_0
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->ahm()V

    :cond_2
    :goto_1
    return-void
.end method

.method public setTime(Ljava/lang/CharSequence;IIZ)V
    .locals 1

    .line 442
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 446
    :goto_0
    invoke-direct {p0, p1, v0, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy(Ljava/lang/CharSequence;ZIZ)V

    .line 447
    invoke-direct {p0, p1, v0, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->ahm(Ljava/lang/CharSequence;ZIZ)V

    return-void
.end method

.method public setTimeUpdate(I)V
    .locals 0

    return-void
.end method

.method protected uq()I
    .locals 2

    .line 268
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy:Lcom/bytedance/adsdk/ugeno/core/at;

    invoke-virtual {v0, p0}, Lcom/bytedance/adsdk/ugeno/core/at;->kgy(Lcom/bytedance/adsdk/ugeno/core/vs;)V

    .line 269
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy:Lcom/bytedance/adsdk/ugeno/core/at;

    invoke-virtual {v0, p0}, Lcom/bytedance/adsdk/ugeno/core/at;->kgy(Lcom/bytedance/adsdk/ugeno/core/dg;)V

    .line 270
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy:Lcom/bytedance/adsdk/ugeno/core/at;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->uq:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/core/at;->kgy(Lorg/json/JSONObject;)Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->rz:Lcom/bytedance/adsdk/ugeno/ahm/rz;

    .line 271
    instance-of v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/noq;

    if-nez v0, :cond_0

    .line 272
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->uxe()Lcom/bytedance/adsdk/ugeno/core/um;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/core/um;->ahm()V

    .line 273
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->noq:Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;->uxe()Lcom/bytedance/adsdk/ugeno/core/um;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/adsdk/ugeno/core/um;->rz()V

    .line 275
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy:Lcom/bytedance/adsdk/ugeno/core/at;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->lqi:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/core/at;->ahm(Lorg/json/JSONObject;)V

    const/4 v0, 0x0

    return v0
.end method

.method public yo()Lcom/bytedance/adsdk/ugeno/ahm/rz;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
