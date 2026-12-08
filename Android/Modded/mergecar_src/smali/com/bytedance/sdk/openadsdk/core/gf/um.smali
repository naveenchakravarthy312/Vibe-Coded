.class public Lcom/bytedance/sdk/openadsdk/core/gf/um;
.super Lcom/bytedance/sdk/openadsdk/core/ct/rz;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/adexpress/ahm/fi;
.implements Lcom/bytedance/sdk/component/adexpress/ahm/vs;
.implements Lcom/bytedance/sdk/component/adexpress/dynamic/uq;
.implements Lcom/bytedance/sdk/openadsdk/core/ahm/kgy$kgy;
.implements Lcom/bytedance/sdk/openadsdk/core/gf/twf;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;,
        Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;,
        Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;
    }
.end annotation


# instance fields
.field private ahm:I

.field protected at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field protected ay:Landroid/view/ViewGroup;

.field private bmz:F

.field private cc:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

.field private ct:Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;

.field protected dg:Lcom/bytedance/sdk/component/adexpress/ahm/rz;

.field private dpp:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

.field private final dta:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private fi:Ljava/lang/String;

.field protected fpp:I

.field fpz:Z

.field ft:J

.field private ftg:Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;

.field private gbb:Lcom/bytedance/sdk/openadsdk/core/gf/sx;

.field private gc:F

.field protected final gf:Landroid/content/Context;

.field private final gg:Ljava/lang/Runnable;

.field protected gm:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ikw:F

.field public ioy:Z

.field private final jc:Ljava/lang/Runnable;

.field public jpc:Lcom/bytedance/sdk/openadsdk/uq/yo;

.field private kgy:Z

.field private ko:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

.field protected kus:Z

.field private final lb:Ljava/lang/Runnable;

.field lqi:I

.field private mca:Ljava/lang/String;

.field private muf:Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;

.field private final mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

.field private naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

.field private noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

.field protected nu:Lcom/bytedance/sdk/openadsdk/AdSlot;

.field private oyj:Lcom/bytedance/sdk/openadsdk/utils/kgy$ahm;

.field private pft:Lcom/bytedance/sdk/component/adexpress/ahm/noq;

.field private pxt:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/component/adexpress/ahm/ra;",
            ">;"
        }
    .end annotation
.end field

.field private qdr:Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

.field protected ra:Ljava/lang/String;

.field private rz:Lcom/bytedance/sdk/openadsdk/rz/rz;

.field private sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

.field protected sx:Ljava/lang/String;

.field private final tp:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

.field public twf:Landroid/widget/FrameLayout;

.field public uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/sdk/component/adexpress/ahm/uq<",
            "+",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private uh:F

.field um:Z

.field private uq:Lcom/bytedance/sdk/openadsdk/TTDislikeDialogAbstract;

.field private uxe:Ljava/lang/String;

.field private final vf:Ljava/lang/Runnable;

.field protected vg:Landroid/app/Activity;

.field private vrj:Z

.field protected vs:Z

.field private wl:Z

.field protected wy:Lcom/bytedance/sdk/component/adexpress/ahm/ahm;

.field protected xh:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

.field private final xkh:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;",
            ">;"
        }
    .end annotation
.end field

.field private xrn:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

.field private xts:F

.field private yjf:J

.field private yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

.field private yx:F

.field private zjw:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

.field private znm:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;)V
    .locals 5

    .line 357
    invoke-direct {p0, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 143
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy:Z

    const/4 v1, 0x0

    .line 144
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ahm:I

    .line 147
    const-string v2, "embeded_ad"

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    const/4 v2, 0x0

    .line 154
    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi:Ljava/lang/String;

    .line 156
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vs:Z

    .line 165
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->um:Z

    const/4 v3, -0x1

    .line 166
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fpp:I

    .line 169
    const-string v4, ""

    iput-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uxe:Ljava/lang/String;

    .line 175
    new-instance v4, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-direct {v4, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um$1;)V

    iput-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    .line 260
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    .line 261
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wl:Z

    .line 262
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    .line 267
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/uq/yo;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->jpc:Lcom/bytedance/sdk/openadsdk/uq/yo;

    const-wide/16 v2, 0x0

    .line 269
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ft:J

    .line 274
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dta:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 300
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->tp:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    .line 316
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$3;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lb:Ljava/lang/Runnable;

    .line 326
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$4;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->jc:Ljava/lang/Runnable;

    .line 332
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$5;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$5;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gg:Ljava/lang/Runnable;

    const/16 v0, 0x8

    .line 829
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->znm:I

    .line 928
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xkh:Landroid/util/SparseArray;

    const/high16 v0, -0x40800000    # -1.0f

    .line 929
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uh:F

    .line 930
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xts:F

    .line 931
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yx:F

    .line 932
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gc:F

    .line 933
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yjf:J

    .line 1877
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$10;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$10;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vf:Ljava/lang/Runnable;

    .line 358
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vg:Landroid/app/Activity;

    .line 359
    iput-object p5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    .line 360
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    .line 361
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 362
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->nu:Lcom/bytedance/sdk/openadsdk/AdSlot;

    .line 363
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    .line 364
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;)V
    .locals 5

    .line 369
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 143
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy:Z

    const/4 v1, 0x0

    .line 144
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ahm:I

    .line 147
    const-string v2, "embeded_ad"

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    const/4 v2, 0x0

    .line 154
    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi:Ljava/lang/String;

    .line 156
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vs:Z

    .line 165
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->um:Z

    const/4 v3, -0x1

    .line 166
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fpp:I

    .line 169
    const-string v4, ""

    iput-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uxe:Ljava/lang/String;

    .line 175
    new-instance v4, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-direct {v4, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um$1;)V

    iput-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    .line 260
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    .line 261
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wl:Z

    .line 262
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    .line 267
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/uq/yo;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->jpc:Lcom/bytedance/sdk/openadsdk/uq/yo;

    const-wide/16 v2, 0x0

    .line 269
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ft:J

    .line 274
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dta:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 300
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->tp:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    .line 316
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$3;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lb:Ljava/lang/Runnable;

    .line 326
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$4;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->jc:Ljava/lang/Runnable;

    .line 332
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$5;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$5;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gg:Ljava/lang/Runnable;

    const/16 v0, 0x8

    .line 829
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->znm:I

    .line 928
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xkh:Landroid/util/SparseArray;

    const/high16 v0, -0x40800000    # -1.0f

    .line 929
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uh:F

    .line 930
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xts:F

    .line 931
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yx:F

    .line 932
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gc:F

    .line 933
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yjf:J

    .line 1877
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$10;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$10;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vf:Ljava/lang/Runnable;

    .line 370
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    .line 371
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    .line 372
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 373
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->nu:Lcom/bytedance/sdk/openadsdk/AdSlot;

    .line 374
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    .line 375
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;ZZ)V
    .locals 5

    .line 380
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 143
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy:Z

    const/4 v1, 0x0

    .line 144
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ahm:I

    .line 147
    const-string v2, "embeded_ad"

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    const/4 v2, 0x0

    .line 154
    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi:Ljava/lang/String;

    .line 156
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vs:Z

    .line 165
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->um:Z

    const/4 v3, -0x1

    .line 166
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fpp:I

    .line 169
    const-string v4, ""

    iput-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uxe:Ljava/lang/String;

    .line 175
    new-instance v4, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-direct {v4, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um$1;)V

    iput-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    .line 260
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    .line 261
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wl:Z

    .line 262
    iput v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    .line 267
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/uq/yo;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->jpc:Lcom/bytedance/sdk/openadsdk/uq/yo;

    const-wide/16 v2, 0x0

    .line 269
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ft:J

    .line 274
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dta:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 300
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->tp:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    .line 316
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$3;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lb:Ljava/lang/Runnable;

    .line 326
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$4;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->jc:Ljava/lang/Runnable;

    .line 332
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$5;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$5;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gg:Ljava/lang/Runnable;

    const/16 v0, 0x8

    .line 829
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->znm:I

    .line 928
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xkh:Landroid/util/SparseArray;

    const/high16 v0, -0x40800000    # -1.0f

    .line 929
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uh:F

    .line 930
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xts:F

    .line 931
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yx:F

    .line 932
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gc:F

    .line 933
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yjf:J

    .line 1877
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$10;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$10;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vf:Ljava/lang/Runnable;

    .line 381
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    .line 382
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    .line 383
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 384
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->nu:Lcom/bytedance/sdk/openadsdk/AdSlot;

    .line 385
    iput-boolean p5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    .line 386
    iput-boolean p6, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wl:Z

    .line 387
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um;)Ljava/lang/Runnable;
    .locals 0

    .line 138
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lb:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private ahm(ZLjava/lang/String;)V
    .locals 2

    .line 1229
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Z

    move-result v0

    if-ne v0, p1, :cond_0

    .line 1230
    const-string p1, "dispatchSystemInterrupt ignore no state change, reason="

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq(Ljava/lang/String;)V

    return-void

    .line 1234
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;Z)Z

    .line 1236
    const-string v0, "dispatchSystemInterrupt before send, reason="

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 1237
    const-string p1, "adDismiss"

    goto :goto_0

    :cond_1
    const-string p1, "adShow"

    :goto_0
    const-string v0, "system_interrupt"

    invoke-direct {p0, v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private bmz()Z
    .locals 1

    .line 1223
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    return v0
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/core/gf/um;)Lcom/bytedance/sdk/openadsdk/core/gf/sx;
    .locals 0

    .line 138
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gbb:Lcom/bytedance/sdk/openadsdk/core/gf/sx;

    return-object p0
.end method

