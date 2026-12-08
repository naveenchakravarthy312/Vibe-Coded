.class Lcom/bytedance/sdk/openadsdk/uq/twf$2$1;
.super Lcom/bytedance/sdk/component/fi/kgy/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/uq/twf$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/uq/twf$2;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/uq/twf$2;)V
    .locals 0

    .line 851
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2$1;->kgy:Lcom/bytedance/sdk/openadsdk/uq/twf$2;

    invoke-direct {p0}, Lcom/bytedance/sdk/component/fi/kgy/kgy;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Lcom/bytedance/sdk/component/fi/ahm;)V
    .locals 3

    .line 855
    :try_start_0
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->uq()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/bytedance/sdk/openadsdk/core/settings/noq;->ahm:Ljava/lang/String;

    .line 856
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2$1;->kgy:Lcom/bytedance/sdk/openadsdk/uq/twf$2;

    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/uq/twf$2;->rz:Lcom/bytedance/sdk/openadsdk/uq/twf;

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2$1;->kgy:Lcom/bytedance/sdk/openadsdk/uq/twf$2;

    iget p2, p2, Lcom/bytedance/sdk/openadsdk/uq/twf$2;->ahm:I

    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/twf$2$1;->kgy:Lcom/bytedance/sdk/openadsdk/uq/twf$2;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/uq/twf$2;->kgy:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/bytedance/sdk/openadsdk/uq/twf;->kgy(Lcom/bytedance/sdk/openadsdk/uq/twf;ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 857
    const-string p2, "VOAfkBCsZsmTTw=="

    const/16 v0, 0x359

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE4kHpSZP"

    const-string v2, "d+8jkQqybveBTdJxgxbkeh+/"

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 858
    const-string p2, "LandingPageLog"

    const-string v0, "TTWebViewClient : onPageFinished"

    invoke-static {p2, v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Ljava/io/IOException;)V
    .locals 0

    return-void
.end method
