.class public Lcom/bytedance/sdk/openadsdk/core/model/sx;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/model/sx$kgy;,
        Lcom/bytedance/sdk/openadsdk/core/model/sx$ahm;
    }
.end annotation


# instance fields
.field ahm:Landroid/widget/FrameLayout;

.field at:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

.field private ay:Lcom/bytedance/sdk/component/ra/fi;

.field private bmz:Ljava/lang/String;

.field private cc:I

.field ct:Landroid/view/View;

.field private dg:Landroid/view/View;

.field private dpp:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

.field private dta:Ljava/lang/String;

.field private ebs:Lcom/bytedance/sdk/openadsdk/kus/uq;

.field fi:Landroid/widget/FrameLayout;

.field private fpp:Lcom/bytedance/sdk/openadsdk/core/widget/um;

.field private fpz:Landroid/view/View;

.field private ft:Landroid/view/View;

.field private final ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private gbb:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

.field private gc:Landroid/animation/ValueAnimator;

.field gf:Landroid/animation/ObjectAnimator;

.field private volatile gg:I

.field private gm:Lcom/bytedance/sdk/openadsdk/core/uxe;

.field private idg:J

.field private final ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

.field private ioy:Landroid/widget/FrameLayout;

.field private volatile jc:I

.field private jpc:Landroid/widget/ImageView;

.field kgy:Landroid/widget/ImageView;

.field private ko:I

.field kus:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

.field private volatile lb:I

.field private lqi:Lcom/bytedance/sdk/openadsdk/common/at;

.field private mca:Z

.field private muf:I

.field private mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

.field private naw:Lcom/bytedance/sdk/openadsdk/core/widget/um;

.field noq:Landroid/widget/RelativeLayout;

.field nu:Landroid/animation/ObjectAnimator;

.field private oyj:Z

.field private pft:Lcom/bytedance/sdk/openadsdk/core/gf/um;

.field private pxt:Lcom/bytedance/sdk/openadsdk/common/ct;

.field private qdr:F

.field private final qi:Z

.field ra:Landroid/animation/ValueAnimator;

.field rz:Landroid/widget/TextView;

.field private sm:I

.field private sx:Landroid/widget/TextView;

.field private tp:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

.field twf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

.field private final uf:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final uh:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private um:Landroid/widget/TextView;

.field uq:Landroid/widget/FrameLayout;

.field private final uxe:Landroid/view/View;

.field private vf:Z

.field private final vg:Landroid/app/Activity;

.field private vrj:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

.field private vs:Landroid/os/Handler;

.field private wl:Z

.field private wy:J

.field private xh:Landroid/widget/TextView;

.field private xkh:Landroid/widget/LinearLayout$LayoutParams;

.field private xrn:Landroid/widget/FrameLayout;

.field private xts:J

.field private final yjf:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private yx:Lcom/bytedance/sdk/openadsdk/core/model/sx$ahm;

