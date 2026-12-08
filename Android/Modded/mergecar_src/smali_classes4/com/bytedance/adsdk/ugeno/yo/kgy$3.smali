.class Lcom/bytedance/adsdk/ugeno/yo/kgy$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ugeno/yo/kgy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ugeno/yo/kgy;)V
    .locals 0

    .line 587
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 590
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    invoke-static {v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->rz(Lcom/bytedance/adsdk/ugeno/yo/kgy;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 591
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(Lcom/bytedance/adsdk/ugeno/yo/kgy;Z)Z

    .line 592
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    iget-object v0, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ugeno/gf/rz;->getCurrentItem()I

    move-result v0

    const/4 v2, 0x1

    add-int/2addr v0, v2

    .line 593
    iget-object v3, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    invoke-static {v3}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->kgy(Lcom/bytedance/adsdk/ugeno/yo/kgy;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/16 v3, 0x400

    if-lt v0, v3, :cond_0

    .line 596
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    iget-object v0, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    const/16 v2, 0x200

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(IZ)V

    goto :goto_0

    .line 598
    :cond_0
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    iget-object v1, v1, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(IZ)V

    .line 600
    :goto_0
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    invoke-static {v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->uq(Lcom/bytedance/adsdk/ugeno/yo/kgy;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    invoke-static {v2}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct(Lcom/bytedance/adsdk/ugeno/yo/kgy;)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 602
    :cond_1
    iget-object v3, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    iget-object v3, v3, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v3}, Lcom/bytedance/adsdk/ugeno/gf/rz;->getAdapter()Lcom/bytedance/adsdk/ugeno/gf/ahm;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 604
    invoke-virtual {v3}, Lcom/bytedance/adsdk/ugeno/gf/ahm;->kgy()I

    move-result v3

    if-lt v0, v3, :cond_2

    .line 606
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    iget-object v0, v0, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v0, v1, v1}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(IZ)V

    .line 607
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    invoke-static {v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->uq(Lcom/bytedance/adsdk/ugeno/yo/kgy;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    invoke-static {v2}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct(Lcom/bytedance/adsdk/ugeno/yo/kgy;)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 609
    :cond_2
    iget-object v1, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    iget-object v1, v1, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ahm:Lcom/bytedance/adsdk/ugeno/gf/rz;

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/adsdk/ugeno/gf/rz;->kgy(IZ)V

    .line 610
    iget-object v0, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    invoke-static {v0}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->uq(Lcom/bytedance/adsdk/ugeno/yo/kgy;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/adsdk/ugeno/yo/kgy$3;->kgy:Lcom/bytedance/adsdk/ugeno/yo/kgy;

    invoke-static {v2}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->ct(Lcom/bytedance/adsdk/ugeno/yo/kgy;)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/adsdk/ugeno/yo/kgy;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    return-void
.end method
