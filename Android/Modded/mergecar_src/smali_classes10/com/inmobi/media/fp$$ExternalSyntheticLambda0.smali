.class public final synthetic Lcom/inmobi/media/fp$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/inmobi/media/fp;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lkotlinx/coroutines/Job;


# direct methods
.method public synthetic constructor <init>(Lcom/inmobi/media/fp;Ljava/lang/String;Lkotlinx/coroutines/Job;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/fp$$ExternalSyntheticLambda0;->f$0:Lcom/inmobi/media/fp;

    iput-object p2, p0, Lcom/inmobi/media/fp$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/inmobi/media/fp$$ExternalSyntheticLambda0;->f$2:Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/fp$$ExternalSyntheticLambda0;->f$0:Lcom/inmobi/media/fp;

    iget-object v1, p0, Lcom/inmobi/media/fp$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/inmobi/media/fp$$ExternalSyntheticLambda0;->f$2:Lkotlinx/coroutines/Job;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, v1, v2, p1}, Lcom/inmobi/media/fp;->a(Lcom/inmobi/media/fp;Ljava/lang/String;Lkotlinx/coroutines/Job;Ljava/lang/Throwable;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
