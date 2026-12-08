.class public final synthetic Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/Integer;

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(IIIILjava/lang/Integer;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$0:I

    iput p2, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$1:I

    iput p3, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$2:I

    iput p4, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$3:I

    iput-object p5, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$4:Ljava/lang/Integer;

    iput-boolean p6, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$5:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 0
    iget v0, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$0:I

    iget v1, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$1:I

    iget v2, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$2:I

    iget v3, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$3:I

    iget-object v4, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$4:Ljava/lang/Integer;

    iget-boolean v5, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda6;->f$5:Z

    move-object v6, p1

    check-cast v6, Landroid/content/Context;

    move-object v7, p2

    check-cast v7, Lkotlinx/coroutines/flow/Flow;

    move-object v8, p3

    check-cast v8, Lkotlinx/coroutines/flow/Flow;

    invoke-static/range {v0 .. v8}, Lcom/moloco/sdk/internal/d;->a(IIIILjava/lang/Integer;ZLandroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/o;

    move-result-object p1

    return-object p1
.end method
