.class public final Lcom/inmobi/media/f80;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Landroidx/browser/customtabs/EngagementSignalsCallback;


# instance fields
.field public final a:Lcom/inmobi/media/j8;

.field public final b:Lcom/inmobi/media/k8;

.field public final c:Lcom/inmobi/media/l8;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/j8;Lcom/inmobi/media/k8;Lcom/inmobi/media/l8;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/f80;->a:Lcom/inmobi/media/j8;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/f80;->b:Lcom/inmobi/media/k8;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/f80;->c:Lcom/inmobi/media/l8;

    return-void
.end method


# virtual methods
.method public final onGreatestScrollPercentageIncreased(ILandroid/os/Bundle;)V
    .locals 0

    .line 1
    :try_start_0
    iget-object p2, p0, Lcom/inmobi/media/f80;->b:Lcom/inmobi/media/k8;

    .line 3
    invoke-virtual {p2, p1}, Lcom/inmobi/media/k8;->a(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final onSessionEnded(ZLandroid/os/Bundle;)V
    .locals 0

    .line 1
    :try_start_0
    iget-object p2, p0, Lcom/inmobi/media/f80;->c:Lcom/inmobi/media/l8;

    .line 3
    invoke-virtual {p2, p1}, Lcom/inmobi/media/l8;->a(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final onVerticalScrollEvent(ZLandroid/os/Bundle;)V
    .locals 0

    .line 1
    :try_start_0
    iget-object p1, p0, Lcom/inmobi/media/f80;->a:Lcom/inmobi/media/j8;

    .line 3
    invoke-virtual {p1}, Lcom/inmobi/media/j8;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
