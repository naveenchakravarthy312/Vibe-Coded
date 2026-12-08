.class public final Lcom/moloco/sdk/internal/d$b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moloco/sdk/internal/d;->a(ZLcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/n;Lcom/moloco/sdk/internal/ortb/model/k;Lcom/moloco/sdk/internal/ortb/model/x;)Lkotlin/jvm/functions/Function2;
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
    value = "SMAP\nAggregatedOptions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AggregatedOptions.kt\ncom/moloco/sdk/internal/AggregatedOptionsKt$determineSkipCloseBehaviorFromDec$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 TextUnit.kt\nandroidx/compose/ui/unit/TextUnit\n*L\n1#1,830:1\n155#2:831\n155#2:833\n1#3:832\n128#4,2:834\n*S KotlinDebug\n*F\n+ 1 AggregatedOptions.kt\ncom/moloco/sdk/internal/AggregatedOptionsKt$determineSkipCloseBehaviorFromDec$1\n*L\n269#1:831\n273#1:833\n276#1:834,2\n*E\n"
.end annotation


# instance fields
.field public final synthetic a:Lcom/moloco/sdk/internal/ortb/model/F;

.field public final synthetic b:Lcom/moloco/sdk/internal/ortb/model/x;

.field public final synthetic c:Lcom/moloco/sdk/internal/ortb/model/k;


# direct methods
.method public constructor <init>(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/x;Lcom/moloco/sdk/internal/ortb/model/k;)V
    .locals 0

    iput-object p1, p0, Lcom/moloco/sdk/internal/d$b;->a:Lcom/moloco/sdk/internal/ortb/model/F;

    iput-object p2, p0, Lcom/moloco/sdk/internal/d$b;->b:Lcom/moloco/sdk/internal/ortb/model/x;

    iput-object p3, p0, Lcom/moloco/sdk/internal/d$b;->c:Lcom/moloco/sdk/internal/ortb/model/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/compose/runtime/Composer;I)Lkotlin/jvm/functions/Function11;
    .locals 19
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

    const v1, -0x60dcb3f9

    move-object/from16 v13, p1

    invoke-interface {v13, v1}, Landroidx/compose/runtime/Composer;->startReplaceableGroup(I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, -0x1

    .line 1
    const-string v3, "com.moloco.sdk.internal.determineSkipCloseBehaviorFromDec.<anonymous> (AggregatedOptions.kt:268)"

    move/from16 v4, p2

    invoke-static {v1, v4, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 2
    :cond_0
    iget-object v1, v0, Lcom/moloco/sdk/internal/d$b;->a:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/F;->d()I

    move-result v1

    int-to-float v1, v1

    .line 564
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 565
    invoke-static {v1, v1}, Landroidx/compose/ui/unit/DpKt;->DpSize-YgX7TsA(FF)J

    move-result-wide v11

    .line 566
    iget-object v1, v0, Lcom/moloco/sdk/internal/d$b;->b:Lcom/moloco/sdk/internal/ortb/model/x;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/x;->e()Landroidx/compose/ui/graphics/Color;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v1

    goto :goto_0

    :cond_1
    iget-object v1, v0, Lcom/moloco/sdk/internal/d$b;->a:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/F;->h()J

    move-result-wide v1

    :goto_0
    move-wide v4, v1

    .line 568
    iget-object v1, v0, Lcom/moloco/sdk/internal/d$b;->a:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v1}, Lcom/moloco/sdk/internal/ortb/model/F;->j()Lcom/moloco/sdk/internal/ortb/model/w;

    move-result-object v1

    iget-object v2, v0, Lcom/moloco/sdk/internal/d$b;->a:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/F;->n()Lcom/moloco/sdk/internal/ortb/model/H;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/w;Lcom/moloco/sdk/internal/ortb/model/H;)Landroidx/compose/ui/Alignment;

    move-result-object v1

    .line 569
    iget-object v2, v0, Lcom/moloco/sdk/internal/d$b;->a:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/F;->l()I

    move-result v2

    int-to-float v2, v2

    .line 1129
    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 1130
    invoke-static {v2}, Landroidx/compose/foundation/layout/PaddingKt;->PaddingValues-0680j_4(F)Landroidx/compose/foundation/layout/PaddingValues;

    move-result-object v14

    .line 1133
    iget-object v2, v0, Lcom/moloco/sdk/internal/d$b;->a:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v2}, Lcom/moloco/sdk/internal/ortb/model/F;->d()I

    move-result v2

    invoke-static {v2}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v2

    .line 1691
    invoke-static {v2, v3}, Landroidx/compose/ui/unit/TextUnitKt;->checkArithmetic--R2X_6o(J)V

    .line 1692
    invoke-static {v2, v3}, Landroidx/compose/ui/unit/TextUnit;->getRawType-impl(J)J

    move-result-wide v6

    invoke-static {v2, v3}, Landroidx/compose/ui/unit/TextUnit;->getValue-impl(J)F

    move-result v2

    const/4 v3, 0x2

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v6, v7, v2}, Landroidx/compose/ui/unit/TextUnitKt;->pack(JF)J

    move-result-wide v15

    const v2, 0x3ecccccd    # 0.4f

    .line 1693
    invoke-static {v11, v12, v2}, Landroidx/compose/ui/unit/DpSize;->times-Gh9hcWk(JF)J

    move-result-wide v2

    .line 1694
    iget-object v6, v0, Lcom/moloco/sdk/internal/d$b;->a:Lcom/moloco/sdk/internal/ortb/model/F;

    invoke-virtual {v6}, Lcom/moloco/sdk/internal/ortb/model/F;->b()Landroidx/compose/ui/graphics/Color;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v6

    goto :goto_1

    :cond_2
    invoke-static {}, Lcom/moloco/sdk/internal/d;->d()J

    move-result-wide v6

    .line 1696
    :goto_1
    iget-object v8, v0, Lcom/moloco/sdk/internal/d$b;->b:Lcom/moloco/sdk/internal/ortb/model/x;

    const/4 v10, 0x0

    move-wide/from16 v17, v6

    move-wide v6, v4

    move-wide/from16 v4, v17

    move-object v9, v13

    .line 1697
    invoke-static/range {v2 .. v10}, Lcom/moloco/sdk/internal/d;->a(JJJLcom/moloco/sdk/internal/ortb/model/x;Landroidx/compose/runtime/Composer;I)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/s;

    move-result-object v10

    move-wide v4, v6

    move-wide v6, v11

    .line 1703
    iget-object v12, v0, Lcom/moloco/sdk/internal/d$b;->c:Lcom/moloco/sdk/internal/ortb/model/k;

    move-object v3, v14

    const/4 v14, 0x0

    move-wide v8, v15

    const/16 v15, 0x40

    const/4 v11, 0x0

    move-object/from16 v13, p1

    move-object v2, v1

    .line 1704
    invoke-static/range {v2 .. v15}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/i;->a(Landroidx/compose/ui/Alignment;Landroidx/compose/foundation/layout/PaddingValues;JJJLcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/s;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/internal/ortb/model/k;Landroidx/compose/runtime/Composer;II)Lkotlin/jvm/functions/Function11;

    move-result-object v1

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

    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/d$b;->a(Landroidx/compose/runtime/Composer;I)Lkotlin/jvm/functions/Function11;

    move-result-object p1

    return-object p1
.end method
