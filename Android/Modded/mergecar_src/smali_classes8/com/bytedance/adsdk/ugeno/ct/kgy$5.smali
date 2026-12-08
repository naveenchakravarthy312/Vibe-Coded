.class Lcom/bytedance/adsdk/ugeno/ct/kgy$5;
.super Lcom/bytedance/adsdk/ugeno/ct/fi;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/adsdk/ugeno/ct/kgy;->kgy()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/adsdk/ugeno/ct/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ugeno/ct/kgy;Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/bytedance/adsdk/ugeno/ct/kgy$5;->kgy:Lcom/bytedance/adsdk/ugeno/ct/kgy;

    invoke-direct {p0, p2}, Lcom/bytedance/adsdk/ugeno/ct/fi;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public kgy(Landroid/content/Context;)Lcom/bytedance/adsdk/ugeno/ct/uq/rz;
    .locals 1

    .line 54
    new-instance v0, Lcom/bytedance/adsdk/ugeno/ct/uq/twf;

    invoke-direct {v0, p1}, Lcom/bytedance/adsdk/ugeno/ct/uq/twf;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
