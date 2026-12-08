.class public Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct$kgy;
    }
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private final ct:Landroid/app/Activity;

.field kgy:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

.field private noq:Z

.field private final rz:Ljava/lang/String;

.field private final uq:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Landroid/content/Context;Landroid/app/Activity;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 39
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->rz:Ljava/lang/String;

    .line 40
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->uq:Landroid/content/Context;

    .line 41
    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->ct:Landroid/app/Activity;

    return-void
.end method

.method private rz()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->any()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 54
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->uq:Landroid/content/Context;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->rz:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/uq;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->kgy:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    .line 56
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->kgy:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    if-nez v0, :cond_1

    .line 57
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->ct:Landroid/app/Activity;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->rz:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/uq;->kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->kgy:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    :cond_1
    return-void
.end method


# virtual methods
.method public ahm()Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->kgy:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    return-object v0
.end method

.method public kgy()V
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->noq:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 48
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->noq:Z

    .line 49
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->rz()V

    return-void
.end method

.method public kgy(Landroid/view/View;FFFFLandroid/util/SparseArray;IIILcom/bytedance/sdk/openadsdk/component/reward/kgy/ct$kgy;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "FFFF",
            "Landroid/util/SparseArray<",
            "Lcom/bytedance/sdk/openadsdk/core/ahm/rz$kgy;",
            ">;III",
            "Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct$kgy;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p10

    .line 66
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct;->kgy:Lcom/bytedance/sdk/openadsdk/gm/kgy/kgy/rz;

    if-eqz v1, :cond_4

    .line 68
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 69
    sget p2, Lcom/bytedance/sdk/openadsdk/utils/xh;->yo:I

    const/4 p3, 0x0

    if-ne p1, p2, :cond_0

    .line 70
    const-string p1, "click_play_star_level"

    invoke-interface {v0, p1, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct$kgy;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    .line 71
    :cond_0
    sget p2, Lcom/bytedance/sdk/openadsdk/utils/xh;->noq:I

    if-ne p1, p2, :cond_1

    .line 72
    const-string p1, "click_play_star_nums"

    invoke-interface {v0, p1, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct$kgy;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    .line 73
    :cond_1
    sget p2, Lcom/bytedance/sdk/openadsdk/utils/xh;->ct:I

    if-ne p1, p2, :cond_2

    .line 74
    const-string p1, "click_play_source"

    invoke-interface {v0, p1, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct$kgy;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    .line 75
    :cond_2
    sget p2, Lcom/bytedance/sdk/openadsdk/utils/xh;->uq:I

    if-ne p1, p2, :cond_3

    .line 76
    const-string p1, "click_play_logo"

    invoke-interface {v0, p1, p3}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct$kgy;->kgy(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_3
    return-void

    :cond_4
    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    .line 79
    invoke-interface/range {v0 .. v9}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ct$kgy;->kgy(Landroid/view/View;FFFFLandroid/util/SparseArray;III)V

    return-void
.end method
