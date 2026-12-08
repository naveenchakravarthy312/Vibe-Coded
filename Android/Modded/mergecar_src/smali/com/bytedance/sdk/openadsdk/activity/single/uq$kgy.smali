.class Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/activity/single/uq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "kgy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;",
        ">;"
    }
.end annotation


# instance fields
.field private final ahm:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/sdk/openadsdk/activity/single/fi;",
            ">;"
        }
    .end annotation
.end field

.field private ct:Z

.field private final kgy:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;",
            ">;"
        }
    .end annotation
.end field

.field private final rz:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

.field private uq:Z


# direct methods
.method public constructor <init>(Lcom/bytedance/sdk/openadsdk/activity/single/uq;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/sdk/openadsdk/activity/single/uq;",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            ">;)V"
        }
    .end annotation

    .line 1622
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 1616
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    .line 1617
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->ahm:Ljava/util/ArrayList;

    .line 1623
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    const/4 v0, 0x0

    .line 1624
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1625
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v1, :cond_0

    if-eqz p1, :cond_0

    .line 1627
    iget-object v2, p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->ct:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->mw(Ljava/lang/String;)V

    .line 1633
    :cond_0
    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    new-instance v3, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;

    invoke-direct {v3, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 1709
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->bmz()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public ahm()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/bytedance/sdk/openadsdk/activity/single/fi;",
            ">;"
        }
    .end annotation

    .line 1767
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->ahm:Ljava/util/ArrayList;

    return-object v0
.end method

.method public ahm(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;)V
    .locals 1

    .line 1669
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 1675
    instance-of v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;

    if-eqz v0, :cond_0

    .line 1676
    check-cast p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;)Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1678
    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/fi;->lqi()Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;

    move-result-object p1

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/ahm;->gm:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/xh;->lb()V

    :cond_0
    return-void
.end method

.method public ct()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            ">;"
        }
    .end annotation

    .line 1818
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1819
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;

    .line 1820
    iget v3, v2, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;->kgy:I

    if-nez v3, :cond_0

    .line 1821
    iget-object v2, v2, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    .line 1729
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->ct:Z

    if-eqz v0, :cond_0

    const v0, 0x7fffffff

    return v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 2

    .line 1714
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    rem-int/2addr p1, v0

    .line 1715
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;

    .line 1716
    iget v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;->kgy:I

    if-nez v0, :cond_1

    .line 1717
    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ib()Lcom/bytedance/sdk/openadsdk/core/model/ikw;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1719
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->kgy()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ikw;->ahm()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public kgy()I
    .locals 2

    .line 1733
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->getItemCount()I

    move-result v0

    .line 1734
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->uq:Z

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, -0x1

    :cond_0
    return v0
.end method

