.class public Lcom/bytedance/sdk/component/noq/ahm/ahm/kgy;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/noq/ahm/ahm/noq;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/bytedance/sdk/component/noq/ahm/ahm/noq;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private kgy(Lcom/bytedance/sdk/component/noq/ahm/rz/rz;)Z
    .locals 2

    .line 36
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->nu()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    return v0
.end method


# virtual methods
.method public kgy()Ljava/lang/String;
    .locals 1

    .line 45
    const-string v0, "bitmap_cache"

    return-object v0
.end method

.method public kgy(Lcom/bytedance/sdk/component/noq/ahm/rz/rz;Lcom/bytedance/sdk/component/noq/fpp;Lcom/bytedance/sdk/component/noq/ahm/rz/kgy;)Z
    .locals 3

    .line 19
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->fi()Ljava/lang/String;

    move-result-object p2

    .line 20
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->kgy()Ljava/lang/String;

    .line 21
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->xh()Lcom/bytedance/sdk/component/noq/ahm;

    move-result-object v0

    .line 22
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->dg()Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    move-result-object v1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 23
    invoke-interface {v0}, Lcom/bytedance/sdk/component/noq/ahm;->ct()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-direct {p0, p1}, Lcom/bytedance/sdk/component/noq/ahm/ahm/kgy;->kgy(Lcom/bytedance/sdk/component/noq/ahm/rz/rz;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 24
    invoke-virtual {v1, v0}, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->kgy(Lcom/bytedance/sdk/component/noq/ahm;)Lcom/bytedance/sdk/component/noq/xh;

    move-result-object v0

    .line 25
    invoke-interface {v0, p2}, Lcom/bytedance/sdk/component/noq/xh;->kgy(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;

    if-eqz p2, :cond_0

    .line 27
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz;->kgy()Ljava/lang/String;

    .line 28
    new-instance v0, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;

    invoke-direct {v0}, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/bytedance/sdk/component/noq/ahm/rz/uq;->kgy(Lcom/bytedance/sdk/component/noq/ahm/rz/rz;Ljava/lang/Object;Ljava/util/Map;Z)Lcom/bytedance/sdk/component/noq/ahm/rz/uq;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/kgy;->kgy(Lcom/bytedance/sdk/component/noq/nu;)V

    return v2

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
