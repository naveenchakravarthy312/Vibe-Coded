.class public Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static volatile ahm:Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;


# instance fields
.field private ct:I

.field private final kgy:Landroid/os/Handler;

.field private final noq:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;",
            ">;"
        }
    .end annotation
.end field

.field private rz:I

.field private uq:I


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->rz:I

    const/4 v0, 0x2

    .line 34
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->uq:I

    const v0, 0x36ee80

    .line 35
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->ct:I

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->noq:Ljava/util/ArrayList;

    .line 51
    new-instance v0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq$1;

    const-string v1, "pag_pre_render_init"

    invoke-direct {v0, p0, v1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq$1;-><init>(Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->rz(Ljava/lang/Runnable;)V

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq$2;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq$2;-><init>(Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;)V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->kgy:Landroid/os/Handler;

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;)I
    .locals 0

    .line 28
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->ct:I

    return p0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;I)I
    .locals 0

    .line 28
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->uq:I

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;)I
    .locals 0

    .line 28
    iget p0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->uq:I

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;I)I
    .locals 0

    .line 28
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->rz:I

    return p1
.end method

.method public static kgy()Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;
    .locals 2

    .line 40
    sget-object v0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->ahm:Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;

    if-nez v0, :cond_1

    .line 41
    const-class v0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;

    monitor-enter v0

    .line 42
    :try_start_0
    sget-object v1, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->ahm:Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;

    if-nez v1, :cond_0

    .line 43
    new-instance v1, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;

    invoke-direct {v1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;-><init>()V

    sput-object v1, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->ahm:Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;

    .line 45
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 47
    :cond_1
    :goto_0
    sget-object v0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->ahm:Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;

    return-object v0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;I)I
    .locals 0

    .line 28
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->ct:I

    return p1
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;)Ljava/util/ArrayList;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->noq:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;)Landroid/os/Handler;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->kgy:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public ahm()Z
    .locals 2

    .line 169
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->rz:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/widget/FrameLayout;Lcom/bytedance/sdk/openadsdk/twf/yo;)Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;
    .locals 5

    .line 132
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->ahm()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getBidAdm()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 133
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-eqz v0, :cond_4

    if-nez p2, :cond_0

    goto :goto_2

    .line 136
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wh()Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    :cond_1
    const/4 v2, 0x0

    .line 143
    :goto_0
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->noq:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 144
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->noq:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;

    .line 145
    invoke-virtual {v3}, Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;->gf()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, -0x1

    move-object v3, v1

    :goto_1
    if-eqz v3, :cond_4

    .line 153
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->kgy:Landroid/os/Handler;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 154
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->noq:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 156
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->noq:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "getPreRenderPlayable success, size:"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    const/4 v0, 0x1

    .line 157
    invoke-virtual {p1, v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->dg(Z)V

    .line 158
    invoke-virtual {v3, p2, p3}, Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;->kgy(Landroid/widget/FrameLayout;Lcom/bytedance/sdk/openadsdk/twf/yo;)V

    .line 160
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->jvt()Lcom/bytedance/sdk/openadsdk/AdSlot;

    move-result-object p2

    invoke-virtual {p2}, Lcom/bytedance/sdk/openadsdk/AdSlot;->getDurationSlotType()I

    move-result p2

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->rz(I)Ljava/lang/String;

    move-result-object p2

    const-string p3, "PL_use_pre_render"

    invoke-static {p1, p2, p3, v0}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v3

    :cond_4
    :goto_2
    return-object v1
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 2

    .line 81
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;->ahm()Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/model/uf;->noq(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 84
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->wh()Ljava/lang/String;

    move-result-object v0

    .line 85
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 88
    :cond_1
    new-instance v1, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq$3;

    invoke-direct {v1, p0, p1, v0}, Lcom/bytedance/sdk/openadsdk/ay/kgy/uq$3;-><init>(Lcom/bytedance/sdk/openadsdk/ay/kgy/uq;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method