.method private ct(Ljava/lang/String;)Z
    .locals 1

    .line 1942
    const-string v0, "privacy"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "reward_popup"

    .line 1943
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "feedback"

    .line 1944
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private dg()V
    .locals 5

    .line 597
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uju()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ug()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 598
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->um()V

    .line 599
    new-instance v0, Lcom/bytedance/sdk/component/adexpress/ahm/at;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->zjw:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ahm/at;-><init>(Ljava/util/List;Lcom/bytedance/sdk/component/adexpress/ahm/gf;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->cc:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    return-void

    .line 602
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->muf()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 603
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xh()V

    return-void

    .line 606
    :cond_1
    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wy()V

    .line 607
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xh:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/openadsdk/uq/uq/ct;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    .line 608
    new-instance v0, Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/bytedance/sdk/component/adexpress/ahm/dg;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/component/adexpress/ct/kgy;Lcom/bytedance/sdk/component/adexpress/ahm/fi;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dpp:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    .line 609
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 610
    const-string v1, "UuAkgTG5Z8OFWPRVjRiu"

    const/16 v2, 0x262

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v4, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 611
    const-string v1, "NativeExpressView"

    const-string v2, "NativeExpressView dynamicRender fail"

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 613
    :goto_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->um()V

    .line 614
    new-instance v0, Lcom/bytedance/sdk/component/adexpress/ahm/at;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->zjw:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ahm/at;-><init>(Ljava/util/List;Lcom/bytedance/sdk/component/adexpress/ahm/gf;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->cc:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    return-void
.end method

.method private fi(Ljava/lang/String;)V
    .locals 5

    .line 2038
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vf:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2040
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    .line 2041
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    .line 2042
    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getWindowVisibility()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    .line 2043
    :goto_1
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->hasWindowFocus()Z

    move-result v3

    .line 2040
    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;ZZZ)V

    .line 2046
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo(Ljava/lang/String;)V

    .line 2047
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    .line 2048
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->rz(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;)Z

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    .line 2049
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;)Z

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    .line 2050
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;)Z

    return-void
.end method

.method private ikw()V
    .locals 2

    .line 1298
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1301
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/gf/sx;)Lcom/bytedance/sdk/openadsdk/core/gf/sx;
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gbb:Lcom/bytedance/sdk/openadsdk/core/gf/sx;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uxe:Ljava/lang/String;

    return-object p1
.end method

