.class final Lcom/bytedance/sdk/component/utils/wy$1;
.super Lcom/bytedance/sdk/component/utils/ioy$kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/utils/wy;->kgy(Lcom/bytedance/sdk/component/ra/fi$rz;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/component/ra/fi$rz;

.field final synthetic kgy:Z


# direct methods
.method constructor <init>(ZLcom/bytedance/sdk/component/ra/fi$rz;)V
    .locals 0

    .line 133
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/utils/wy$1;->kgy:Z

    iput-object p2, p0, Lcom/bytedance/sdk/component/utils/wy$1;->ahm:Lcom/bytedance/sdk/component/ra/fi$rz;

    invoke-direct {p0}, Lcom/bytedance/sdk/component/utils/ioy$kgy;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()Lorg/json/JSONObject;
    .locals 6

    .line 136
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 138
    :try_start_0
    const-string v1, "is_new"

    iget-boolean v2, p0, Lcom/bytedance/sdk/component/utils/wy$1;->kgy:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 139
    const-string v1, "scene"

    iget-object v2, p0, Lcom/bytedance/sdk/component/utils/wy$1;->ahm:Lcom/bytedance/sdk/component/ra/fi$rz;

    iget-object v2, v2, Lcom/bytedance/sdk/component/ra/fi$rz;->vs:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 140
    const-string v2, "XOsjkBG9fcKqefhzoxOqLVj6HZQRvWTU"

    const/16 v3, 0x8c

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE5kFqSRI"

    const-string v5, "bOsvowq5fuiCQNJemDCsJFTtLIEMrnqD0Q=="

    invoke-static {v1, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method
