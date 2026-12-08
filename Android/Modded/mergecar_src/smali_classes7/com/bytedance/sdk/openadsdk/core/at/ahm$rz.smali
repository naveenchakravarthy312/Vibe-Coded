.class Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/noq/dg;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/at/ahm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "rz"
.end annotation


# instance fields
.field private final ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm;

.field private final kgy:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field private final rz:I

.field private final uq:I


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/at/ahm;II)V
    .locals 1

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->kgy:Ljava/lang/ref/WeakReference;

    .line 119
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm;

    .line 120
    iput p3, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->rz:I

    .line 121
    iput p4, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->uq:I

    return-void
.end method


# virtual methods
.method public kgy(ILjava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/noq/nu;)V
    .locals 9

    .line 127
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->kgy:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 131
    :cond_0
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/nu;->ahm()Ljava/lang/Object;

    move-result-object v1

    .line 132
    instance-of v2, v1, Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_1

    .line 133
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz$1;

    const-string v2, "load_draw_img"

    invoke-direct {p1, p0, v2, v1, v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;Ljava/lang/String;Ljava/lang/Object;Landroid/widget/ImageView;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    return-void

    .line 145
    :cond_1
    instance-of v2, v1, [B

    if-eqz v2, :cond_5

    .line 146
    invoke-interface {p1}, Lcom/bytedance/sdk/component/noq/nu;->ct()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 148
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-gt p1, v2, :cond_2

    .line 149
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm;

    check-cast v1, [B

    check-cast v1, [B

    invoke-static {p1, v1, v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/ahm;[BLandroid/widget/ImageView;)V

    return-void

    .line 151
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm;

    check-cast v1, [B

    check-cast v1, [B

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->rz:I

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->uq:I

    invoke-static {p1, v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/ahm;Landroid/widget/ImageView;[BII)V

    return-void

    .line 153
    :cond_3
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm;

    move-object v2, v1

    check-cast v2, [B

    check-cast v2, [B

    invoke-virtual {p1, v2}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy([B)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 154
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/ahm;

    check-cast v1, [B

    check-cast v1, [B

    iget v2, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->rz:I

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->uq:I

    invoke-static {p1, v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/core/at/ahm;Landroid/widget/ImageView;[BII)V

    return-void

    .line 157
    :cond_4
    new-instance v2, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm/ahm;

    iget v3, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->rz:I

    iget v4, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->uq:I

    invoke-virtual {v0}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v5

    sget-object v6, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iget v7, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->rz:I

    iget v8, p0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;->uq:I

    invoke-direct/range {v2 .. v8}, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm/ahm;-><init>(IILandroid/widget/ImageView$ScaleType;Landroid/graphics/Bitmap$Config;II)V

    .line 159
    new-instance p1, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Lcom/bytedance/sdk/component/noq/ahm/rz/ct$kgy;

    invoke-direct {v4}, Lcom/bytedance/sdk/component/noq/ahm/rz/ct$kgy;-><init>()V

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/ra/uq;->ahm()Z

    move-result v5

    invoke-virtual {v4, v5}, Lcom/bytedance/sdk/component/noq/ahm/rz/ct$kgy;->kgy(Z)Lcom/bytedance/sdk/component/noq/ahm/rz/ct$kgy;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bytedance/sdk/component/noq/ahm/rz/ct$kgy;->kgy()Lcom/bytedance/sdk/component/noq/ahm/rz/ct;

    move-result-object v4

    invoke-direct {p1, v3, v4}, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/noq/twf;)V

    .line 160
    check-cast v1, [B

    check-cast v1, [B

    invoke-virtual {v2, v1, p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm/ahm;->kgy([BLcom/bytedance/sdk/component/noq/ahm/rz/noq;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 162
    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz$2;

    const-string v2, "load_static_img"

    invoke-direct {v1, p0, v2, v0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    return-void

    .line 170
    :cond_5
    instance-of p1, v1, Landroid/graphics/Bitmap;

    if-eqz p1, :cond_6

    .line 171
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz$3;

    const-string v2, "ug_load_bitmap"

    invoke-direct {p1, p0, v2, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;Ljava/lang/String;Landroid/widget/ImageView;Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 178
    const-string v0, "VOAegAC/bNST"

    const/16 v1, 0xb2

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+yqQDQ=="

    const-string v3, "cuMskgaQZsaET8Vtnh62IV/rP9EqsWjAhWbYXIgUsgRS/TmQDbl77o1a2w=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 179
    const-string v0, "ImageLoaderProvider"

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