.field private zjw:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private znm:Lcom/bytedance/sdk/openadsdk/core/ct/fi;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Landroid/widget/FrameLayout;Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;Landroid/view/View;)V
    .locals 12

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uf:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 163
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 168
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lb:I

    .line 169
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->jc:I

    .line 170
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gg:I

    const/high16 v0, -0x40800000    # -1.0f

    .line 179
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->qdr:F

    .line 184
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uh:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-wide/16 v2, -0x1

    .line 185
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xts:J

    .line 188
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yjf:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 191
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vf:Z

    const-wide/16 v2, 0x0

    .line 194
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->idg:J

    .line 206
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vg:Landroid/app/Activity;

    .line 207
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 208
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    move-object/from16 v0, p5

    .line 209
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    move-object/from16 v0, p6

    .line 210
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    .line 211
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->muf:I

    if-eqz p2, :cond_0

    .line 213
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gj()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dta:Ljava/lang/String;

    .line 215
    :cond_0
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->lb()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->qi:Z

    .line 216
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dta:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v3, 0x2

    if-nez v0, :cond_3

    .line 217
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/yo/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->ahm()Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->tp:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    .line 218
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/yo/ahm;

    move-result-object v0

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->tp:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dta:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy(Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sm:I

    if-lez v0, :cond_2

    move v0, v3

    goto :goto_1

    :cond_2
    move v0, v1

    .line 219
    :goto_1
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->cc:I

    .line 221
    :cond_3
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    .line 222
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 224
    const-string v5, "landingpage_split_screen"

    iput-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    goto :goto_2

    :cond_4
    if-eqz v0, :cond_5

    .line 226
    const-string v5, "landingpage_direct"

    iput-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    goto :goto_2

    .line 227
    :cond_5
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 228
    const-string v5, "landingpage_split_ceiling"

    iput-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    .line 230
    :cond_6
    :goto_2
    new-instance v5, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    .line 231
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result v8

    invoke-direct {v5, v6, p2, v7, v8}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    iput-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    .line 232
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 233
    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    const-string v7, "landingpage_endcard"

    .line 234
    invoke-static {v6, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    move v2, v3

    :cond_7
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 233
    const-string v3, "click_scence"

    invoke-interface {v5, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v2, v5}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->kgy(Ljava/util/Map;)V

    const v2, 0x1020002

    .line 236
    invoke-virtual {p1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 237
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v3, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;->ahm(Landroid/view/View;)V

    .line 238
    new-instance v6, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    .line 239
    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Ljava/lang/String;)I

    move-result v10

    const/4 v11, 0x1

    move-object v7, p1

    move-object v8, p2

    invoke-direct/range {v6 .. v11}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;IZ)V

    iput-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    .line 240
    invoke-virtual {v6, v5}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->kgy(Ljava/util/Map;)V

    .line 241
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    invoke-virtual {p1, v2}, Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;->ahm(Landroid/view/View;)V

    move-object/from16 p1, p4

    .line 242
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fi:Landroid/widget/FrameLayout;

    if-nez v4, :cond_8

    if-eqz v0, :cond_9

    .line 245
    :cond_8
    :try_start_0
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p1, p3, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs:Landroid/os/Handler;

    .line 247
    :cond_9
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->lb()Z

    move-result p1

    if-nez p1, :cond_a

    if-eqz v0, :cond_a

    .line 248
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs:Landroid/os/Handler;

    const/16 p2, 0x64

    invoke-virtual {p1, p2, v1, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_a
    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 250
    const-string p2, "B+cjnBfi"

    const/16 p3, 0xfa

    const-string v0, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4yKRBrA="

    const-string v1, "d+8jkQqybveBTdJwgxWlJA=="

    invoke-static {p1, v0, v1, p2, p3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 251
    const-string p2, "LandingPageModel"

    const-string p3, "LandingPageModel: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Ljava/lang/String;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    return-object p0
.end method

.method public static ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 970
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    .line 971
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result v1

    const/4 v2, 0x6

    if-ne v1, v2, :cond_2

    .line 972
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 973
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tpu()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    .line 974
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vai()F

    move-result v1

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vai()F

    move-result p0

    const/high16 v1, 0x42c80000    # 100.0f

    cmpl-float p0, p0, v1

    if-nez p0, :cond_2

    :cond_1
    return v2

    :cond_2
    return v0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/model/sx;I)Z
    .locals 0

    .line 117
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(I)Z

    move-result p0

    return p0
.end method

.method static synthetic at(Lcom/bytedance/sdk/openadsdk/core/model/sx;)I
    .locals 2

    .line 117
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->jc:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->jc:I

    return v0
.end method

.method private at()V
    .locals 12

    .line 337
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 338
    invoke-static {}, Lcom/bytedance/sdk/component/utils/wy;->ahm()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 339
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Z)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/yo;->ahm(Z)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Landroid/webkit/WebView;)V

    .line 341
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 342
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/model/sx$ahm;

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sm:I

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    invoke-direct {v0, v3, v4, v5, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$ahm;-><init>(ILcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yx:Lcom/bytedance/sdk/openadsdk/core/model/sx$ahm;

    .line 343
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->kgy()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebViewClient()Landroid/webkit/WebViewClient;

    move-result-object v0

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    if-eqz v0, :cond_1

    .line 344
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebViewClient()Landroid/webkit/WebViewClient;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    .line 345
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->ahm()Lcom/bytedance/sdk/openadsdk/uq/twf;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_2

    .line 347
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yx:Lcom/bytedance/sdk/openadsdk/core/model/sx$ahm;

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Lcom/bytedance/sdk/openadsdk/uq/at;)V

    .line 348
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->ahm(Z)Lcom/bytedance/sdk/openadsdk/uq/twf;

    .line 349
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/twf;->yo(Z)V

    goto :goto_0

    .line 352
    :cond_1
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v4}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yx:Lcom/bytedance/sdk/openadsdk/core/model/sx$ahm;

    iget v6, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->cc:I

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/bytedance/sdk/openadsdk/uq/twf;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/webkit/WebView;Lcom/bytedance/sdk/openadsdk/uq/at;I)V

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->ahm(Z)Lcom/bytedance/sdk/openadsdk/uq/twf;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    .line 354
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Ljava/lang/String;)V

    .line 355
    new-instance v0, Lcom/bytedance/sdk/openadsdk/kus/uq;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    invoke-direct {v0, v3}, Lcom/bytedance/sdk/openadsdk/kus/uq;-><init>(Lcom/bytedance/sdk/openadsdk/uq/twf;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ebs:Lcom/bytedance/sdk/openadsdk/kus/uq;

    .line 356
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vg:Landroid/app/Activity;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    invoke-static {v0, v3, v4, v5}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/component/ra/fi;Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/common/ct;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->pxt:Lcom/bytedance/sdk/openadsdk/common/ct;

    if-eqz v0, :cond_3

    .line 358
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/common/ct;->kgy(Ljava/lang/String;)V

    .line 360
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-static {v0, v3}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/component/ra/fi;)V

    .line 362
    :cond_4
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->twf()V

    .line 363
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->kgy()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 364
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm()V

    .line 366
    :cond_5
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/ra/fi;->setLandingPage(Z)V

    .line 367
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/component/ra/fi;->setTag(Ljava/lang/String;)V

    .line 368
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jq()Lcom/bytedance/sdk/component/ra/ahm/kgy;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/component/ra/fi;->setMaterialMeta(Lcom/bytedance/sdk/component/ra/ahm/kgy;)V

    .line 369
    new-instance v4, Lcom/bytedance/sdk/openadsdk/core/model/sx$9;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 370
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->pxt:Lcom/bytedance/sdk/openadsdk/common/ct;

    iget-object v10, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    const/4 v11, 0x1

    move-object v5, p0

    invoke-direct/range {v4 .. v11}, Lcom/bytedance/sdk/openadsdk/core/model/sx$9;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/uxe;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/common/ct;Lcom/bytedance/sdk/openadsdk/uq/twf;Z)V

    iput-object v4, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gbb:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    .line 451
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/component/ra/fi;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 452
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gbb:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    iget-object v3, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 453
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gbb:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    iget-object v3, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->kgy(Ljava/lang/String;)V

    .line 454
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gbb:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    iget-object v3, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    .line 455
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ebs:Lcom/bytedance/sdk/openadsdk/kus/uq;

    if-eqz v0, :cond_6

    .line 456
    iget-object v3, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gbb:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    invoke-virtual {v3, v0}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->kgy(Lcom/bytedance/sdk/openadsdk/kus/uq;)V

    .line 458
    :cond_6
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    new-instance v3, Lcom/bytedance/sdk/openadsdk/core/model/sx$10;

    iget-object v4, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v6, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v7, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->pxt:Lcom/bytedance/sdk/openadsdk/common/ct;

    invoke-direct {v3, p0, v4, v6, v7}, Lcom/bytedance/sdk/openadsdk/core/model/sx$10;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/uq/twf;Lcom/bytedance/sdk/openadsdk/common/ct;)V

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/component/ra/fi;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 472
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vrj:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    if-nez v0, :cond_7

    .line 473
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    iget-object v3, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/uq;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v0

    iput-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vrj:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    .line 475
    :cond_7
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    new-instance v3, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;

    iget-object v4, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vrj:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    iget-object v6, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v3, v4, v6}, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;-><init>(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/component/ra/fi;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    .line 476
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v3

    const/16 v4, 0x2070

    invoke-static {v3, v4}, Lcom/bytedance/sdk/openadsdk/utils/sx;->kgy(Landroid/webkit/WebView;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/component/ra/fi;->setUserAgentString(Ljava/lang/String;)V

    .line 477
    invoke-static {}, Lcom/bytedance/sdk/component/utils/wy;->ahm()Z

    move-result v0

    if-nez v0, :cond_8

    .line 480
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setMixedContentMode(I)V

    .line 484
    :cond_8
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/model/sx$11;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$11;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 494
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$12;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 545
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 546
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    iget v3, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->cc:I

    invoke-static {v0, v1, v3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    .line 547
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->kgy()Z

    move-result v0

    if-nez v0, :cond_9

    .line 548
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loadUrlWithRefer url  = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LandingPageModel"

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v1, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wn()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/ioy;->kgy(Lcom/bytedance/sdk/component/ra/fi;Ljava/lang/String;)V

    .line 551
    :cond_9
    iput-boolean v2, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mca:Z

    goto :goto_1

    :cond_a
    move-object v5, p0

    .line 553
    :goto_1
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_b

    .line 555
    iget-object v1, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lqi:Lcom/bytedance/sdk/openadsdk/common/at;

    if-eqz v1, :cond_b

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->rz()Z

    move-result v0

    if-nez v0, :cond_b

    .line 556
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lqi:Lcom/bytedance/sdk/openadsdk/common/at;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/at;->kgy()V

    :cond_b
    return-void
.end method

.method static synthetic ay(Lcom/bytedance/sdk/openadsdk/core/model/sx;)I
    .locals 0

    .line 117
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gg:I

    return p0
.end method

.method static synthetic bmz(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xkh:Landroid/widget/LinearLayout$LayoutParams;

    return-object p0
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/app/Activity;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vg:Landroid/app/Activity;

    return-object p0
.end method

.method public static ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1007
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    .line 1008
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result p0

    const/4 v1, 0x5

    if-ne p0, v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method static synthetic dg(Lcom/bytedance/sdk/openadsdk/core/model/sx;)F
    .locals 0

    .line 117
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->qdr:F

    return p0
.end method

.method private dg()V
    .locals 9

    .line 677
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 680
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xh()V

    .line 681
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, -0x1

    .line 682
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(I)V

    .line 683
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->at()V

    .line 685
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lqi:Lcom/bytedance/sdk/openadsdk/common/at;

    if-eqz v0, :cond_1

    .line 686
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/at;->ahm()V

    .line 689
    :cond_1
    const-string v0, "lp_fail_backup"

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_2

    goto/16 :goto_0

    .line 692
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dg:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 693
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dg:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v3, 0xd

    .line 694
    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v3, 0xa

    .line 695
    invoke-virtual {v0, v3, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 696
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dg:Landroid/view/View;

    invoke-virtual {v3, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 697
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 698
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm()Lcom/bytedance/sdk/openadsdk/sx/ahm;

    move-result-object v3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->ahm()I

    move-result v5

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pm()Lcom/bytedance/sdk/openadsdk/core/model/um;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->rz()I

    move-result v6

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpp:Lcom/bytedance/sdk/openadsdk/core/widget/um;

    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual/range {v3 .. v8}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy(Ljava/lang/String;IILandroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 700
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xh:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kt()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 701
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->um:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ce()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 702
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    .line 703
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm()V

    .line 704
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 705
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 706
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->twf:Lcom/bytedance/sdk/openadsdk/core/ahm/kgy;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 708
    :cond_4
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xkh:Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v0, :cond_6

    .line 709
    iget v0, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/high16 v1, 0x41f00000    # 30.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_5

    const/16 v0, 0x8

    .line 711
    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(I)V

    return-void

    .line 713
    :cond_5
    invoke-direct {p0, v2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(I)V

    :cond_6
    :goto_0
    return-void
.end method

.method static synthetic fi(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/os/Handler;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs:Landroid/os/Handler;

    return-object p0
.end method

.method public static fi(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 0

    .line 1052
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p0

    return p0
.end method

.method static synthetic fpp(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/component/ra/fi;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    return-object p0
.end method

.method private fpp()V
    .locals 7

    .line 804
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 805
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpz:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 806
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->jpc:Landroid/widget/ImageView;

    const/4 v3, 0x2

    new-array v4, v3, [F

    fill-array-data v4, :array_0

    const-string v5, "translationY"

    invoke-static {v0, v5, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v4, 0x1f4

    .line 807
    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gf:Landroid/animation/ObjectAnimator;

    .line 808
    invoke-virtual {v0, v3}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 809
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gf:Landroid/animation/ObjectAnimator;

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 810
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gf:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    .line 811
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpz:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 812
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpz:Landroid/view/View;

    new-instance v3, Lcom/bytedance/sdk/openadsdk/core/model/sx$3;

    invoke-direct {v3, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 841
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpz:Landroid/view/View;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kus:Lcom/bytedance/sdk/openadsdk/core/ahm/ahm;

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 843
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx()Z

    move-result v0

    if-nez v0, :cond_1

    .line 844
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fi:Landroid/widget/FrameLayout;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 845
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 846
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy:Landroid/widget/ImageView;

    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 847
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy:Landroid/widget/ImageView;

    new-instance v3, Lcom/bytedance/sdk/openadsdk/core/model/sx$4;

    invoke-direct {v3, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 853
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 854
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/model/um;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 855
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm()Lcom/bytedance/sdk/openadsdk/sx/ahm;

    move-result-object v0

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/sdk/openadsdk/core/model/um;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy:Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    new-instance v6, Lcom/bytedance/sdk/openadsdk/core/model/sx$5;

    invoke-direct {v6, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$5;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    invoke-virtual {v0, v3, v4, v5, v6}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/um;Landroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/component/noq/dg;)V

    .line 874
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/model/um;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/um;->kgy()Ljava/lang/String;

    move-result-object v0

    .line 875
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/ra/uq;->kgy()Lcom/bytedance/sdk/component/noq/vs;

    move-result-object v3

    invoke-interface {v3, v0}, Lcom/bytedance/sdk/component/noq/vs;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 876
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/bytedance/sdk/openadsdk/core/model/um;

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/um;->ahm()I

    move-result v4

    invoke-interface {v3, v4}, Lcom/bytedance/sdk/component/noq/ra;->kgy(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v3

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 877
    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->be()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/sdk/openadsdk/core/model/um;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/um;->rz()I

    move-result v2

    invoke-interface {v3, v2}, Lcom/bytedance/sdk/component/noq/ra;->ahm(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v2

    .line 878
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->noq(Landroid/content/Context;)I

    move-result v3

    invoke-interface {v2, v3}, Lcom/bytedance/sdk/component/noq/ra;->ct(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v2

    .line 879
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->uq(Landroid/content/Context;)I

    move-result v3

    invoke-interface {v2, v3}, Lcom/bytedance/sdk/component/noq/ra;->uq(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v2

    .line 880
    invoke-interface {v2, v1}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/model/sx$kgy;

    invoke-direct {v2}, Lcom/bytedance/sdk/openadsdk/core/model/sx$kgy;-><init>()V

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/fi;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/ra/ahm;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    new-instance v4, Lcom/bytedance/sdk/openadsdk/core/model/sx$6;

    invoke-direct {v4, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$6;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    invoke-direct {v2, v3, v0, v4}, Lcom/bytedance/sdk/openadsdk/ra/ahm;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/component/noq/dg;)V

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/dg;)Lcom/bytedance/sdk/component/noq/gf;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 920
    const-string v1, "UuAkgS+9Z8OJRNBtjRal"

    const/16 v2, 0x398

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4yKRBrA="

    const-string v4, "d+8jkQqybveBTdJwgxWlJA=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    :array_0
    .array-data 4
        0x41800000    # 16.0f
        0x0
    .end array-data
.end method

.method static synthetic fpz(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Z
    .locals 0

    .line 117
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vf:Z

    return p0
.end method

.method static synthetic ft(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/widget/FrameLayout;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ioy:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic gf(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Ljava/lang/String;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dta:Ljava/lang/String;

    return-object p0
.end method

.method public static gf(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 2

    if-eqz p0, :cond_0

    .line 1056
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->xkh()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic gm(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/kus/uq;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ebs:Lcom/bytedance/sdk/openadsdk/kus/uq;

    return-object p0
.end method

.method private gm()V
    .locals 5

    .line 1346
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_5

    .line 1347
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1348
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v1, :cond_5

    .line 1350
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    iget v1, v1, Lcom/bytedance/sdk/component/ra/fi;->kgy:I

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lb:I

    .line 1351
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    iget v1, v1, Lcom/bytedance/sdk/component/ra/fi;->ahm:I

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->jc:I

    .line 1352
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    iget v1, v1, Lcom/bytedance/sdk/component/ra/fi;->rz:I

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gg:I

    .line 1355
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/uq/twf;->gf()V

    const/4 v1, 0x1

    .line 1356
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vf:Z

    .line 1358
    invoke-virtual {v0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v2

    .line 1360
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v3}, Lcom/bytedance/sdk/component/ra/fi;->rz()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1361
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    invoke-virtual {v3, v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->ct(Ljava/lang/String;)V

    .line 1364
    :cond_0
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v2, :cond_1

    .line 1365
    const-string v3, "prerender_page_show"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 1368
    :cond_1
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/ra/fi;->ahm()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1369
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-interface {v2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->znm()V

    .line 1370
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wy:J

    .line 1372
    :cond_2
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/ra/fi;->uq()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1373
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kus()V

    .line 1375
    :cond_3
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/ra/fi;->rz()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1376
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kus()V

    .line 1377
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Landroid/webkit/WebView;)I

    move-result v0

    .line 1379
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yx:Lcom/bytedance/sdk/openadsdk/core/model/sx$ahm;

    if-eqz v2, :cond_5

    if-ne v0, v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    .line 1380
    :goto_0
    invoke-virtual {v2, v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx$ahm;->kgy(I)V

    :cond_5
    return-void
.end method

.method static synthetic ikw(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/view/View;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ft:Landroid/view/View;

    return-object p0
.end method

.method static synthetic ioy(Lcom/bytedance/sdk/openadsdk/core/model/sx;)I
    .locals 0

    .line 117
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->jc:I

    return p0
.end method

.method static synthetic jpc(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/uxe;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;F)F
    .locals 0

    .line 117
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->qdr:F

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;J)J
    .locals 0

    .line 117
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wy:J

    return-wide p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gc:Landroid/animation/ValueAnimator;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uf:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;Ljava/util/concurrent/atomic/AtomicBoolean;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->zjw:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;I)V
    .locals 0

    .line 117
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(I)V

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 621
    :cond_0
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 624
    :cond_1
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_1
    return v0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;Ljava/lang/Runnable;)Z
    .locals 0

    .line 117
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/model/sx;Z)Z
    .locals 0

    .line 117
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wl:Z

    return p1
.end method

.method private kgy(Ljava/lang/Runnable;)Z
    .locals 6

    .line 1422
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1423
    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->idg:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x64

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    .line 1424
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->idg:J

    if-eqz p1, :cond_0

    .line 1426
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic kus(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/common/at;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lqi:Lcom/bytedance/sdk/openadsdk/common/at;

    return-object p0
.end method

.method private kus()V
    .locals 7

    .line 628
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 629
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uf:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 632
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uf:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, 0x0

    .line 633
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy(I)V

    .line 635
    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xts:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    const-wide/16 v2, 0x0

    goto :goto_0

    .line 638
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xts:J

    sub-long/2addr v2, v4

    .line 640
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 641
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    invoke-static {v0, v4, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;J)V

    .line 644
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    .line 645
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wy:J

    sub-long/2addr v3, v5

    .line 644
    invoke-static {v0, v2, v3, v4, v1}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;JZ)V

    .line 646
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs()V

    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic lqi(Lcom/bytedance/sdk/openadsdk/core/model/sx;)I
    .locals 0

    .line 117
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lb:I

    return p0
.end method

.method static synthetic muf(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->zjw:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V
    .locals 0

    .line 117
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kus()V

    return-void
.end method

.method public static noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1020
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_3

    .line 1021
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1022
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vai()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vai()F

    move-result v1

    const/high16 v2, 0x42c80000    # 100.0f

    cmpl-float v1, v1, v2

    if-nez v1, :cond_3

    .line 1026
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->st()Lcom/bytedance/sdk/openadsdk/core/model/jpc;

    move-result-object p0

    if-nez p0, :cond_2

    return v0

    .line 1030
    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/jpc;->kgy()I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method static synthetic nu(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->tp:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    return-object p0
.end method

.method static synthetic ra(Lcom/bytedance/sdk/openadsdk/core/model/sx;)I
    .locals 2

    .line 117
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lb:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lb:I

    return v0
.end method

.method public static ra(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 1060
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/model/sx;)J
    .locals 2

    .line 117
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wy:J

    return-wide v0
.end method

.method private rz(I)Z
    .locals 2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x4

    if-eq p1, v1, :cond_1

    const/4 v1, 0x5

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    return v0
.end method

.method public static rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 984
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    .line 985
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->znm()I

    move-result v1

    const/16 v2, 0x26

    if-ne v1, v2, :cond_1

    .line 986
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tpu()I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    return v1

    :cond_1
    return v0
.end method

.method static synthetic sx(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/common/ct;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->pxt:Lcom/bytedance/sdk/openadsdk/common/ct;

    return-object p0
.end method

.method private sx()Z
    .locals 1

    .line 943
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    return v0
.end method

.method static synthetic twf(Lcom/bytedance/sdk/openadsdk/core/model/sx;)I
    .locals 2

    .line 117
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gg:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gg:I

    return v0
.end method

.method private twf()V
    .locals 2

    .line 588
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vg:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 589
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    .line 590
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 591
    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 592
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 593
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 594
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    const/4 v1, -0x1

    .line 595
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(I)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 596
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->af()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(I)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    .line 597
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 598
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tml()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ct(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    .line 599
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/model/sx$13;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$13;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    .line 600
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/noq;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 606
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/model/sx$14;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$14;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe$rz;)V

    return-void
.end method

.method static synthetic uf(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/view/View;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpz:Landroid/view/View;

    return-object p0
.end method

.method private um()V
    .locals 2

    .line 733
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lqi:Lcom/bytedance/sdk/openadsdk/common/at;

    if-eqz v0, :cond_0

    .line 734
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/at;->getLoadingStyle()Lcom/bytedance/sdk/openadsdk/common/nu;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 736
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/widget/um;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->naw:Lcom/bytedance/sdk/openadsdk/core/widget/um;

    .line 737
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/nu;->rz()Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->znm:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    .line 740
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dpp:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    if-eqz v0, :cond_1

    .line 741
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/model/sx$16;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$16;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ct/uq;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void
.end method

.method static synthetic um(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Z
    .locals 0

    .line 117
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->wl:Z

    return p0
.end method

.method private uq(I)V
    .locals 1

    .line 1332
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->naw:Lcom/bytedance/sdk/openadsdk/core/widget/um;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 1333
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->znm:Lcom/bytedance/sdk/openadsdk/core/ct/fi;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 1334
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ftg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1335
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xh:Landroid/widget/TextView;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 1336
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->um:Landroid/widget/TextView;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 1337
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpp:Lcom/bytedance/sdk/openadsdk/core/widget/um;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 1338
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V
    .locals 0

    .line 117
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dg()V

    return-void
.end method

.method public static uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 997
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_3

    .line 998
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 999
    :cond_1
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1000
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vai()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vai()F

    move-result p0

    const/high16 v1, 0x42c80000    # 100.0f

    cmpl-float p0, p0, v1

    if-nez p0, :cond_3

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    return v0
.end method

.method static synthetic uxe(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/widget/FrameLayout;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xrn:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic vg(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Z
    .locals 0

    .line 117
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx()Z

    move-result p0

    return p0
.end method

.method static synthetic vrj(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gc:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic vs(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/uq/twf;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    return-object p0
.end method

.method private vs()V
    .locals 3

    .line 650
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 651
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 654
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    const-string v1, "timeVisible"

    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->nu:Landroid/animation/ObjectAnimator;

    const-wide/16 v1, 0x64

    .line 655
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 656
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->nu:Landroid/animation/ObjectAnimator;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/model/sx$15;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$15;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 665
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->nu:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    :cond_1
    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static synthetic wy(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/ct/uq;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dpp:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    return-object p0
.end method

.method private xh()V
    .locals 1

    .line 719
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vg:Landroid/app/Activity;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    if-eqz v0, :cond_0

    .line 720
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->znm()V

    .line 721
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->xh()V

    :cond_0
    return-void
.end method

.method static synthetic xh(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Z
    .locals 0

    .line 117
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->qi:Z

    return p0
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/core/model/sx;)Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    return-object p0
.end method

.method public static yo(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1042
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->st()Lcom/bytedance/sdk/openadsdk/core/model/jpc;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    .line 1046
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/jpc;->kgy()I

    move-result p0

    const/4 v1, 0x2

    if-ne p0, v1, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method


# virtual methods
.method protected ahm()V
    .locals 2

    .line 727
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->em()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 728
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->em()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public ahm(I)V
    .locals 1

    .line 1213
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->pft:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    if-eqz v0, :cond_0

    .line 1214
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct(I)V

    :cond_0
    return-void
.end method

.method public ct()V
    .locals 2

    .line 1067
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ioy:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 1068
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1069
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ft:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1070
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public fi()V
    .locals 1

    .line 1145
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_0

    .line 1146
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/twf;->fi()V

    :cond_0
    return-void
.end method

.method public gf()V
    .locals 2

    .line 1154
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 1155
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->oyj:Z

    .line 1156
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/16 v1, 0x64

    .line 1157
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 11

    .line 1164
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/16 v2, 0x64

    if-ne v0, v2, :cond_5

    .line 1165
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->oyj:Z

    if-eqz v0, :cond_0

    return v1

    .line 1168
    :cond_0
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 1169
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ko:I

    .line 1171
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1172
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/gm;->ahm()J

    move-result-wide v3

    goto :goto_0

    :cond_1
    const-wide/16 v3, 0x14

    .line 1174
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->at:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    const-wide/16 v5, 0x3e8

    if-eqz v0, :cond_2

    int-to-long v7, p1

    mul-long/2addr v7, v5

    mul-long v9, v3, v5

    .line 1175
    invoke-interface {v0, v7, v8, v9, v10}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;->kgy(JJ)V

    :cond_2
    int-to-long v7, p1

    cmp-long v0, v7, v3

    if-ltz v0, :cond_4

    .line 1179
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->at:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    if-eqz p1, :cond_3

    mul-long/2addr v3, v5

    .line 1180
    invoke-interface {p1, v3, v4, v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;->kgy(JI)V

    goto :goto_1

    .line 1181
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    if-eqz p1, :cond_6

    .line 1182
    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->muf()V

    goto :goto_1

    :cond_4
    if-gez v0, :cond_6

    .line 1184
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs:Landroid/os/Handler;

    if-eqz v0, :cond_6

    .line 1185
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 1186
    iput v2, v0, Landroid/os/Message;->what:I

    add-int/2addr p1, v1

    .line 1187
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 1188
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs:Landroid/os/Handler;

    invoke-virtual {p1, v0, v5, v6}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1

    .line 1190
    :cond_5
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x65

    if-ne p1, v0, :cond_6

    .line 1191
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->nu()V

    :cond_6
    :goto_1
    return v1
.end method

.method public kgy()V
    .locals 11

    .line 261
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 262
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v2, Lcom/bytedance/sdk/openadsdk/utils/xh;->ay:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/component/ra/fi;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    const/16 v2, 0x8

    if-eqz v1, :cond_0

    .line 263
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 264
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ra/fi;->kgy()Z

    move-result v1

    if-nez v1, :cond_1

    .line 265
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ra/fi;->noq()V

    goto :goto_0

    .line 268
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    invoke-static {v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 270
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->gm:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ioy:Landroid/widget/FrameLayout;

    .line 272
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->jpc:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/common/at;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lqi:Lcom/bytedance/sdk/openadsdk/common/at;

    .line 273
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->ioy:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpz:Landroid/view/View;

    .line 274
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->lqi:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->jpc:Landroid/widget/ImageView;

    .line 275
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->uxe:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ft:Landroid/view/View;

    .line 276
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->fpp:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm:Landroid/widget/FrameLayout;

    .line 277
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->sx:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->kgy:Landroid/widget/ImageView;

    .line 278
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->fpz:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->noq:Landroid/widget/RelativeLayout;

    .line 279
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->pt:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz:Landroid/widget/TextView;

    .line 280
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->at:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq:Landroid/widget/FrameLayout;

    .line 281
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->ft:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dg:Landroid/view/View;

    if-nez v1, :cond_2

    .line 283
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->vrj:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dg:Landroid/view/View;

    .line 285
    :cond_2
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->uf:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xh:Landroid/widget/TextView;

    .line 286
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->vg:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->um:Landroid/widget/TextView;

    .line 287
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->wy:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/widget/um;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpp:Lcom/bytedance/sdk/openadsdk/core/widget/um;

    .line 288
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->bmz:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx:Landroid/widget/TextView;

    .line 289
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 290
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/gm;->rz()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 292
    :cond_3
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->ikw:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct:Landroid/view/View;

    .line 293
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uxe:Landroid/view/View;

    sget v3, Lcom/bytedance/sdk/openadsdk/utils/xh;->wk:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dpp:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    .line 295
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_4
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 296
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 297
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct:Landroid/view/View;

    if-eqz v1, :cond_5

    .line 298
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 300
    :cond_5
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/model/gm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/gm;->kgy()J

    move-result-wide v3

    .line 301
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->rz()Landroid/os/Handler;

    move-result-object v1

    new-instance v5, Lcom/bytedance/sdk/openadsdk/core/model/sx$1;

    invoke-direct {v5, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    const-wide/16 v6, 0x3e8

    mul-long/2addr v3, v6

    invoke-virtual {v1, v5, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 313
    :cond_6
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->at()V

    .line 314
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 315
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fpp()V

    .line 316
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq()Z

    move-result v1

    if-nez v1, :cond_7

    .line 317
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ioy:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    const v3, 0x40151eb8    # 2.33f

    .line 318
    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 319
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ioy:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    :cond_7
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ft:Landroid/view/View;

    if-eqz v1, :cond_8

    .line 323
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 325
    :cond_8
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lqi:Lcom/bytedance/sdk/openadsdk/common/at;

    if-eqz v1, :cond_9

    .line 326
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/common/at;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 328
    :cond_9
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 329
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->um()V

    .line 331
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long v5, v1, v3

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->tp:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    iget-object v10, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dta:Ljava/lang/String;

    invoke-static/range {v5 .. v10}, Lcom/bytedance/sdk/openadsdk/uq/rz$kgy;->kgy(JLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;Ljava/lang/String;)V

    return-void
.end method

.method public kgy(F)V
    .locals 4

    .line 957
    :try_start_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->vs()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 958
    const-string v0, "WuongBCoRcaZRcJJ"

    const/16 v1, 0x3be

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4yKRBrA="

    const-string v3, "d+8jkQqybveBTdJwgxWlJA=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public kgy(I)V
    .locals 0

    .line 670
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ikw:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    if-eqz p1, :cond_0

    .line 671
    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->ct()V

    :cond_0
    return-void
.end method

.method public kgy(ILcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 18

    move-object/from16 v1, p0

    move/from16 v14, p1

    const/4 v0, 0x3

    if-eq v14, v0, :cond_0

    .line 1219
    invoke-direct/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1222
    :cond_0
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xrn:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_a

    if-nez p2, :cond_1

    goto/16 :goto_2

    .line 1226
    :cond_1
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->zjw:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v15, 0x1

    if-eqz v0, :cond_3

    if-ne v14, v15, :cond_2

    goto/16 :goto_2

    :cond_2
    const/4 v2, 0x5

    if-ne v14, v2, :cond_3

    .line 1230
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_2

    .line 1236
    :cond_3
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ft:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1237
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ioy:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iput-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xkh:Landroid/widget/LinearLayout$LayoutParams;

    .line 1238
    iget v3, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1240
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ft()Lcom/bytedance/sdk/openadsdk/core/model/fpp;

    move-result-object v0

    .line 1241
    invoke-direct/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(I)Z

    move-result v4

    if-eqz v4, :cond_5

    if-eqz v0, :cond_4

    .line 1243
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->ct()I

    move-result v0

    goto :goto_0

    :cond_4
    const/high16 v0, 0x41f00000    # 30.0f

    goto :goto_1

    :cond_5
    if-eqz v0, :cond_6

    .line 1249
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->noq()I

    move-result v0

    :goto_0
    int-to-float v0, v0

    goto :goto_1

    :cond_6
    const/high16 v0, 0x428c0000    # 70.0f

    :goto_1
    move v4, v0

    .line 1254
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const-string v5, "expressEndWeight is:"

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    const-string v7, "expressStartWeight is :"

    filled-new-array {v7, v0, v5, v6}, [Ljava/lang/Object;

    .line 1256
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xrn:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v0, :cond_7

    .line 1258
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v0, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    :cond_7
    move-object v5, v0

    .line 1260
    iget v8, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 1261
    iget v6, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 1262
    iget v10, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1263
    iget v12, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1264
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vg:Landroid/app/Activity;

    move-object v7, v2

    move v9, v3

    invoke-virtual/range {p2 .. p2}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->gf()D

    move-result-wide v2

    double-to-float v2, v2

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v0

    .line 1265
    iget-object v2, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vg:Landroid/app/Activity;

    move v11, v4

    invoke-virtual/range {p2 .. p2}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->ra()D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v2, v3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v2

    .line 1266
    iget-object v3, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vg:Landroid/app/Activity;

    move-object v13, v5

    invoke-virtual/range {p2 .. p2}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->yo()D

    move-result-wide v4

    double-to-float v4, v4

    invoke-static {v3, v4}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v3

    .line 1267
    iget-object v4, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vg:Landroid/app/Activity;

    move v5, v2

    move/from16 v16, v3

    invoke-virtual/range {p2 .. p2}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->fi()D

    move-result-wide v2

    double-to-float v2, v2

    invoke-static {v4, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x2

    .line 1269
    new-array v3, v3, [F

    fill-array-data v3, :array_0

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    iput-object v3, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ra:Landroid/animation/ValueAnimator;

    move/from16 v17, v5

    const-wide/16 v4, 0x1f4

    .line 1270
    invoke-virtual {v3, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1272
    iget-object v3, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ra:Landroid/animation/ValueAnimator;

    move-object v5, v13

    move v13, v2

    move-object v2, v7

    move v7, v0

    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;

    move-object v15, v3

    move v3, v9

    move v4, v11

    move/from16 v11, v16

    move/from16 v9, v17

    invoke-direct/range {v0 .. v14}, Lcom/bytedance/sdk/openadsdk/core/model/sx$7;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;Landroid/widget/LinearLayout$LayoutParams;FFLandroid/widget/FrameLayout$LayoutParams;IIIIIIIII)V

    invoke-virtual {v15, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1318
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    invoke-static {v0, v2, v14}, Lcom/bytedance/sdk/openadsdk/uq/rz;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;I)V

    .line 1319
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ra:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 1321
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uh:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1322
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iput-wide v4, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xts:J

    .line 1325
    :cond_8
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_9

    .line 1326
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(ZJ)V

    .line 1328
    :cond_9
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dpp:Lcom/bytedance/sdk/openadsdk/core/ct/uq;

    const/16 v2, 0x8

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    :cond_a
    :goto_2
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->at:Lcom/bykv/vk/openvk/kgy/kgy/kgy/uq/rz$kgy;

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 1197
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->pft:Lcom/bytedance/sdk/openadsdk/core/gf/um;

    .line 1198
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->xrn:Landroid/widget/FrameLayout;

    return-void
.end method

.method public noq()V
    .locals 3

    .line 1077
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v1, :cond_0

    .line 1078
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Lcom/bytedance/sdk/component/ra/fi;)V

    .line 1080
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs:Landroid/os/Handler;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1081
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1083
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gc:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_2

    .line 1084
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 1085
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gc:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1087
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ra:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_3

    .line 1088
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 1089
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ra:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1091
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->nu:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_4

    .line 1092
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->removeAllUpdateListeners()V

    .line 1093
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->nu:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 1095
    :cond_4
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lqi:Lcom/bytedance/sdk/openadsdk/common/at;

    if-eqz v0, :cond_5

    .line 1096
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/common/at;->ahm()V

    .line 1098
    :cond_5
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gf:Landroid/animation/ObjectAnimator;

    if-eqz v0, :cond_6

    .line 1099
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->cancel()V

    .line 1101
    :cond_6
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_7

    .line 1102
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/mca;->kgy(Landroid/webkit/WebView;)V

    .line 1104
    :cond_7
    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ay:Lcom/bytedance/sdk/component/ra/fi;

    const/4 v0, 0x0

    .line 1107
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vf:Z

    .line 1109
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_8

    .line 1110
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe$rz;)V

    .line 1111
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->gm:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kus()V

    .line 1114
    :cond_8
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_9

    const/4 v1, 0x1

    .line 1115
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/twf;->uq(Z)V

    .line 1117
    :cond_9
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ebs:Lcom/bytedance/sdk/openadsdk/kus/uq;

    if-eqz v0, :cond_a

    .line 1118
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kus/uq;->rz()V

    .line 1121
    :cond_a
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->dta:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mca:Z

    if-eqz v0, :cond_b

    .line 1122
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->jc:I

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->lb:I

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/rz$kgy;->kgy(IILcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 1124
    :cond_b
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/yo/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->tp:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy(Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;)V

    return-void
.end method

.method public nu()V
    .locals 3

    .line 1388
    const-string v0, "landingpage_split_screen"

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->bmz:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "default_split_style"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1389
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yjf:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1390
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/model/sx$8;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$8;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public ra()Z
    .locals 1

    .line 1202
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->zjw:Ljava/util/concurrent/atomic/AtomicBoolean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public rz()V
    .locals 5

    .line 759
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->sx()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 763
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ra()Ljava/lang/String;

    move-result-object v0

    .line 764
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/ra/uq;->kgy()Lcom/bytedance/sdk/component/noq/vs;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/bytedance/sdk/component/noq/vs;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 765
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->rz()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/component/noq/ra;->kgy(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 766
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ahm()I

    move-result v2

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/component/noq/ra;->ahm(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v1

    .line 767
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->noq(Landroid/content/Context;)I

    move-result v2

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/component/noq/ra;->ct(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v1

    .line 768
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->uq(Landroid/content/Context;)I

    move-result v2

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/component/noq/ra;->uq(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v1

    const/4 v2, 0x2

    .line 769
    invoke-interface {v1, v2}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/model/sx$kgy;

    invoke-direct {v2}, Lcom/bytedance/sdk/openadsdk/core/model/sx$kgy;-><init>()V

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/fi;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/ra/ahm;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    new-instance v4, Lcom/bytedance/sdk/openadsdk/core/model/sx$2;

    invoke-direct {v4, p0}, Lcom/bytedance/sdk/openadsdk/core/model/sx$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/sx;)V

    invoke-direct {v2, v3, v0, v4}, Lcom/bytedance/sdk/openadsdk/ra/ahm;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/component/noq/dg;)V

    invoke-interface {v1, v2}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/dg;)Lcom/bytedance/sdk/component/noq/gf;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 797
    const-string v1, "SOs5owq4bMiiS9RWiwOvPVXq"

    const/16 v2, 0x31d

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4yKRBrA="

    const-string v4, "d+8jkQqybveBTdJwgxWlJA=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public uq()Z
    .locals 2

    .line 948
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rdw()I

    move-result v0

    const/16 v1, 0xf

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 949
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rdw()I

    move-result v0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public yo()V
    .locals 4

    .line 1131
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->mw:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_0

    .line 1132
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/twf;->yo()V

    .line 1134
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->yo:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1135
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->oyj:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs:Landroid/os/Handler;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 1138
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->oyj:Z

    const/16 v2, 0x64

    .line 1139
    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1140
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->vs:Landroid/os/Handler;

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ko:I

    invoke-virtual {v0, v2, v3, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_2
    :goto_0
    return-void
.end method
