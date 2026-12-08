.class public final synthetic Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/inmobi/media/lo;

.field public final synthetic f$1:Lcom/inmobi/media/b70;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/inmobi/media/lo;Lcom/inmobi/media/b70;ILandroid/content/Context;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;->f$0:Lcom/inmobi/media/lo;

    iput-object p2, p0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;->f$1:Lcom/inmobi/media/b70;

    iput p3, p0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;->f$2:I

    iput-object p4, p0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;->f$3:Landroid/content/Context;

    iput p5, p0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;->f$0:Lcom/inmobi/media/lo;

    iget-object v1, p0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;->f$1:Lcom/inmobi/media/b70;

    iget v2, p0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;->f$2:I

    iget-object v3, p0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;->f$3:Landroid/content/Context;

    iget v4, p0, Lcom/inmobi/media/lo$$ExternalSyntheticLambda1;->f$4:I

    invoke-static {v0, v1, v2, v3, v4}, Lcom/inmobi/media/lo;->a(Lcom/inmobi/media/lo;Lcom/inmobi/media/b70;ILandroid/content/Context;I)V

    return-void
.end method
