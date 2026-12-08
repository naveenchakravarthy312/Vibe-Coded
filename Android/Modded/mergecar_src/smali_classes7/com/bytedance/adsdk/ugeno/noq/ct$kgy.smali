.class public Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;
.super Landroid/view/ViewGroup$MarginLayoutParams;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ugeno/noq/ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ugeno/noq/ct;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "kgy"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private ahm:F

.field private ct:F

.field private fi:I

.field private gf:I

.field private kgy:I

.field private noq:I

.field private ra:Z

.field private rz:F

.field private uq:I

.field private yo:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1805
    new-instance v0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy$1;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy$1;-><init>()V

    sput-object v0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    .line 1610
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-direct {p0, v0}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 1542
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->kgy:I

    const/4 p1, 0x0

    .line 1547
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ahm:F

    .line 1552
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rz:F

    const/4 p1, -0x1

    .line 1557
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->uq:I

    const/high16 p2, -0x40800000    # -1.0f

    .line 1562
    iput p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ct:F

    .line 1567
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->noq:I

    .line 1572
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->yo:I

    const p1, 0xffffff

    .line 1577
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->fi:I

    .line 1582
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->gf:I

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 4

    const/4 v0, 0x0

    .line 1786
    invoke-direct {p0, v0, v0}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    const/4 v1, 0x1

    .line 1542
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->kgy:I

    const/4 v2, 0x0

    .line 1547
    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ahm:F

    .line 1552
    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rz:F

    const/4 v2, -0x1

    .line 1557
    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->uq:I

    const/high16 v3, -0x40800000    # -1.0f

    .line 1562
    iput v3, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ct:F

    .line 1567
    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->noq:I

    .line 1572
    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->yo:I

    const v2, 0xffffff

    .line 1577
    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->fi:I

    .line 1582
    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->gf:I

    .line 1787
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->kgy:I

    .line 1788
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ahm:F

    .line 1789
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rz:F

    .line 1790
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->uq:I

    .line 1791
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ct:F

    .line 1792
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->noq:I

    .line 1793
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->yo:I

    .line 1794
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->fi:I

    .line 1795
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->gf:I

    .line 1796
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v2

    if-eqz v2, :cond_0

    move v0, v1

    :cond_0
    iput-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ra:Z

    .line 1797
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->bottomMargin:I

    .line 1798
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->leftMargin:I

    .line 1799
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rightMargin:I

    .line 1800
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->topMargin:I

    .line 1801
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->height:I

    .line 1802
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->width:I

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    .line 1606
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 1542
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->kgy:I

    const/4 p1, 0x0

    .line 1547
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ahm:F

    .line 1552
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rz:F

    const/4 p1, -0x1

    .line 1557
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->uq:I

    const/high16 v0, -0x40800000    # -1.0f

    .line 1562
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ct:F

    .line 1567
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->noq:I

    .line 1572
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->yo:I

    const p1, 0xffffff

    .line 1577
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->fi:I

    .line 1582
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->gf:I

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
    .locals 1

    .line 1614
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    const/4 p1, 0x1

    .line 1542
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->kgy:I

    const/4 p1, 0x0

    .line 1547
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ahm:F

    .line 1552
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rz:F

    const/4 p1, -0x1

    .line 1557
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->uq:I

    const/high16 v0, -0x40800000    # -1.0f

    .line 1562
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ct:F

    .line 1567
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->noq:I

    .line 1572
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->yo:I

    const p1, 0xffffff

    .line 1577
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->fi:I

    .line 1582
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->gf:I

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;)V
    .locals 2

    .line 1591
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    const/4 v0, 0x1

    .line 1542
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->kgy:I

    const/4 v0, 0x0

    .line 1547
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ahm:F

    .line 1552
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rz:F

    const/4 v0, -0x1

    .line 1557
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->uq:I

    const/high16 v1, -0x40800000    # -1.0f

    .line 1562
    iput v1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ct:F

    .line 1567
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->noq:I

    .line 1572
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->yo:I

    const v0, 0xffffff

    .line 1577
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->fi:I

    .line 1582
    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->gf:I

    .line 1593
    iget v0, p1, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->kgy:I

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->kgy:I

    .line 1594
    iget v0, p1, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ahm:F

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ahm:F

    .line 1595
    iget v0, p1, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rz:F

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rz:F

    .line 1596
    iget v0, p1, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->uq:I

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->uq:I

    .line 1597
    iget v0, p1, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ct:F

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ct:F

    .line 1598
    iget v0, p1, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->noq:I

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->noq:I

    .line 1599
    iget v0, p1, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->yo:I

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->yo:I

    .line 1600
    iget v0, p1, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->fi:I

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->fi:I

    .line 1601
    iget v0, p1, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->gf:I

    iput v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->gf:I

    .line 1602
    iget-boolean p1, p1, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ra:Z

    iput-boolean p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ra:Z

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 1629
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->height:I

    return v0
.end method

.method public ahm(F)V
    .locals 0

    .line 1664
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rz:F

    return-void
.end method

.method public ahm(I)V
    .locals 0

    .line 1695
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->yo:I

    return-void
.end method

.method public at()F
    .locals 1

    .line 1730
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ct:F

    return v0
.end method

.method public ct()F
    .locals 1

    .line 1659
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rz:F

    return v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public dg()I
    .locals 1

    .line 1755
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->bottomMargin:I

    return v0
.end method

.method public fi()I
    .locals 1

    .line 1690
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->yo:I

    return v0
.end method

.method public gf()I
    .locals 1

    .line 1700
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->fi:I

    return v0
.end method

.method public kgy()I
    .locals 1

    .line 1619
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->width:I

    return v0
.end method

.method public kgy(F)V
    .locals 0

    .line 1654
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ahm:F

    return-void
.end method

.method public kgy(I)V
    .locals 0

    .line 1685
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->noq:I

    return-void
.end method

.method public kus()I
    .locals 1

    .line 1745
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->topMargin:I

    return v0
.end method

.method public noq()I
    .locals 1

    .line 1670
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->uq:I

    return v0
.end method

.method public nu()Z
    .locals 1

    .line 1720
    iget-boolean v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ra:Z

    return v0
.end method

.method public ra()I
    .locals 1

    .line 1710
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->gf:I

    return v0
.end method

.method public rz()I
    .locals 1

    .line 1639
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->kgy:I

    return v0
.end method

.method public rz(F)V
    .locals 0

    .line 1735
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ct:F

    return-void
.end method

.method public rz(I)V
    .locals 0

    .line 1644
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->kgy:I

    return-void
.end method

.method public twf()I
    .locals 1

    .line 1740
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->leftMargin:I

    return v0
.end method

.method public uq()F
    .locals 1

    .line 1649
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ahm:F

    return v0
.end method

.method public uq(I)V
    .locals 0

    .line 1675
    iput p1, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->uq:I

    return-void
.end method

.method public vs()I
    .locals 1

    .line 1750
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rightMargin:I

    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1765
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->kgy:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1766
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ahm:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 1767
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rz:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 1768
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->uq:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1769
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ct:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 1770
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->noq:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1771
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->yo:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1772
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->fi:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1773
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->gf:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1774
    iget-boolean p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->ra:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 1775
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->bottomMargin:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1776
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->leftMargin:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1777
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->rightMargin:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1778
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->topMargin:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1779
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->height:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 1780
    iget p2, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->width:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

.method public yo()I
    .locals 1

    .line 1680
    iget v0, p0, Lcom/bytedance/adsdk/ugeno/noq/ct$kgy;->noq:I

    return v0
.end method
