.class Lcom/bytedance/adsdk/ahm/rz/rz/kgy$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/kgy/ahm/kgy$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->at()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)V
    .locals 0

    .line 212
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$1;->kgy:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 3

    .line 215
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/kgy$1;->kgy:Lcom/bytedance/adsdk/ahm/rz/rz/kgy;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->rz(Lcom/bytedance/adsdk/ahm/rz/rz/kgy;)Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/kgy/ahm/uq;->gf()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lcom/bytedance/adsdk/ahm/rz/rz/kgy;->kgy(Lcom/bytedance/adsdk/ahm/rz/rz/kgy;Z)V

    return-void
.end method
