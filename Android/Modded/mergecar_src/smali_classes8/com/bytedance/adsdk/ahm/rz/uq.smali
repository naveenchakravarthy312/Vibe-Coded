.class public Lcom/bytedance/adsdk/ahm/rz/uq;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final ahm:C

.field private final ct:Ljava/lang/String;

.field private final kgy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/dg;",
            ">;"
        }
    .end annotation
.end field

.field private final noq:Ljava/lang/String;

.field private final rz:D

.field private final uq:D


# direct methods
.method public constructor <init>(Ljava/util/List;CDDLjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/dg;",
            ">;CDD",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/uq;->kgy:Ljava/util/List;

    .line 31
    iput-char p2, p0, Lcom/bytedance/adsdk/ahm/rz/uq;->ahm:C

    .line 32
    iput-wide p3, p0, Lcom/bytedance/adsdk/ahm/rz/uq;->rz:D

    .line 33
    iput-wide p5, p0, Lcom/bytedance/adsdk/ahm/rz/uq;->uq:D

    .line 34
    iput-object p7, p0, Lcom/bytedance/adsdk/ahm/rz/uq;->ct:Ljava/lang/String;

    .line 35
    iput-object p8, p0, Lcom/bytedance/adsdk/ahm/rz/uq;->noq:Ljava/lang/String;

    return-void
.end method

.method public static kgy(CLjava/lang/String;Ljava/lang/String;)I
    .locals 0

    mul-int/lit8 p0, p0, 0x1f

    .line 16
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    add-int/2addr p0, p1

    mul-int/lit8 p0, p0, 0x1f

    .line 17
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public ahm()D
    .locals 2

    .line 43
    iget-wide v0, p0, Lcom/bytedance/adsdk/ahm/rz/uq;->uq:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    .line 47
    iget-char v0, p0, Lcom/bytedance/adsdk/ahm/rz/uq;->ahm:C

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/rz/uq;->noq:Ljava/lang/String;

    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/rz/uq;->ct:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/bytedance/adsdk/ahm/rz/uq;->kgy(CLjava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public kgy()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/rz/ahm/dg;",
            ">;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/uq;->kgy:Ljava/util/List;

    return-object v0
.end method
