.class Lcom/bytedance/sdk/openadsdk/ay/noq$55;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/ay/noq$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/ay/noq;->rz()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/ay/noq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/ay/noq;)V
    .locals 0

    .line 1052
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/ay/noq$55;->kgy:Lcom/bytedance/sdk/openadsdk/ay/noq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1055
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/noq$55;->kgy:Lcom/bytedance/sdk/openadsdk/ay/noq;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ay/noq;->kgy(Lcom/bytedance/sdk/openadsdk/ay/noq;)Lcom/bytedance/sdk/openadsdk/ay/fi;

    move-result-object v0

    .line 1056
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1057
    const-string v2, "code"

    if-nez v0, :cond_0

    const/4 p1, -0x1

    .line 1058
    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    return-object v1

    .line 1061
    :cond_0
    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/ay/fi;->fi(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x1

    .line 1062
    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    return-object p1
.end method
