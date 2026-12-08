.class Lcom/bytedance/sdk/openadsdk/core/settings/nu$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/openadsdk/core/settings/nu;

.field final synthetic kgy:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;Ljava/lang/String;)V
    .locals 0

    .line 585
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$4;->kgy:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 588
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$4;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kgy(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    move-result-object v0

    const-string v1, "dyn_draw_engine_url"

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ywg()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 589
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$4;->kgy:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 593
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;->ahm()Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/ct;->rz()V

    return-void
.end method