.method public static kgy(Landroid/view/View;)Lorg/json/JSONObject;
    .locals 4

    const/4 v0, 0x2

    .line 1205
    :try_start_0
    new-array v0, v0, [I

    .line 1206
    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1207
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1208
    const-string v2, "width"

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1209
    const-string v2, "height"

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1210
    const-string p0, "left"

    const/4 v2, 0x0

    aget v2, v0, v2

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1211
    const-string p0, "top"

    const/4 v2, 0x1

    aget v0, v0, v2

    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p0

    .line 1213
    const-string v0, "XOs5pwa/fe6OTNg="

    const/16 v1, 0x4bd

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v3, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {p0, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V
    .locals 0

    .line 138
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vg()V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 138
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um;ZLjava/lang/String;)V
    .locals 0

    .line 138
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ahm(ZLjava/lang/String;)V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 4

    .line 1981
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    .line 1985
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/widget/ct;->kgy()Ljava/lang/String;

    move-result-object v0

    .line 1986
    invoke-static {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/widget/ct;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    .line 1987
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->ct()Z

    move-result v1

    const-string v2, "privacy"

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->uf()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1988
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v1, p1, v3, v0, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/IABLandingPageActivity;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1990
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v1, p1, v3, v0, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/TTWebsiteActivity;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 760
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-nez v1, :cond_0

    goto :goto_0

    .line 765
    :cond_0
    :try_start_0
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->jpc()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 771
    :cond_1
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw()Z

    move-result v1

    .line 772
    invoke-direct {p0, p1, p2, v1, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    :goto_0
    return-void

    .line 775
    :cond_2
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 776
    const-string v3, "adVisible"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 777
    const-string v3, "status"

    invoke-virtual {v2, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 778
    const-string v3, "type"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 779
    const-string v3, "adShowAndStatus"

    invoke-virtual {v0, v3, v2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 780
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0, p1, p2, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 781
    invoke-direct {p0, p3, p1, p2, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 782
    const-string p2, "SOsjkSK4Ws+PXfZTiCK0KU/7Pg=="

    const/16 p3, 0x30e

    const-string v0, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v1, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {p1, v0, v1, p2, p3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method private kgy(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z
    .locals 3

    .line 2008
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->yo(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2015
    :cond_0
    const-string v2, "system_interrupt"

    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    .line 2019
    :cond_1
    iget-object v2, v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;->ahm:Ljava/lang/String;

    invoke-static {v2, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-boolean v2, v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;->rz:Z

    if-ne v2, p3, :cond_2

    .line 2021
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendAdShowAndStatus skip duplicate system_interrupt, reason="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, ", lastType="

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;->kgy:Ljava/lang/String;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, ", currentType="

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, ", status="

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", adVisible="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method private kus()V
    .locals 5

    .line 432
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vz()Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;

    move-result-object v0

    .line 433
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    const-string v2, "embeded_ad"

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 434
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;->ra()Ljava/lang/String;

    move-result-object v0

    .line 435
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 437
    :try_start_0
    invoke-static {v0}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 438
    const-string v0, "width"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    .line 439
    const-string v2, "height"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    int-to-float v1, v1

    .line 441
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ikw:F

    int-to-float v0, v0

    .line 442
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->bmz:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 444
    const-string v1, "UuAkgSW5bMOlUsdPiQKzCVjtKIUXj2DdhQ=="

    const/16 v2, 0x1bc

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v4, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method private mca()V
    .locals 2

    .line 1969
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getJsObject()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1973
    :cond_0
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/um$2;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe$noq;)V

    return-void
.end method

.method private muf()Z
    .locals 2

    .line 1576
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    const-string v1, "fullscreen_interstitial_ad"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    const-string v1, "rewarded_video"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "open_ad"

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    .line 1577
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ahm(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    const-string v1, "embeded_ad"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private mw()Z
    .locals 1

    .line 1872
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ct(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Z

    move-result v0

    return v0
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/core/gf/um;)Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;
    .locals 0

    .line 138
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    return-object p0
.end method

.method private noq(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/gf/um;)F
    .locals 0

    .line 138
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->bmz:F

    return p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/gf/um;Ljava/lang/String;)V
    .locals 0

    .line 138
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uq(Ljava/lang/String;)V

    return-void
.end method

.method private rz(Ljava/lang/String;)V
    .locals 2

    .line 1885
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vrj()Z

    move-result v0

    .line 1886
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vf:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->removeCallbacks(Ljava/lang/Runnable;)Z

    if-eqz v0, :cond_0

    .line 1888
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vf:Ljava/lang/Runnable;

    const-wide/16 v0, 0x64

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 1893
    :cond_0
    const-string v0, "raw_clear:"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uq(Ljava/lang/String;)V

    return-void
.end method

.method private uf()V
    .locals 11

    .line 658
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uju()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yjf()I

    move-result v0

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 661
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/noq;->kgy(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yjf()I

    move-result v0

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 664
    :cond_1
    new-instance v7, Lcom/bytedance/sdk/openadsdk/core/yo/kgy/kgy;

    invoke-direct {v7}, Lcom/bytedance/sdk/openadsdk/core/yo/kgy/kgy;-><init>()V

    .line 665
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ahm:I

    if-eqz v0, :cond_5

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x7

    if-eq v0, v1, :cond_3

    packed-switch v0, :pswitch_data_0

    :goto_0
    return-void

    .line 697
    :pswitch_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xh:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/ay;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/openadsdk/uq/uq/ct;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    .line 698
    move-object v1, v0

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/gf/ay;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vg:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->ahm(Landroid/app/Activity;)V

    .line 699
    new-instance v0, Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/bytedance/sdk/component/adexpress/ahm/dg;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/component/adexpress/ct/kgy;Lcom/bytedance/sdk/component/adexpress/ahm/fi;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dpp:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    .line 700
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 680
    :pswitch_1
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vrj:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->qdr:Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    if-eqz v0, :cond_2

    .line 681
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    check-cast v3, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/core/at/noq/kgy;Landroid/view/ViewGroup;)V

    goto :goto_1

    .line 683
    :cond_2
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    check-cast v4, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/core/at/noq/kgy;Landroid/view/ViewGroup;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->qdr:Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    .line 686
    :goto_1
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->qdr:Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-direct {v0, v1, v2, p0, v3}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;Lcom/bytedance/sdk/component/adexpress/ahm/fi;Lcom/bytedance/sdk/component/adexpress/ahm/twf;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xrn:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    .line 687
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)V

    .line 688
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xrn:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 674
    :cond_3
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    check-cast v4, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/core/at/noq/kgy;Landroid/view/ViewGroup;)V

    move-object v1, v0

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->qdr:Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    .line 675
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->qdr:Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-direct {v1, v2, v3, p0, v4}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;Lcom/bytedance/sdk/component/adexpress/ahm/fi;Lcom/bytedance/sdk/component/adexpress/ahm/twf;)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xrn:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    .line 676
    invoke-virtual {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)V

    .line 677
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xrn:Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 667
    :cond_4
    new-instance v4, Lcom/bytedance/sdk/component/adexpress/dynamic/ct/yo;

    invoke-direct {v4}, Lcom/bytedance/sdk/component/adexpress/dynamic/ct/yo;-><init>()V

    .line 668
    new-instance v1, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    iget-boolean v10, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/gf/uq;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    move-object v5, v4

    iget-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-direct/range {v2 .. v7}, Lcom/bytedance/sdk/openadsdk/core/gf/uq;-><init>(Landroid/content/Context;ZLcom/bytedance/sdk/component/adexpress/dynamic/ct/fi;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/component/adexpress/dynamic/noq/kgy;)V

    move-object v0, v1

    move-object v6, v2

    move-object v4, v5

    move-object v1, v8

    move-object v2, v9

    move v3, v10

    move-object v5, p0

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;ZLcom/bytedance/sdk/component/adexpress/dynamic/ct/fi;Lcom/bytedance/sdk/component/adexpress/ahm/fi;Lcom/bytedance/sdk/component/adexpress/dynamic/kgy/kgy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wy:Lcom/bytedance/sdk/component/adexpress/ahm/ahm;

    .line 671
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 692
    :cond_5
    :pswitch_2
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xh:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/openadsdk/uq/uq/ct;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    .line 693
    new-instance v0, Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/bytedance/sdk/component/adexpress/ahm/dg;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/component/adexpress/ct/kgy;Lcom/bytedance/sdk/component/adexpress/ahm/fi;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dpp:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    .line 694
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private um()V
    .locals 11

    .line 637
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/noq;->kgy(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 638
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/noq;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-boolean v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    move-object v5, v0

    check-cast v5, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy;

    iget v7, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->bmz:F

    iget v8, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ikw:F

    iget-boolean v9, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vs:Z

    iget-object v10, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    move-object v6, p0

    invoke-direct/range {v1 .. v10}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;ZLcom/bytedance/sdk/openadsdk/core/at/noq/kgy;Landroid/view/ViewGroup;FFZLjava/lang/String;)V

    .line 640
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;

    iget-object v2, v6, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v3, v6, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-direct {v0, v2, v1, p0, v3}, Lcom/bytedance/sdk/openadsdk/core/at/ahm/yo;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;Lcom/bytedance/sdk/component/adexpress/ahm/fi;Lcom/bytedance/sdk/component/adexpress/ahm/twf;)V

    .line 641
    invoke-virtual {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)V

    .line 642
    iget-object v1, v6, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    move-object v6, p0

    .line 644
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;

    iget-object v1, v6, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-direct {v0, p0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;-><init>(Landroid/view/View;Lcom/bytedance/sdk/component/adexpress/ahm/twf;)V

    .line 645
    new-instance v1, Lcom/bytedance/sdk/component/adexpress/ahm/noq;

    iget-object v2, v6, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v3, v6, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    invoke-direct {v1, v2, v3, v0}, Lcom/bytedance/sdk/component/adexpress/ahm/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/adexpress/ahm/twf;Lcom/bytedance/sdk/component/adexpress/ahm/kgy;)V

    iput-object v1, v6, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pft:Lcom/bytedance/sdk/component/adexpress/ahm/noq;

    .line 646
    iget-object v0, v6, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/core/gf/um;)F
    .locals 0

    .line 138
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ikw:F

    return p0
.end method

.method private uq(Ljava/lang/String;)V
    .locals 2

    .line 1899
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->rz(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1900
    const-string p1, "confirmSystemInterruptState ignore: in background"

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq(Ljava/lang/String;)V

    return-void

    .line 1903
    :cond_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vrj()Z

    move-result v0

    .line 1905
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Z

    move-result v1

    if-ne v1, v0, :cond_1

    .line 1906
    const-string p1, "confirmSystemInterruptState ignore: same interrupt state"

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq(Ljava/lang/String;)V

    return-void

    .line 1910
    :cond_1
    const-string v1, "raw_confirm:"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ahm(ZLjava/lang/String;)V

    return-void
.end method

.method private uxe()V
    .locals 2

    .line 1309
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1312
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private vg()V
    .locals 4

    .line 906
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dta:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 907
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->jpc:Lcom/bytedance/sdk/openadsdk/uq/yo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/muf;->kgy(Landroid/view/View;)F

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/yo;->kgy(JF)V

    :cond_0
    return-void
.end method

.method private vrj()Z
    .locals 1

    .line 1868
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->uq(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Z

    move-result v0

    return v0
.end method

.method private vs()V
    .locals 13

    .line 462
    const-string v1, "UuAkgTG5Z8OFWOVYnQSlO08="

    const-string v2, "de85nBW5TN+QWNJOnyepLUw="

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi()V

    .line 464
    new-instance v4, Lcom/bytedance/sdk/openadsdk/core/gf/nu;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xh:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    iget-object v7, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v8, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi:Ljava/lang/String;

    iget-boolean v9, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vrj:Z

    invoke-direct/range {v4 .. v9}, Lcom/bytedance/sdk/openadsdk/core/gf/nu;-><init>(Lcom/bytedance/sdk/openadsdk/uq/uq/ct;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Z)V

    iput-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->zjw:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    .line 465
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->mh()Z

    move-result v4

    const/4 v5, 0x1

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    .line 470
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vz()Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 472
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;->gf()Ljava/lang/String;

    move-result-object v0

    .line 473
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_0

    .line 474
    invoke-static {v0}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v0, "render_delay_time"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/16 v9, 0x1dd

    .line 477
    :try_start_1
    invoke-static {v0, v3, v2, v1, v9}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    :cond_0
    move-wide v9, v6

    .line 482
    :goto_0
    :try_start_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    iget-object v11, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi:Ljava/lang/String;

    invoke-virtual {v0, v11}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kus(Ljava/lang/String;)I

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-ne v0, v5, :cond_1

    move v11, v5

    goto :goto_1

    :cond_1
    move v11, v8

    .line 485
    :goto_1
    :try_start_3
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    iget-object v12, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi:Ljava/lang/String;

    invoke-virtual {v0, v12}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vs(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 486
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result v0

    const/4 v12, 0x5

    if-eq v0, v12, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 487
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result v0

    const/4 v12, 0x6

    if-eq v0, v12, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 488
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ezq()I

    move-result v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    :cond_2
    move v11, v5

    goto :goto_4

    :catch_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    :goto_2
    move v11, v8

    goto :goto_3

    :catch_3
    move-exception v0

    move-wide v9, v6

    goto :goto_2

    :goto_3
    const/16 v12, 0x1eb

    .line 491
    invoke-static {v0, v3, v2, v1, v12}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 494
    :cond_3
    :goto_4
    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x2710

    .line 495
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 497
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getRenderTimeout()I

    move-result v2

    .line 500
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 501
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->noq()D

    move-result-wide v6

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v3

    invoke-virtual {v3}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ay()I

    move-result v3

    int-to-double v9, v3

    mul-double/2addr v6, v9

    goto :goto_5

    :cond_4
    const-wide/16 v6, 0x0

    .line 503
    :goto_5
    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    const/4 v9, -0x1

    if-eq v3, v9, :cond_5

    double-to-int v9, v6

    if-ge v3, v9, :cond_5

    goto :goto_6

    :cond_5
    move v5, v8

    :goto_6
    iput-boolean v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fpz:Z

    .line 505
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v3

    if-nez v3, :cond_7

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v3

    if-nez v3, :cond_7

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy/noq;->kgy(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_7

    .line 516
    :cond_6
    new-instance v3, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    invoke-direct {v3}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;-><init>()V

    goto :goto_8

    .line 506
    :cond_7
    :goto_7
    new-instance v3, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;

    invoke-direct {v3}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;-><init>()V

    .line 507
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v5}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 508
    move-object v5, v3

    check-cast v5, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v5, v9}, Lcom/bytedance/sdk/openadsdk/core/at/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;->kgy(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;

    .line 510
    :cond_8
    move-object v5, v3

    check-cast v5, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->zjw:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    check-cast v5, Lcom/bytedance/adsdk/ugeno/core/um;

    invoke-virtual {v3, v5}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;->kgy(Lcom/bytedance/adsdk/ugeno/core/um;)Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;

    .line 511
    iget v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->bmz:F

    invoke-virtual {v3, v5}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;->kgy(F)Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;

    .line 512
    iget v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ikw:F

    invoke-virtual {v3, v5}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;->ahm(F)Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;

    .line 513
    iget-boolean v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vrj:Z

    invoke-virtual {v3, v5}, Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;->yo(Z)Lcom/bytedance/sdk/openadsdk/core/at/noq/kgy$kgy;

    .line 518
    :goto_8
    invoke-virtual {v3, v4}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ct(Z)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    .line 519
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-virtual {v3, v5}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v5

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 520
    invoke-virtual {v9}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v5

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 521
    invoke-virtual {v9}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tml()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v5

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 522
    invoke-virtual {v9}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v5

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->zjw:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    .line 523
    invoke-virtual {v5, v9}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/gf;)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v5

    iget-object v9, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 524
    invoke-virtual {v9}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->pt()I

    move-result v9

    invoke-virtual {v5, v9}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->uq(I)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v5

    .line 525
    invoke-virtual {v5, v2}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->kgy(I)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v2

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 526
    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ox()Z

    move-result v5

    invoke-virtual {v2, v5}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ahm(Z)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v2

    iget-boolean v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wl:Z

    .line 527
    invoke-virtual {v2, v5}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->rz(Z)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v2

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 528
    invoke-virtual {v5}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bgd()I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ahm(I)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v2

    .line 529
    invoke-virtual {v2, v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->kgy(J)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 530
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->rz(I)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 531
    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->kgy(Ljava/util/Map;)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v0

    .line 532
    invoke-virtual {v0, v11}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->uq(Z)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v0

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    .line 533
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->ct(I)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v0

    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fpz:Z

    .line 534
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->kgy(Z)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v0

    .line 535
    invoke-virtual {v0, v6, v7}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->kgy(D)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v0

    .line 536
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fpp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->noq(Ljava/lang/String;)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v0

    const-string v1, "inject_data_reuse_open"

    .line 537
    invoke-static {v1, v8}, Lcom/bytedance/sdk/openadsdk/lqi/ct;->kgy(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->noq(I)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 538
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->nz()Lcom/bytedance/sdk/openadsdk/core/model/ahm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ahm;->kgy()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->yo(Ljava/lang/String;)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 539
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->nz()Lcom/bytedance/sdk/openadsdk/core/model/ahm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ahm;->ahm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->fi(Ljava/lang/String;)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;

    invoke-direct {v1, p0, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/um$6;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;Z)V

    .line 540
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/ct;)Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;

    .line 572
    invoke-virtual {p0, v3}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)V

    .line 574
    invoke-virtual {v3}, Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;->kgy()Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->naw:Lcom/bytedance/sdk/component/adexpress/ahm/twf;

    return-void
.end method

.method private wy()V
    .locals 1

    .line 651
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ct()Z

    move-result v0

    if-nez v0, :cond_0

    .line 652
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/gf/ra;->kgy()V

    :cond_0
    return-void
.end method

.method private xh()V
    .locals 5

    .line 619
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->idg()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ahm:I

    .line 621
    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wy()V

    .line 622
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 623
    const-string v1, "UuAkgTG5Z8OFWA=="

    const/16 v2, 0x26f

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v4, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 624
    const-string v1, "NativeExpressView"

    const-string v2, "NativeExpressView dynamicRender fail"

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 626
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->qi()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_1
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy:Z

    .line 627
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    .line 628
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy:Z

    if-eqz v1, :cond_1

    if-nez v0, :cond_1

    .line 629
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->um()V

    .line 632
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "initRender: mRenderSequenceType is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ahm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mInterceptors is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 633
    new-instance v0, Lcom/bytedance/sdk/component/adexpress/ahm/at;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->zjw:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/component/adexpress/ahm/at;-><init>(Ljava/util/List;Lcom/bytedance/sdk/component/adexpress/ahm/gf;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->cc:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    return-void
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/core/gf/um;)Ljava/lang/Runnable;
    .locals 0

    .line 138
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vf:Ljava/lang/Runnable;

    return-object p0
.end method

.method private yo(Ljava/lang/String;)V
    .locals 1

    .line 2033
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->fi(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)V

    .line 2034
    const-string v0, "resetLastAdVisibleEventState, reason="

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a_(I)V
    .locals 2

    .line 1480
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->zjw:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    if-eqz v0, :cond_1

    .line 1481
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy:Z

    if-nez v1, :cond_0

    .line 1482
    invoke-interface {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/gf;->yo()V

    .line 1484
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->zjw:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/gf;->fi()V

    .line 1485
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->zjw:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/nu;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/nu;->ra()V

    .line 1487
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct:Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;

    if-eqz v0, :cond_2

    .line 1489
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/gf;->kgy(I)Ljava/lang/String;

    move-result-object v1

    .line 1488
    invoke-interface {v0, p0, v1, p1}, Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;->onRenderFail(Landroid/view/View;Ljava/lang/String;I)V

    .line 1491
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gbb:Lcom/bytedance/sdk/openadsdk/core/gf/sx;

    if-eqz p1, :cond_3

    .line 1492
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/sx;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public ahm()V
    .locals 0

    return-void
.end method

.method public ahm(I)V
    .locals 0

    return-void
.end method

.method protected ahm(II)V
    .locals 9

    .line 1698
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    const-string v1, "banner_ad"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 1704
    :cond_0
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    const-string v1, "open_ad"

    const/4 v2, 0x0

    if-lt p2, v0, :cond_1

    if-ltz v0, :cond_1

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fpz:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_1
    if-nez p1, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    .line 1705
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1706
    :cond_2
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_4

    :cond_3
    const/4 v0, 0x1

    goto :goto_0

    :cond_4
    move v0, v2

    .line 1711
    :goto_0
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    if-gt p2, v1, :cond_6

    .line 1712
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 1713
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    int-to-double v3, v1

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->noq()D

    move-result-wide v5

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->ay()I

    move-result v1

    int-to-double v7, v1

    mul-double/2addr v5, v7

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    int-to-double v5, p2

    sub-double/2addr v3, v5

    double-to-int p2, v3

    goto :goto_1

    .line 1715
    :cond_5
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    sub-int p2, v1, p2

    goto :goto_1

    :cond_6
    move p2, v2

    .line 1718
    :goto_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wy:Lcom/bytedance/sdk/component/adexpress/ahm/ahm;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ahm()Lcom/bytedance/sdk/component/adexpress/dynamic/uq;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 1720
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wy:Lcom/bytedance/sdk/component/adexpress/ahm/ahm;

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ahm()Lcom/bytedance/sdk/component/adexpress/dynamic/uq;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v0, p2, v2}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq;->setTime(Ljava/lang/CharSequence;IIZ)V

    .line 1723
    :cond_7
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v3, v1, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    if-eqz v3, :cond_8

    .line 1724
    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, v0, p2, v2}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->setTime(Ljava/lang/CharSequence;IIZ)V

    :cond_8
    :goto_2
    return-void
.end method

.method public ahm(ILjava/lang/String;)V
    .locals 3

    .line 1751
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1755
    :cond_0
    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v1, :cond_1

    .line 1756
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->jpc()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1758
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1760
    :try_start_0
    const-string v2, "time"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1761
    const-string p1, "flag"

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1762
    const-string p1, "onVideoPaused"

    invoke-virtual {v0, p1, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1763
    const-string p2, "VeE5nAWlX86ET9htjQSzLV8="

    const/16 v0, 0x6e3

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v2, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public ahm(Ljava/lang/String;)V
    .locals 2

    .line 1928
    const-string v0, "exitBizState type="

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1929
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1930
    const-string v0, "exitBizState ignore: unsupported type="

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq(Ljava/lang/String;)V

    return-void

    .line 1933
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->noq(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1934
    const-string v0, "exitBizState before send, type="

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1935
    const-string v0, "exitBizState:"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "adShow"

    invoke-direct {p0, p1, v1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1937
    :cond_1
    const-string v0, "exitBizState ignore: not active, type="

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq(Ljava/lang/String;)V

    return-void
.end method

.method protected ahm(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public ahm(Lorg/json/JSONObject;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public at()V
    .locals 1

    .line 1325
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->yo()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1326
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->sx()V

    :cond_0
    return-void
.end method

.method public ay()V
    .locals 5

    .line 912
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_0

    return-void

    .line 915
    :cond_0
    const-string v0, "render"

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi(Ljava/lang/String;)V

    .line 916
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ft:J

    .line 917
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xh:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/uq/uq/ct;->kgy()V

    .line 918
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->cc:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    if-eqz v0, :cond_1

    .line 919
    invoke-interface {v0, p0}, Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/vs;)V

    .line 922
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->cc:Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;

    invoke-interface {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/ra$kgy;->kgy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 923
    const-string v1, "SesjkQau"

    const/16 v2, 0x39b

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v4, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public ct()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public ct(I)V
    .locals 2

    .line 824
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v1, :cond_0

    .line 825
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->ahm(I)V

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/core/gf/um;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->safedk_um_dispatchTouchEvent_26fa861c1db6165cc530fed1bc0eaddb(Landroid/view/MotionEvent;)Z

    move-result v2

    return v2
.end method

.method protected fi()V
    .locals 4

    .line 458
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/sx;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v3, 0x1

    invoke-direct {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/sx;-><init>(ILjava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xh:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    return-void
.end method

.method public fpp()Z
    .locals 2

    .line 281
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;

    .line 283
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->xh()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public fpz()V
    .locals 3

    .line 1731
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_0

    .line 1732
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wuj()Lcom/bytedance/sdk/openadsdk/core/model/uq;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1734
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uq;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/uq;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1736
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getVideoProgress()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/twf/uq;->ct(J)V

    :cond_0
    return-void
.end method

.method public ft()V
    .locals 3

    .line 1771
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf:Landroid/content/Context;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->muf:Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;

    .line 1772
    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/twf;)V

    .line 1773
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->muf:Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/gf/um$9;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$9;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/rz/kgy;)V

    return-void
.end method

.method public getAdShowTime()Lcom/bytedance/sdk/openadsdk/uq/yo;
    .locals 1

    .line 277
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->jpc:Lcom/bytedance/sdk/openadsdk/uq/yo;

    return-object v0
.end method

.method public getClickCreativeListener()Lcom/bytedance/sdk/openadsdk/core/gf/noq;
    .locals 1

    .line 739
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    return-object v0
.end method

.method public getClickListener()Lcom/bytedance/sdk/openadsdk/core/gf/yo;
    .locals 1

    .line 743
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    return-object v0
.end method

.method public getClosedListenerKey()Ljava/lang/String;
    .locals 1

    .line 291
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mca:Ljava/lang/String;

    return-object v0
.end method

.method public getDynamicShowType()I
    .locals 1

    .line 1502
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    if-eqz v0, :cond_0

    .line 1503
    invoke-interface {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->rz()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getExpectExpressHeight()I
    .locals 1

    .line 1560
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ikw:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->intValue()I

    move-result v0

    return v0
.end method

.method public getExpectExpressWidth()I
    .locals 1

    .line 1556
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->bmz:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->intValue()I

    move-result v0

    return v0
.end method

.method public getExpressInteractionListener()Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;
    .locals 1

    .line 294
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct:Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;

    return-object v0
.end method

.method public getJsObject()Lcom/bytedance/sdk/openadsdk/core/uxe;
    .locals 1

    .line 1565
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v0, :cond_0

    .line 1566
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->jpc()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getRenderEngineCacheType()I
    .locals 2

    .line 1546
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v1, :cond_0

    .line 1547
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->fpz()Lcom/bytedance/sdk/openadsdk/core/gf/fi;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1549
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/fi;->kgy()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected getRenderTimeout()I
    .locals 1

    .line 593
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->uxe()I

    move-result v0

    return v0
.end method

.method public getUgenTemplateErrorReason()Ljava/lang/String;
    .locals 1

    .line 578
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uxe:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoProgress()J
    .locals 2

    .line 1196
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ko:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    if-eqz v0, :cond_0

    .line 1197
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/gf;->getVideoProgress()J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getWebView()Lcom/bytedance/sdk/component/ra/fi;
    .locals 1

    .line 451
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 454
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->uq()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    return-object v0
.end method

.method protected gf()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected gm()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public ioy()V
    .locals 5

    .line 1363
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->twf:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1364
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->twf:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 1366
    const-string v1, "We8unhasTcKTXsVSlQ=="

    const/16 v2, 0x556

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v4, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public jpc()Z
    .locals 1

    .line 1747
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dta:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lorg/json/JSONObject;
    .locals 4

    .line 1514
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v0, :cond_6

    if-nez p1, :cond_0

    .line 1516
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 1519
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getRenderEngineCacheType()I

    move-result v0

    if-eqz p2, :cond_5

    .line 1521
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vz()Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "engine_version"

    if-eqz v1, :cond_1

    :try_start_1
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vz()Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;->at()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1522
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vz()Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy$kgy;->nu()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 1523
    :cond_1
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ib()Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v3, "v4"

    if-eqz v1, :cond_3

    .line 1524
    :try_start_2
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1525
    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 1527
    :cond_2
    const-string p2, "v3"

    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 1529
    :cond_3
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 1530
    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 1532
    :cond_4
    const-string p2, "v1"

    invoke-virtual {p1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1535
    :cond_5
    :goto_0
    const-string p2, "engine_type"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p1

    :catch_0
    move-exception p2

    .line 1536
    const-string v0, "XOs5o1CObMmET8VtjQOhJUg="

    const/16 v1, 0x600

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v3, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {p2, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1537
    invoke-virtual {p2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    return-object p1

    :cond_6
    const/4 p1, 0x0

    return-object p1
.end method

.method public kgy()V
    .locals 0

    return-void
.end method

.method public kgy(I)V
    .locals 0

    return-void
.end method

.method public kgy(ILcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 0

    return-void
.end method

.method public kgy(ILjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public kgy(IZZ)V
    .locals 2

    .line 863
    iput-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->um:Z

    .line 864
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gg:Ljava/lang/Runnable;

    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 865
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->jc:Ljava/lang/Runnable;

    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->removeCallbacks(Ljava/lang/Runnable;)Z

    const-wide/16 v0, 0x32

    if-nez p1, :cond_1

    if-eqz p3, :cond_0

    .line 868
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->jc:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 870
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->jc:Ljava/lang/Runnable;

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    if-eqz p3, :cond_2

    .line 874
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gg:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 876
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gg:Ljava/lang/Runnable;

    invoke-virtual {p0, p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public kgy(Landroid/view/View;ILcom/bytedance/sdk/component/adexpress/rz;)V
    .locals 29

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    .line 995
    const-string v0, "click_type"

    const-string v4, "trigger Class2 method1"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "ClickCreativeListener"

    invoke-static {v5, v4}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v4, -0x1

    if-eq v3, v4, :cond_23

    if-nez p3, :cond_0

    goto/16 :goto_8

    .line 1000
    :cond_0
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 1001
    iget-object v5, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v5}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v5

    const-string v6, "click_scence"

    const/4 v7, 0x3

    const/4 v8, 0x1

    if-eqz v5, :cond_1

    .line 1002
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1004
    :cond_1
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1006
    :goto_0
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getDynamicShowType()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "dynamic_show_type"

    invoke-interface {v4, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1008
    move-object/from16 v5, p3

    check-cast v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;

    .line 1009
    iget-object v6, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v6}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1010
    iget v6, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->dg:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v9, "duration"

    invoke-interface {v4, v9, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1013
    :cond_2
    iget-object v6, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v6}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v6

    const-string v9, "VOAOmQq/YuKWT9lJ"

    const-string v10, "de85nBW5TN+QWNJOnyepLUw="

    const-string v11, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const/4 v12, 0x0

    if-eqz v6, :cond_3

    .line 1015
    :try_start_0
    iget-object v6, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->twf:Lorg/json/JSONObject;

    if-eqz v6, :cond_3

    .line 1017
    invoke-virtual {v6, v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 1018
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 1019
    invoke-virtual {v13, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1020
    const-string v0, "pag_json_data"

    invoke-virtual {v13}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    const/16 v6, 0x3fe

    .line 1022
    invoke-static {v0, v11, v10, v9, v6}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1023
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v6, v12, [Ljava/lang/Object;

    invoke-static {v0, v6}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1026
    :cond_3
    :goto_1
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    if-eqz v0, :cond_4

    .line 1027
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getDynamicShowType()I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->uq(I)V

    .line 1028
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Ljava/util/Map;)V

    .line 1030
    :cond_4
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    if-eqz v0, :cond_5

    .line 1031
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getDynamicShowType()I

    move-result v6

    invoke-virtual {v0, v6}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->uq(I)V

    .line 1032
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Ljava/util/Map;)V

    .line 1035
    :cond_5
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getDynamicShowType()I

    move-result v0

    const/16 v4, 0x9

    if-ne v0, v7, :cond_6

    .line 1037
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/ahm$kgy;->yo:Ljava/lang/String;

    goto :goto_4

    :cond_6
    const/16 v6, 0xa

    if-eq v0, v6, :cond_a

    const/4 v6, 0x7

    if-ne v0, v6, :cond_7

    goto :goto_3

    :cond_7
    if-eqz v0, :cond_9

    if-eq v0, v4, :cond_9

    const/16 v6, 0xb

    if-ne v0, v6, :cond_8

    goto :goto_2

    .line 1040
    :cond_8
    const-string v0, "other"

    goto :goto_4

    .line 1043
    :cond_9
    :goto_2
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/ahm$kgy;->ct:Ljava/lang/String;

    goto :goto_4

    .line 1039
    :cond_a
    :goto_3
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/ahm$kgy;->fi:Ljava/lang/String;

    .line 1045
    :goto_4
    iget v15, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->kgy:F

    .line 1046
    iget v6, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->ahm:F

    .line 1047
    iget v13, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->rz:F

    .line 1048
    iget v14, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->uq:F

    .line 1049
    iget-boolean v4, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->nu:Z

    .line 1051
    iget-object v12, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->ra:Landroid/util/SparseArray;

    if-eqz v12, :cond_b

    .line 1052
    invoke-virtual {v12}, Landroid/util/SparseArray;->size()I

    move-result v16

    if-nez v16, :cond_c

    .line 1053
    :cond_b
    iget-object v12, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xkh:Landroid/util/SparseArray;

    :cond_c
    move-object/from16 v19, v12

    .line 1056
    iget-object v12, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->yo:Ljava/lang/String;

    const/16 v16, 0x0

    if-nez v2, :cond_d

    move-object/from16 v2, v16

    move/from16 v16, v8

    move-object v8, v2

    move-object v2, v1

    goto :goto_5

    :cond_d
    if-eq v2, v1, :cond_e

    .line 1061
    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Landroid/view/View;)Lorg/json/JSONObject;

    move-result-object v16

    :cond_e
    move-object/from16 v28, v16

    move/from16 v16, v8

    move-object/from16 v8, v28

    :goto_5
    if-eqz v5, :cond_f

    .line 1064
    iput v3, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->fi:I

    if-eqz v8, :cond_f

    .line 1065
    iget-object v7, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->gf:Lorg/json/JSONObject;

    if-nez v7, :cond_f

    .line 1066
    iput-object v8, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->gf:Lorg/json/JSONObject;

    :cond_f
    packed-switch v3, :pswitch_data_0

    packed-switch v3, :pswitch_data_1

    goto/16 :goto_8

    :pswitch_0
    const/4 v2, 0x3

    .line 1190
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(I)V

    goto/16 :goto_8

    :pswitch_1
    const/4 v0, 0x2

    .line 1187
    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(I)V

    return-void

    .line 1175
    :pswitch_2
    iget v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->kus:I

    if-ltz v0, :cond_23

    .line 1177
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1179
    :try_start_1
    const-string v3, "switch"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1180
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lorg/json/JSONObject;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto/16 :goto_8

    :catchall_1
    move-exception v0

    const/16 v2, 0x49d

    .line 1181
    invoke-static {v0, v11, v10, v9, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    .line 1172
    :pswitch_3
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-void

    .line 1169
    :pswitch_4
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy()V

    return-void

    .line 1166
    :pswitch_5
    iget-boolean v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v2, "dynamicClick"

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(ZLjava/lang/String;)V

    return-void

    .line 1133
    :pswitch_6
    iget-object v3, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->twf:Landroid/widget/FrameLayout;

    if-eqz v3, :cond_10

    const/16 v26, 0x0

    const/16 v27, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    .line 1134
    invoke-static/range {v20 .. v27}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1136
    :cond_10
    iget-object v3, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v3, :cond_11

    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uh()I

    move-result v3

    move/from16 v7, v16

    if-ne v3, v7, :cond_11

    if-nez v4, :cond_11

    goto/16 :goto_8

    .line 1139
    :cond_11
    iget-object v3, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    .line 1140
    const-string v3, "embeded_ad"

    iget-object v7, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->bmz()Z

    move-result v3

    if-eqz v3, :cond_13

    iget-boolean v3, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kus:Z

    if-nez v3, :cond_13

    iget-object v3, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v3

    if-eqz v3, :cond_13

    .line 1142
    iget-object v3, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    if-eqz v3, :cond_15

    .line 1143
    invoke-virtual {v3, v2, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ahm(Landroid/view/View;Z)Z

    move-result v3

    if-eqz v3, :cond_12

    .line 1144
    iget-object v3, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v7, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v3, v7, v0}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;)V

    .line 1146
    :cond_12
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    invoke-virtual {v0, v5}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/dg;)V

    .line 1147
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    invoke-virtual {v0, v12}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Ljava/lang/String;)V

    move/from16 v17, v13

    .line 1148
    iget-object v13, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    move/from16 v20, v4

    move/from16 v16, v6

    move/from16 v18, v14

    move-object v14, v2

    invoke-virtual/range {v13 .. v20}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Landroid/view/View;FFFFLandroid/util/SparseArray;Z)V

    goto :goto_6

    :cond_13
    move/from16 v16, v6

    move/from16 v17, v13

    move/from16 v18, v14

    move-object v14, v2

    move v2, v4

    .line 1152
    iget-object v3, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    if-eqz v3, :cond_15

    .line 1153
    invoke-virtual {v3, v14, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->ahm(Landroid/view/View;Z)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 1154
    iget-object v3, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v4, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v3, v4, v0}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;)V

    .line 1156
    :cond_14
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    invoke-virtual {v0, v5}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/dg;)V

    .line 1157
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    invoke-virtual {v0, v12}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Ljava/lang/String;)V

    .line 1158
    iget-object v13, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    move/from16 v20, v2

    invoke-virtual/range {v13 .. v20}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Landroid/view/View;FFFFLandroid/util/SparseArray;Z)V

    .line 1161
    :cond_15
    :goto_6
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct:Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;

    if-eqz v0, :cond_23

    .line 1162
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;->onAdClicked()V

    return-void

    .line 1123
    :pswitch_7
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uq:Lcom/bytedance/sdk/openadsdk/TTDislikeDialogAbstract;

    if-eqz v0, :cond_16

    .line 1124
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/TTDislikeDialogAbstract;->show()V

    return-void

    .line 1126
    :cond_16
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz:Lcom/bytedance/sdk/openadsdk/rz/rz;

    if-eqz v0, :cond_17

    .line 1127
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/rz/rz;->kgy()V

    return-void

    .line 1129
    :cond_17
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v2, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mca:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/TTDelegateActivity;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    return-void

    :pswitch_8
    move v3, v4

    move/from16 v17, v13

    move/from16 v18, v14

    move-object v14, v2

    move v2, v6

    .line 1090
    iget v4, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->at:I

    if-lez v4, :cond_18

    const/16 v16, 0x1

    .line 1091
    invoke-static/range {v16 .. v16}, Lcom/bytedance/sdk/openadsdk/core/vrj;->kgy(Z)V

    .line 1093
    :cond_18
    iget-object v4, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    if-eqz v4, :cond_1d

    .line 1094
    invoke-virtual {v4, v14, v3}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ahm(Landroid/view/View;Z)Z

    move-result v4

    if-eqz v4, :cond_19

    .line 1095
    iget-object v4, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v6, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v4, v6, v0}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;)V

    .line 1097
    :cond_19
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    invoke-virtual {v0, v5}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/dg;)V

    .line 1098
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    invoke-virtual {v0, v12}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Ljava/lang/String;)V

    .line 1099
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v4, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;

    if-eqz v4, :cond_1b

    .line 1101
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/ay;

    .line 1102
    iget-object v4, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->dg()Z

    move-result v6

    if-nez v6, :cond_1a

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ay;->xh()Z

    move-result v0

    if-nez v0, :cond_1a

    const/4 v8, 0x1

    goto :goto_7

    :cond_1a
    const/4 v8, 0x0

    :goto_7
    invoke-virtual {v4, v8}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ahm(Z)V

    .line 1105
    :cond_1b
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1106
    iget-object v0, v5, Lcom/bytedance/sdk/openadsdk/core/model/dg;->twf:Lorg/json/JSONObject;

    if-eqz v0, :cond_1c

    .line 1108
    const-string v4, "is_ceiling_page"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 1109
    iget-object v4, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    invoke-virtual {v4, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ct(Z)V

    .line 1112
    :cond_1c
    iget-object v13, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    move/from16 v16, v2

    move/from16 v20, v3

    invoke-virtual/range {v13 .. v20}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Landroid/view/View;FFFFLandroid/util/SparseArray;Z)V

    .line 1114
    :cond_1d
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct:Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;

    if-eqz v0, :cond_1e

    .line 1115
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;->onAdClicked()V

    :cond_1e
    const/16 v21, 0x0

    .line 1117
    invoke-static/range {v21 .. v21}, Lcom/bytedance/sdk/openadsdk/core/vrj;->kgy(Z)V

    .line 1118
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 1119
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/16 v2, 0x9

    invoke-static {v0, v2}, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;I)V

    return-void

    :pswitch_9
    move v3, v4

    move/from16 v17, v13

    move/from16 v18, v14

    move-object v14, v2

    move v2, v6

    .line 1071
    iget-object v4, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->twf:Landroid/widget/FrameLayout;

    if-eqz v4, :cond_1f

    const/16 v26, 0x0

    const/16 v27, 0x0

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    .line 1072
    invoke-static/range {v20 .. v27}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1074
    :cond_1f
    iget-object v4, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v4, :cond_20

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->uh()I

    move-result v4

    const/4 v7, 0x1

    if-ne v4, v7, :cond_20

    if-nez v3, :cond_20

    goto :goto_8

    .line 1077
    :cond_20
    iget-object v4, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    if-eqz v4, :cond_22

    .line 1078
    invoke-virtual {v4, v14, v3}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->ahm(Landroid/view/View;Z)Z

    move-result v4

    if-eqz v4, :cond_21

    .line 1079
    iget-object v4, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v6, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-static {v4, v6, v0}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;)V

    .line 1081
    :cond_21
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    invoke-virtual {v0, v5}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/dg;)V

    .line 1082
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    invoke-virtual {v0, v12}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Ljava/lang/String;)V

    .line 1083
    iget-object v13, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    move/from16 v16, v2

    move/from16 v20, v3

    invoke-virtual/range {v13 .. v20}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(Landroid/view/View;FFFFLandroid/util/SparseArray;Z)V

    .line 1085
    :cond_22
    iget-object v0, v1, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct:Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;

    if-eqz v0, :cond_23

    .line 1086
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;->onAdClicked()V

    :cond_23
    :goto_8
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xd
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected kgy(Lcom/bytedance/sdk/component/adexpress/ahm/twf$kgy;)V
    .locals 0

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/uq;)V
    .locals 4

    .line 1782
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->muf:Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1786
    :cond_0
    :try_start_0
    instance-of v0, p1, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    if-eqz v0, :cond_2

    .line 1787
    check-cast p1, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;->noq()Lcom/bytedance/adsdk/ugeno/ahm/rz;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/ahm/rz;->nu()Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ay:Landroid/view/ViewGroup;

    if-eqz p1, :cond_2

    .line 1789
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->muf:Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->ahm()V

    .line 1790
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->muf:Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->rz()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1792
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 1794
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1796
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ay:Landroid/view/ViewGroup;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_0
    return-void

    :catchall_0
    move-exception p1

    .line 1801
    const-string v0, "SesjkQauTMaTU+dRjQihKlfr"

    const/16 v1, 0x709

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v3, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/adexpress/ahm/uq;Lcom/bytedance/sdk/component/adexpress/ahm/kus;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/component/adexpress/ahm/uq<",
            "+",
            "Landroid/view/View;",
            ">;",
            "Lcom/bytedance/sdk/component/adexpress/ahm/kus;",
            ")V"
        }
    .end annotation

    .line 1398
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dta:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1399
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    .line 1400
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mca()V

    .line 1401
    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->rz()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "render type is  "

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    .line 1402
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->znm:I

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getWindowVisibility()I

    move-result v2

    if-eq v0, v2, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gf()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1403
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getWindowVisibility()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq(I)V

    .line 1405
    :cond_0
    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->rz()I

    move-result v0

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->naw()I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 1406
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->twf(I)V

    .line 1416
    :cond_1
    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->rz()I

    move-result v0

    if-ne v0, v1, :cond_2

    instance-of v0, p1, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    if-eqz v0, :cond_8

    .line 1417
    :cond_2
    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->ct()Landroid/view/View;

    move-result-object v0

    .line 1418
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 1419
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1421
    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move v1, v3

    .line 1422
    :goto_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 1423
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1425
    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_6

    .line 1426
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v1, :cond_5

    .line 1427
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->removeView(Landroid/view/View;)V

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1431
    :cond_6
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1432
    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->ct()Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 1434
    :cond_7
    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->ct()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->addView(Landroid/view/View;)V

    .line 1439
    :cond_8
    :goto_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_9

    .line 1440
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gf()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ft:J

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->rz()I

    move-result v6

    invoke-static/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/dg/uq;->kgy(JJLjava/lang/String;I)V

    .line 1442
    :cond_9
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->zjw:Lcom/bytedance/sdk/component/adexpress/ahm/gf;

    if-eqz v0, :cond_a

    .line 1443
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/nu;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/nu;->ra()V

    .line 1446
    :cond_a
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct:Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;

    if-eqz v0, :cond_b

    .line 1448
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->ct()D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {p2}, Lcom/bytedance/sdk/component/adexpress/ahm/kus;->noq()D

    move-result-wide v2

    double-to-float v2, v2

    .line 1447
    invoke-interface {v0, p0, v1, v2}, Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;->onRenderSuccess(Landroid/view/View;FF)V

    .line 1450
    :cond_b
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/xh;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1451
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ft()V

    .line 1454
    :cond_c
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p0, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ahm(Lcom/bytedance/sdk/component/adexpress/ahm/kus;)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 1455
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getDynamicShowType()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz(I)Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;

    move-result-object v0

    invoke-static {p0, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct;->kgy(Landroid/view/View;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;)V

    .line 1457
    :cond_d
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gbb:Lcom/bytedance/sdk/openadsdk/core/gf/sx;

    if-eqz p2, :cond_e

    .line 1458
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/sx;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    .line 1460
    :cond_e
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p2, :cond_f

    .line 1461
    invoke-interface {p1}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->rz()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gc(I)V

    :cond_f
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/openadsdk/AdSlot;Ljava/lang/String;ZZ)V
    .locals 0

    if-nez p1, :cond_0

    goto :goto_0

    .line 1841
    :cond_0
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    .line 1842
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 1843
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->nu:Lcom/bytedance/sdk/openadsdk/AdSlot;

    .line 1844
    iput-boolean p4, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    .line 1845
    iput-boolean p5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wl:Z

    .line 1846
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->idg()I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ahm:I

    const/16 p2, 0xa

    if-eq p1, p2, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 p1, 0x1

    .line 1850
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vrj:Z

    .line 1851
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo()V

    .line 1853
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ay()V

    const/4 p1, 0x0

    .line 1854
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vrj:Z

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 2

    .line 1913
    const-string v0, "enterBizState type="

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1914
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1915
    const-string v0, "enterBizState ignore: unsupported type="

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq(Ljava/lang/String;)V

    return-void

    .line 1918
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->noq(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1919
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vf:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1920
    const-string v0, "enterBizState before send, type="

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1921
    const-string v0, "enterBizState:"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "adDismiss"

    invoke-direct {p0, p1, v1, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1923
    :cond_1
    const-string v0, "enterBizState ignore: already active, type="

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq(Ljava/lang/String;)V

    return-void
.end method

.method public kgy(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public kgy(ZLjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public kgy(Lorg/json/JSONObject;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public lqi()Z
    .locals 1

    .line 1497
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    if-eqz v0, :cond_0

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public noq()V
    .locals 0

    return-void
.end method

.method public noq(I)V
    .locals 2

    .line 838
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v1, :cond_0

    .line 839
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kgy(I)V

    .line 840
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->znm:I

    :cond_0
    return-void
.end method

.method public nu()V
    .locals 1

    .line 1320
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->yo()Lcom/bytedance/sdk/component/ra/fi;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1321
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->gf()V

    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 1247
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onAttachedToWindow()V

    .line 1248
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->rz(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;Z)Z

    .line 1249
    const-string v0, "onAttachedToWindow"

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz(Ljava/lang/String;)V

    .line 1250
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vg()V

    .line 1251
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ikw()V

    .line 1252
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->tp:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 1253
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra;->ahm()Lcom/bytedance/sdk/openadsdk/core/ra;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mca:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ftg:Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/ra;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V

    .line 1254
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/gf/um$8;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$8;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->oyj:Lcom/bytedance/sdk/openadsdk/utils/kgy$ahm;

    .line 1280
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/vs;->kgy()Lcom/bytedance/sdk/openadsdk/core/vs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/vs;->ct()Lcom/bytedance/sdk/openadsdk/utils/kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->oyj:Lcom/bytedance/sdk/openadsdk/utils/kgy$ahm;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/utils/kgy$ahm;)V

    .line 1281
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAttachedToWindow+++ listener="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->oyj:Lcom/bytedance/sdk/openadsdk/utils/kgy$ahm;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 1374
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onDetachedFromWindow()V

    .line 1375
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->rz(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;Z)Z

    .line 1376
    const-string v0, "onDetachedFromWindow"

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz(Ljava/lang/String;)V

    .line 1377
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->tp:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    .line 1378
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra;->ahm()Lcom/bytedance/sdk/openadsdk/core/ra;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mca:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ra;->noq(Ljava/lang/String;)V

    .line 1380
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uxe()V

    const/16 v0, 0x8

    const/4 v1, 0x1

    .line 1381
    invoke-virtual {p0, v0, v1, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(IZZ)V

    .line 1382
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->oyj:Lcom/bytedance/sdk/openadsdk/utils/kgy$ahm;

    if-eqz v0, :cond_0

    .line 1383
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/vs;->kgy()Lcom/bytedance/sdk/openadsdk/core/vs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/vs;->ct()Lcom/bytedance/sdk/openadsdk/utils/kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->oyj:Lcom/bytedance/sdk/openadsdk/utils/kgy$ahm;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/kgy;->ahm(Lcom/bytedance/sdk/openadsdk/utils/kgy$ahm;)Z

    const/4 v0, 0x0

    .line 1385
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->oyj:Lcom/bytedance/sdk/openadsdk/utils/kgy$ahm;

    :cond_0
    return-void
.end method

.method public onFinishTemporaryDetach()V
    .locals 0

    .line 1293
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onFinishTemporaryDetach()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 1287
    invoke-super/range {p0 .. p5}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onLayout(ZIIII)V

    .line 1288
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vg()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    const-string v0, "com.bytedance.sdk"

    const/4 v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onMeasure(II)V

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p0, p1, p2}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->viewOnMeasure(Ljava/lang/String;Landroid/view/View;II)V

    return-void
.end method

.method public onStartTemporaryDetach()V
    .locals 0

    .line 1391
    invoke-super {p0}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onStartTemporaryDetach()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2

    .line 882
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 888
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 889
    :cond_0
    const-string v0, "windowFocusChanged focus="

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 891
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;Z)Z

    .line 892
    const-string v0, "onWindowFocusChanged:"

    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz(Ljava/lang/String;)V

    const/16 v0, 0x8

    if-eqz p1, :cond_2

    .line 893
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getVisibility()I

    move-result v1

    goto :goto_0

    :cond_2
    move v1, v0

    :goto_0
    invoke-virtual {p0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->onWindowVisibilityChanged(I)V

    .line 894
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vg()V

    .line 895
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1, p1}, Lcom/bytedance/sdk/openadsdk/fpz/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Z)V

    .line 896
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/component/reward/rz/fi;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-nez v1, :cond_4

    if-eqz p1, :cond_3

    .line 898
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;I)V

    return-void

    .line 900
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;I)V

    :cond_4
    return-void
