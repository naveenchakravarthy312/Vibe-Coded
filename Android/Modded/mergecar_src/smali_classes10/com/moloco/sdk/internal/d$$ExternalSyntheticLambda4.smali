.class public final synthetic Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function5;


# instance fields
.field public final synthetic f$0:Lcom/moloco/sdk/internal/ortb/model/F;

.field public final synthetic f$1:Lcom/moloco/sdk/internal/ortb/model/x;

.field public final synthetic f$2:Lcom/moloco/sdk/internal/ortb/model/k;


# direct methods
.method public synthetic constructor <init>(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/x;Lcom/moloco/sdk/internal/ortb/model/k;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda4;->f$0:Lcom/moloco/sdk/internal/ortb/model/F;

    iput-object p2, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda4;->f$1:Lcom/moloco/sdk/internal/ortb/model/x;

    iput-object p3, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda4;->f$2:Lcom/moloco/sdk/internal/ortb/model/k;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda4;->f$0:Lcom/moloco/sdk/internal/ortb/model/F;

    iget-object v1, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda4;->f$1:Lcom/moloco/sdk/internal/ortb/model/x;

    iget-object v2, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda4;->f$2:Lcom/moloco/sdk/internal/ortb/model/k;

    move-object v3, p1

    check-cast v3, Landroid/content/Context;

    move-object v4, p2

    check-cast v4, Lkotlinx/coroutines/flow/Flow;

    move-object v5, p3

    check-cast v5, Lkotlin/jvm/functions/Function0;

    move-object v6, p4

    check-cast v6, Lkotlin/jvm/functions/Function1;

    move-object v7, p5

    check-cast v7, Lkotlin/jvm/functions/Function0;

    invoke-static/range {v0 .. v7}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/F;Lcom/moloco/sdk/internal/ortb/model/x;Lcom/moloco/sdk/internal/ortb/model/k;Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/ui/e;

    move-result-object p1

    return-object p1
.end method
