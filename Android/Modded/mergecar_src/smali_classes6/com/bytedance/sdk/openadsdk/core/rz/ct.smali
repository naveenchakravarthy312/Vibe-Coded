.class public Lcom/bytedance/sdk/openadsdk/core/rz/ct;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

.field private ct:I

.field private final fi:Lcom/bytedance/sdk/openadsdk/core/rz/noq$kgy;

.field private kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

.field private final noq:Lcom/bytedance/sdk/openadsdk/core/rz/noq$ahm;

.field private rz:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/rz/kgy;",
            ">;"
        }
    .end annotation
.end field

.field private final uq:Ljava/lang/String;

.field private final yo:Landroid/view/View$OnAttachStateChangeListener;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/core/model/ay;Landroid/content/Context;II)V
    .locals 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    .line 28
    const-string v0, "BannerSwiperManager"

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->uq:Ljava/lang/String;

    const/4 v0, -0x1

    .line 29
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ct:I

    .line 58
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/rz/ct$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/ct;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->noq:Lcom/bytedance/sdk/openadsdk/core/rz/noq$ahm;

    .line 96
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/rz/ct$2;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/ct;)V

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->yo:Landroid/view/View$OnAttachStateChangeListener;

    .line 118
    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/rz/ct$3;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/ct;)V

    iput-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->fi:Lcom/bytedance/sdk/openadsdk/core/rz/noq$kgy;

    .line 32
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    .line 33
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    invoke-direct {p1, p2}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    .line 34
    invoke-virtual {p1, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 35
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->setSwiperWindowFocusChangedListener(Lcom/bytedance/sdk/openadsdk/core/rz/noq$ahm;)V

    .line 36
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    invoke-virtual {p1, v2}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->setSwiperVisibleChangeListener(Lcom/bytedance/sdk/openadsdk/core/rz/noq$kgy;)V

    int-to-float p1, p3

    int-to-float p3, p4

    .line 37
    invoke-virtual {p0, p2, p1, p3}, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy(Landroid/content/Context;FF)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/rz/ct;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->uq()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/rz/ct;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz(I)V

    return-void
.end method

.method private ahm(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/rz/kgy;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 238
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 239
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 240
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->kgy(Ljava/lang/Object;)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic ct(Lcom/bytedance/sdk/openadsdk/core/rz/ct;)Lcom/bytedance/sdk/openadsdk/core/rz/noq;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    return-object p0
.end method

.method private ct()V
    .locals 4

    .line 130
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    if-nez v0, :cond_0

    .line 131
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/model/ay;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ay;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->kgy()Ljava/lang/String;

    move-result-object v0

    const-string v1, "vertical"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    .line 138
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->kgy(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    move-result-object v0

    const-string v1, "dot"

    .line 139
    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    move-result-object v0

    const/4 v1, 0x0

    .line 140
    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->rz(Z)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    .line 141
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->uq()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    move v2, v1

    :goto_0
    invoke-virtual {v0, v2}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->uq(Z)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    .line 142
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->ahm()I

    move-result v2

    if-ne v2, v3, :cond_2

    move v2, v3

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    invoke-virtual {v0, v2}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(Z)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    .line 143
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->gf()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->rz(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    .line 144
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->ra()I

    move-result v2

    if-ne v2, v3, :cond_3

    move v2, v3

    goto :goto_2

    :cond_3
    move v2, v1

    :goto_2
    invoke-virtual {v0, v2}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct(Z)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    .line 145
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->fi()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->uq(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    move-result-object v0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    .line 146
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->rz()I

    move-result v2

    if-ne v2, v3, :cond_4

    move v1, v3

    :cond_4
    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm(Z)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    .line 147
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->ct()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->gf(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    .line 148
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->noq()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ra(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    .line 149
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->yo()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->fi(I)Lcom/bytedance/adsdk/ugeno/yo/kgy;

    .line 150
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/rz/ct$4;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/ct;)V

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->setOnPageChangeListener(Lcom/bytedance/adsdk/ugeno/yo/rz;)V

    .line 173
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm(Ljava/util/List;)V

    .line 174
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->rz()V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/rz/ct;I)I
    .locals 0

    .line 24
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ct:I

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/rz/ct;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz()V

    return-void
.end method

.method static synthetic noq(Lcom/bytedance/sdk/openadsdk/core/rz/ct;)I
    .locals 0

    .line 24
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ct:I

    return p0
.end method

.method private rz()V
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->ahm()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    if-eqz v0, :cond_0

    .line 78
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->noq()V

    .line 80
    :cond_0
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ct:I

    if-ltz v0, :cond_1

    const/4 v0, -0x1

    .line 81
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm(I)V

    :cond_1
    return-void
.end method

.method private rz(I)V
    .locals 4

    .line 179
    :try_start_0
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ct:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    if-eq v0, p1, :cond_0

    .line 181
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    if-eqz v0, :cond_0

    .line 183
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->uq()V

    .line 184
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->fi()V

    .line 187
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    if-eqz p1, :cond_1

    .line 189
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->ct()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    .line 191
    const-string v0, "Ses9mhGoTNGFRMM="

    const/16 v1, 0xbf

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V7CybDbl7wphaxVifAg=="

    const-string v3, "ee8jmwauWtCJWtJPoRCuKVzrPw=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/rz/ct;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ct()V

    return-void
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/core/rz/ct;)Ljava/util/List;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    return-object p0
.end method

.method private uq()V
    .locals 2

    .line 86
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/model/ay;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ay;->ahm()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    if-eqz v0, :cond_0

    .line 87
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->ct()V

    .line 89
    :cond_0
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ct:I

    if-ltz v0, :cond_1

    .line 90
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->kgy(I)V

    .line 91
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ct:I

    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm(I)V

    :cond_1
    return-void
.end method


# virtual methods
.method public ahm()Landroid/view/View;
    .locals 1

    .line 271
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    return-object v0
.end method

.method public ahm(I)V
    .locals 4

    const/4 v0, 0x0

    .line 223
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    if-eq v0, p1, :cond_0

    .line 225
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    if-eqz v1, :cond_0

    .line 227
    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->gf()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    .line 231
    const-string v0, "S+84hgaTfc+FWOFUiBSvOw=="

    const/16 v1, 0xe7

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V7CybDbl7wphaxVifAg=="

    const-string v3, "ee8jmwauWtCJWtJPoRCuKVzrPw=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 232
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    return-void
.end method

.method public kgy()V
    .locals 5

    .line 247
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    if-eqz v0, :cond_1

    .line 249
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 250
    :goto_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 251
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->yo()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    .line 254
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ct:I

    .line 255
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->uq()V

    .line 256
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->setSwiperWindowFocusChangedListener(Lcom/bytedance/sdk/openadsdk/core/rz/noq$ahm;)V

    .line 257
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->setSwiperVisibleChangeListener(Lcom/bytedance/sdk/openadsdk/core/rz/noq$kgy;)V

    .line 258
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->yo:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, v2}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 259
    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 260
    const-string v1, "X+s+gRGzcA=="

    const/16 v2, 0x104

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V7CybDbl7wphaxVifAg=="

    const-string v4, "ee8jmwauWtCJWtJPoRCuKVzrPw=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_1
    return-void
.end method

.method public kgy(I)V
    .locals 4

    .line 198
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;

    if-eqz v1, :cond_1

    .line 204
    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/rz/ct$5;

    invoke-direct {v2, p0, p1, v0}, Lcom/bytedance/sdk/openadsdk/core/rz/ct$5;-><init>(Lcom/bytedance/sdk/openadsdk/core/rz/ct;II)V

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/rz/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/kgy/kgy/ahm;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_0
    return-void

    :catchall_0
    move-exception p1

    .line 215
    const-string v0, "S+IsjCCpe9WFRMNrhRWlJw=="

    const/16 v1, 0xd7

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V7CybDbl7wphaxVifAg=="

    const-string v3, "ee8jmwauWtCJWtJPoRCuKVzrPw=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 216
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    return-void
.end method

.method protected kgy(Landroid/content/Context;FF)V
    .locals 0

    .line 42
    invoke-static {p1, p2}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result p2

    .line 43
    invoke-static {p1, p3}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result p1

    .line 44
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    invoke-virtual {p3}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    if-nez p3, :cond_0

    .line 46
    new-instance p3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p3, p2, p1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 48
    :cond_0
    iput p2, p3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 49
    iput p1, p3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 50
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/rz/noq;

    invoke-virtual {p1, p3}, Lcom/bytedance/sdk/openadsdk/core/rz/noq;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public kgy(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/rz/kgy;",
            ">;)V"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/rz/ct;->rz:Ljava/util/List;

    return-void
.end method
