.class Lcom/bytedance/sdk/openadsdk/uq/twf$2;
.super Lcom/bytedance/sdk/component/gf/ahm/rz;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:I

.field final synthetic kgy:Ljava/lang/String;

.field final synthetic rz:Lcom/bytedance/sdk/openadsdk/uq/twf;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/uq/twf;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 829
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2;->rz:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2;->kgy:Ljava/lang/String;

    iput p4, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2;->ahm:I

    invoke-direct {p0, p2}, Lcom/bytedance/sdk/component/gf/ahm/rz;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 833
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ikw()Lcom/bytedance/sdk/openadsdk/core/settings/noq;

    move-result-object v0

    .line 834
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2;->rz:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2;->kgy:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Lcom/bytedance/sdk/openadsdk/uq/twf;Lcom/bytedance/sdk/openadsdk/core/settings/noq;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 838
    :cond_0
    sget-object v2, Lcom/bytedance/sdk/openadsdk/core/settings/noq;->ahm:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 839
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2;->rz:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2;->ahm:I

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2;->kgy:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Lcom/bytedance/sdk/openadsdk/uq/twf;ILjava/lang/String;)V

    return-void

    .line 842
    :cond_1
    iget-object v2, v0, Lcom/bytedance/sdk/openadsdk/core/settings/noq;->rz:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz v1, :cond_2

    .line 843
    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/core/settings/noq;->rz:Ljava/lang/String;

    .line 844
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->ahm()Lcom/bytedance/sdk/openadsdk/sx/ahm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/openadsdk/sx/ahm;->rz()Lcom/bytedance/sdk/component/fi/kgy;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bytedance/sdk/component/fi/kgy;->rz()Lcom/bytedance/sdk/component/fi/ahm/ahm;

    move-result-object v1

    .line 845
    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->rz(Ljava/lang/String;)V

    .line 846
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 847
    const-string v2, "content-type"

    const-string v3, "application/json; charset=utf-8"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 848
    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->uq(Ljava/util/Map;)V

    const/16 v0, 0x9

    .line 849
    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->kgy(I)V

    .line 850
    const-string v0, "sendPrefLog"

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->ahm(Ljava/lang/String;)V

    .line 851
    new-instance v0, Lcom/bytedance/sdk/openadsdk/uq/twf$2$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/uq/twf$2$1;-><init>(Lcom/bytedance/sdk/openadsdk/uq/twf$2;)V

    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/fi/ahm/ahm;->ahm(Lcom/bytedance/sdk/component/fi/kgy/kgy;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    .line 867
    const-string v1, "Sfsj"

    const/16 v2, 0x363

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE4kHpSZP"

    const-string v4, "d+8jkQqybveBTdJxgxbkeg=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 868
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
