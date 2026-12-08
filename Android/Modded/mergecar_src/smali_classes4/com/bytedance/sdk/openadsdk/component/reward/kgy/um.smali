.class public Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/twf/gf;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$kgy;,
        Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$ahm;
    }
.end annotation


# instance fields
.field protected ahm:Z

.field private final at:Z

.field private ay:F

.field private bmz:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

.field private cc:Z

.field ct:I

.field private dg:Z

.field private dpp:Lcom/bytedance/sdk/openadsdk/common/ct;

.field private dta:I

.field fi:Z

.field private fpp:Z

.field private fpz:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;",
            ">;"
        }
    .end annotation
.end field

.field private ft:F

.field private ftg:J

.field private gbb:I

.field public gf:Z

.field private volatile gg:I

.field private gm:Landroid/view/View;

.field private ikw:J

.field private ioy:F

.field private volatile jc:I

.field private jpc:Z

.field kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

.field private kus:I

.field private lb:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

.field private lqi:J

.field private mca:J

.field private muf:Z

.field private mw:Z

.field noq:Ljava/lang/String;

.field private nu:I

.field private pft:Lcom/bytedance/sdk/openadsdk/kus/uq;

.field private pxt:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$kgy;

.field private qdr:Z

.field private final ra:Ljava/lang/String;

.field protected rz:Ljava/lang/String;

.field private sm:J

.field private sx:Landroid/view/View;

.field private tp:Ljava/lang/String;

.field private twf:I

.field private final uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

.field private um:Z

.field uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

.field private uxe:Z

.field private vg:Z

.field private vrj:Z

.field private vs:Lcom/bytedance/sdk/component/ra/fi;

.field private volatile wl:I

.field private wy:F

.field private final xh:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private xrn:Z

.field protected yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

.field private zjw:I


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;)V
    .locals 6

    .line 210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 122
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ahm:Z

    const/4 v1, 0x0

    .line 129
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->dg:Z

    .line 131
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 137
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ct:I

    .line 138
    const-string v2, ""

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->noq:Ljava/lang/String;

    .line 145
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->fi:Z

    .line 157
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->fpz:Landroid/util/SparseArray;

    .line 158
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->jpc:Z

    const/high16 v0, -0x40800000    # -1.0f

    .line 159
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ft:F

    .line 160
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->wy:F

    .line 163
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vg:Z

    const-wide/16 v2, 0x0

    .line 166
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ikw:J

    const-wide/16 v4, -0x1

    .line 182
    iput-wide v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->mca:J

    .line 185
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->wl:I

    const/4 v0, -0x1

    .line 189
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->dta:I

    .line 195
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->jc:I

    .line 197
    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gg:I

    .line 199
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->sm:J

    .line 204
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gf:Z

    .line 1354
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->zjw:I

    .line 211
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    .line 212
    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ct:Ljava/lang/String;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ra:Ljava/lang/String;

    .line 213
    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->uq:Z

    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->at:Z

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;F)F
    .locals 0

    .line 97
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ioy:F

    return p1
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    return-object p0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->mw:Z

    return p1
.end method

.method static synthetic at(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)I
    .locals 2

    .line 97
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gg:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gg:I

    return v0
.end method

.method static synthetic ay(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Landroid/util/SparseArray;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->fpz:Landroid/util/SparseArray;

    return-object p0
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Ljava/lang/String;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->tp:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->jpc:Z

    return p1
.end method

.method static synthetic dg(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Lcom/bytedance/sdk/openadsdk/kus/uq;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->pft:Lcom/bytedance/sdk/openadsdk/kus/uq;

    return-object p0
.end method

.method static synthetic fi(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)I
    .locals 0

    .line 97
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gg:I

    return p0
.end method

.method static synthetic fpp(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)F
    .locals 0

    .line 97
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ioy:F

    return p0
.end method

.method static synthetic fpz(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Landroid/view/View;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gm:Landroid/view/View;

    return-object p0
.end method

.method static synthetic ft(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->at:Z

    return p0
.end method

.method static synthetic gf(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)I
    .locals 0

    .line 97
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->jc:I

    return p0
.end method

.method static synthetic gm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)F
    .locals 0

    .line 97
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->wy:F

    return p0
.end method

.method static synthetic ioy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->dg:Z

    return p0
.end method

.method static synthetic jpc(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Landroid/view/View;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->sx:Landroid/view/View;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;F)F
    .locals 0

    .line 97
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ay:F

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;I)I
    .locals 0

    .line 97
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->zjw:I

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;J)J
    .locals 0

    .line 97
    iput-wide p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->lqi:J

    return-wide p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Landroid/util/SparseArray;)Landroid/util/SparseArray;
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->fpz:Landroid/util/SparseArray;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gm:Landroid/view/View;

    return-object p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Lcom/bytedance/sdk/component/ra/fi;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    return-object p0