.method public kgy(Landroid/view/ViewGroup;I)Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;
    .locals 5

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    .line 1641
    new-instance p2, Lcom/bytedance/sdk/openadsdk/core/ct/rz;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;-><init>(Landroid/content/Context;)V

    .line 1642
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/core/ct/rz;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1643
    new-instance p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$rz;

    invoke-direct {p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$rz;-><init>(Landroid/view/View;)V

    return-object p1

    .line 1645
    :cond_0
    new-instance p2, Lcom/bytedance/sdk/openadsdk/component/reward/view/ahm;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->lqi(Lcom/bytedance/sdk/openadsdk/activity/single/uq;)Z

    move-result v2

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    invoke-static {v3}, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->ioy(Lcom/bytedance/sdk/openadsdk/activity/single/uq;)Z

    move-result v3

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p1, v4}, Lcom/bytedance/sdk/openadsdk/utils/gbb;->ahm(Landroid/content/Context;F)I

    move-result p1

    invoke-direct {p2, v1, v2, v3, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/ahm;-><init>(Landroid/content/Context;ZZI)V

    .line 1646
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/view/ahm;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1647
    new-instance p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;

    invoke-direct {p1, p0, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;-><init>(Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;Landroid/view/View;)V

    return-object p1
.end method

.method public kgy(II)V
    .locals 4

    .line 1789
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->ct:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1792
    iput-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->ct:Z

    const/4 v0, 0x0

    if-gez p1, :cond_1

    move p1, v0

    .line 1797
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int v2, p2, p1

    const v3, 0x7fffffff

    sub-int/2addr v3, p2

    sub-int p1, v1, p1

    sub-int/2addr v3, p1

    .line 1804
    invoke-virtual {p0, v1, v3}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->notifyItemRangeInserted(II)V

    .line 1806
    invoke-virtual {p0, v0, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->notifyItemRangeInserted(II)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)V
    .locals 1

    .line 1763
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->ahm:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;Z)V
    .locals 2

    .line 1828
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;)Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1831
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->ahm:Ljava/util/ArrayList;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;)Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1832
    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;->kgy(Z)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;)V
    .locals 0

    .line 1661
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;I)V
    .locals 2

    .line 1653
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p2, v0, :cond_0

    .line 1654
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    rem-int/2addr p2, v0

    .line 1656
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;

    invoke-virtual {p1, v0, v1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq;Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;I)V

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 5

    .line 1741
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 1742
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 1743
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 1744
    iget v4, v1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;->kgy:I

    if-ne v4, v3, :cond_2

    if-nez v2, :cond_1

    .line 1746
    iput-object p1, v1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;->rz:Ljava/lang/String;

    sub-int/2addr v0, v3

    .line 1747
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->notifyItemChanged(I)V

    return-void

    .line 1749
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    sub-int/2addr v0, v3

    .line 1750
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->notifyItemRemoved(I)V

    const/4 p1, 0x0

    .line 1751
    iput-boolean p1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->uq:Z

    return-void

    :cond_2
    if-nez v2, :cond_3

    .line 1755
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;

    invoke-direct {v2, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1756
    invoke-virtual {p0, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->notifyItemInserted(I)V

    .line 1757
    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->uq:Z

    :cond_3
    return-void
.end method

.method public kgy(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/sdk/openadsdk/core/model/ioy;",
            ">;)V"
        }
    .end annotation

    .line 1771
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1772
    iget-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->uq:Z

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, -0x1

    :cond_0
    const/4 v1, 0x0

    .line 1776
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1777
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v2, :cond_1

    .line 1778
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    if-eqz v3, :cond_1

    .line 1779
    iget-object v3, v3, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->ct:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->mw(Ljava/lang/String;)V

    .line 1781
    :cond_1
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    add-int v4, v0, v1

    new-instance v5, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;

    invoke-direct {v5, v2}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$uq;-><init>(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    invoke-virtual {v3, v4, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1783
    invoke-virtual {v2}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->xiy()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1785
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->notifyItemRangeInserted(II)V

    return-void
.end method

.method public synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 1613
    check-cast p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;I)V

    return-void
.end method

.method public synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 1613
    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy(Landroid/view/ViewGroup;I)Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;

    move-result-object p1

    return-object p1
.end method

.method public synthetic onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 1613
    check-cast p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;)V

    return-void
.end method

.method public synthetic onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 1613
    check-cast p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;)V

    return-void
.end method

.method public synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 1613
    check-cast p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->rz(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;)V

    return-void
.end method

.method public rz(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ct;)V
    .locals 2

    .line 1685
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 1686
    instance-of v0, p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;

    if-eqz v0, :cond_1

    .line 1687
    check-cast p1, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;)Lcom/bytedance/sdk/openadsdk/activity/single/kgy;

    move-result-object v0

    .line 1691
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->rz:Lcom/bytedance/sdk/openadsdk/activity/single/uq;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq;->fpz(Lcom/bytedance/sdk/openadsdk/activity/single/uq;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1692
    invoke-direct {p0, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->ahm(Lcom/bytedance/sdk/openadsdk/activity/single/fi;)Z

    move-result v1

    if-eqz v0, :cond_1

    .line 1697
    invoke-virtual {p0, p1, v1}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;Z)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 1700
    invoke-virtual {p0, p1, v0}, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy(Lcom/bytedance/sdk/openadsdk/activity/single/uq$ahm;Z)V

    :cond_1
    return-void
.end method

.method public rz()Z
    .locals 1

    .line 1810
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->ct:Z

    return v0
.end method

.method public uq()I
    .locals 1

    .line 1814
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->uq:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0

    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/activity/single/uq$kgy;->kgy:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method
