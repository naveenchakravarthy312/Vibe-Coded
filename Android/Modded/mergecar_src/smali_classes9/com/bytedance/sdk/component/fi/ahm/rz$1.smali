.class Lcom/bytedance/sdk/component/fi/ahm/rz$1;
.super Lcom/bytedance/sdk/component/fi/kgy/kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/fi/ahm/rz;->ahm(Lcom/bytedance/sdk/component/fi/kgy/kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/sdk/component/fi/ahm/rz;

.field final synthetic kgy:Lcom/bytedance/sdk/component/fi/kgy/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/fi/ahm/rz;Lcom/bytedance/sdk/component/fi/kgy/kgy;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/bytedance/sdk/component/fi/ahm/rz$1;->ahm:Lcom/bytedance/sdk/component/fi/ahm/rz;

    iput-object p2, p0, Lcom/bytedance/sdk/component/fi/ahm/rz$1;->kgy:Lcom/bytedance/sdk/component/fi/kgy/kgy;

    invoke-direct {p0}, Lcom/bytedance/sdk/component/fi/kgy/kgy;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Lcom/bytedance/sdk/component/fi/ahm;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 189
    invoke-virtual {p2}, Lcom/bytedance/sdk/component/fi/ahm;->noq()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 190
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm/rz$1;->ahm:Lcom/bytedance/sdk/component/fi/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/fi/ahm/rz;->fi()V

    goto :goto_0

    .line 192
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm/rz$1;->ahm:Lcom/bytedance/sdk/component/fi/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/fi/ahm/rz;->gf()V

    .line 195
    :goto_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm/rz$1;->kgy:Lcom/bytedance/sdk/component/fi/kgy/kgy;

    if-eqz v0, :cond_1

    .line 196
    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/component/fi/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Lcom/bytedance/sdk/component/fi/ahm;)V

    :cond_1
    return-void
.end method

.method public kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Ljava/io/IOException;)V
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm/rz$1;->ahm:Lcom/bytedance/sdk/component/fi/ahm/rz;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/fi/ahm/rz;->gf()V

    .line 204
    iget-object v0, p0, Lcom/bytedance/sdk/component/fi/ahm/rz$1;->kgy:Lcom/bytedance/sdk/component/fi/kgy/kgy;

    if-eqz v0, :cond_0

    .line 205
    invoke-virtual {v0, p1, p2}, Lcom/bytedance/sdk/component/fi/kgy/kgy;->kgy(Lcom/bytedance/sdk/component/fi/ahm/rz;Ljava/io/IOException;)V

    :cond_0
    return-void
.end method
