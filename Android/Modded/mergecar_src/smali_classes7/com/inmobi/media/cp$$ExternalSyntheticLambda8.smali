.class public final synthetic Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/inmobi/media/cp;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:F

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;FZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;->f$0:Lcom/inmobi/media/cp;

    iput-object p2, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;->f$3:F

    iput-boolean p5, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;->f$0:Lcom/inmobi/media/cp;

    iget-object v1, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;->f$3:F

    iget-boolean v4, p0, Lcom/inmobi/media/cp$$ExternalSyntheticLambda8;->f$4:Z

    invoke-static {v0, v1, v2, v3, v4}, Lcom/inmobi/media/cp;->a(Lcom/inmobi/media/cp;Ljava/lang/String;Ljava/lang/String;FZ)V

    return-void
.end method
