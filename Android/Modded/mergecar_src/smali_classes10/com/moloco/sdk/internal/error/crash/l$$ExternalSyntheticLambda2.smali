.class public final synthetic Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/moloco/sdk/internal/error/crash/l;


# direct methods
.method public synthetic constructor <init>(Lcom/moloco/sdk/internal/error/crash/l;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda2;->f$0:Lcom/moloco/sdk/internal/error/crash/l;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/moloco/sdk/internal/error/crash/l$$ExternalSyntheticLambda2;->f$0:Lcom/moloco/sdk/internal/error/crash/l;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    check-cast p2, Ljava/lang/String;

    invoke-static {v0, v1, v2, p2}, Lcom/moloco/sdk/internal/error/crash/l;->a(Lcom/moloco/sdk/internal/error/crash/l;JLjava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
