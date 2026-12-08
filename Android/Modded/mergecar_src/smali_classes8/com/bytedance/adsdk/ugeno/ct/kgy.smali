.class public Lcom/bytedance/adsdk/ugeno/ct/kgy;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ugeno/ct/gf;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ugeno/ct/fi;",
            ">;"
        }
    .end annotation

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 23
    new-instance v1, Lcom/bytedance/adsdk/ugeno/ct/kgy$1;

    const-string v2, "slide"

    invoke-direct {v1, p0, v2}, Lcom/bytedance/adsdk/ugeno/ct/kgy$1;-><init>(Lcom/bytedance/adsdk/ugeno/ct/kgy;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 30
    new-instance v1, Lcom/bytedance/adsdk/ugeno/ct/kgy$2;

    const-string v2, "tap"

    invoke-direct {v1, p0, v2}, Lcom/bytedance/adsdk/ugeno/ct/kgy$2;-><init>(Lcom/bytedance/adsdk/ugeno/ct/kgy;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    new-instance v1, Lcom/bytedance/adsdk/ugeno/ct/kgy$3;

    const-string v2, "timer"

    invoke-direct {v1, p0, v2}, Lcom/bytedance/adsdk/ugeno/ct/kgy$3;-><init>(Lcom/bytedance/adsdk/ugeno/ct/kgy;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    new-instance v1, Lcom/bytedance/adsdk/ugeno/ct/kgy$4;

    const-string v2, "touchStart"

    invoke-direct {v1, p0, v2}, Lcom/bytedance/adsdk/ugeno/ct/kgy$4;-><init>(Lcom/bytedance/adsdk/ugeno/ct/kgy;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    new-instance v1, Lcom/bytedance/adsdk/ugeno/ct/kgy$5;

    const-string v2, "touchEnd"

    invoke-direct {v1, p0, v2}, Lcom/bytedance/adsdk/ugeno/ct/kgy$5;-><init>(Lcom/bytedance/adsdk/ugeno/ct/kgy;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    new-instance v1, Lcom/bytedance/adsdk/ugeno/ct/kgy$6;

    const-string v2, "animateState"

    invoke-direct {v1, p0, v2}, Lcom/bytedance/adsdk/ugeno/ct/kgy$6;-><init>(Lcom/bytedance/adsdk/ugeno/ct/kgy;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    new-instance v1, Lcom/bytedance/adsdk/ugeno/ct/kgy$7;

    const-string v2, "timerState"

    invoke-direct {v1, p0, v2}, Lcom/bytedance/adsdk/ugeno/ct/kgy$7;-><init>(Lcom/bytedance/adsdk/ugeno/ct/kgy;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method
