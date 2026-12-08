.class Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy;->ahm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const-string v0, "Pangle|SafeDK: Execution> Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy$2;->onClick(Landroid/view/View;)V"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    const-string v0, "com.bytedance.sdk"

    const-string v0, "com.bytedance.sdk"

    invoke-static {v0, p1}, Lcom/safedk/android/analytics/brandsafety/creatives/CreativeInfoManager;->onViewClicked(Ljava/lang/String;Landroid/view/View;)V

    invoke-virtual/range {p0 .. p1}, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy$2;->safedk_kgy$2_onClick_09d50f9d593959f094e95bab415372c1(Landroid/view/View;)V

    return-void
.end method

.method public safedk_kgy$2_onClick_09d50f9d593959f094e95bab415372c1(Landroid/view/View;)V
    .locals 0
    .param p1, "p0"    # Landroid/view/View;

    .line 131
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy;)Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy$kgy;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 132
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy$2;->kgy:Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy;

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy;)Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy$kgy;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/kus/kgy/ahm/kgy$kgy;->ahm()V

    :cond_0
    return-void
.end method
