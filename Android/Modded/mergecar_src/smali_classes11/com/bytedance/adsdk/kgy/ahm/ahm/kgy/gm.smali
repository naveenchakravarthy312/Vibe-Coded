.class public Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/gm;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;


# instance fields
.field private kgy:Lcom/bytedance/adsdk/kgy/ahm/uq/uq;


# direct methods
.method public constructor <init>(Lcom/bytedance/adsdk/kgy/ahm/uq/uq;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/gm;->kgy:Lcom/bytedance/adsdk/kgy/ahm/uq/uq;

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/gm;->kgy:Lcom/bytedance/adsdk/kgy/ahm/uq/uq;

    invoke-virtual {v0}, Lcom/bytedance/adsdk/kgy/ahm/uq/uq;->kgy()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public kgy()Lcom/bytedance/adsdk/kgy/ahm/uq/ct;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/gm;->kgy:Lcom/bytedance/adsdk/kgy/ahm/uq/uq;

    return-object v0
.end method

.method public kgy(Ljava/util/Map;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 20
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/gm;->ahm()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