.end method

.method private static kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;III)Ljava/lang/String;
    .locals 4

    .line 552
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vai()F

    move-result v0

    .line 553
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const/4 v1, 0x1

    .line 554
    const-string v2, "&"

    const-string v3, "?"

    if-ne p2, v1, :cond_1

    .line 555
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 556
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 558
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 560
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "orientation=portrait"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 562
    :cond_1
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 563
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 565
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 567
    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "height="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "&width="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "&aspect_ratio="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 570
    :cond_3
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 571
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/utils/noq;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_4
    return-object p0
.end method

.method private kgy(ILcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V
    .locals 1

    .line 287
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 288
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-nez p1, :cond_0

    goto :goto_0

    .line 291
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->at:Z

    if-nez p1, :cond_1

    goto :goto_0

    .line 294
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 297
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->sx:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 298
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->yx:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->ra(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    .line 300
    invoke-interface {p2}, Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;->ct()V

    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;ILcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(ILcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    return-void
.end method

.method private kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$ahm;)V
    .locals 10

    .line 653
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v9, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 654
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 655
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v2}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v2

    new-instance v3, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$9;

    invoke-direct {v3, p0, v9}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$9;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    iget v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->dta:I

    invoke-direct {v0, v9, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/uq/twf;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/webkit/WebView;Lcom/bytedance/sdk/openadsdk/uq/at;I)V

    const/4 v2, 0x1

    .line 664
    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->ahm(Z)Lcom/bytedance/sdk/openadsdk/uq/twf;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    .line 665
    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$kgy;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->pxt:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/noq$kgy;

    .line 666
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->at()Z

    move-result v3

    const-string v4, "landingpage_endcard"

    if-eqz v3, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_0
    move-object v3, p1

    :goto_0
    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Ljava/lang/String;)V

    .line 667
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ra:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/uq/twf;->ahm(Ljava/lang/String;)V

    .line 669
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->rz(Z)V

    .line 671
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$10;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$10;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 680
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    if-eqz v0, :cond_1

    .line 681
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->kgy()Lcom/bytedance/sdk/openadsdk/ay/fi;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Lcom/bytedance/sdk/openadsdk/ay/fi;)V

    .line 683
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ra:Ljava/lang/String;

    invoke-static {v9, v0, v2, v3}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/component/ra/fi;Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/common/ct;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->dpp:Lcom/bytedance/sdk/openadsdk/common/ct;

    if-eqz v0, :cond_3

    .line 685
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->at()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move-object v4, p1

    :goto_1
    invoke-virtual {v0, v4}, Lcom/bytedance/sdk/openadsdk/common/ct;->kgy(Ljava/lang/String;)V

    .line 687
    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->at()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 688
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-static {v9, v0}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Lcom/bytedance/sdk/component/ra/fi;)V

    .line 690
    :cond_4
    new-instance v0, Lcom/bytedance/sdk/openadsdk/kus/uq;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    invoke-direct {v0, v2}, Lcom/bytedance/sdk/openadsdk/kus/uq;-><init>(Lcom/bytedance/sdk/openadsdk/uq/twf;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->pft:Lcom/bytedance/sdk/openadsdk/kus/uq;

    .line 691
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$11;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v9}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->dpp:Lcom/bytedance/sdk/openadsdk/common/ct;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    .line 692
    invoke-virtual {v9}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wbb()Z

    move-result v7

    move-object v1, p0

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$11;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/uxe;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/common/ct;Lcom/bytedance/sdk/openadsdk/uq/twf;ZLcom/bytedance/sdk/openadsdk/component/reward/kgy/um$ahm;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->bmz:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    .line 902
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/component/ra/fi;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 903
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->bmz:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    invoke-virtual {v0, v9}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 904
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->bmz:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->at:Z

    if-eqz v2, :cond_5

    const-string v2, "rewarded_video"

    goto :goto_2

    :cond_5
    const-string v2, "fullscreen_interstitial_ad"

    :goto_2
    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->kgy(Ljava/lang/String;)V

    .line 905
    invoke-virtual {v9}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wbb()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 906
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$2;

    invoke-direct {v2, p0, v9}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$2;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1050
    :cond_6
    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v6, :cond_7

    .line 1051
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$3;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->dpp:Lcom/bytedance/sdk/openadsdk/common/ct;

    move-object v1, p0

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$3;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/uq/twf;Lcom/bytedance/sdk/openadsdk/common/ct;Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$ahm;)V

    invoke-virtual {v6, v0}, Lcom/bytedance/sdk/component/ra/fi;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 1061
    :cond_7
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(Lcom/bytedance/sdk/component/ra/fi;)V

    .line 1063
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/ra/fi;->setBackgroundColor(I)V

    .line 1067
    :cond_8
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->pft:Lcom/bytedance/sdk/openadsdk/kus/uq;

    if-eqz v0, :cond_9

    .line 1068
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->bmz:Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;

    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/ct;->kgy(Lcom/bytedance/sdk/openadsdk/kus/uq;)V

    :cond_9
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Ljava/lang/Runnable;)Z
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(Ljava/lang/Runnable;)Z

    move-result p0

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Ljava/lang/String;)Z
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->cc:Z

    return p1
