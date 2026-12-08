.class Lcom/bytedance/sdk/openadsdk/uq/sx$26;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/uq/sx;->kgy(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/uq/sx;

.field final synthetic kgy:I


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/uq/sx;I)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/uq/sx$26;->ahm:Lcom/bytedance/sdk/openadsdk/uq/sx;

    iput p2, p0, Lcom/bytedance/sdk/openadsdk/uq/sx$26;->kgy:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 144
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 145
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 146
    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/uq/sx$26;->ahm:Lcom/bytedance/sdk/openadsdk/uq/sx;

    const-string v4, "ts"

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v3, v2, v4, v0}, Lcom/bytedance/sdk/openadsdk/uq/sx;->kgy(Lcom/bytedance/sdk/openadsdk/uq/sx;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 147
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/sx$26;->ahm:Lcom/bytedance/sdk/openadsdk/uq/sx;

    iget v1, p0, Lcom/bytedance/sdk/openadsdk/uq/sx$26;->kgy:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "backup_type"

    invoke-static {v0, v2, v3, v1}, Lcom/bytedance/sdk/openadsdk/uq/sx;->kgy(Lcom/bytedance/sdk/openadsdk/uq/sx;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 148
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/uq/sx$26;->ahm:Lcom/bytedance/sdk/openadsdk/uq/sx;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/uq/sx;->ahm(Lcom/bytedance/sdk/openadsdk/uq/sx;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "native_render_start"

    invoke-static {v0, v1, v3, v2}, Lcom/bytedance/sdk/openadsdk/uq/sx;->kgy(Lcom/bytedance/sdk/openadsdk/uq/sx;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
