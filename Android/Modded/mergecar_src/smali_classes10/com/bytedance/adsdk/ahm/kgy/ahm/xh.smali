.class public Lcom/bytedance/adsdk/ahm/kgy/ahm/xh;
.super Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "A:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy<",
        "TK;TA;>;"
    }
.end annotation


# virtual methods
.method public ahm()V
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/xh;->rz:Lcom/bytedance/adsdk/ahm/yo/ahm;

    if-eqz v0, :cond_0

    .line 36
    invoke-super {p0}, Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy;->ahm()V

    :cond_0
    return-void
.end method

.method kgy(Lcom/bytedance/adsdk/ahm/yo/kgy;F)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bytedance/adsdk/ahm/yo/kgy<",
            "TK;>;F)TA;"
        }
    .end annotation

    const/4 p1, 0x0

    .line 46
    throw p1
.end method

.method public kgy(F)V
    .locals 0

    .line 23
    iput p1, p0, Lcom/bytedance/adsdk/ahm/kgy/ahm/xh;->ahm:F

    return-void
.end method

.method noq()F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public yo()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TA;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 42
    throw v0
.end method
