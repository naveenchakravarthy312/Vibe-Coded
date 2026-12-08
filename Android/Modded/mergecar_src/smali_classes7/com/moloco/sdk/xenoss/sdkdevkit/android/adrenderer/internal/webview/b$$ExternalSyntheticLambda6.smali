.class public final synthetic Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/webview/b$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function10;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Lkotlin/jvm/functions/Function5;


# direct methods
.method public synthetic constructor <init>(ILkotlin/jvm/functions/Function5;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/webview/b$$ExternalSyntheticLambda6;->f$0:I

    iput-object p2, p0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/webview/b$$ExternalSyntheticLambda6;->f$1:Lkotlin/jvm/functions/Function5;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 0
    iget v0, p0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/webview/b$$ExternalSyntheticLambda6;->f$0:I

    iget-object v1, p0, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/webview/b$$ExternalSyntheticLambda6;->f$1:Lkotlin/jvm/functions/Function5;

    move-object v2, p1

    check-cast v2, Landroid/content/Context;

    move-object v3, p2

    check-cast v3, Landroid/webkit/WebView;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object/from16 v5, p4

    check-cast v5, Lkotlinx/coroutines/flow/MutableStateFlow;

    move-object/from16 v6, p5

    check-cast v6, Lkotlin/jvm/functions/Function1;

    move-object/from16 v7, p6

    check-cast v7, Lkotlin/jvm/functions/Function0;

    move-object/from16 v8, p7

    check-cast v8, Lkotlin/jvm/functions/Function0;

    move-object/from16 v9, p8

    check-cast v9, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;

    move-object/from16 v10, p9

    check-cast v10, Landroidx/compose/ui/unit/Dp;

    move-object/from16 p1, p10

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    invoke-static/range {v0 .. v11}, Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/webview/b;->a(ILkotlin/jvm/functions/Function5;Landroid/content/Context;Landroid/webkit/WebView;ILkotlinx/coroutines/flow/MutableStateFlow;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/z;Landroidx/compose/ui/unit/Dp;Z)Landroid/widget/FrameLayout;

    move-result-object p1

    return-object p1
.end method
