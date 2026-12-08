.class public final synthetic Lcom/inmobi/media/b50$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/inmobi/media/b50;

.field public final synthetic f$1:Lcom/inmobi/media/i40;


# direct methods
.method public synthetic constructor <init>(Lcom/inmobi/media/b50;Lcom/inmobi/media/i40;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/b50$$ExternalSyntheticLambda0;->f$0:Lcom/inmobi/media/b50;

    iput-object p2, p0, Lcom/inmobi/media/b50$$ExternalSyntheticLambda0;->f$1:Lcom/inmobi/media/i40;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/b50$$ExternalSyntheticLambda0;->f$0:Lcom/inmobi/media/b50;

    iget-object v1, p0, Lcom/inmobi/media/b50$$ExternalSyntheticLambda0;->f$1:Lcom/inmobi/media/i40;

    check-cast p1, Ljava/util/List;

    check-cast p2, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1, p1, p2}, Lcom/inmobi/media/b50;->b(Lcom/inmobi/media/b50;Lcom/inmobi/media/i40;Ljava/util/List;Lkotlin/jvm/functions/Function1;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