.end method

.method private kgy(Ljava/lang/Runnable;)Z
    .locals 6

    .line 1502
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1503
    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ikw:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x64

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    .line 1504
    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ikw:J

    if-eqz p1, :cond_0

    .line 1506
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private kgy(Ljava/lang/String;)Z
    .locals 2

    .line 1074
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 1077
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wbb()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ".mp4"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic kus(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic lqi(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->jpc:Z

    return p0
.end method

.method private muf()Lcom/bytedance/sdk/openadsdk/uq/uq/ct;
    .locals 4

    .line 1342
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 1344
    new-instance v1, Lcom/bytedance/sdk/openadsdk/uq/sx;

    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->at:Z

    if-eqz v2, :cond_0

    const-string v2, "rewarded_video"

    goto :goto_0

    :cond_0
    const-string v2, "fullscreen_interstitial_ad"

    :goto_0
    const/4 v3, 0x2

    invoke-direct {v1, v3, v2, v0}, Lcom/bytedance/sdk/openadsdk/uq/sx;-><init>(ILjava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    return-object v1
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)I
    .locals 0

    .line 97
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gbb:I

    return p0
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->dg:Z

    return p1
.end method

.method static synthetic nu(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->lb:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    return-object p0
.end method

.method static synthetic ra(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)I
    .locals 2

    .line 97
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->jc:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->jc:I

    return v0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;F)F
    .locals 0

    .line 97
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ft:F

    return p1
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uxe()V

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->xrn:Z

    return p1
.end method

.method static synthetic sx(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)F
    .locals 0

    .line 97
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ft:F

    return p0
.end method

.method static synthetic twf(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)I
    .locals 2

    .line 97
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->wl:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->wl:I

    return v0
.end method

.method static synthetic um(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)F
    .locals 0

    .line 97
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ay:F

    return p0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;F)F
    .locals 0

    .line 97
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->wy:F

    return p1
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Z
    .locals 0

    .line 97
    iget-boolean p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->cc:Z

    return p0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->um:Z

    return p1
.end method

.method private uxe()V
    .locals 4

    const/4 v0, 0x1

    .line 382
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uxe:Z

    const/4 v1, 0x0

    .line 383
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->qdr:Z

    .line 384
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v3, 0x258

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/component/utils/ft;->removeMessages(I)V

    .line 385
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v3, 0x2bc

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/component/utils/ft;->removeMessages(I)V

    .line 386
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v3, 0x384

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/component/utils/ft;->removeMessages(I)V

    .line 389
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ikw:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;

    invoke-virtual {v2, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/twf;->uq(Z)V

    .line 390
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->dg:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 391
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xkh:Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/ahm/ahm;->twf()V

    .line 392
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 394
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gwg()Z

    .line 395
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gwg()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)I

    move-result v0

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->fi(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 396
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->ra()Landroid/view/View;

    move-result-object v0

    .line 397
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View$OnClickListener;

    if-eqz v1, :cond_0

    .line 399
    new-instance v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$kgy;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    invoke-direct {v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$kgy;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 400
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 401
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_0
    return-void
.end method

.method static synthetic vs(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)Lcom/bytedance/sdk/openadsdk/common/ct;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->dpp:Lcom/bytedance/sdk/openadsdk/common/ct;

    return-object p0
.end method

.method static synthetic xh(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)J
    .locals 2

    .line 97
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->lqi:J

    return-wide v0
.end method

.method static synthetic yo(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)I
    .locals 0

    .line 97
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->wl:I

    return p0
.end method


# virtual methods
.method ahm()V
    .locals 2

    .line 230
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->sx:Landroid/view/View;

    .line 232
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->vrj:Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;

    sget v1, Lcom/bytedance/sdk/openadsdk/utils/xh;->dg:I

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/fi;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/component/ra/fi;

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_0

    .line 233
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 234
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->noq()V

    goto :goto_0

    .line 236
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 240
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_1

    .line 241
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 242
    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$1;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_1
    return-void
.end method

.method public ahm(I)V
    .locals 1

    .line 1329
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    if-eqz v0, :cond_0

    .line 1330
    invoke-interface {v0, p1}, Lcom/bytedance/sdk/openadsdk/uq/uq/ct;->kgy(I)V

    .line 1331
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/uq/uq/ct;->rz()V

    :cond_0
    return-void
.end method

.method public ahm(Lcom/bytedance/sdk/openadsdk/core/uxe;Z)V
    .locals 3

    .line 1160
    :try_start_0
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->nu(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1161
    const-string p2, "SOsjkSmPTMmESdZPiCepLUzdOZQXqXo="

    const/16 v0, 0x489

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v2, "aes6lBG4T9KMRuBYjiepLUzDLJsCu2zV"

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public ahm(Z)V
    .locals 1

    .line 641
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe;Z)V

    return-void
.end method

.method public at()Z
    .locals 6

    .line 1081
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1085
    :cond_0
    :try_start_0
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1086
    invoke-virtual {v0}, Landroid/net/Uri;->getQueryParameterNames()Ljava/util/Set;

    move-result-object v0

    const-string v2, "show_landingpage"

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 1087
    const-string v2, "Uv0ImwefaNWEf8RYoBCuLFLgKqUCu2zykkY="

    const/16 v3, 0x43f

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v5, "aes6lBG4T9KMRuBYjiepLUzDLJsCu2zV"

    invoke-static {v0, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return v1
.end method

.method public ay()V
    .locals 1

    .line 1312
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    if-eqz v0, :cond_0

    .line 1313
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/uq/uq/ct;->noq()V

    :cond_0
    return-void
.end method

.method public bmz()Z
    .locals 1

    .line 1486
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uxe:Z

    return v0
.end method

.method public ct()V
    .locals 1

    .line 434
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->idg:Z

    if-eqz v0, :cond_0

    return-void

    .line 437
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->noq()V

    return-void
.end method

.method public ct(Z)V
    .locals 1

    .line 1222
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1228
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ra(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public dg()V
    .locals 8

    .line 1135
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_0

    .line 1136
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->vs()V

    .line 1138
    :cond_0
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->mca:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    .line 1139
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ftg:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->mca:J

    sub-long/2addr v4, v6

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ftg:J

    .line 1140
    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->mca:J

    .line 1146
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 1148
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Z)Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 1149
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ahm(Lcom/bytedance/sdk/openadsdk/core/uxe;Z)V

    .line 1150
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v2, v1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe;ZZ)V

    :cond_2
    return-void
.end method

.method public fi()Lcom/bytedance/sdk/component/ra/fi;
    .locals 1

    .line 507
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    return-object v0
.end method

.method public fpp()Ljava/lang/String;
    .locals 1

    .line 1273
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->noq:Ljava/lang/String;

    return-object v0
.end method

.method public fpz()V
    .locals 1

    .line 1336
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    if-eqz v0, :cond_0

    .line 1337
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/uq/uq/ct;->gf()V

    :cond_0
    return-void
.end method

.method public ft()Z
    .locals 1

    .line 1409
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 1410
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->um:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public gf()Lcom/bytedance/sdk/openadsdk/core/uxe;
    .locals 1

    .line 511
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    return-object v0
.end method

.method public gm()V
    .locals 1

    .line 1295
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    if-eqz v0, :cond_0

    .line 1296
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/uq/uq/ct;->yo()V

    :cond_0
    return-void
.end method

.method public ikw()Z
    .locals 1

    .line 1494
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gf:Z

    return v0
.end method

.method public ioy()V
    .locals 3

    .line 1318
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_0

    .line 1319
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(J)V

    :cond_0
    return-void
.end method

.method public jpc()Z
    .locals 1

    .line 1348
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 1351
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->at()Z

    move-result v0

    return v0
.end method

.method public kgy()V
    .locals 4

    .line 217
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->fpp:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 220
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->fpp:Z

    .line 221
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->sm:I

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->nu:I

    .line 222
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->pxt:I

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->twf:I

    .line 223
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->dpp:I

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kus:I

    .line 224
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 225
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ahm()V

    .line 226
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->sm:J

    return-void
.end method

.method public kgy(F)V
    .locals 1

    .line 637
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;F)V

    return-void
.end method

.method public kgy(I)V
    .locals 2

    .line 619
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->um:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    .line 620
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(ILcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    .line 622
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 623
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_2

    .line 624
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->kgy(Landroid/view/View;I)V

    .line 626
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 627
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wbb()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 628
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setLandingPage(Z)V

    .line 629
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    const-string v1, "landingpage_endcard"

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/fi;->setTag(Ljava/lang/String;)V

    .line 630
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jq()Lcom/bytedance/sdk/component/ra/ahm/kgy;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/ra/fi;->setMaterialMeta(Lcom/bytedance/sdk/component/ra/ahm/kgy;)V

    :cond_3
    return-void
.end method

.method public kgy(II)V
    .locals 1

    .line 422
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 425
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Landroid/webkit/DownloadListener;)V
    .locals 1

    .line 1093
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 1096
    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/ra/fi;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/ra/fi;)V
    .locals 3

    if-nez p1, :cond_0

    goto :goto_0

    .line 1110
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    const/16 v1, 0x2070

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/utils/sx;->kgy(Landroid/webkit/WebView;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/component/ra/fi;->setUserAgentString(Ljava/lang/String;)V

    .line 1112
    invoke-static {}, Lcom/bytedance/sdk/component/utils/wy;->ahm()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1113
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    invoke-static {v0}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Z)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/component/ra/yo;->ahm(Z)Lcom/bytedance/sdk/component/ra/yo;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/component/ra/yo;->kgy(Landroid/webkit/WebView;)V

    .line 1116
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setMixedContentMode(I)V

    .line 1119
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    const/4 v0, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Lcom/bytedance/sdk/component/ra/fi;->setLayerType(ILandroid/graphics/Paint;)V

    .line 1121
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/component/ra/fi;->setDisplayZoomControls(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/uxe;Z)V
    .locals 1

    .line 645
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 648
    :cond_0
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Z)Lcom/bytedance/sdk/openadsdk/core/uxe;

    :cond_1
    :goto_0
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/uxe;ZZ)V
    .locals 5

    .line 1180
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1181
    const-string v1, "endcard_mute"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1182
    const-string p2, "endcard_show"

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1184
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1185
    const-string v1, "end"

    const-string v2, "endcard_type"

    if-eqz p2, :cond_1

    .line 1186
    :try_start_1
    const-string v3, "multi_ads_show"

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->gf()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1187
    iget-boolean p2, p2, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->xh:Z

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "mid"

    :goto_0
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 1189
    :cond_1
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1192
    :goto_1
    const-string p2, "endcard_control_event"

    invoke-virtual {p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    if-eqz p3, :cond_3

    .line 1194
    iget-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->um:Z

    if-nez p1, :cond_2

    const/4 p1, 0x1

    .line 1196
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->cc:Z

    :cond_2
    return-void

    :cond_3
    const/4 p1, 0x0

    .line 1199
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->cc:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1202
    const-string p2, "SOsjkSmPTNGFRMN7gwOFJl/tLIcHn2bJlFjYUQ=="

    const/16 p3, 0x4b2

    const-string v0, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v1, "aes6lBG4T9KMRuBYjiepLUzDLJsCu2zV"

    invoke-static {p1, v0, v1, p2, p3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/twf/yo;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V
    .locals 5

    .line 306
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-nez p1, :cond_0

    return-void

    .line 309
    :cond_0
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 311
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    const/4 v1, 0x2

    .line 312
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "click_scence"

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->muf()Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    .line 314
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mw:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/uxe;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 315
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->mca:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    .line 316
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->tml()Ljava/lang/String;

    move-result-object v1

    .line 317
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v2

    .line 318
    invoke-virtual {v2, v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v2

    .line 319
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/gf/ahm/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Lorg/json/JSONObject;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v2

    .line 320
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wzd()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/uxe;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v2

    .line 321
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->bcr()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/uxe;->uq(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v2

    .line 322
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->hdr()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x7

    goto :goto_0

    :cond_1
    const/4 v3, 0x5

    :goto_0
    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(I)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v2

    new-instance v3, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/rz;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-direct {v3, v4}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/rz;-><init>(Landroid/view/View;)V

    .line 323
    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/twf/kgy;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v2

    .line 324
    invoke-virtual {v2, v1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ct(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    .line 325
    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/component/ra/fi;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object v1

    .line 326
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->at()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string p2, "landingpage_endcard"

    :cond_2
    invoke-virtual {v1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object p2

    .line 327
    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/util/Map;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    .line 328
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/uq/uq/ct;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object p1

    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$6;

    invoke-direct {p2, p0, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$6;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    .line 329
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/widget/noq;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object p1

    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$5;

    invoke-direct {p2, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$5;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)V

    .line 336
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe$ahm;)V

    .line 342
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    new-instance p2, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/uq;

    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-direct {p2, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/kgy/uq;-><init>(Lcom/bytedance/sdk/component/ra/fi;)V

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/twf/nu;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 343
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->muf:Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/component/reward/view/nu;->ra()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Landroid/view/View;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p2, p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ioy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;

    .line 344
    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/gf;->rz()Lcom/bytedance/sdk/openadsdk/twf/ct;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/twf/ct;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    move-result-object p1

    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$7;

    invoke-direct {p2, p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$7;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 345
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/twf/rz;)Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 375
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    iget-boolean p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->muf:Z

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->fi(Z)V

    return-void
.end method

.method public kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V
    .locals 2

    .line 263
    new-instance v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$4;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$4;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)V

    invoke-direct {p0, p1, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$ahm;)V

    .line 281
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ay:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->ahm()Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {p1, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;-><init>(Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    .line 282
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/ahm/yo;->kgy(Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V

    .line 283
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(Landroid/webkit/DownloadListener;)V

    return-void
.end method

.method public kgy(Z)V
    .locals 0

    .line 429
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ahm:Z

    return-void
.end method

.method public kgy(ZILjava/lang/String;)V
    .locals 1

    .line 1301
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 1305
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/uq/uq/ct;->ahm()V

    return-void

    .line 1307
    :cond_1
    invoke-interface {v0, p2, p3}, Lcom/bytedance/sdk/openadsdk/uq/uq/ct;->kgy(ILjava/lang/String;)V

    return-void
.end method

.method public kgy(ZZ)V
    .locals 1

    .line 1169
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {p0, v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe;ZZ)V

    return-void
.end method

.method public kus()Z
    .locals 1

    .line 1103
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->um:Z

    return v0
.end method

.method public lqi()Z
    .locals 1

    .line 1324
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->fi:Z

    return v0
.end method

.method public noq()V
    .locals 7

    .line 441
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v3, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v3, :cond_2

    .line 442
    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->vrj()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->lb:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    if-nez v0, :cond_2

    .line 443
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->at()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 444
    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gj()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->tp:Ljava/lang/String;

    .line 445
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/yo/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->ahm()Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->lb:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    .line 446
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/yo/ahm;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->lb:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->tp:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/yo/ahm;->kgy(Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->gbb:I

    if-lez v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 447
    :goto_0
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->dta:I

    .line 448
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->tp:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 449
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_1

    .line 450
    iget v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->dta:I

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(I)V

    .line 452
    :cond_1
    iget-wide v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->sm:J

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->lb:Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;

    iget-object v6, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->tp:Ljava/lang/String;

    const-string v4, "landingpage_endcard"

    invoke-static/range {v1 .. v6}, Lcom/bytedance/sdk/openadsdk/uq/rz$kgy;->kgy(JLcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bykv/vk/openvk/preload/falconx/loader/ILoader;Ljava/lang/String;)V

    .line 456
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    const-string v2, "play.google.com/store"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    :cond_3
    if-eqz v3, :cond_5

    .line 457
    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->lb()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->fi(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 459
    :cond_4
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->fi:Z

    return-void

    .line 463
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "preLoadEndCardForce: return mShouldPreloadEndCard "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ahm:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",webViewIsLoading "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->xrn:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "TTAD.RFWVM"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ahm:Z

    if-eqz v0, :cond_a

    .line 465
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-boolean v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->yjf:Z

    .line 466
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v2, :cond_9

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    :cond_6
    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 467
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->xrn:Z

    if-eqz v0, :cond_7

    goto :goto_1

    .line 470
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "&is_pre_render=1"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 471
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v2, :cond_8

    .line 472
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->uq()V

    .line 477
    :cond_8
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    invoke-static {v2, v0}, Lcom/bytedance/sdk/openadsdk/utils/ioy;->kgy(Lcom/bytedance/sdk/component/ra/fi;Ljava/lang/String;)V

    .line 479
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->xrn:Z

    return-void

    .line 480
    :cond_9
    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 482
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->bmz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;->rz()V

    :cond_a
    :goto_1
    return-void
.end method

.method public noq(Z)V
    .locals 7

    .line 1374
    const-string v0, "VeE5nAWlSsuJSdx4ghWDKUnqDpkMr2w="

    const-string v1, "aes6lBG4T9KMRuBYjiepLUzDLJsCu2zV"

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v3, v3, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xts:Lcom/bytedance/sdk/openadsdk/utils/kus;

    if-eqz v3, :cond_0

    .line 1375
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v3, v3, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->xts:Lcom/bytedance/sdk/openadsdk/utils/kus;

    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    const-wide/16 v5, 0x1388

    invoke-interface {v3, v4, v5, v6}, Lcom/bytedance/sdk/openadsdk/utils/kus;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;J)V

    :cond_0
    const/4 v3, 0x1

    .line 1378
    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vrj:Z

    .line 1379
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 1380
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v4, v4, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 1382
    :try_start_0
    const-string v5, "endcard_overlay_render_type"

    invoke-static {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x7

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    :goto_0
    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v5

    const/16 v6, 0x567

    .line 1383
    invoke-static {v5, v2, v1, v0, v6}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1388
    :goto_1
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ra:Ljava/lang/String;

    const-string v6, "use_second_endcard"

    invoke-static {v4, v5, v6, v3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 1389
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->mca:J

    .line 1391
    :try_start_1
    invoke-static {v4}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v5

    if-eqz v5, :cond_2

    if-eqz p1, :cond_3

    .line 1394
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->bmz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;->fi()V

    .line 1396
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ra:Ljava/lang/String;

    const-string v5, "endcard_close_skip"

    invoke-static {v4, p1, v5, v3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    goto :goto_2

    .line 1399
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    const-string v3, "click_endcard_close"

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_3
    :goto_2
    return-void

    :catch_0
    move-exception p1

    const/16 v3, 0x579

    .line 1401
    invoke-static {p1, v2, v1, v0, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public nu()V
    .locals 10

    .line 577
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_0

    .line 578
    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/wy;->kgy(Lcom/bytedance/sdk/component/ra/fi;)V

    .line 580
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v1, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 581
    iget-wide v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ftg:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_3

    .line 582
    iget-wide v6, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->mca:J

    cmp-long v0, v6, v4

    if-lez v0, :cond_1

    .line 583
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->mca:J

    sub-long/2addr v4, v6

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ftg:J

    .line 588
    :cond_1
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 590
    :try_start_0
    const-string v0, "endcard_overlay_render_type"

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x7

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v7, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 591
    const-string v2, "VOAJkBCoe8iZ"

    const/16 v3, 0x24f

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48erThU4CibF/J7wpdLxVnCHKEmWukohw=="

    const-string v5, "aes6lBG4T9KMRuBYjiepLUzDLJsCu2zV"

    invoke-static {v0, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 596
    :goto_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v4, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ra:Ljava/lang/String;

    const-string v6, "second_endcard_duration"

    iget-wide v8, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ftg:J

    invoke-static/range {v4 .. v9}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;J)V

    :cond_3
    const/4 v0, 0x0

    .line 598
    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    .line 602
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    if-eqz v0, :cond_4

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/sx;->uq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 603
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    const/4 v2, 0x1

    invoke-interface {v0, v2}, Lcom/bytedance/sdk/openadsdk/uq/uq/ct;->kgy(Z)V

    .line 604
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/uq/uq/ct;->nu()V

    .line 606
    :cond_4
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v0, :cond_5

    .line 607
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kus()V

    .line 609
    :cond_5
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_6

    .line 610
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wbb()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/uq/twf;->uq(Z)V

    .line 612
    :cond_6
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->pft:Lcom/bytedance/sdk/openadsdk/kus/uq;

    if-eqz v0, :cond_7

    .line 613
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/kus/uq;->rz()V

    .line 615
    :cond_7
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/utils/DeviceUtils$AudioInfoReceiver;->ahm(Lcom/bytedance/sdk/openadsdk/twf/gf;)V

    return-void
.end method

.method public ra()V
    .locals 5

    .line 519
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 525
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->fi()Ljava/lang/String;

    move-result-object v1

    .line 526
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->mw()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->oyj:Lcom/bytedance/sdk/openadsdk/activity/single/fi;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->wl()Lcom/bytedance/sdk/openadsdk/activity/single/ahm;

    move-result-object v2

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/activity/single/ahm;->fpz()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 527
    :cond_0
    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    goto :goto_0

    .line 528
    :cond_1
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ct(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 529
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jw()Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 531
    invoke-virtual {v1}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz/ahm;->at()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    goto :goto_0

    .line 534
    :cond_2
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->at(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    .line 537
    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->at(Ljava/lang/String;)V

    .line 538
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->nu:I

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kus:I

    iget v4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->twf:I

    invoke-static {v1, v0, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;III)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    .line 539
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 540
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->rz:Ljava/lang/String;

    const-string v1, "use_second_endcard=1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->muf:Z

    :cond_4
    return-void
.end method

.method public rz(I)V
    .locals 1

    .line 1357
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->zjw:I

    if-gtz v0, :cond_0

    if-lez p1, :cond_0

    const/4 v0, 0x0

    .line 1360
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq(Z)V

    goto :goto_0

    :cond_0
    if-lez v0, :cond_1

    if-nez p1, :cond_1

    const/4 v0, 0x1

    .line 1364
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq(Z)V

    .line 1366
    :cond_1
    :goto_0
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->zjw:I

    return-void
.end method

.method public rz(Z)V
    .locals 1

    .line 1155
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ahm(Lcom/bytedance/sdk/openadsdk/core/uxe;Z)V

    return-void
.end method

.method public rz()Z
    .locals 1

    .line 411
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->mw:Z

    return v0
.end method

.method public sx()Z
    .locals 3

    .line 1281
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->rz(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 1282
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->muf:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vrj:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->bmz:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/kus;->at()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    return v2

    .line 1285
    :cond_1
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->muf:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vrj:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->um:Z

    if-eqz v0, :cond_2

    return v1

    :cond_2
    return v2
.end method

.method public twf()Z
    .locals 1

    .line 1100
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->xh:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public uf()Z
    .locals 1

    .line 1427
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public um()I
    .locals 1

    .line 1269
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ct:I

    return v0
.end method

.method public uq(Z)V
    .locals 1

    .line 1211
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1214
    :cond_0
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ct(Z)V

    return-void
.end method

.method public uq()Z
    .locals 1

    .line 415
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vrj:Z

    return v0
.end method

.method public vg()V
    .locals 1

    .line 1432
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_0

    .line 1433
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/twf;->ct()V

    :cond_0
    return-void
.end method

.method public vs()V
    .locals 1

    .line 1126
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo:Lcom/bytedance/sdk/openadsdk/uq/uq/ct;

    if-eqz v0, :cond_0

    .line 1127
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/uq/uq/ct;->fi()V

    .line 1129
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_1

    .line 1130
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/twf;->fi()V

    :cond_1
    return-void
.end method

.method public wy()Z
    .locals 1

    .line 1414
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->qdr:Z

    return v0
.end method

.method public xh()V
    .locals 4

    .line 1232
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v0, :cond_0

    .line 1233
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ra/fi;->twf()V

    .line 1235
    :cond_0
    iget-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->mca:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    .line 1236
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->mca:J

    .line 1241
    :cond_1
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 1242
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    if-eqz v1, :cond_3

    .line 1244
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->vs:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz v1, :cond_3

    .line 1245
    invoke-virtual {v1}, Lcom/bytedance/sdk/component/ra/fi;->getVisibility()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_2

    .line 1246
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Z)Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 1247
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {p0, v1, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ahm(Lcom/bytedance/sdk/openadsdk/core/uxe;Z)V

    .line 1248
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {p0, v1, v3, v2}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe;ZZ)V

    .line 1250
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->fi(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1251
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uxe:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->gwg()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1253
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->yo()V

    goto :goto_0

    .line 1257
    :cond_2
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {v0, v3}, Lcom/bytedance/sdk/openadsdk/core/uxe;->ahm(Z)Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 1258
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {p0, v0, v3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->ahm(Lcom/bytedance/sdk/openadsdk/core/uxe;Z)V

    .line 1259
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    invoke-virtual {p0, v0, v2, v3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy(Lcom/bytedance/sdk/openadsdk/core/uxe;ZZ)V

    .line 1263
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uq:Lcom/bytedance/sdk/openadsdk/uq/twf;

    if-eqz v0, :cond_4

    .line 1264
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/uq/twf;->yo()V

    :cond_4
    return-void
.end method

.method public yo()V
    .locals 4

    .line 494
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->kgy:Lcom/bytedance/sdk/openadsdk/core/uxe;

    const-string v1, "showPlayableEndCardOverlay"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 496
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    const/16 v1, 0x258

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/utils/ft;->sendEmptyMessageDelayed(IJ)Z

    .line 497
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->uf:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->wl:Lcom/bytedance/sdk/component/utils/ft;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$8;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um$8;-><init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/component/utils/ft;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public yo(Z)V
    .locals 0

    .line 1490
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/um;->qdr:Z

    return-void
.end method
