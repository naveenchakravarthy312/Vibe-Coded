.class Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct$1;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;->gf()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct$1;->kgy:Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 66
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/fi;->kgy()V

    .line 67
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct$1;->kgy:Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;

    invoke-static {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;->kgy(Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 70
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct$1;->kgy:Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;->uq()V

    .line 72
    iget-object v0, p0, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct$1;->kgy:Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;->yo()V

    .line 73
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->kgy()Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->rz()Lcom/bytedance/sdk/component/adexpress/kgy/kgy/rz;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 74
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->kgy()Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->rz()Lcom/bytedance/sdk/component/adexpress/kgy/kgy/rz;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/rz;->ahm()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/component/utils/gm;->kgy(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->kgy()Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->rz()Lcom/bytedance/sdk/component/adexpress/kgy/kgy/rz;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 76
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->kgy()Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/kgy;->rz()Lcom/bytedance/sdk/component/adexpress/kgy/kgy/rz;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/kgy/rz;->uq()V

    :cond_0
    return-void
.end method
