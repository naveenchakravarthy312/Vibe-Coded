.class public Lcom/bytedance/kgy/rz;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/kgy/rz$ct;,
        Lcom/bytedance/kgy/rz$rz;,
        Lcom/bytedance/kgy/rz$uq;,
        Lcom/bytedance/kgy/rz$kgy;,
        Lcom/bytedance/kgy/rz$ahm;
    }
.end annotation


# direct methods
.method public static kgy(Landroid/content/Context;Lcom/bytedance/kgy/rz$ct;)Lcom/bytedance/kgy/uq;
    .locals 1

    .line 25
    invoke-static {p0}, Lcom/bytedance/kgy/kgy/yo;->kgy(Landroid/content/Context;)V

    .line 26
    new-instance v0, Lcom/bytedance/kgy/kgy/ahm;

    invoke-direct {v0, p0, p1}, Lcom/bytedance/kgy/kgy/ahm;-><init>(Landroid/content/Context;Lcom/bytedance/kgy/rz$ct;)V

    return-object v0
.end method

.method public static kgy(Z)V
    .locals 0

    .line 30
    invoke-static {p0}, Lcom/bytedance/kgy/kgy/kgy;->kgy(Z)V

    return-void
.end method
