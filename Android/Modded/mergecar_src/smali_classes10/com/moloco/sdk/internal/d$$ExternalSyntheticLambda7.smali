.class public final synthetic Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Ljava/lang/Integer;

.field public final synthetic f$1:Ljava/lang/Integer;

.field public final synthetic f$2:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda7;->f$0:Ljava/lang/Integer;

    iput-object p2, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda7;->f$1:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda7;->f$2:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda7;->f$0:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda7;->f$1:Ljava/lang/Integer;

    iget-object v2, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda7;->f$2:Ljava/lang/Integer;

    move-object v3, p1

    check-cast v3, Landroid/content/Context;

    move-object v4, p2

    check-cast v4, Lkotlinx/coroutines/flow/Flow;

    move-object v5, p3

    check-cast v5, Lkotlinx/coroutines/flow/Flow;

    invoke-static/range {v0 .. v5}, Lcom/moloco/sdk/internal/d;->a(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/x;

    move-result-object p1

    return-object p1
.end method
