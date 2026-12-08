.class public Lcom/bytedance/sdk/component/yo/kgy/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static volatile kgy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/bytedance/sdk/component/yo/kgy/ahm;->kgy:Ljava/util/List;

    return-void
.end method

.method public static ahm()Z
    .locals 1

    .line 76
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq()Lcom/bytedance/sdk/component/yo/kgy/yo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/yo/kgy/yo;->vs()Lcom/bytedance/sdk/component/yo/kgy/ct;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 77
    invoke-static {}, Lcom/bytedance/sdk/component/yo/kgy/yo;->noq()Lcom/bytedance/sdk/component/yo/kgy/yo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/yo/kgy/yo;->ct()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public static ct()V
    .locals 1

    .line 139
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy:Lcom/bytedance/sdk/component/yo/kgy/uq;

    return-void
.end method

.method public static kgy()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 66
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/ahm;->kgy:Ljava/util/List;

    return-object v0
.end method

.method public static kgy(Lcom/bytedance/sdk/component/yo/kgy/kgy;Landroid/content/Context;)V
    .locals 1

    .line 33
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy:Lcom/bytedance/sdk/component/yo/kgy/uq;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy(Lcom/bytedance/sdk/component/yo/kgy/kgy;Landroid/content/Context;)V

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)V
    .locals 1

    .line 144
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy:Lcom/bytedance/sdk/component/yo/kgy/uq;

    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy(Lcom/bytedance/sdk/component/yo/kgy/uq/kgy;)V

    return-void
.end method

.method public static kgy(Ljava/lang/String;Ljava/util/List;ZILjava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;ZI",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 135
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy:Lcom/bytedance/sdk/component/yo/kgy/uq;

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v5, p3

    move-object v6, p4

    invoke-virtual/range {v0 .. v6}, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy(Ljava/lang/String;Ljava/util/List;ZLjava/util/Map;ILjava/lang/String;)V

    return-void
.end method

.method public static kgy(Ljava/lang/String;Z)V
    .locals 1

    .line 131
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy:Lcom/bytedance/sdk/component/yo/kgy/uq;

    invoke-virtual {v0, p0, p1}, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy(Ljava/lang/String;Z)V

    return-void
.end method

.method public static kgy(Z)V
    .locals 1

    .line 61
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy:Lcom/bytedance/sdk/component/yo/kgy/uq;

    invoke-virtual {v0, p0}, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy(Z)V

    return-void
.end method

.method public static rz()V
    .locals 1

    const/4 v0, 0x0

    .line 121
    invoke-static {v0}, Lcom/bytedance/sdk/component/yo/kgy/ahm;->kgy(Z)V

    .line 122
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy:Lcom/bytedance/sdk/component/yo/kgy/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy()V

    return-void
.end method

.method public static uq()V
    .locals 1

    .line 127
    sget-object v0, Lcom/bytedance/sdk/component/yo/kgy/uq;->kgy:Lcom/bytedance/sdk/component/yo/kgy/uq;

    invoke-virtual {v0}, Lcom/bytedance/sdk/component/yo/kgy/uq;->ahm()V

    return-void
.end method
