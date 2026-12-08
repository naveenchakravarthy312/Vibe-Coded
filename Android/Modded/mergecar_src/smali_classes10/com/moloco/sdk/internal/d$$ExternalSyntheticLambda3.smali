.class public final synthetic Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function5;


# instance fields
.field public final synthetic f$0:Lcom/moloco/sdk/internal/ortb/model/i;


# direct methods
.method public synthetic constructor <init>(Lcom/moloco/sdk/internal/ortb/model/i;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda3;->f$0:Lcom/moloco/sdk/internal/ortb/model/i;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda3;->f$0:Lcom/moloco/sdk/internal/ortb/model/i;

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    move-object v2, p2

    check-cast v2, Lkotlinx/coroutines/flow/Flow;

    move-object v3, p3

    check-cast v3, Lkotlinx/coroutines/flow/StateFlow;

    move-object v4, p4

    check-cast v4, Lkotlin/jvm/functions/Function1;

    move-object v5, p5

    check-cast v5, Lkotlin/jvm/functions/Function0;

    invoke-static/range {v0 .. v5}, Lcom/moloco/sdk/internal/d;->a(Lcom/moloco/sdk/internal/ortb/model/i;Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/StateFlow;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)Lcom/moloco/sdk/internal/s;

    move-result-object p1

    return-object p1
.end method
