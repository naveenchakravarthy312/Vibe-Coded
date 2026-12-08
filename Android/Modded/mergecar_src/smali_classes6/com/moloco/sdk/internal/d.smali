.class public final Lcom/moloco/sdk/internal/d;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moloco/sdk/internal/d$a;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAggregatedOptions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AggregatedOptions.kt\ncom/moloco/sdk/internal/AggregatedOptionsKt\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,830:1\n155#2:831\n155#2:833\n1#3:832\n*S KotlinDebug\n*F\n+ 1 AggregatedOptions.kt\ncom/moloco/sdk/internal/AggregatedOptionsKt\n*L\n223#1:831\n371#1:833\n*E\n"
.end annotation


# static fields
.field public static final a:Lkotlin/Lazy;

.field public static final b:J

.field public static final c:J

.field public static final d:I = 0x1e

.field public static final e:J

.field public static final f:F = 0.6f

.field public static final g:F = 0.45f

.field public static final h:F = 0.4f


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    sput-object v0, Lcom/moloco/sdk/internal/d;->a:Lkotlin/Lazy;

    .line 40
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v0

    sput-wide v0, Lcom/moloco/sdk/internal/d;->b:J

    .line 41
    invoke-static {}, Lcom/moloco/sdk/internal/v;->a()J

    move-result-wide v0

    sput-wide v0, Lcom/moloco/sdk/internal/d;->c:J

    const/16 v0, 0x1e

    int-to-float v0, v0

    .line 505
    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    invoke-static {v0}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 506
    invoke-static {v1, v0}, Landroidx/compose/ui/unit/DpKt;->DpSize-YgX7TsA(FF)J

    move-result-wide v0

    sput-wide v0, Lcom/moloco/sdk/internal/d;->e:J

    return-void
.end method

