.class Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/twf/yo;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;->fi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 2

    .line 49
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/twf/yo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 50
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;)Lcom/bytedance/sdk/openadsdk/twf/yo;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/twf/yo;->kgy()V

    return-void

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;->kgy(Lcom/bytedance/sdk/openadsdk/ay/kgy/ahm;Z)Z

    return-void
.end method