.end method

.method public onWindowVisibilityChanged(I)V
    .locals 4

    .line 846
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->onWindowVisibilityChanged(I)V

    if-nez p1, :cond_0

    .line 847
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 848
    :cond_0
    const-string v0, "windowVisibilityChanged visibility="

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 850
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mw:Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/core/gf/um$kgy;)Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_2

    move v3, v1

    goto :goto_0

    :cond_2
    move v3, v2

    :goto_0
    invoke-static {v0, v3}, Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/gf/um$rz;Z)Z

    .line 851
    const-string v0, "onWindowVisibilityChanged:"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz(Ljava/lang/String;)V

    .line 852
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gm()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 853
    invoke-virtual {p0, p1, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(IZZ)V

    :cond_3
    return-void
.end method

.method public onvideoComplate()V
    .locals 0

    return-void
.end method

.method protected ra()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public rz()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method protected rz(I)Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;
    .locals 1

    .line 1470
    new-instance v0, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;

    invoke-direct {v0, p1}, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct$kgy;-><init>(I)V

    return-object v0
.end method

.method protected rz(Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public safedk_um_dispatchTouchEvent_26fa861c1db6165cc530fed1bc0eaddb(Landroid/view/MotionEvent;)Z
    .locals 12
    .param p1, "p0"    # Landroid/view/MotionEvent;

    .line 938
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 939
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->ahm(I)V

    .line 940
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(I)V

    .line 941
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->rz(I)V

    .line 944
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    if-eqz v0, :cond_1

    .line 945
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDeviceId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->ahm(I)V

    .line 946
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->kgy(I)V

    .line 947
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/gf/yo;->rz(I)V

    .line 950
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_7

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eq v0, v3, :cond_2

    const/4 v4, 0x2

    if-eq v0, v4, :cond_4

    if-eq v0, v2, :cond_3

    const/4 v2, -0x1

    :cond_2
    :goto_0
    move v5, v2

    goto :goto_1

    :cond_3
    const/4 v2, 0x4

    goto :goto_0

    .line 959
    :cond_4
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yx:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uh:F

    sub-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    add-float/2addr v0, v2

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yx:F

    .line 960
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gc:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v5, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xts:F

    sub-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    add-float/2addr v0, v2

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gc:F

    .line 961
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uh:F

    .line 962
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xts:F

    .line 963
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yjf:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0xc8

    cmp-long v0, v5, v7

    if-lez v0, :cond_6

    .line 964
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yx:F

    const/high16 v2, 0x41000000    # 8.0f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_5

    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gc:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_6

    :cond_5
    move v5, v3

    goto :goto_1

    :cond_6
    move v5, v4

    goto :goto_1

    .line 952
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uh:F

    .line 953
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xts:F

    .line 955
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yjf:J

    .line 956
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/nu/rz;->kgy(Landroid/view/MotionEvent;)V

    move v5, v1

    .line 980
    :goto_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->xkh:Landroid/util/SparseArray;

    if-eqz v0, :cond_8

    .line 981
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    new-instance v4, Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSize()F

    move-result v3

    float-to-double v6, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPressure()F

    move-result v3

    float-to-double v8, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-direct/range {v4 .. v11}, Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;-><init>(IDDJ)V

    invoke-virtual {v0, v2, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 984
    :cond_8
    :try_start_0
    invoke-super {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 985
    const-string v0, "X+c+hQKoas+0RcJehDS2LVX6"

    const/16 v2, 0x3d9

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v4, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {p1, v3, v4, v0, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return v1
.end method

.method public setActivity(Landroid/app/Activity;)V
    .locals 0

    .line 428
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vg:Landroid/app/Activity;

    return-void
.end method

.method public setBackupListener(Lcom/bytedance/sdk/component/adexpress/ahm/rz;)V
    .locals 1

    .line 751
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dg:Lcom/bytedance/sdk/component/adexpress/ahm/rz;

    .line 752
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pft:Lcom/bytedance/sdk/component/adexpress/ahm/noq;

    if-eqz v0, :cond_0

    .line 753
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/adexpress/ahm/noq;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/rz;)V

    :cond_0
    return-void
.end method

.method public setBannerClickClosedListener(Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;)V
    .locals 0

    .line 297
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ftg:Lcom/bytedance/sdk/openadsdk/core/rz/yo$kgy;

    return-void
.end method

.method public setCallbackRequestListener(Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;)V
    .locals 1

    .line 1823
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v0, :cond_0

    .line 1824
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe$kgy;)V

    :cond_0
    return-void
.end method

.method public setClickCreativeListener(Lcom/bytedance/sdk/openadsdk/core/gf/noq;)V
    .locals 0

    .line 732
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    if-eqz p1, :cond_0

    .line 734
    invoke-virtual {p1, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/noq;->kgy(Lcom/bytedance/sdk/openadsdk/core/ahm/kgy$kgy;)V

    :cond_0
    return-void
.end method

.method public setClickListener(Lcom/bytedance/sdk/openadsdk/core/gf/yo;)V
    .locals 0

    .line 747
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    return-void
.end method

.method public setClosedListenerKey(Ljava/lang/String;)V
    .locals 0

    .line 287
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->mca:Ljava/lang/String;

    return-void
.end method

.method public setDirectDestroyWebView(Z)V
    .locals 2

    .line 1858
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;

    if-eqz v1, :cond_0

    .line 1859
    check-cast v0, Lcom/bytedance/sdk/component/adexpress/ct/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/adexpress/ct/kgy;->ahm(Z)V

    :cond_0
    return-void
.end method

.method public setDislike(Lcom/bytedance/sdk/openadsdk/rz/rz;)V
    .locals 2

    .line 718
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;

    if-eqz v1, :cond_0

    .line 719
    invoke-interface {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->ct()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy;

    if-eqz v0, :cond_0

    .line 721
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy;->setDislikeInner(Lcom/bytedance/sdk/openadsdk/core/uf;)V

    .line 724
    :cond_0
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz:Lcom/bytedance/sdk/openadsdk/rz/rz;

    return-void
.end method

.method public setExpressInteractionListener(Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;)V
    .locals 0

    .line 728
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct:Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;

    return-void
.end method

.method public setJsbLandingPageOpenListener(Lcom/bytedance/sdk/openadsdk/core/widget/noq;)V
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getJsObject()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 244
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getJsObject()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/noq;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 246
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->qdr:Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    if-eqz v0, :cond_1

    .line 247
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/noq;)V

    :cond_1
    return-void
.end method

.method public setOuterDislike(Lcom/bytedance/sdk/openadsdk/TTDislikeDialogAbstract;)V
    .locals 2

    .line 708
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/gf/fpp;

    if-eqz v1, :cond_0

    .line 709
    invoke-interface {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/uq;->ct()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/kgy;

    if-eqz v0, :cond_0

    .line 711
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy;->setDislikeOuter(Lcom/bytedance/sdk/openadsdk/TTDislikeDialogAbstract;)V

    .line 714
    :cond_0
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uq:Lcom/bytedance/sdk/openadsdk/TTDislikeDialogAbstract;

    return-void
.end method

.method public setSoundMute(Z)V
    .locals 2

    .line 1674
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ioy:Z

    .line 1675
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wy:Lcom/bytedance/sdk/component/adexpress/ahm/ahm;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ahm()Lcom/bytedance/sdk/component/adexpress/dynamic/uq;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1676
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->wy:Lcom/bytedance/sdk/component/adexpress/ahm/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/ahm;->ahm()Lcom/bytedance/sdk/component/adexpress/dynamic/uq;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/bytedance/sdk/component/adexpress/dynamic/uq;->setSoundMute(Z)V

    .line 1679
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    if-eqz v1, :cond_1

    .line 1680
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/noq/uq;->setSoundMute(Z)V

    :cond_1
    return-void
.end method

.method public setTime(Ljava/lang/CharSequence;IIZ)V
    .locals 1

    .line 1662
    :try_start_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 1663
    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ahm(II)V

    .line 1664
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->muf:Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;

    if-eqz p2, :cond_0

    .line 1665
    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->kgy(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 1667
    const-string p2, "SOs5oQqxbA=="

    const/16 p3, 0x683

    const-string p4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v0, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {p1, p4, v0, p2, p3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public setTimeUpdate(I)V
    .locals 0

    return-void
.end method

.method public setVastVideoHelper(Lcom/bytedance/sdk/openadsdk/core/rz/gf;)V
    .locals 0

    .line 1743
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ko:Lcom/bytedance/sdk/openadsdk/core/rz/gf;

    return-void
.end method

.method public setVideoBusiness(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V
    .locals 1

    .line 1817
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v0, :cond_0

    .line 1818
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    :cond_0
    return-void
.end method

.method public setVideoFrameChangeListener(Lcom/bytedance/sdk/openadsdk/twf/fi;)V
    .locals 1

    .line 1811
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getJsObject()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1812
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getJsObject()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/twf/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    :cond_0
    return-void
.end method

.method public sx()V
    .locals 7

    .line 789
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    if-eqz v1, :cond_2

    if-nez v0, :cond_0

    goto :goto_2

    .line 793
    :cond_0
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;->nu()V

    .line 794
    const-string v0, "adShow"

    const-string v1, "notifyAdShow"

    const-string v2, "show"

    invoke-direct {p0, v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 796
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_1

    .line 797
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ft()Lcom/bytedance/sdk/openadsdk/core/model/fpp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/fpp;->uq()I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x5

    .line 799
    :goto_0
    invoke-static {}, Lcom/bytedance/sdk/component/utils/gf;->ahm()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/gf/um$7;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um$7;-><init>(Lcom/bytedance/sdk/openadsdk/core/gf/um;)V

    const-wide/16 v3, 0x3e8

    int-to-long v5, v0

    mul-long/2addr v5, v3

    invoke-virtual {v1, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 805
    :cond_2
    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    if-eqz v1, :cond_3

    .line 806
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;->twf()V

    .line 809
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_4

    .line 810
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wuj()Lcom/bytedance/sdk/openadsdk/core/model/uq;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 812
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uq;->kgy()Lcom/bytedance/sdk/openadsdk/core/twf/uq;

    move-result-object v0

    if-eqz v0, :cond_4

    const-wide/16 v1, 0x0

    .line 814
    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/twf/uq;->kgy(J)V

    .line 818
    :cond_4
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v0, v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/xh;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 819
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kgy(Lcom/bytedance/sdk/component/adexpress/ahm/uq;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public twf()V
    .locals 5

    .line 1332
    :try_start_0
    const-string v0, "destory"

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi(Ljava/lang/String;)V

    .line 1333
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fpz()V

    .line 1334
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->removeAllViews()V

    .line 1335
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1336
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1338
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 1339
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/component/adexpress/ahm/ra;

    .line 1340
    invoke-interface {v1}, Lcom/bytedance/sdk/component/adexpress/ahm/ra;->kgy()V

    goto :goto_0

    .line 1343
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/fpz/ahm/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 1344
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/fpz/kgy/rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    const/4 v0, 0x0

    .line 1345
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->rz:Lcom/bytedance/sdk/openadsdk/rz/rz;

    .line 1346
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uq:Lcom/bytedance/sdk/openadsdk/TTDislikeDialogAbstract;

    .line 1347
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->nu:Lcom/bytedance/sdk/openadsdk/AdSlot;

    .line 1348
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 1349
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ct:Lcom/bytedance/sdk/openadsdk/api/PAGExpressAdWrapperListener;

    .line 1350
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->noq:Lcom/bytedance/sdk/openadsdk/core/gf/noq;

    .line 1351
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dg:Lcom/bytedance/sdk/component/adexpress/ahm/rz;

    .line 1352
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->yo:Lcom/bytedance/sdk/openadsdk/core/gf/yo;

    .line 1353
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->muf:Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;

    if-eqz v0, :cond_2

    .line 1354
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/rz/ahm;->uq()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-void

    :catchall_0
    move-exception v0

    .line 1356
    const-string v1, "X+s+gRGzcA=="

    const/16 v2, 0x54c

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V4CyBCqpswphaxVifAg=="

    const-string v4, "de85nBW5TN+QWNJOnyepLUw="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1357
    const-string v1, "NativeExpressView"

    const-string v2, "detach error"

    invoke-static {v1, v2, v0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public uq()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method protected yo()V
    .locals 2

    .line 391
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->gm:Ljava/util/HashSet;

    .line 392
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->nu:Lcom/bytedance/sdk/openadsdk/AdSlot;

    if-eqz v0, :cond_3

    .line 393
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getExpressViewAcceptedWidth()F

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->bmz:F

    .line 394
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->nu:Lcom/bytedance/sdk/openadsdk/AdSlot;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getExpressViewAcceptedHeight()F

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ikw:F

    .line 395
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->kus()V

    .line 396
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->nu:Lcom/bytedance/sdk/openadsdk/AdSlot;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getCodeId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi:Ljava/lang/String;

    .line 398
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    const-string v1, "fullscreen_interstitial_ad"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 399
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->kvd()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    goto :goto_1

    .line 400
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    const-string v1, "rewarded_video"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 401
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ydm()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    goto :goto_1

    .line 402
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    const-string v1, "open_ad"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 403
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ahm()I

    move-result v0

    if-ltz v0, :cond_2

    .line 404
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->at:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ahm()I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    goto :goto_0

    .line 406
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->fi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ioy(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    .line 408
    :goto_0
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    if-gez v0, :cond_3

    const/4 v0, 0x5

    .line 409
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->lqi:I

    :cond_3
    :goto_1
    const/4 v0, 0x0

    .line 413
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->setBackgroundColor(I)V

    .line 414
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->vs()V

    .line 416
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->pxt:Ljava/util/List;

    .line 417
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dg()V

    .line 418
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->dpp:Lcom/bytedance/sdk/component/adexpress/ahm/dg;

    if-eqz v0, :cond_4

    .line 419
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/ahm/dg;->ahm()Lcom/bytedance/sdk/component/adexpress/ct/kgy;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->sm:Lcom/bytedance/sdk/openadsdk/core/gf/ioy;

    .line 421
    :cond_4
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/gf/um;->getJsObject()Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 423
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->ra:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->noq(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public yo(I)V
    .locals 2

    .line 1829
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um;->uf:Lcom/bytedance/sdk/component/adexpress/ahm/uq;

    instance-of v1, v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    if-ne p1, v1, :cond_0

    .line 1831
    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/at/noq/noq;->at()V

    :cond_0
    return-void
.end method
