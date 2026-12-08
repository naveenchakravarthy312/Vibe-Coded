.class Lcom/bytedance/adsdk/ahm/noq$7$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/adsdk/ahm/noq$7;->onAnimationStart(Landroid/animation/Animator;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/adsdk/ahm/noq$7;

.field final synthetic kgy:J


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ahm/noq$7;J)V
    .locals 0

    .line 316
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/noq$7$1;->ahm:Lcom/bytedance/adsdk/ahm/noq$7;

    iput-wide p2, p0, Lcom/bytedance/adsdk/ahm/noq$7$1;->kgy:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 319
    const-string v0, "TMe"

    const-string v1, "--==-- lottie real start play"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$7$1;->ahm:Lcom/bytedance/adsdk/ahm/noq$7;

    iget-object v0, v0, Lcom/bytedance/adsdk/ahm/noq$7;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/ahm/noq;->setVisibility(I)V

    .line 321
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$7$1;->ahm:Lcom/bytedance/adsdk/ahm/noq$7;

    iget-object v0, v0, Lcom/bytedance/adsdk/ahm/noq$7;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/noq;->kgy()V

    .line 323
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/noq$7$1;->ahm:Lcom/bytedance/adsdk/ahm/noq$7;

    iget-object v0, v0, Lcom/bytedance/adsdk/ahm/noq$7;->kgy:Lcom/bytedance/adsdk/ahm/noq;

    iget-wide v1, p0, Lcom/bytedance/adsdk/ahm/noq$7$1;->kgy:J

    invoke-static {v0, v1, v2}, Lcom/bytedance/adsdk/ahm/noq;->kgy(Lcom/bytedance/adsdk/ahm/noq;J)V

    return-void
.end method