.method public static final a(ILjava/lang/Integer;Lcom/moloco/sdk/internal/ortb/model/C;Lcom/moloco/sdk/internal/ortb/model/G;ZLcom/moloco/sdk/internal/ortb/model/i;ZLkotlin/jvm/functions/Function5;Lkotlin/jvm/functions/Function5;Lkotlin/jvm/functions/Function5;IILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Landroid/content/Context;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/ad/i;)Landroid/view/View;
    .locals 26

    move-object/from16 v0, p18

    move-object/from16 v1, p19

    const-string v2, "context"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "adViewModel"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 328
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    move/from16 v3, p0

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v8, v3

    if-eqz p1, :cond_0

    .line 331
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Number;->intValue()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v2, v3

    goto :goto_0

    .line 332
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/moloco/sdk/R$dimen;->moloco_banner_mute_button_size:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    :goto_0
    move v6, v2

    .line 334
    new-instance v4, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;

    move/from16 v10, p4

    move/from16 v5, p10

    move/from16 v7, p11

    move-object/from16 v9, p12

    invoke-direct/range {v4 .. v10}, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;-><init>(IIIILjava/lang/Integer;Z)V

    if-eqz p2, :cond_1

    .line 335
    new-instance v2, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda7;

    move-object/from16 v3, p13

    move-object/from16 v5, p14

    move-object/from16 v6, p15

    invoke-direct {v2, v3, v5, v6}, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    goto :goto_1

    .line 372
    :cond_1
    sget-object v2, Lcom/moloco/sdk/internal/d$j;->a:Lcom/moloco/sdk/internal/d$j;

    :goto_1
    move-object v12, v2

    if-eqz p3, :cond_2

    .line 373
    new-instance v2, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda8;

    move-object/from16 v3, p16

    move-object/from16 v5, p17

    invoke-direct {v2, v3, v5}, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;)V

    goto :goto_2

    .line 425
    :cond_2
    sget-object v2, Lcom/moloco/sdk/internal/d$k;->a:Lcom/moloco/sdk/internal/d$k;

    :goto_2
    move-object v14, v2

    if-eqz p4, :cond_3

    goto :goto_3

    :cond_3
    if-eqz p5, :cond_4

    .line 430
    invoke-static/range {p5 .. p5}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/i;)Lkotlin/jvm/functions/Function5;

    move-result-object v2

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v2, 0x0

    :goto_4
    move-object v15, v2

    .line 431
    invoke-static/range {p6 .. p6}, Lcom/moloco/sdk/internal/p;->a(Z)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/p;

    move-result-object v16

    xor-int/lit8 v18, p4, 0x1

    const/16 v24, 0xd11

    const/16 v25, 0x0

    const/4 v9, 0x0

    const/high16 v10, -0x1000000

    const/4 v13, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, p7

    move-object/from16 v22, p8

    move-object/from16 v23, p9

    move-object v11, v4

    .line 432
    invoke-static/range {v9 .. v25}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/y;->a(Landroidx/lifecycle/Lifecycle;ILkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function5;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/p;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/S;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/r;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function5;Lkotlin/jvm/functions/Function5;Lkotlin/jvm/functions/Function5;ILjava/lang/Object;)Lkotlin/jvm/functions/Function2;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;)Landroidx/compose/ui/Alignment;
    .locals 2

    const-string v0, "horizontalAlignment"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "verticalAlignment"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 246
    sget-object v0, Lcom/moloco/sdk/internal/ortb/model/H;->b:Lcom/moloco/sdk/internal/ortb/model/H;

    if-ne p1, v0, :cond_1

    sget-object v1, Lcom/moloco/sdk/internal/ortb/model/w;->b:Lcom/moloco/sdk/internal/ortb/model/w;

    if-eq p0, v1, :cond_0

    sget-object v1, Lcom/moloco/sdk/internal/ortb/model/w;->e:Lcom/moloco/sdk/internal/ortb/model/w;

    if-ne p0, v1, :cond_1

    :cond_0
    sget-object p0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/Alignment$Companion;->getTopStart()Landroidx/compose/ui/Alignment;

    move-result-object p0

    return-object p0

    :cond_1
    if-ne p1, v0, :cond_2

    .line 247
    sget-object v1, Lcom/moloco/sdk/internal/ortb/model/w;->c:Lcom/moloco/sdk/internal/ortb/model/w;

    if-ne p0, v1, :cond_2

    sget-object p0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/Alignment$Companion;->getTopCenter()Landroidx/compose/ui/Alignment;

    move-result-object p0

    return-object p0

    :cond_2
    if-ne p1, v0, :cond_4

    .line 248
    sget-object v0, Lcom/moloco/sdk/internal/ortb/model/w;->d:Lcom/moloco/sdk/internal/ortb/model/w;

    if-eq p0, v0, :cond_3

    sget-object v0, Lcom/moloco/sdk/internal/ortb/model/w;->f:Lcom/moloco/sdk/internal/ortb/model/w;

    if-ne p0, v0, :cond_4

    :cond_3
    sget-object p0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/Alignment$Companion;->getTopEnd()Landroidx/compose/ui/Alignment;

    move-result-object p0

    return-object p0

    .line 249
    :cond_4
    sget-object v0, Lcom/moloco/sdk/internal/ortb/model/H;->c:Lcom/moloco/sdk/internal/ortb/model/H;

    if-ne p1, v0, :cond_6

    sget-object v1, Lcom/moloco/sdk/internal/ortb/model/w;->b:Lcom/moloco/sdk/internal/ortb/model/w;

    if-eq p0, v1, :cond_5

    sget-object v1, Lcom/moloco/sdk/internal/ortb/model/w;->e:Lcom/moloco/sdk/internal/ortb/model/w;

    if-ne p0, v1, :cond_6

    :cond_5
    sget-object p0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/Alignment$Companion;->getCenterStart()Landroidx/compose/ui/Alignment;

    move-result-object p0

    return-object p0

    :cond_6
    if-ne p1, v0, :cond_7

    .line 250
    sget-object v1, Lcom/moloco/sdk/internal/ortb/model/w;->c:Lcom/moloco/sdk/internal/ortb/model/w;

    if-ne p0, v1, :cond_7

    sget-object p0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/Alignment$Companion;->getCenter()Landroidx/compose/ui/Alignment;

    move-result-object p0

    return-object p0

    :cond_7
    if-ne p1, v0, :cond_9

    .line 251
    sget-object v0, Lcom/moloco/sdk/internal/ortb/model/w;->d:Lcom/moloco/sdk/internal/ortb/model/w;

    if-eq p0, v0, :cond_8

    sget-object v0, Lcom/moloco/sdk/internal/ortb/model/w;->f:Lcom/moloco/sdk/internal/ortb/model/w;

    if-ne p0, v0, :cond_9

    :cond_8
    sget-object p0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/Alignment$Companion;->getCenterEnd()Landroidx/compose/ui/Alignment;

    move-result-object p0

    return-object p0

    .line 252
    :cond_9
    sget-object v0, Lcom/moloco/sdk/internal/ortb/model/H;->d:Lcom/moloco/sdk/internal/ortb/model/H;

    if-ne p1, v0, :cond_b

    sget-object v1, Lcom/moloco/sdk/internal/ortb/model/w;->b:Lcom/moloco/sdk/internal/ortb/model/w;

    if-eq p0, v1, :cond_a

    sget-object v1, Lcom/moloco/sdk/internal/ortb/model/w;->e:Lcom/moloco/sdk/internal/ortb/model/w;

    if-ne p0, v1, :cond_b

    :cond_a
    sget-object p0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/Alignment$Companion;->getBottomStart()Landroidx/compose/ui/Alignment;

    move-result-object p0

    return-object p0

    :cond_b
    if-ne p1, v0, :cond_c

    .line 253
    sget-object v1, Lcom/moloco/sdk/internal/ortb/model/w;->c:Lcom/moloco/sdk/internal/ortb/model/w;

    if-ne p0, v1, :cond_c

    sget-object p0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/Alignment$Companion;->getBottomCenter()Landroidx/compose/ui/Alignment;

    move-result-object p0

    return-object p0

    :cond_c
    if-ne p1, v0, :cond_e

    .line 254
    sget-object p1, Lcom/moloco/sdk/internal/ortb/model/w;->d:Lcom/moloco/sdk/internal/ortb/model/w;

    if-eq p0, p1, :cond_d

    sget-object p1, Lcom/moloco/sdk/internal/ortb/model/w;->f:Lcom/moloco/sdk/internal/ortb/model/w;

    if-ne p0, p1, :cond_e

    :cond_d
    sget-object p0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/Alignment$Companion;->getBottomEnd()Landroidx/compose/ui/Alignment;

    move-result-object p0

    return-object p0

    .line 255
    :cond_e
    sget-object p0, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {p0}, Landroidx/compose/ui/Alignment$Companion;->getTopStart()Landroidx/compose/ui/Alignment;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/i;Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/StateFlow;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)Lcom/moloco/sdk/internal/s;
    .locals 11

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ctaAvailable"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "currentAdPart"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onButtonRendered"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onCTA"

    move-object/from16 v4, p5

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 321
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/i;->f()Lcom/moloco/sdk/internal/ortb/model/w;

    move-result-object v0

    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/i;->n()Lcom/moloco/sdk/internal/ortb/model/H;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;)I

    move-result v5

    .line 322
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/i;->j()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 323
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/i;->l()Ljava/lang/String;

    move-result-object v7

    .line 324
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/i;->d()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 325
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/i;->b()Landroidx/compose/ui/graphics/Color;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/moloco/sdk/internal/v;->a()J

    move-result-wide v0

    :goto_0
    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 326
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/i;->h()Ljava/lang/String;

    move-result-object v10

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    .line 327
    invoke-static/range {v1 .. v10}, Lcom/moloco/sdk/internal/v;->a(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/StateFlow;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;ILjava/lang/Integer;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Lkotlin/jvm/functions/Function1;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/moloco/sdk/internal/s;

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/B;Z)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;
    .locals 11

    .line 217
    new-instance v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;

    .line 218
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->g()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/F;->f()I

    move-result v1

    .line 222
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->g()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v2

    .line 223
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->m()Lcom/moloco/sdk/internal/ortb/model/n;

    move-result-object v3

    .line 224
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->i()Lcom/moloco/sdk/internal/ortb/model/k;

    move-result-object v4

    .line 225
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->o()Lcom/moloco/sdk/internal/ortb/model/x;

    move-result-object v5

    .line 226
    invoke-static {p1, v2, v3, v4, v5}, Lcom/moloco/sdk/internal/d;->a(ZLcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/n;Lcom/moloco/sdk/internal/ortb/model/k;Lcom/moloco/sdk/internal/ortb/model/x;)Lkotlin/jvm/functions/Function2;

    move-result-object v2

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 227
    invoke-static {v3, v4, v2, v5, v6}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/webview/b;->a(JLkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlin/jvm/functions/Function10;

    move-result-object v2

    .line 236
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->m()Lcom/moloco/sdk/internal/ortb/model/n;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/n;->c()Lcom/moloco/sdk/internal/ortb/model/t;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/t;->a()Lkotlin/UInt;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lkotlin/UInt;->unbox-impl()I

    move-result v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 237
    :goto_0
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->g()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {v4, p1, v6, v5, v6}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;ILjava/lang/Object;)Lkotlin/jvm/functions/Function2;

    move-result-object v4

    .line 238
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->a()Lcom/moloco/sdk/internal/ortb/model/a;

    move-result-object v6

    .line 239
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->c()Lcom/moloco/sdk/internal/ortb/model/b;

    move-result-object v7

    const/16 v9, 0x90

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    .line 240
    invoke-direct/range {v0 .. v10}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;-><init>(ILkotlin/jvm/functions/Function10;ILkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function5;Lcom/moloco/sdk/internal/ortb/model/a;Lcom/moloco/sdk/internal/ortb/model/b;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public static final a()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 1

    .line 7
    invoke-static {}, Lcom/moloco/sdk/internal/d;->f()Lcom/moloco/sdk/internal/ortb/model/B;

    move-result-object v0

    invoke-static {v0}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/B;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object v0

    return-object v0
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/B;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2
    invoke-static {p0, v0}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/B;Z)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;

    move-result-object v1

    .line 4
    new-instance v2, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    const/4 v3, 0x0

    const/4 v4, 0x2

    .line 5
    invoke-static {p0, v0, v3, v4, v3}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/B;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;ILjava/lang/Object;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;

    move-result-object p0

    .line 6
    invoke-direct {v2, p0, v1, v1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;-><init>(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;)V

    return-object v2
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/B;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adaptiveBlurConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 10
    invoke-static {p0, v0}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/B;Z)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;

    move-result-object v1

    .line 12
    new-instance v2, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    .line 13
    invoke-static {p0, v0, p1}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/B;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;

    move-result-object p0

    .line 14
    invoke-direct {v2, p0, v1, v1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;-><init>(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;)V

    return-object v2
.end method

.method public static synthetic a(Lcom/moloco/sdk/internal/ortb/model/B;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;ILjava/lang/Object;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 7

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 8
    new-instance v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;-><init>(ZFIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object p1, v0

    .line 9
    :cond_0
    invoke-static {p0, p1}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/B;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/e;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 2

    if-eqz p0, :cond_0

    .line 256
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/e;->i()Lcom/moloco/sdk/internal/ortb/model/f;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/f;->g()Lcom/moloco/sdk/internal/ortb/model/B;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_3

    .line 257
    invoke-static {p0}, Lcom/moloco/sdk/internal/ortb/model/h;->d(Lcom/moloco/sdk/internal/ortb/model/e;)Z

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_3

    if-eqz v0, :cond_2

    .line 258
    invoke-static {v0}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/B;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    return-object p0

    .line 259
    :cond_2
    :goto_1
    invoke-static {}, Lcom/moloco/sdk/internal/d;->b()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object p0

    return-object p0

    :cond_3
    if-eqz v0, :cond_5

    .line 261
    invoke-static {v0}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/B;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object p0

    if-nez p0, :cond_4

    goto :goto_2

    :cond_4
    return-object p0

    .line 262
    :cond_5
    :goto_2
    invoke-static {}, Lcom/moloco/sdk/internal/d;->a()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 1

    const-string v0, "adaptiveBlurConfig"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-static {}, Lcom/moloco/sdk/internal/d;->f()Lcom/moloco/sdk/internal/ortb/model/B;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/B;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;ILjava/lang/Object;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 7

    and-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_0

    .line 15
    new-instance v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;-><init>(ZFIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object p0, v0

    .line 16
    :cond_0
    invoke-static {p0}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/k;Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/e;
    .locals 19

    const-string v0, "context"

    move-object/from16 v2, p2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    move-object/from16 v3, p3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClick"

    move-object/from16 v4, p4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onButtonRendered"

    move-object/from16 v5, p5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onTimerFinish"

    move-object/from16 v6, p6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 281
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 282
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->d()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-int v1, v1

    .line 284
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->j()Lcom/moloco/sdk/internal/ortb/model/w;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->n()Lcom/moloco/sdk/internal/ortb/model/H;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;)I

    move-result v9

    .line 285
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->l()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v0

    float-to-int v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 286
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->h()J

    move-result-wide v7

    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 287
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 288
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->d()I

    move-result v0

    int-to-float v0, v0

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    .line 290
    sget v0, Lcom/moloco/sdk/R$drawable;->moloco_skip:I

    int-to-float v1, v1

    const v7, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v7

    float-to-int v1, v1

    .line 291
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 292
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->b()Landroidx/compose/ui/graphics/Color;

    move-result-object v7

    if-eqz v7, :cond_0

    invoke-virtual {v7}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v7

    goto :goto_0

    :cond_0
    sget-wide v7, Lcom/moloco/sdk/internal/d;->b:J

    :goto_0
    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 293
    invoke-static {v0, v1, v7}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/i;->a(ILjava/lang/Integer;Ljava/lang/Integer;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/t;

    move-result-object v14

    const/16 v17, 0x40

    const/16 v18, 0x0

    const/4 v15, 0x0

    move-object/from16 v16, p1

    .line 294
    invoke-static/range {v9 .. v18}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/i;->a(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Float;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/t;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/internal/ortb/model/k;ILjava/lang/Object;)Lkotlin/jvm/functions/Function5;

    move-result-object v1

    invoke-interface/range {v1 .. v6}, Lkotlin/jvm/functions/Function5;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/e;

    return-object v0
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/x;Lcom/moloco/sdk/internal/ortb/model/k;Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/e;
    .locals 21

    move-object/from16 v0, p1

    const-string v1, "context"

    move-object/from16 v3, p3

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "state"

    move-object/from16 v4, p4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onClick"

    move-object/from16 v5, p5

    invoke-static {v5, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onButtonRendered"

    move-object/from16 v6, p6

    invoke-static {v6, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onTimerFinish"

    move-object/from16 v7, p7

    invoke-static {v7, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 264
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 265
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->d()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    float-to-int v2, v2

    if-eqz v0, :cond_0

    .line 266
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/x;->e()Landroidx/compose/ui/graphics/Color;

    move-result-object v8

    if-eqz v8, :cond_0

    invoke-virtual {v8}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v8

    goto :goto_0

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->h()J

    move-result-wide v8

    :goto_0
    invoke-static {v8, v9}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v8

    .line 268
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->j()Lcom/moloco/sdk/internal/ortb/model/w;

    move-result-object v9

    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->n()Lcom/moloco/sdk/internal/ortb/model/H;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;)I

    move-result v11

    .line 269
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->l()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v1

    float-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 270
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 271
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 273
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->d()I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    int-to-float v2, v2

    const v9, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v9

    float-to-int v2, v2

    .line 277
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->b()Landroidx/compose/ui/graphics/Color;

    move-result-object v9

    if-eqz v9, :cond_1

    invoke-virtual {v9}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v9

    goto :goto_1

    :cond_1
    sget-wide v9, Lcom/moloco/sdk/internal/d;->b:J

    :goto_1
    invoke-static {v9, v10}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v9

    .line 278
    invoke-static {v2, v9, v8, v0, v1}, Lcom/moloco/sdk/internal/d;->a(IIILcom/moloco/sdk/internal/ortb/model/x;F)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/t;

    move-result-object v16

    const/16 v19, 0x40

    const/16 v20, 0x0

    const/16 v17, 0x0

    move-object/from16 v18, p2

    .line 279
    invoke-static/range {v11 .. v20}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/i;->a(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Float;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/t;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/internal/ortb/model/k;ILjava/lang/Object;)Lkotlin/jvm/functions/Function5;

    move-result-object v2

    invoke-interface/range {v2 .. v7}, Lkotlin/jvm/functions/Function5;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/e;

    return-object v0
.end method

.method public static final synthetic a(JJJLcom/moloco/sdk/internal/ortb/model/x;Landroidx/compose/runtime/Composer;I)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/s;
    .locals 0

    .line 1
    invoke-static/range {p0 .. p8}, Lcom/moloco/sdk/internal/d;->b(JJJLcom/moloco/sdk/internal/ortb/model/x;Landroidx/compose/runtime/Composer;I)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/s;

    move-result-object p0

    return-object p0
.end method

.method public static final a(IIILcom/moloco/sdk/internal/ortb/model/x;F)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/t;
    .locals 14

    if-eqz p3, :cond_8

    .line 295
    invoke-virtual/range {p3 .. p3}, Lcom/moloco/sdk/internal/ortb/model/x;->k()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "toLowerCase(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    const-string v2, "right"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    xor-int/lit8 v8, v0, 0x1

    .line 296
    invoke-virtual/range {p3 .. p3}, Lcom/moloco/sdk/internal/ortb/model/x;->m()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    :cond_1
    move v9, v2

    .line 297
    invoke-virtual/range {p3 .. p3}, Lcom/moloco/sdk/internal/ortb/model/x;->i()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, "play store"

    :cond_2
    move-object v3, v0

    .line 300
    invoke-virtual/range {p3 .. p3}, Lcom/moloco/sdk/internal/ortb/model/x;->g()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p4

    float-to-int v0, v0

    goto :goto_1

    :cond_3
    move v0, p0

    :goto_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 301
    invoke-virtual/range {p3 .. p3}, Lcom/moloco/sdk/internal/ortb/model/x;->a()Landroidx/compose/ui/graphics/Color;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v6

    invoke-static {v6, v7}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v0

    goto :goto_2

    :cond_4
    move v0, p1

    :goto_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 304
    invoke-virtual/range {p3 .. p3}, Lcom/moloco/sdk/internal/ortb/model/x;->e()Landroidx/compose/ui/graphics/Color;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v10

    invoke-static {v10, v11}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v0

    move v10, v0

    goto :goto_3

    :cond_5
    move/from16 v10, p2

    .line 305
    :goto_3
    invoke-virtual/range {p3 .. p3}, Lcom/moloco/sdk/internal/ortb/model/x;->c()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    :cond_6
    move-object v11, v1

    const/16 v12, 0xa

    const/4 v13, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    .line 306
    invoke-static/range {v3 .. v13}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/i;->a(Ljava/lang/String;ILjava/lang/Integer;Ljava/lang/Float;Ljava/lang/Integer;ZZILjava/lang/Float;ILjava/lang/Object;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/t;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_4

    :cond_7
    return-object v0

    .line 316
    :cond_8
    :goto_4
    sget v0, Lcom/moloco/sdk/R$drawable;->moloco_skip:I

    .line 317
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 318
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 319
    invoke-static {v0, p0, p1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/i;->a(ILjava/lang/Integer;Ljava/lang/Integer;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/t;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Ljava/lang/Integer;Ljava/lang/Integer;Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/l;
    .locals 2

    const-string v0, "ctx"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "flow"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 455
    new-instance v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/l;

    .line 458
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p1, :cond_0

    .line 459
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    int-to-float p1, p1

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v1

    float-to-int p1, p1

    .line 460
    invoke-direct {v0, p2, p3, p0, p1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/l;-><init>(Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;II)V

    return-object v0
.end method

.method public static final a(IIIILjava/lang/Integer;ZLandroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/o;
    .locals 13

    move-object/from16 v1, p6

    const-string v0, "ctx"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "isPlayerPlaying"

    move-object/from16 v2, p7

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "muteFlow"

    move-object/from16 v3, p8

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 433
    new-instance v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/o;

    .line 438
    sget v5, Lcom/moloco/sdk/R$drawable;->moloco_volume_off:I

    .line 439
    sget v6, Lcom/moloco/sdk/R$drawable;->moloco_volume_on:I

    int-to-float v4, p1

    const v7, 0x3f19999a    # 0.6f

    mul-float/2addr v4, v7

    .line 441
    invoke-static {v4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v8

    if-eqz p4, :cond_0

    .line 444
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_0

    .line 445
    :cond_0
    sget v4, Lcom/moloco/sdk/R$color;->moloco_button_background:I

    invoke-static {v1, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    :goto_0
    move v11, v4

    xor-int/lit8 v12, p5, 0x1

    move v4, p0

    move v7, p1

    move v9, p2

    move/from16 v10, p3

    .line 446
    invoke-direct/range {v0 .. v12}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/o;-><init>(Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;IIIIIIIIZ)V

    return-object v0
.end method

.method public static final a(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/x;
    .locals 8

    const-string v0, "ctx"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "isP"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "prog"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 447
    new-instance v1, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/x;

    .line 451
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 452
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eqz p2, :cond_0

    .line 453
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    int-to-float p0, p0

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, p1

    float-to-int v7, p0

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    .line 454
    invoke-direct/range {v1 .. v7}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/x;-><init>(Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;III)V

    return-object v1
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/B;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;
    .locals 26

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 20
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->q()Lcom/moloco/sdk/internal/ortb/model/A;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/A;->j()Z

    move-result v4

    .line 23
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->u()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :goto_0
    move-object v5, v2

    .line 24
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->u()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/F;->f()I

    move-result v2

    move v6, v2

    goto :goto_1

    :cond_1
    move v6, v3

    .line 25
    :goto_1
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->e()Lcom/moloco/sdk/internal/ortb/model/c;

    move-result-object v2

    const/4 v7, 0x1

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/c;->a()Z

    move-result v2

    if-ne v2, v7, :cond_2

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->e()Lcom/moloco/sdk/internal/ortb/model/c;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/c;->e()Z

    move-result v2

    if-eqz v2, :cond_2

    move v9, v7

    goto :goto_2

    :cond_2
    move v9, v3

    .line 26
    :goto_2
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->e()Lcom/moloco/sdk/internal/ortb/model/c;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/c;->a()Z

    move-result v2

    if-ne v2, v7, :cond_3

    move v10, v7

    goto :goto_3

    :cond_3
    move v10, v3

    .line 27
    :goto_3
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->g()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v2

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/F;->f()I

    move-result v2

    .line 28
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->m()Lcom/moloco/sdk/internal/ortb/model/n;

    move-result-object v8

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Lcom/moloco/sdk/internal/ortb/model/n;->c()Lcom/moloco/sdk/internal/ortb/model/t;

    move-result-object v8

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Lcom/moloco/sdk/internal/ortb/model/t;->a()Lkotlin/UInt;

    move-result-object v8

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Lkotlin/UInt;->unbox-impl()I

    move-result v3

    :cond_4
    move v8, v3

    .line 29
    new-instance v13, Lcom/moloco/sdk/internal/d$d;

    invoke-direct {v13, v0}, Lcom/moloco/sdk/internal/d$d;-><init>(Lcom/moloco/sdk/internal/ortb/model/B;)V

    .line 44
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->g()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v3

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->i()Lcom/moloco/sdk/internal/ortb/model/k;

    move-result-object v11

    invoke-static {v3, v1, v11}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function2;

    move-result-object v14

    .line 45
    new-instance v15, Lcom/moloco/sdk/internal/d$e;

    invoke-direct {v15, v0}, Lcom/moloco/sdk/internal/d$e;-><init>(Lcom/moloco/sdk/internal/ortb/model/B;)V

    new-instance v3, Lcom/moloco/sdk/internal/d$f;

    invoke-direct {v3, v0}, Lcom/moloco/sdk/internal/d$f;-><init>(Lcom/moloco/sdk/internal/ortb/model/B;)V

    new-instance v11, Lcom/moloco/sdk/internal/d$g;

    invoke-direct {v11, v1, v0}, Lcom/moloco/sdk/internal/d$g;-><init>(ZLcom/moloco/sdk/internal/ortb/model/B;)V

    .line 117
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->y()Z

    move-result v12

    invoke-static {v12}, Lcom/moloco/sdk/internal/p;->a(Z)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/p;

    move-result-object v18

    .line 118
    new-instance v12, Lcom/moloco/sdk/internal/d$h;

    invoke-direct {v12, v0}, Lcom/moloco/sdk/internal/d$h;-><init>(Lcom/moloco/sdk/internal/ortb/model/B;)V

    move/from16 v16, v7

    new-instance v7, Lcom/moloco/sdk/internal/d$i;

    invoke-direct {v7, v0}, Lcom/moloco/sdk/internal/d$i;-><init>(Lcom/moloco/sdk/internal/ortb/model/B;)V

    xor-int/lit8 v23, v1, 0x1

    const/16 v24, 0x601

    const/16 v25, 0x0

    move-object/from16 v17, v11

    move-object/from16 v19, v12

    const-wide/16 v11, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v16, v3

    move-object/from16 v20, v7

    .line 119
    invoke-static/range {v11 .. v25}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/y;->a(JLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/p;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/S;ZILjava/lang/Object;)Lkotlin/jvm/functions/Function2;

    move-result-object v11

    .line 214
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->a()Lcom/moloco/sdk/internal/ortb/model/a;

    move-result-object v12

    .line 215
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/B;->c()Lcom/moloco/sdk/internal/ortb/model/b;

    move-result-object v13

    .line 216
    new-instance v3, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;

    const/16 v16, 0x800

    const/16 v17, 0x0

    const/4 v15, 0x0

    move-object/from16 v14, p2

    move v7, v2

    invoke-direct/range {v3 .. v17}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;-><init>(ZLjava/lang/Boolean;IIIZZLkotlin/jvm/functions/Function2;Lcom/moloco/sdk/internal/ortb/model/a;Lcom/moloco/sdk/internal/ortb/model/b;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3
.end method

.method public static synthetic a(Lcom/moloco/sdk/internal/ortb/model/B;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;ILjava/lang/Object;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;
    .locals 7

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 18
    new-instance v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;-><init>(ZFIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object p2, v0

    .line 19
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/B;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;

    move-result-object p0

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function2;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/ortb/model/F;",
            "Z",
            "Lcom/moloco/sdk/internal/ortb/model/k;",
            ")",
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/runtime/Composer;",
            "Ljava/lang/Integer;",
            "Lkotlin/jvm/functions/Function11<",
            "Landroidx/compose/foundation/layout/BoxScope;",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a$a$c;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/lang/Boolean;",
            "Lkotlin/UInt;",
            "Lkotlin/UInt;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation

    .line 244
    new-instance v0, Lcom/moloco/sdk/internal/d$c;

    invoke-direct {v0, p1, p0, p2}, Lcom/moloco/sdk/internal/d$c;-><init>(ZLcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/k;)V

    return-object v0
.end method

.method public static synthetic a(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;ILjava/lang/Object;)Lkotlin/jvm/functions/Function2;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 245
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function2;

    move-result-object p0

    return-object p0
.end method

.method public static final a(ZLcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/n;Lcom/moloco/sdk/internal/ortb/model/k;Lcom/moloco/sdk/internal/ortb/model/x;)Lkotlin/jvm/functions/Function2;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/moloco/sdk/internal/ortb/model/F;",
            "Lcom/moloco/sdk/internal/ortb/model/n;",
            "Lcom/moloco/sdk/internal/ortb/model/k;",
            "Lcom/moloco/sdk/internal/ortb/model/x;",
            ")",
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/runtime/Composer;",
            "Ljava/lang/Integer;",
            "Lkotlin/jvm/functions/Function11<",
            "Landroidx/compose/foundation/layout/BoxScope;",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a$a$c;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/lang/Boolean;",
            "Lkotlin/UInt;",
            "Lkotlin/UInt;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation

    const-string v0, "close"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    .line 241
    invoke-static {p1, p0, p3}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function2;

    move-result-object p0

    return-object p0

    .line 243
    :cond_0
    new-instance p0, Lcom/moloco/sdk/internal/d$b;

    invoke-direct {p0, p1, p4, p3}, Lcom/moloco/sdk/internal/d$b;-><init>(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/x;Lcom/moloco/sdk/internal/ortb/model/k;)V

    return-object p0
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function5;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/ortb/model/F;",
            "Lcom/moloco/sdk/internal/ortb/model/k;",
            ")",
            "Lkotlin/jvm/functions/Function5<",
            "Landroid/content/Context;",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/v;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a$a$c;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/e;",
            ">;"
        }
    .end annotation

    .line 280
    new-instance v0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda0;-><init>(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/k;)V

    return-object v0
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/x;Lcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function5;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/ortb/model/F;",
            "Lcom/moloco/sdk/internal/ortb/model/x;",
            "Lcom/moloco/sdk/internal/ortb/model/k;",
            ")",
            "Lkotlin/jvm/functions/Function5<",
            "Landroid/content/Context;",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/v;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a$a$c;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/e;",
            ">;"
        }
    .end annotation

    .line 263
    new-instance v0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, p2}, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda4;-><init>(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/x;Lcom/moloco/sdk/internal/ortb/model/k;)V

    return-object v0
.end method

.method public static final a(Lcom/moloco/sdk/internal/ortb/model/i;)Lkotlin/jvm/functions/Function5;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/ortb/model/i;",
            ")",
            "Lkotlin/jvm/functions/Function5<",
            "Landroid/content/Context;",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "+",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/ad/i$a;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a$a$c;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/moloco/sdk/internal/s;",
            ">;"
        }
    .end annotation

    .line 320
    new-instance v0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda3;-><init>(Lcom/moloco/sdk/internal/ortb/model/i;)V

    return-object v0
.end method

.method public static final b(Lcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;)I
    .locals 4

    const-string v0, "horizontalAlignment"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "verticalAlignment"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 838
    sget-object v0, Lcom/moloco/sdk/internal/d$a;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p0, v2, :cond_3

    if-eq p0, v1, :cond_3

    if-eq p0, v0, :cond_2

    const/4 v3, 0x4

    if-eq p0, v3, :cond_1

    const/4 v3, 0x5

    if-ne p0, v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    :cond_1
    :goto_0
    const p0, 0x800005

    goto :goto_1

    :cond_2
    move p0, v2

    goto :goto_1

    :cond_3
    const p0, 0x800003

    .line 843
    :goto_1
    sget-object v3, Lcom/moloco/sdk/internal/d$a;->b:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v3, p1

    if-eq p1, v2, :cond_6

    if-eq p1, v1, :cond_5

    if-ne p1, v0, :cond_4

    const/16 p1, 0x50

    goto :goto_2

    .line 844
    :cond_4
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    :cond_5
    const/16 p1, 0x10

    goto :goto_2

    :cond_6
    const/16 p1, 0x30

    :goto_2
    or-int/2addr p0, p1

    return p0
.end method

.method public static final b(Lcom/moloco/sdk/internal/ortb/model/B;Z)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;
    .locals 11

    .line 657
    new-instance v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;

    .line 658
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->g()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/F;->f()I

    move-result v1

    .line 662
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->g()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v2

    .line 663
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->m()Lcom/moloco/sdk/internal/ortb/model/n;

    move-result-object v3

    .line 664
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->i()Lcom/moloco/sdk/internal/ortb/model/k;

    move-result-object v4

    .line 665
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->o()Lcom/moloco/sdk/internal/ortb/model/x;

    move-result-object v5

    .line 666
    invoke-static {p1, v2, v3, v4, v5}, Lcom/moloco/sdk/internal/d;->b(ZLcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/n;Lcom/moloco/sdk/internal/ortb/model/k;Lcom/moloco/sdk/internal/ortb/model/x;)Lkotlin/jvm/functions/Function5;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 667
    invoke-static {v3, v2, v4, v5}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/webview/b;->a(ILkotlin/jvm/functions/Function5;ILjava/lang/Object;)Lkotlin/jvm/functions/Function10;

    move-result-object v2

    .line 676
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->m()Lcom/moloco/sdk/internal/ortb/model/n;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/ortb/model/n;->c()Lcom/moloco/sdk/internal/ortb/model/t;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/ortb/model/t;->a()Lkotlin/UInt;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lkotlin/UInt;->unbox-impl()I

    move-result v3

    .line 677
    :cond_0
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->g()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v4

    const/4 v6, 0x2

    invoke-static {v4, p1, v5, v6, v5}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;ILjava/lang/Object;)Lkotlin/jvm/functions/Function5;

    move-result-object v5

    .line 678
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->a()Lcom/moloco/sdk/internal/ortb/model/a;

    move-result-object v6

    .line 679
    invoke-virtual {p0}, Lcom/moloco/sdk/internal/ortb/model/B;->c()Lcom/moloco/sdk/internal/ortb/model/b;

    move-result-object v7

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v8, 0x1

    .line 680
    invoke-direct/range {v0 .. v10}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;-><init>(ILkotlin/jvm/functions/Function10;ILkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function5;Lcom/moloco/sdk/internal/ortb/model/a;Lcom/moloco/sdk/internal/ortb/model/b;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method public static final b()Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 1

    .line 656
    invoke-static {}, Lcom/moloco/sdk/internal/d;->f()Lcom/moloco/sdk/internal/ortb/model/B;

    move-result-object v0

    invoke-static {v0}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/B;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object v0

    return-object v0
.end method

.method public static final b(Lcom/moloco/sdk/internal/ortb/model/B;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 5

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 652
    invoke-static {p0, v0}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/B;Z)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;

    move-result-object v1

    .line 653
    new-instance v2, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    const/4 v3, 0x0

    const/4 v4, 0x2

    .line 654
    invoke-static {p0, v0, v3, v4, v3}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/B;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;ILjava/lang/Object;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;

    move-result-object p0

    .line 655
    invoke-direct {v2, p0, v1, v1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;-><init>(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;)V

    return-object v2
.end method

.method public static final b(Lcom/moloco/sdk/internal/ortb/model/B;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "adaptiveBlurConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 645
    invoke-static {p0, v0}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/B;Z)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;

    move-result-object v1

    .line 646
    new-instance v2, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    .line 647
    invoke-static {p0, v0, p1}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/B;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;

    move-result-object p0

    .line 648
    invoke-direct {v2, p0, v1, v1}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;-><init>(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/f;)V

    return-object v2
.end method

.method public static synthetic b(Lcom/moloco/sdk/internal/ortb/model/B;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;ILjava/lang/Object;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 7

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    .line 643
    new-instance v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;-><init>(ZFIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object p1, v0

    .line 644
    :cond_0
    invoke-static {p0, p1}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/B;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 1

    const-string v0, "adaptiveBlurConfig"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 651
    invoke-static {}, Lcom/moloco/sdk/internal/d;->f()Lcom/moloco/sdk/internal/ortb/model/B;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/B;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;ILjava/lang/Object;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;
    .locals 7

    and-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_0

    .line 649
    new-instance v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;-><init>(ZFIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object p0, v0

    .line 650
    :cond_0
    invoke-static {p0}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/i;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/k;Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/e;
    .locals 19

    const-string v0, "context"

    move-object/from16 v2, p2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    move-object/from16 v3, p3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClick"

    move-object/from16 v4, p4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onButtonRendered"

    move-object/from16 v5, p5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onTimerFinish"

    move-object/from16 v6, p6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 686
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 687
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->d()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-int v1, v1

    .line 689
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->j()Lcom/moloco/sdk/internal/ortb/model/w;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->n()Lcom/moloco/sdk/internal/ortb/model/H;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;)I

    move-result v9

    .line 690
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->l()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v0

    float-to-int v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 691
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->h()J

    move-result-wide v7

    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 692
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 694
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->d()I

    move-result v0

    int-to-float v0, v0

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    .line 696
    sget v0, Lcom/moloco/sdk/R$drawable;->moloco_close:I

    int-to-float v1, v1

    const v7, 0x3ee66666    # 0.45f

    mul-float/2addr v1, v7

    float-to-int v1, v1

    .line 698
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 699
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/F;->b()Landroidx/compose/ui/graphics/Color;

    move-result-object v7

    if-eqz v7, :cond_0

    invoke-virtual {v7}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v7

    goto :goto_0

    :cond_0
    sget-wide v7, Lcom/moloco/sdk/internal/d;->b:J

    :goto_0
    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 700
    invoke-static {v0, v1, v7}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/y;->a(ILjava/lang/Integer;Ljava/lang/Integer;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/t;

    move-result-object v14

    const/16 v17, 0x40

    const/16 v18, 0x0

    const/4 v15, 0x0

    move-object/from16 v16, p1

    .line 701
    invoke-static/range {v9 .. v18}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/y;->a(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Float;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/t;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/internal/ortb/model/k;ILjava/lang/Object;)Lkotlin/jvm/functions/Function5;

    move-result-object v1

    invoke-interface/range {v1 .. v6}, Lkotlin/jvm/functions/Function5;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/e;

    return-object v0
.end method

.method public static final b(JJJLcom/moloco/sdk/internal/ortb/model/x;Landroidx/compose/runtime/Composer;I)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/s;
    .locals 17

    move-object/from16 v14, p7

    move/from16 v0, p8

    const v1, 0x7b8993c

    invoke-interface {v14, v1}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, -0x1

    .line 1
    const-string v3, "com.moloco.sdk.internal.defaultMolocoSkipAfterCountdownButtonPart (AggregatedOptions.kt:215)"

    invoke-static {v1, v0, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_0
    const v1, -0x5e210eeb

    .line 2
    invoke-interface {v14, v1}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    const/4 v1, 0x0

    if-nez p6, :cond_1

    goto/16 :goto_4

    .line 3
    :cond_1
    invoke-virtual/range {p6 .. p6}, Lcom/moloco/sdk/internal/ortb/model/x;->k()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toLowerCase(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    const-string v2, "right"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/lit8 v8, v1, 0x1

    .line 4
    invoke-virtual/range {p6 .. p6}, Lcom/moloco/sdk/internal/ortb/model/x;->m()Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    :cond_3
    move v9, v2

    .line 5
    invoke-virtual/range {p6 .. p6}, Lcom/moloco/sdk/internal/ortb/model/x;->i()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    const-string v1, "play store"

    .line 6
    :cond_4
    invoke-virtual/range {p6 .. p6}, Lcom/moloco/sdk/internal/ortb/model/x;->e()Landroidx/compose/ui/graphics/Color;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v2

    move-wide v10, v2

    goto :goto_0

    :cond_5
    move-wide/from16 v10, p4

    .line 7
    :goto_0
    invoke-virtual/range {p6 .. p6}, Lcom/moloco/sdk/internal/ortb/model/x;->a()Landroidx/compose/ui/graphics/Color;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v2

    move-wide v6, v2

    goto :goto_1

    :cond_6
    move-wide/from16 v6, p2

    .line 8
    :goto_1
    invoke-virtual/range {p6 .. p6}, Lcom/moloco/sdk/internal/ortb/model/x;->c()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v2

    goto :goto_2

    :cond_7
    sget-object v2, Landroidx/compose/ui/unit/TextUnit;->Companion:Landroidx/compose/ui/unit/TextUnit$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/unit/TextUnit$Companion;->getUnspecified-XSAIIZE()J

    move-result-wide v2

    :goto_2
    move-wide v12, v2

    .line 9
    invoke-virtual/range {p6 .. p6}, Lcom/moloco/sdk/internal/ortb/model/x;->g()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    .line 617
    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 618
    invoke-static {v2, v2}, Landroidx/compose/ui/unit/DpKt;->DpSize-YgX7TsA(FF)J

    move-result-wide v2

    move-wide v3, v2

    goto :goto_3

    :cond_8
    move-wide/from16 v3, p0

    :goto_3
    const/4 v15, 0x0

    const/16 v16, 0xa

    const/4 v2, 0x0

    const/4 v5, 0x0

    .line 620
    invoke-static/range {v1 .. v16}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/i;->a(Ljava/lang/String;Landroidx/compose/ui/graphics/painter/Painter;JLandroidx/compose/ui/graphics/Shape;JZZJJLandroidx/compose/runtime/Composer;II)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/s;

    move-result-object v1

    .line 621
    :goto_4
    invoke-interface {v14}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    if-nez v1, :cond_9

    .line 640
    sget v1, Lcom/moloco/sdk/R$drawable;->moloco_skip:I

    const/4 v2, 0x0

    invoke-static {v1, v14, v2}, Landroidx/compose/ui/res/PainterResources_androidKt;->painterResource(ILandroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/painter/Painter;

    move-result-object v1

    shl-int/lit8 v2, v0, 0x3

    and-int/lit8 v2, v2, 0x70

    shl-int/lit8 v0, v0, 0x6

    and-int/lit16 v0, v0, 0x1c00

    or-int v7, v2, v0

    const/4 v3, 0x0

    const/4 v8, 0x4

    move-wide/from16 v4, p2

    move-object v0, v1

    move-object v6, v14

    move-wide/from16 v1, p0

    .line 641
    invoke-static/range {v0 .. v8}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/i;->a(Landroidx/compose/ui/graphics/painter/Painter;JLandroidx/compose/ui/graphics/Shape;JLandroidx/compose/runtime/Composer;II)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/s;

    move-result-object v1

    .line 642
    :cond_9
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_a
    invoke-interface/range {p7 .. p7}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    return-object v1
.end method

.method public static final b(Lcom/moloco/sdk/internal/ortb/model/B;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;
    .locals 33

    move/from16 v5, p1

    .line 704
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->q()Lcom/moloco/sdk/internal/ortb/model/A;

    move-result-object v0

    .line 705
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->s()Lcom/moloco/sdk/internal/ortb/model/C;

    move-result-object v3

    .line 706
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->w()Lcom/moloco/sdk/internal/ortb/model/G;

    move-result-object v4

    .line 707
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->y()Z

    move-result v7

    .line 708
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->k()Lcom/moloco/sdk/internal/ortb/model/i;

    move-result-object v6

    const/4 v1, 0x0

    if-eqz v5, :cond_0

    move-object v9, v1

    goto :goto_0

    .line 713
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->g()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->i()Lcom/moloco/sdk/internal/ortb/model/k;

    move-result-object v8

    invoke-static {v2, v5, v8}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function5;

    move-result-object v2

    move-object v9, v2

    :goto_0
    if-eqz v5, :cond_1

    goto :goto_1

    .line 715
    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->u()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->o()Lcom/moloco/sdk/internal/ortb/model/x;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->i()Lcom/moloco/sdk/internal/ortb/model/k;

    move-result-object v10

    invoke-static {v2, v8, v10}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/x;Lcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function5;

    move-result-object v2

    move-object v8, v2

    goto :goto_2

    :cond_2
    :goto_1
    move-object v8, v1

    :goto_2
    if-eqz v5, :cond_3

    goto :goto_3

    .line 717
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->u()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->i()Lcom/moloco/sdk/internal/ortb/model/k;

    move-result-object v10

    invoke-static {v2, v10}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function5;

    move-result-object v2

    move-object v10, v2

    goto :goto_4

    :cond_4
    :goto_3
    move-object v10, v1

    .line 719
    :goto_4
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/A;->f()J

    move-result-wide v11

    invoke-static {v11, v12}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v11

    .line 720
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/A;->b()Landroidx/compose/ui/graphics/Color;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v12

    invoke-static {v12, v13}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v13, v2

    goto :goto_5

    :cond_5
    move-object v13, v1

    .line 721
    :goto_5
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/A;->h()Lcom/moloco/sdk/internal/ortb/model/w;

    move-result-object v2

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/A;->n()Lcom/moloco/sdk/internal/ortb/model/H;

    move-result-object v12

    invoke-static {v2, v12}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;)I

    move-result v12

    move-object v2, v1

    .line 722
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/A;->l()I

    move-result v1

    .line 723
    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/A;->d()Lkotlin/UInt;

    move-result-object v14

    if-eqz v14, :cond_6

    invoke-virtual {v14}, Lkotlin/UInt;->unbox-impl()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    goto :goto_6

    :cond_6
    move-object v14, v2

    :goto_6
    if-eqz v3, :cond_7

    .line 725
    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/C;->b()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    goto :goto_7

    :cond_7
    move-object v15, v2

    :goto_7
    if-eqz v3, :cond_8

    .line 727
    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/C;->d()Lcom/moloco/sdk/internal/ortb/model/w;

    move-result-object v2

    move-object/from16 v17, v0

    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/C;->h()Lcom/moloco/sdk/internal/ortb/model/H;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_8

    :cond_8
    move-object/from16 v17, v0

    const/4 v0, 0x0

    :goto_8
    if-eqz v3, :cond_9

    .line 729
    invoke-virtual {v3}, Lcom/moloco/sdk/internal/ortb/model/C;->f()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_9

    :cond_9
    const/4 v2, 0x0

    :goto_9
    if-eqz v4, :cond_a

    move-object/from16 v18, v0

    .line 732
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/ortb/model/G;->b()Lcom/moloco/sdk/internal/ortb/model/w;

    move-result-object v0

    move/from16 v19, v1

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/ortb/model/G;->f()Lcom/moloco/sdk/internal/ortb/model/H;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_a

    :cond_a
    move-object/from16 v18, v0

    move/from16 v19, v1

    const/4 v0, 0x0

    :goto_a
    if-eqz v4, :cond_b

    .line 734
    invoke-virtual {v4}, Lcom/moloco/sdk/internal/ortb/model/G;->d()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_b

    :cond_b
    const/4 v1, 0x0

    .line 737
    :goto_b
    invoke-virtual/range {v17 .. v17}, Lcom/moloco/sdk/internal/ortb/model/A;->j()Z

    move-result v21

    .line 742
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->u()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v17

    if-nez v17, :cond_c

    const/16 v22, 0x0

    goto :goto_c

    :cond_c
    sget-object v16, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    move-object/from16 v22, v16

    .line 743
    :goto_c
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->u()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v16

    const/16 v17, 0x0

    if-eqz v16, :cond_d

    invoke-virtual/range {v16 .. v16}, Lcom/moloco/sdk/internal/ortb/model/F;->f()I

    move-result v16

    move/from16 v23, v16

    goto :goto_d

    :cond_d
    move/from16 v23, v17

    .line 744
    :goto_d
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->e()Lcom/moloco/sdk/internal/ortb/model/c;

    move-result-object v16

    move-object/from16 v20, v0

    const/4 v0, 0x1

    move-object/from16 v24, v1

    if-eqz v16, :cond_e

    invoke-virtual/range {v16 .. v16}, Lcom/moloco/sdk/internal/ortb/model/c;->a()Z

    move-result v1

    if-ne v1, v0, :cond_e

    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->e()Lcom/moloco/sdk/internal/ortb/model/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/c;->e()Z

    move-result v1

    if-eqz v1, :cond_e

    move/from16 v26, v0

    goto :goto_e

    :cond_e
    move/from16 v26, v17

    .line 745
    :goto_e
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->e()Lcom/moloco/sdk/internal/ortb/model/c;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/c;->a()Z

    move-result v1

    if-ne v1, v0, :cond_f

    move/from16 v27, v0

    goto :goto_f

    :cond_f
    move/from16 v27, v17

    .line 746
    :goto_f
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->g()Lcom/moloco/sdk/internal/ortb/model/F;

    move-result-object v0

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/F;->f()I

    move-result v25

    .line 747
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->m()Lcom/moloco/sdk/internal/ortb/model/n;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/n;->c()Lcom/moloco/sdk/internal/ortb/model/t;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/moloco/sdk/internal/ortb/model/t;->a()Lkotlin/UInt;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lkotlin/UInt;->unbox-impl()I

    move-result v17

    :cond_10
    move/from16 v28, v17

    .line 822
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->a()Lcom/moloco/sdk/internal/ortb/model/a;

    move-result-object v29

    .line 823
    invoke-virtual/range {p0 .. p0}, Lcom/moloco/sdk/internal/ortb/model/B;->c()Lcom/moloco/sdk/internal/ortb/model/b;

    move-result-object v30

    move-object/from16 v17, v20

    .line 824
    new-instance v20, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;

    .line 836
    new-instance v0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda1;

    move-object/from16 v16, v2

    move-object v2, v14

    move-object v14, v15

    move-object/from16 v15, v18

    move/from16 v1, v19

    move-object/from16 v18, v24

    invoke-direct/range {v0 .. v18}, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda1;-><init>(ILjava/lang/Integer;Lcom/moloco/sdk/internal/ortb/model/C;Lcom/moloco/sdk/internal/ortb/model/G;ZLcom/moloco/sdk/internal/ortb/model/i;ZLkotlin/jvm/functions/Function5;Lkotlin/jvm/functions/Function5;Lkotlin/jvm/functions/Function5;IILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V

    const/16 v32, 0x1

    move-object/from16 v31, p2

    move/from16 v24, v25

    move/from16 v25, v28

    move-object/from16 v28, v0

    .line 837
    invoke-direct/range {v20 .. v32}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;-><init>(ZLjava/lang/Boolean;IIIZZLkotlin/jvm/functions/Function2;Lcom/moloco/sdk/internal/ortb/model/a;Lcom/moloco/sdk/internal/ortb/model/b;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;Z)V

    return-object v20
.end method

.method public static synthetic b(Lcom/moloco/sdk/internal/ortb/model/B;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;ILjava/lang/Object;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;
    .locals 7

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 702
    new-instance v0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;-><init>(ZFIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object p2, v0

    .line 703
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/B;ZLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/g;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/y;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function5;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moloco/sdk/internal/ortb/model/F;",
            "Z",
            "Lcom/moloco/sdk/internal/ortb/model/k;",
            ")",
            "Lkotlin/jvm/functions/Function5<",
            "Landroid/content/Context;",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/v;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a$a$c;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/e;",
            ">;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 685
    :cond_0
    new-instance p1, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0, p2}, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda5;-><init>(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/k;)V

    return-object p1
.end method

.method public static synthetic b(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;ILjava/lang/Object;)Lkotlin/jvm/functions/Function5;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 684
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function5;

    move-result-object p0

    return-object p0
.end method

.method public static final b(ZLcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/n;Lcom/moloco/sdk/internal/ortb/model/k;Lcom/moloco/sdk/internal/ortb/model/x;)Lkotlin/jvm/functions/Function5;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/moloco/sdk/internal/ortb/model/F;",
            "Lcom/moloco/sdk/internal/ortb/model/n;",
            "Lcom/moloco/sdk/internal/ortb/model/k;",
            "Lcom/moloco/sdk/internal/ortb/model/x;",
            ")",
            "Lkotlin/jvm/functions/Function5<",
            "Landroid/content/Context;",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/v;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a$a$c;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/e;",
            ">;"
        }
    .end annotation

    const-string v0, "close"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    .line 681
    invoke-static {p1, p0, p3}, Lcom/moloco/sdk/internal/d;->b(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function5;

    move-result-object p0

    return-object p0

    .line 683
    :cond_0
    invoke-static {p1, p4, p3}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/x;Lcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function5;

    move-result-object p0

    return-object p0
.end method

.method public static final c()Lcom/moloco/sdk/internal/ortb/model/B;
    .locals 24

    .line 1
    sget-wide v4, Lcom/moloco/sdk/internal/d;->c:J

    .line 3
    new-instance v0, Lcom/moloco/sdk/internal/ortb/model/F;

    const/16 v1, 0x1e

    .line 6
    invoke-static {v1}, Lkotlin/UInt;->constructor-impl(I)I

    move-result v3

    move-wide v5, v4

    .line 7
    sget-object v4, Lcom/moloco/sdk/internal/ortb/model/w;->d:Lcom/moloco/sdk/internal/ortb/model/w;

    move-wide v6, v5

    .line 8
    sget-object v5, Lcom/moloco/sdk/internal/ortb/model/H;->b:Lcom/moloco/sdk/internal/ortb/model/H;

    const/16 v9, 0x40

    const/4 v10, 0x0

    const/4 v1, 0x5

    const/16 v2, 0xa

    const/4 v8, 0x0

    .line 9
    invoke-direct/range {v0 .. v10}, Lcom/moloco/sdk/internal/ortb/model/F;-><init>(IIILcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;JLandroidx/compose/ui/graphics/Color;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-wide/from16 v22, v6

    move-object v7, v5

    move-wide/from16 v5, v22

    move-object v11, v0

    .line 21
    new-instance v0, Lcom/moloco/sdk/internal/ortb/model/C;

    .line 23
    sget-object v2, Lcom/moloco/sdk/internal/ortb/model/w;->c:Lcom/moloco/sdk/internal/ortb/model/w;

    .line 24
    sget-object v3, Lcom/moloco/sdk/internal/ortb/model/H;->d:Lcom/moloco/sdk/internal/ortb/model/H;

    const/4 v1, 0x0

    move-wide v4, v5

    const/4 v6, 0x0

    .line 25
    invoke-direct/range {v0 .. v6}, Lcom/moloco/sdk/internal/ortb/model/C;-><init>(ILcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;JLkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v12, v0

    move-wide v5, v4

    .line 31
    new-instance v0, Lcom/moloco/sdk/internal/ortb/model/A;

    .line 34
    sget-object v3, Lcom/moloco/sdk/internal/ortb/model/w;->b:Lcom/moloco/sdk/internal/ortb/model/w;

    const/16 v9, 0x60

    const/16 v2, 0xa

    move-object v4, v7

    const/4 v7, 0x0

    .line 35
    invoke-direct/range {v0 .. v10}, Lcom/moloco/sdk/internal/ortb/model/A;-><init>(ZILcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;JLkotlin/UInt;Landroidx/compose/ui/graphics/Color;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 43
    new-instance v1, Lcom/moloco/sdk/internal/ortb/model/c;

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 44
    invoke-direct/range {v1 .. v6}, Lcom/moloco/sdk/internal/ortb/model/c;-><init>(ZZLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 45
    new-instance v6, Lcom/moloco/sdk/internal/ortb/model/B;

    const/16 v20, 0x1d80

    const/16 v21, 0x0

    move-object v7, v11

    const/4 v11, 0x0

    move-object v9, v12

    const/4 v12, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v8, v7

    move-object v10, v0

    move-object v13, v1

    .line 46
    invoke-direct/range {v6 .. v21}, Lcom/moloco/sdk/internal/ortb/model/B;-><init>(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/C;Lcom/moloco/sdk/internal/ortb/model/A;Lcom/moloco/sdk/internal/ortb/model/i;ZLcom/moloco/sdk/internal/ortb/model/c;Lcom/moloco/sdk/internal/ortb/model/G;Lcom/moloco/sdk/internal/ortb/model/n;Lcom/moloco/sdk/internal/ortb/model/k;Lcom/moloco/sdk/internal/ortb/model/a;Lcom/moloco/sdk/internal/ortb/model/b;Lcom/moloco/sdk/internal/ortb/model/x;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v6
.end method

.method public static final synthetic d()J
    .locals 2

    .line 1
    sget-wide v0, Lcom/moloco/sdk/internal/d;->b:J

    return-wide v0
.end method

.method public static final synthetic e()J
    .locals 2

    .line 1
    sget-wide v0, Lcom/moloco/sdk/internal/d;->e:J

    return-wide v0
.end method

.method public static final f()Lcom/moloco/sdk/internal/ortb/model/B;
    .locals 1

    .line 1
    sget-object v0, Lcom/moloco/sdk/internal/d;->a:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moloco/sdk/internal/ortb/model/B;

    return-object v0
.end method
