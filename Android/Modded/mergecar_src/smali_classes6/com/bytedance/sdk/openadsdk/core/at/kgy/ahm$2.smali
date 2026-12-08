.class Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;

.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$kgy;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$2;->ahm:Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$kgy;

    if-eqz v0, :cond_0

    .line 123
    invoke-interface {v0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$kgy;->kgy(ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public kgy(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$2;->kgy:Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$kgy;

    if-eqz v0, :cond_0

    .line 116
    invoke-interface {v0, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/at/kgy/ahm$kgy;->kgy(Lorg/json/JSONObject;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
