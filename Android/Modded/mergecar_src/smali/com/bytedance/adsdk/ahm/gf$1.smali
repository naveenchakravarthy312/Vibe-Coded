.class Lcom/bytedance/adsdk/ahm/gf$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ahm/gf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/adsdk/ahm/gf;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ahm/gf;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf$1;->kgy:Lcom/bytedance/adsdk/ahm/gf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 94
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/gf$1;->kgy:Lcom/bytedance/adsdk/ahm/gf;

    invoke-static {p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Lcom/bytedance/adsdk/ahm/gf;)Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 95
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/gf$1;->kgy:Lcom/bytedance/adsdk/ahm/gf;

    invoke-static {p1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(Lcom/bytedance/adsdk/ahm/gf;)Lcom/bytedance/adsdk/ahm/rz/rz/ahm;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/gf$1;->kgy:Lcom/bytedance/adsdk/ahm/gf;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/gf;->ahm(Lcom/bytedance/adsdk/ahm/gf;)Lcom/bytedance/adsdk/ahm/noq/rz;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq/rz;->noq()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/bytedance/adsdk/ahm/rz/rz/ahm;->kgy(F)V

    :cond_0
    return-void
.end method
