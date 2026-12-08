.class public final synthetic Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:Lcom/inmobi/media/o40;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;IILcom/inmobi/media/o40;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iput p3, p0, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;->f$2:I

    iput p4, p0, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;->f$4:Lcom/inmobi/media/o40;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;->f$0:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iget v2, p0, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;->f$2:I

    iget v3, p0, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;->f$3:I

    iget-object v4, p0, Lcom/inmobi/media/o40$$ExternalSyntheticLambda0;->f$4:Lcom/inmobi/media/o40;

    move-object v5, p1

    check-cast v5, Ljava/util/Map;

    invoke-static/range {v0 .. v5}, Lcom/inmobi/media/o40;->a(Lkotlin/jvm/functions/Function1;Ljava/util/List;IILcom/inmobi/media/o40;Ljava/util/Map;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
