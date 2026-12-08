.class public final Lcom/moloco/sdk/internal/d$c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/F;ZLcom/moloco/sdk/internal/ortb/model/k;)Lkotlin/jvm/functions/Function2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/jvm/functions/Function11<",
        "-",
        "Landroidx/compose/foundation/layout/BoxScope;",
        "-",
        "Ljava/lang/Boolean;",
        "-",
        "Ljava/lang/Boolean;",
        "-",
        "Lkotlin/jvm/functions/Function0<",
        "+",
        "Lkotlin/Unit;",
        ">;-",
        "Lkotlin/jvm/functions/Function1<",
        "-",
        "Lcom/moloco/sdk/xenoss/sdkdevkit/android/core/services/a$a$c;",
        "+",
        "Lkotlin/Unit;",
        ">;-",
        "Ljava/lang/Boolean;",
        "-",
        "Lkotlin/UInt;",
        "-",
        "Lkotlin/UInt;",
        "-",
        "Lkotlin/jvm/functions/Function0<",
        "+",
        "Lkotlin/Unit;",
        ">;-",
        "Landroidx/compose/runtime/Composer;",
        "-",
        "Ljava/lang/Integer;",
        "+",
        "Lkotlin/Unit;",
        ">;>;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAggregatedOptions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AggregatedOptions.kt\ncom/moloco/sdk/internal/AggregatedOptionsKt$toCloseButton$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 TextUnit.kt\nandroidx/compose/ui/unit/TextUnit\n*L\n1#1,830:1\n155#2:831\n155#2:833\n1#3:832\n128#4,2:834\n*S KotlinDebug\n*F\n+ 1 AggregatedOptions.kt\ncom/moloco/sdk/internal/AggregatedOptionsKt$toCloseButton$1\n*L\n294#1:831\n298#1:833\n301#1:834,2\n*E\n"
.end annotation


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lcom/moloco/sdk/internal/ortb/model/F;

.field public final synthetic c:Lcom/moloco/sdk/internal/ortb/model/k;


