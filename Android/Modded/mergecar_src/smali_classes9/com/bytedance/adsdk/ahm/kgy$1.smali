.class Lcom/bytedance/adsdk/ahm/kgy$1;
.super Lcom/bytedance/adsdk/ahm/vs;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/adsdk/ahm/kgy;->ahm()Lcom/bytedance/adsdk/ahm/vs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/adsdk/ahm/vs<",
        "TE;TE;>;"
    }
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/adsdk/ahm/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ahm/kgy;)V
    .locals 0

    .line 608
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/kgy$1;->kgy:Lcom/bytedance/adsdk/ahm/kgy;

    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/vs;-><init>()V

    return-void
.end method


# virtual methods
.method protected ahm()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "TE;TE;>;"
        }
    .end annotation

    .line 631
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "not a map"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected kgy()I
    .locals 1

    .line 611
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy$1;->kgy:Lcom/bytedance/adsdk/ahm/kgy;

    iget v0, v0, Lcom/bytedance/adsdk/ahm/kgy;->ahm:I

    return v0
.end method

.method protected kgy(Ljava/lang/Object;)I
    .locals 1

    .line 621
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy$1;->kgy:Lcom/bytedance/adsdk/ahm/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/kgy;->kgy(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method protected kgy(II)Ljava/lang/Object;
    .locals 0

    .line 616
    iget-object p2, p0, Lcom/bytedance/adsdk/ahm/kgy$1;->kgy:Lcom/bytedance/adsdk/ahm/kgy;

    iget-object p2, p2, Lcom/bytedance/adsdk/ahm/kgy;->kgy:[Ljava/lang/Object;

    aget-object p1, p2, p1

    return-object p1
.end method

.method protected kgy(I)V
    .locals 1

    .line 646
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy$1;->kgy:Lcom/bytedance/adsdk/ahm/kgy;

    invoke-virtual {v0, p1}, Lcom/bytedance/adsdk/ahm/kgy;->rz(I)Ljava/lang/Object;

    return-void
.end method

.method protected rz()V
    .locals 1

    .line 651
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy$1;->kgy:Lcom/bytedance/adsdk/ahm/kgy;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/kgy;->clear()V

    return-void
.end method
