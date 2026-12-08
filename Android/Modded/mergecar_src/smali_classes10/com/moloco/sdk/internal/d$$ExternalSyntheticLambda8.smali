.class public final synthetic Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/lang/Integer;

.field public final synthetic f$1:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda8;->f$0:Ljava/lang/Integer;

    iput-object p2, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda8;->f$1:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda8;->f$0:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/moloco/sdk/internal/d$$ExternalSyntheticLambda8;->f$1:Ljava/lang/Integer;

    check-cast p1, Landroid/content/Context;

    check-cast p2, Lkotlinx/coroutines/flow/Flow;

    invoke-static {v0, v1, p1, p2}, Lcom/moloco/sdk/internal/d;->a(Ljava/lang/Integer;Ljava/lang/Integer;Landroid/content/Context;Lkotlinx/coroutines/flow/Flow;)Lcom/moloco/sdk/xenoss/sdkdevkit/android/adrenderer/internal/vast/render/compose/l;

    move-result-object p1

    return-object p1
.end method
