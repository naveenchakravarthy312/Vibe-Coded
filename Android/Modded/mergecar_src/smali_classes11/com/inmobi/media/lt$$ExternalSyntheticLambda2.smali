.class public final synthetic Lcom/inmobi/media/lt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/inmobi/media/lt;

.field public final synthetic f$1:Ljava/util/concurrent/ConcurrentHashMap;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:J


# direct methods
.method public synthetic constructor <init>(Lcom/inmobi/media/lt;Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/String;IJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/lt$$ExternalSyntheticLambda2;->f$0:Lcom/inmobi/media/lt;

    iput-object p2, p0, Lcom/inmobi/media/lt$$ExternalSyntheticLambda2;->f$1:Ljava/util/concurrent/ConcurrentHashMap;

    iput-object p3, p0, Lcom/inmobi/media/lt$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iput p4, p0, Lcom/inmobi/media/lt$$ExternalSyntheticLambda2;->f$3:I

    iput-wide p5, p0, Lcom/inmobi/media/lt$$ExternalSyntheticLambda2;->f$4:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/inmobi/media/lt$$ExternalSyntheticLambda2;->f$0:Lcom/inmobi/media/lt;

    iget-object v1, p0, Lcom/inmobi/media/lt$$ExternalSyntheticLambda2;->f$1:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v2, p0, Lcom/inmobi/media/lt$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    iget v3, p0, Lcom/inmobi/media/lt$$ExternalSyntheticLambda2;->f$3:I

    iget-wide v4, p0, Lcom/inmobi/media/lt$$ExternalSyntheticLambda2;->f$4:J

    invoke-static/range {v0 .. v5}, Lcom/inmobi/media/lt;->a(Lcom/inmobi/media/lt;Ljava/util/concurrent/ConcurrentHashMap;Ljava/lang/String;IJ)V

    return-void
.end method
