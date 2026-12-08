.class Lcom/bytedance/sdk/openadsdk/at/kgy/rz$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/twf/uq;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/at/kgy/rz;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/component/kgy/ct;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/at/kgy/rz;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/at/kgy/rz;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/at/kgy/rz;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(ZLcom/bytedance/sdk/openadsdk/core/model/kgy;)V
    .locals 3

    .line 65
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    if-eqz p1, :cond_0

    .line 67
    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/core/uxe;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/kgy;)Lorg/json/JSONArray;

    move-result-object p1

    .line 68
    const-string p2, "creatives"

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 69
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/at/kgy/rz;

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/at/kgy/rz;->kgy(Lcom/bytedance/sdk/openadsdk/at/kgy/rz;Ljava/lang/Object;)V

    return-void

    .line 71
    :cond_0
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/rz$2;->kgy:Lcom/bytedance/sdk/openadsdk/at/kgy/rz;

    invoke-static {p1, v0}, Lcom/bytedance/sdk/openadsdk/at/kgy/rz;->ahm(Lcom/bytedance/sdk/openadsdk/at/kgy/rz;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 76
    const-string p2, "VOAMkS+zaMOFTg=="

    const/16 v0, 0x4c

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE4YCojpS6iqQUfJkwpRC2Fk="

    const-string v2, "f+EKkBedbdSmWNhQohS0P1T8JrQQpWfErU/DVYMV5Ho="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