# direct methods
.method public constructor <init>(ZLcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/k;)V
    .locals 0

    iput-boolean p1, p0, Lcom/moloco/sdk/internal/d$c;->a:Z

    iput-object p2, p0, Lcom/moloco/sdk/internal/d$c;->b:Lcom/moloco/sdk/internal/ortb/model/F;

    iput-object p3, p0, Lcom/moloco/sdk/internal/d$c;->c:Lcom/moloco/sdk/internal/ortb/model/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/compose/runtime/Composer;I)Lkotlin/jvm/functions/Function11;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/Composer;",
            "I)",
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
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    const v1, 0x6e0c5910

    invoke-interface {v7, v1}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, -0x1

    .line 1
    const-string v3, "com.moloco.sdk.internal.toCloseButton.<anonymous> (AggregatedOptions.kt:289)"

    move/from16 v4, p2

    invoke-static {v1, v4, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 2
    :cond_0
    iget-boolean v1, v0, Lcom/moloco/sdk/internal/d$c;->a:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto/16 :goto_1

    .line 6
    :cond_1
    iget-object v1, v0, Lcom/moloco/sdk/internal/d$c;->b:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/F;->d()I

    move-result v1

    int-to-float v1, v1

    .line 543
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 544
    invoke-static {v1, v1}, Landroidx/compose/ui/unit/DpKt;->DpSize-YgX7TsA(FF)J

    move-result-wide v10

    .line 547
    iget-object v1, v0, Lcom/moloco/sdk/internal/d$c;->b:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/F;->j()Lcom/moloco/sdk/internal/ortb/model/w;

    move-result-object v1

    iget-object v2, v0, Lcom/moloco/sdk/internal/d$c;->b:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/F;->n()Lcom/moloco/sdk/internal/ortb/model/H;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;)Landroidx/compose/ui/Alignment;

    move-result-object v12

    .line 548
    iget-object v1, v0, Lcom/moloco/sdk/internal/d$c;->b:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/F;->l()I

    move-result v1

    int-to-float v1, v1

    .line 1083
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1084
    invoke-static {v1}, Landroidx/compose/foundation/layout/PaddingKt;->PaddingValues-0680j_4(F)Landroidx/compose/foundation/layout/PaddingValues;

    move-result-object v13

    .line 1085
    iget-object v1, v0, Lcom/moloco/sdk/internal/d$c;->b:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/F;->h()J

    move-result-wide v14

    .line 1087
    iget-object v1, v0, Lcom/moloco/sdk/internal/d$c;->b:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/F;->d()I

    move-result v1

    invoke-static {v1}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v1

    .line 1620
    invoke-static {v1, v2}, Landroidx/compose/ui/unit/TextUnitKt;->checkArithmetic--R2X_6o(J)V

    .line 1621
    invoke-static {v1, v2}, Landroidx/compose/ui/unit/TextUnit;->getRawType-impl(J)J

    move-result-wide v3

    invoke-static {v1, v2}, Landroidx/compose/ui/unit/TextUnit;->getValue-impl(J)F

    move-result v1

    const/4 v2, 0x2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v3, v4, v1}, Landroidx/compose/ui/unit/TextUnitKt;->pack(JF)J

    move-result-wide v16

    .line 1622
    sget v1, Lcom/moloco/sdk/R$drawable;->moloco_close:I

    const/4 v2, 0x0

    invoke-static {v1, v7, v2}, Landroidx/compose/ui/res/PainterResources_androidKt;->painterResource(ILandroidx/compose/runtime/Composer;I)Landroidx/compose/ui/graphics/painter/Painter;

    move-result-object v1

    const v2, 0x3ee66666    # 0.45f

    .line 1623
    invoke-static {v10, v11, v2}, Landroidx/compose/ui/unit/DpSize;->times-Gh9hcWk(JF)J

    move-result-wide v2

    .line 1624
    iget-object v4, v0, Lcom/moloco/sdk/internal/d$c;->b:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v4}, Lcom/moloco/sdk/internal/ortb/model/F;->b()Landroidx/compose/ui/graphics/Color;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v4

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/moloco/sdk/internal/d;->d()J

    move-result-wide v4

    :goto_0
    move-wide v5, v4

    const/4 v8, 0x0

    const/4 v9, 0x4

    const/4 v4, 0x0

    .line 1625
    invoke-static/range {v1 .. v9}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/y;->a(Landroidx/compose/ui/graphics/painter/Painter;JLandroidx/compose/ui/graphics/Shape;JLandroidx/compose/runtime/Composer;II)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/s;

    move-result-object v9

    move-wide v5, v10

    .line 1630
    iget-object v11, v0, Lcom/moloco/sdk/internal/d$c;->c:Lcom/moloco/sdk/internal/ortb/model/k;

    move-object v2, v13

    const/4 v13, 0x0

    move-wide v3, v14

    const/16 v14, 0x40

    const/4 v10, 0x0

    move-object v1, v12

    move-wide/from16 v7, v16

    move-object/from16 v12, p1

    .line 1631
    invoke-static/range {v1 .. v14}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/y;->a(Landroidx/compose/ui/Alignment;Landroidx/compose/foundation/layout/PaddingValues;JJJLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/s;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/internal/ortb/model/k;Landroidx/compose/runtime/Composer;II)Lkotlin/jvm/functions/Function11;

    move-result-object v1

    .line 1632
    :goto_1
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_3
    invoke-interface/range {p1 .. p1}, Landroidx/compose/runtime/Composer;->endReplaceableGroup()V

    return-object v1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/d$c;->a(Landroidx/compose/runtime/Composer;I)Lkotlin/jvm/functions/Function11;

    move-result-object p1

    return-object p1
.end method
