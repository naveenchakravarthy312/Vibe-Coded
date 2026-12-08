.class public final synthetic Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/moloco/sdk/internal/error/crash/l;


# direct methods
.method public synthetic constructor <init>(Lcom/moloco/sdk/internal/error/crash/l;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda0;->f$0:Lcom/moloco/sdk/internal/error/crash/l;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda0;->f$0:Lcom/moloco/sdk/internal/error/crash/l;

    check-cast p1, Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/moloco/sdk/internal/error/crash/l;->a(Lcom/moloco/sdk/internal/error/crash/l;Landroid/content/Context;)Lcom/moloco/sdk/internal/error/crash/delivery/f;

    move-result-object p1

    return-object p1
.end method
