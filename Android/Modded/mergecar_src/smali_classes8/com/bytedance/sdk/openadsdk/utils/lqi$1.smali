.class final Lcom/bytedance/sdk/openadsdk/utils/lqi$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/utils/ahm$ahm;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/utils/lqi;->ahm(Landroid/content/Context;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field final synthetic kgy:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/utils/lqi$1;->kgy:Ljava/lang/String;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/utils/lqi$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 4

    .line 104
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/utils/lqi$1;->kgy:Ljava/lang/String;

    const/16 v1, 0x64

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/utils/lqi$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/lqi;->kgy(Ljava/lang/String;ILcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;

    move-result-object v0

    const/4 v1, 0x1

    .line 105
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->kgy(Z)V

    const/4 v1, 0x2

    .line 106
    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->ahm(I)V

    .line 107
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;)V

    .line 108
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/utils/lqi$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "boc_success"

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/uq/rz;->ahm(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method public kgy(Ljava/lang/Throwable;)V
    .locals 3

    .line 113
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 114
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/utils/lqi$1;->kgy:Ljava/lang/String;

    const/4 v1, 0x7

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/utils/lqi$1;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/utils/lqi;->kgy(Ljava/lang/String;ILcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;

    move-result-object v0

    .line 115
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->rz(Ljava/lang/String;)V

    const/4 p1, 0x2

    .line 116
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;->ahm(I)V

    .line 117
    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/uq/rz;->kgy(Lcom/bytedance/sdk/openadsdk/dg/kgy/ahm;)V

    return-void
.end method
