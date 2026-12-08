.class Lcom/bytedance/adsdk/ahm/twf$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/adsdk/ahm/twf;->kgy()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/adsdk/ahm/twf;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ahm/twf;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/twf$1;->kgy:Lcom/bytedance/adsdk/ahm/twf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 135
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/twf$1;->kgy:Lcom/bytedance/adsdk/ahm/twf;

    invoke-static {v0}, Lcom/bytedance/adsdk/ahm/twf;->kgy(Lcom/bytedance/adsdk/ahm/twf;)Lcom/bytedance/adsdk/ahm/at;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 139
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/at;->kgy()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 140
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/twf$1;->kgy:Lcom/bytedance/adsdk/ahm/twf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/at;->kgy()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/adsdk/ahm/twf;->kgy(Lcom/bytedance/adsdk/ahm/twf;Ljava/lang/Object;)V

    return-void

    .line 142
    :cond_1
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/twf$1;->kgy:Lcom/bytedance/adsdk/ahm/twf;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/ahm/at;->ahm()Ljava/lang/Throwable;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/adsdk/ahm/twf;->kgy(Lcom/bytedance/adsdk/ahm/twf;Ljava/lang/Throwable;)V

    return-void
.end method
