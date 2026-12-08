.class Lcom/bytedance/sdk/openadsdk/kus/rz$3$2;
.super Lcom/bytedance/sdk/openadsdk/core/widget/kgy/uq;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kus/rz$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/kus/rz$3;

.field final synthetic kgy:Lcom/bytedance/sdk/component/ra/fi;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kus/rz$3;Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/uq/twf;Lcom/bytedance/sdk/component/ra/fi;)V
    .locals 0

    .line 302
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$2;->ahm:Lcom/bytedance/sdk/openadsdk/kus/rz$3;

    iput-object p4, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$2;->kgy:Lcom/bytedance/sdk/component/ra/fi;

    invoke-direct {p0, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/uq;-><init>(Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/uq/twf;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 0

    .line 305
    invoke-super {p0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/widget/kgy/uq;->onProgressChanged(Landroid/webkit/WebView;I)V

    const/16 p1, 0x64

    if-ne p2, p1, :cond_0

    .line 307
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/rz$3$2;->kgy:Lcom/bytedance/sdk/component/ra/fi;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/bytedance/sdk/component/ra/fi;->setPreProgressHundred(Z)V

    :cond_0
    return-void
.end method
