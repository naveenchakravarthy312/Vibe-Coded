.class public final synthetic Lcom/inmobi/media/c$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/inmobi/media/c;

.field public final synthetic f$1:Lcom/inmobi/media/od;


# direct methods
.method public synthetic constructor <init>(Lcom/inmobi/media/c;Lcom/inmobi/media/od;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/c$$ExternalSyntheticLambda0;->f$0:Lcom/inmobi/media/c;

    iput-object p2, p0, Lcom/inmobi/media/c$$ExternalSyntheticLambda0;->f$1:Lcom/inmobi/media/od;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/c$$ExternalSyntheticLambda0;->f$0:Lcom/inmobi/media/c;

    iget-object v1, p0, Lcom/inmobi/media/c$$ExternalSyntheticLambda0;->f$1:Lcom/inmobi/media/od;

    invoke-static {v0, v1}, Lcom/inmobi/media/c;->a(Lcom/inmobi/media/c;Lcom/inmobi/media/od;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
