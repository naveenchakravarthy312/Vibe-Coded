.class public Lcom/bytedance/sdk/openadsdk/core/at/ahm;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ugeno/ahm;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/at/ahm$kgy;,
        Lcom/bytedance/sdk/openadsdk/core/at/ahm$ahm;,
        Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ahm(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 4

    .line 52
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    if-eqz p0, :cond_0

    .line 54
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-ne v0, v1, :cond_0

    .line 56
    :try_start_0
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 57
    const-string v0, "XuA+gBG5WsiGXsBcnhSCIU/jLIU="

    const/16 v1, 0x39

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+yqQDQ=="

    const-string v3, "cuMskgaQZsaET8Vtnh62IV/rPw=="

    invoke-static {p0, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 58
    const-string v0, "ImageLoaderProvider"

    const-string v1, "copy hardware bitmap fail"

    invoke-static {v0, v1, p0}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    :cond_0
    return-object p0
.end method

.method private static ahm(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 66
    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_1

    .line 67
    move-object v0, p1

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 68
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->ahm(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eq v1, v0, :cond_1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 70
    :cond_0
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/widget/ImageView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {p1, p0, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    :cond_1
    return-object p1
.end method

.method private ahm([B)Landroid/graphics/drawable/Drawable;
    .locals 10

    .line 281
    const-string v0, "V+EskSKyYMqBXt5SgjWyKUzvL5kGnnDhiUbS"

    const-string v1, "cuMskgaQZsaET8Vtnh62IV/rPw=="

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+yqQDQ=="

    const/16 v3, 0x12c

    const/4 v4, 0x0

    .line 283
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v5

    const-string v6, "UGEN_GIF_CACHE"

    const-string v7, "TT_UGEN_GIF_FILE"

    invoke-static {v5, v6, v7}, Lcom/bytedance/sdk/component/utils/yo;->kgy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 284
    invoke-static {v5}, Lcom/safedk/android/internal/partials/PangleFilesBridge;->fileOutputStreamCtor(Ljava/io/File;)Ljava/io/FileOutputStream;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 285
    :try_start_1
    array-length v7, p1

    const/4 v8, 0x0

    invoke-virtual {v6, p1, v8, v7}, Ljava/io/FileOutputStream;->write([BII)V

    .line 286
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1c

    if-lt v7, v9, :cond_0

    .line 287
    invoke-static {v5}, Landroid/graphics/ImageDecoder;->createSource(Ljava/io/File;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    .line 288
    invoke-static {p1}, Landroid/graphics/ImageDecoder;->decodeDrawable(Landroid/graphics/ImageDecoder$Source;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 298
    :try_start_2
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object p1

    :catchall_0
    move-exception v4

    .line 300
    invoke-static {v4, v2, v1, v0, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object p1

    .line 290
    :cond_0
    :try_start_3
    array-length v5, p1

    invoke-static {p1, v8, v5}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 291
    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-direct {v5, v7, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 298
    :try_start_4
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    return-object v5

    :catchall_1
    move-exception p1

    .line 300
    invoke-static {p1, v2, v1, v0, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v5

    :catchall_2
    move-exception p1

    goto :goto_0

    :catchall_3
    move-exception p1

    move-object v6, v4

    :goto_0
    const/16 v5, 0x125

    .line 293
    :try_start_5
    invoke-static {p1, v2, v1, v0, v5}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 294
    const-string v5, "ImageLoaderProvider"

    const-string v7, "GifView  getSourceByFile fail : "

    invoke-static {v5, v7, p1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    if-eqz v6, :cond_1

    .line 298
    :try_start_6
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_1

    :catchall_4
    move-exception p1

    .line 300
    invoke-static {p1, v2, v1, v0, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_1
    :goto_1
    return-object v4

    :catchall_5
    move-exception p1

    if-eqz v6, :cond_2

    .line 298
    :try_start_7
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    goto :goto_2

    :catchall_6
    move-exception v4

    .line 300
    invoke-static {v4, v2, v1, v0, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 301
    :cond_2
    :goto_2
    throw p1
.end method

.method private static ahm(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 77
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->ahm(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private ahm(Landroid/widget/ImageView;[BII)V
    .locals 7

    .line 218
    new-instance v0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm/ahm;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    move v5, p3

    move v6, p4

    move v1, p3

    move v2, p4

    invoke-direct/range {v0 .. v6}, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm/ahm;-><init>(IILandroid/widget/ImageView$ScaleType;Landroid/graphics/Bitmap$Config;II)V

    .line 219
    new-instance p3, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p4

    new-instance v1, Lcom/bytedance/sdk/component/noq/ahm/rz/ct$kgy;

    invoke-direct {v1}, Lcom/bytedance/sdk/component/noq/ahm/rz/ct$kgy;-><init>()V

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/ra/uq;->ahm()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/component/noq/ahm/rz/ct$kgy;->kgy(Z)Lcom/bytedance/sdk/component/noq/ahm/rz/ct$kgy;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/noq/ahm/rz/ct$kgy;->kgy()Lcom/bytedance/sdk/component/noq/ahm/rz/ct;

    move-result-object v1

    invoke-direct {p3, p4, v1}, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/noq/twf;)V

    .line 220
    invoke-virtual {v0, p2, p3}, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm/ahm;->kgy([BLcom/bytedance/sdk/component/noq/ahm/rz/noq;)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 222
    new-instance p3, Lcom/bytedance/sdk/openadsdk/core/at/ahm$2;

    const-string p4, "loadStaticImage"

    invoke-direct {p3, p0, p4, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/at/ahm$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm;Ljava/lang/String;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method static synthetic kgy(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 45
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->ahm(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/at/ahm;[B)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->ahm([B)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic kgy(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 45
    invoke-static {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->ahm(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic kgy(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 45
    invoke-static {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->rz(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private kgy(Landroid/widget/ImageView;[BII)V
    .locals 3

    .line 191
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 192
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_1

    .line 193
    invoke-static {v0}, Landroid/graphics/ImageDecoder;->createSource(Ljava/nio/ByteBuffer;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p2

    .line 195
    :try_start_0
    invoke-static {p2}, Landroid/graphics/ImageDecoder;->decodeDrawable(Landroid/graphics/ImageDecoder$Source;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 197
    new-instance p3, Lcom/bytedance/sdk/openadsdk/core/at/ahm$1;

    const-string p4, "loadAnimatedDrawable"

    invoke-direct {p3, p0, p4, p2, p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView;)V

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 207
    const-string p2, "V+EskSKyYMqBXtJZqAOhP1rsIZA="

    const/16 p3, 0xcf

    const-string p4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+yqQDQ=="

    const-string v0, "cuMskgaQZsaET8Vtnh62IV/rPw=="

    invoke-static {p1, p4, v0, p2, p3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 208
    const-string p2, "ImageLoaderProvider"

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 211
    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->ahm(Landroid/widget/ImageView;[BII)V

    return-void
.end method

.method private kgy(Lcom/bytedance/adsdk/ugeno/core/nu;Lcom/bytedance/sdk/component/noq/ra;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 369
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ugeno/core/nu;->ahm()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 371
    const-string v0, "image_info"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 372
    instance-of v1, v0, Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 373
    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 374
    invoke-interface {p2, p3}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    .line 376
    :cond_0
    const-string p3, "cache_dir"

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 377
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 378
    invoke-interface {p2, p1}, Lcom/bytedance/sdk/component/noq/ra;->ahm(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    :cond_1
    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/at/ahm;Landroid/widget/ImageView;[BII)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy(Landroid/widget/ImageView;[BII)V

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/at/ahm;[BLandroid/widget/ImageView;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy([BLandroid/widget/ImageView;)V

    return-void
.end method

.method private kgy([BLandroid/widget/ImageView;)V
    .locals 3

    .line 235
    :try_start_0
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$3;

    invoke-direct {v0, p0, p2}, Lcom/bytedance/sdk/openadsdk/core/at/ahm$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm;Landroid/widget/ImageView;)V

    invoke-direct {p0, p1, v0}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy([BLcom/bytedance/sdk/openadsdk/core/at/ahm$kgy;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 251
    const-string p2, "V+EskSKyYMqBXt5SgjWyKUzvL5kGmmbVoXr+Dtw="

    const/16 v0, 0xfb

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V+yqQDQ=="

    const-string v2, "cuMskgaQZsaET8Vtnh62IV/rPw=="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 252
    const-string p2, "ImageLoaderProvider"

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private kgy([BLcom/bytedance/sdk/openadsdk/core/at/ahm$kgy;)V
    .locals 2

    .line 257
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/at/ahm$4;

    const-string v1, "pag_animation_drawable"

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/at/ahm$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/at/ahm;Ljava/lang/String;[BLcom/bytedance/sdk/openadsdk/core/at/ahm$kgy;)V

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/mw;->rz(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static rz(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 81
    invoke-static {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->ahm(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method public ahm(Lcom/bytedance/adsdk/ugeno/core/nu;Ljava/lang/String;Lcom/bytedance/adsdk/ugeno/ahm$kgy;)V
    .locals 2

    .line 319
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/ra/uq;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v0

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object v0

    .line 320
    invoke-direct {p0, p1, v0, p2}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy(Lcom/bytedance/adsdk/ugeno/core/nu;Lcom/bytedance/sdk/component/noq/ra;Ljava/lang/String;)V

    .line 321
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/at/ahm$ahm;

    invoke-direct {p1, p3}, Lcom/bytedance/sdk/openadsdk/core/at/ahm$ahm;-><init>(Lcom/bytedance/adsdk/ugeno/ahm$kgy;)V

    const/4 p2, 0x4

    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/dg;I)Lcom/bytedance/sdk/component/noq/gf;

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/core/nu;Ljava/lang/String;Landroid/widget/ImageView;IILcom/bytedance/adsdk/ugeno/ahm$kgy;)V
    .locals 1

    .line 105
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/at/ct;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 106
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/ra/uq;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p6

    const/4 v0, 0x1

    invoke-interface {p6, v0}, Lcom/bytedance/sdk/component/noq/ra;->rz(I)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p6

    .line 107
    invoke-direct {p0, p1, p6, p2}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->kgy(Lcom/bytedance/adsdk/ugeno/core/nu;Lcom/bytedance/sdk/component/noq/ra;Ljava/lang/String;)V

    .line 108
    new-instance p1, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;

    invoke-direct {p1, p3, p0, p4, p5}, Lcom/bytedance/sdk/openadsdk/core/at/ahm$rz;-><init>(Landroid/widget/ImageView;Lcom/bytedance/sdk/openadsdk/core/at/ahm;II)V

    const/4 p2, 0x4

    invoke-interface {p6, p1, p2}, Lcom/bytedance/sdk/component/noq/ra;->kgy(Lcom/bytedance/sdk/component/noq/dg;I)Lcom/bytedance/sdk/component/noq/gf;

    return-void
.end method

.method public kgy(Lcom/bytedance/adsdk/ugeno/core/nu;Ljava/lang/String;Lcom/bytedance/adsdk/ugeno/ahm$kgy;)V
    .locals 0

    .line 308
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/at/ct;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 309
    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/at/ahm;->ahm(Lcom/bytedance/adsdk/ugeno/core/nu;Ljava/lang/String;Lcom/bytedance/adsdk/ugeno/ahm$kgy;)V

    return-void
.end method

.method public kgy([B)Z
    .locals 1

    const/4 v0, 0x0

    .line 269
    invoke-static {p1, v0}, Lcom/bytedance/sdk/component/utils/nu;->kgy([BI)Z

    move-result p1

    return p1
.end method
