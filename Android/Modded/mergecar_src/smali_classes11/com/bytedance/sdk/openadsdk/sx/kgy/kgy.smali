.class public Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$kgy;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/component/noq/nu;)I
    .locals 1

    .line 121
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/nu;->uq()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 124
    const-string v0, "image_size"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 126
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    .line 127
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method protected kgy(ILjava/lang/String;Ljava/lang/Throwable;Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$kgy;)V
    .locals 0

    if-eqz p4, :cond_0

    .line 142
    invoke-interface {p4, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$kgy;->kgy(ILjava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method protected kgy(Lcom/bytedance/sdk/component/noq/nu;Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$kgy;)V
    .locals 4

    if-eqz p2, :cond_4

    .line 95
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/nu;->ahm()Ljava/lang/Object;

    move-result-object v0

    .line 97
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/noq/nu;)I

    move-result v1

    .line 98
    instance-of v2, v0, Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_0

    .line 99
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/nu;->kgy()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-direct {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;-><init>(Landroid/graphics/drawable/Drawable;I)V

    invoke-interface {p2, p1, v2}, Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$kgy;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;)V

    return-void

    .line 100
    :cond_0
    instance-of v2, v0, [B

    if-eqz v2, :cond_1

    .line 101
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/nu;->kgy()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;

    check-cast v0, [B

    check-cast v0, [B

    invoke-direct {v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;-><init>([BI)V

    invoke-interface {p2, p1, v2}, Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$kgy;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;)V

    return-void

    .line 102
    :cond_1
    instance-of v2, v0, Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    .line 104
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/nu;->rz()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2

    .line 105
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/nu;->rz()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/graphics/Bitmap;

    .line 107
    :cond_2
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/nu;->kgy()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-direct {v2, v0, v3, v1}, Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;I)V

    invoke-interface {p2, p1, v2}, Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$kgy;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/sx/kgy/ahm;)V

    return-void

    :cond_3
    const/4 p1, 0x0

    .line 110
    const-string v0, "not bitmap or gif result!"

    invoke-interface {p2, p1, v0, v3}, Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$kgy;->kgy(ILjava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/sx/kgy;Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$kgy;IILandroid/widget/ImageView$ScaleType;Ljava/lang/String;ILcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 2

    .line 46
    iget-object v0, p1, Lcom/bytedance/sdk/openadsdk/sx/kgy;->kgy:Ljava/lang/String;

    .line 47
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ra/uq;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v0

    iget-object v1, p1, Lcom/bytedance/sdk/openadsdk/sx/kgy;->ahm:Ljava/lang/String;

    .line 48
    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v0

    .line 49
    invoke-interface {v0, p3}, Lcom/bytedance/sdk/component/noq/ra;->kgy(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p3

    .line 50
    invoke-interface {p3, p4}, Lcom/bytedance/sdk/component/noq/ra;->ahm(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p3

    .line 51
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p4

    invoke-static {p4}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->noq(Landroid/content/Context;)I

    move-result p4

    invoke-interface {p3, p4}, Lcom/bytedance/sdk/component/noq/ra;->ct(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p3

    .line 52
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p4

    invoke-static {p4}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->uq(Landroid/content/Context;)I

    move-result p4

    invoke-interface {p3, p4}, Lcom/bytedance/sdk/component/noq/ra;->uq(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p3

    .line 53
    invoke-interface {p3, p6}, Lcom/bytedance/sdk/component/noq/ra;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p3

    .line 54
    invoke-interface {p3, p5}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Landroid/widget/ImageView$ScaleType;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p3

    .line 55
    invoke-static {p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    const/4 p5, 0x1

    xor-int/2addr p4, p5

    invoke-interface {p3, p4}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Z)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p3

    if-lez p7, :cond_0

    .line 56
    sget p4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p6, 0x1a

    if-lt p4, p6, :cond_0

    const/4 p4, 0x2

    .line 57
    invoke-interface {p3, p4}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p4

    new-instance p5, Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$1;

    invoke-direct {p5, p0, p7}, Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$1;-><init>(Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy;I)V

    .line 58
    invoke-interface {p4, p5}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/fi;)Lcom/bytedance/sdk/component/noq/ra;

    goto :goto_0

    .line 68
    :cond_0
    invoke-interface {p3, p5}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    .line 70
    :goto_0
    new-instance p4, Lcom/bytedance/sdk/openadsdk/ra/ahm;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/sx/kgy;->kgy:Ljava/lang/String;

    new-instance p5, Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$2;

    invoke-direct {p5, p0, p2}, Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$2;-><init>(Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy;Lcom/bytedance/sdk/openadsdk/sx/kgy/kgy$kgy;)V

    invoke-direct {p4, p8, p1, p5}, Lcom/bytedance/sdk/openadsdk/ra/ahm;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Lcom/bytedance/sdk/component/noq/dg;)V

    invoke-interface {p3, p4}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/dg;)Lcom/bytedance/sdk/component/noq/gf;

    return-void
.end method
