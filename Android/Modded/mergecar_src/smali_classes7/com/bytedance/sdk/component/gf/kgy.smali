.class public Lcom/bytedance/sdk/component/gf/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static kgy:Lcom/bytedance/sdk/component/kgy;


# direct methods
.method public static kgy(Lcom/bytedance/sdk/component/kgy;)V
    .locals 0

    .line 9
    sput-object p0, Lcom/bytedance/sdk/component/gf/kgy;->kgy:Lcom/bytedance/sdk/component/kgy;

    return-void
.end method

.method public static kgy(Ljava/lang/Runnable;)V
    .locals 1

    .line 13
    sget-object v0, Lcom/bytedance/sdk/component/gf/kgy;->kgy:Lcom/bytedance/sdk/component/kgy;

    if-nez v0, :cond_0

    return-void

    .line 16
    :cond_0
    invoke-interface {v0, p0}, Lcom/bytedance/sdk/component/kgy;->kgy(Ljava/lang/Runnable;)V

    return-void
.end method
