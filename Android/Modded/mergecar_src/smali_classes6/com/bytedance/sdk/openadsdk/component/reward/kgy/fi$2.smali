.class Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->rz()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(I)V
    .locals 2

    .line 130
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;

    invoke-static {v0}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 133
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->kgy(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;I)I

    .line 135
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;

    iget-object v0, v0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->um:Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy;->kgy(Lcom/bytedance/sdk/openadsdk/ay/kgy/kgy$kgy;)V

    .line 136
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi$2;->kgy:Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;

    invoke-static {v0, p1}, Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;->ahm(Lcom/bytedance/sdk/openadsdk/component/reward/kgy/fi;I)V

    return-void
.end method
