.class public final synthetic Lcom/inmobi/media/r$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/inmobi/media/am;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/inmobi/media/am;Landroid/content/Context;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/r$$ExternalSyntheticLambda2;->f$0:Lcom/inmobi/media/am;

    iput-object p2, p0, Lcom/inmobi/media/r$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iput-wide p3, p0, Lcom/inmobi/media/r$$ExternalSyntheticLambda2;->f$2:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/r$$ExternalSyntheticLambda2;->f$0:Lcom/inmobi/media/am;

    iget-object v1, p0, Lcom/inmobi/media/r$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iget-wide v2, p0, Lcom/inmobi/media/r$$ExternalSyntheticLambda2;->f$2:J

    invoke-static {v0, v1, v2, v3}, Lcom/inmobi/media/r;->a(Lcom/inmobi/media/am;Landroid/content/Context;J)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
