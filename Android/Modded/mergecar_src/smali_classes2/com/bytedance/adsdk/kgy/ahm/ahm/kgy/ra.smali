.class public Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;


# instance fields
.field private ahm:Ljava/lang/String;

.field private kgy:[Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

.field private rz:Lcom/bytedance/adsdk/kgy/ahm/kgy/kgy;

.field private uq:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->ahm:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 4

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 64
    iget-object v1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->ahm:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    iget-object v1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->kgy:[Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    if-eqz v1, :cond_0

    array-length v1, v1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    .line 66
    :goto_0
    iget-object v2, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->kgy:[Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 67
    aget-object v2, v2, v1

    invoke-interface {v2}, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;->ahm()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 70
    :cond_0
    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public kgy()Lcom/bytedance/adsdk/kgy/ahm/uq/ct;
    .locals 1

    .line 58
    sget-object v0, Lcom/bytedance/adsdk/kgy/ahm/uq/ahm;->kgy:Lcom/bytedance/adsdk/kgy/ahm/uq/ahm;

    return-object v0
.end method

.method public kgy(Ljava/util/Map;)Ljava/lang/Object;
    .locals 4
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

    .line 40
    new-instance v0, Lcom/bytedance/adsdk/kgy/ahm/kgy/kgy;

    invoke-direct {v0}, Lcom/bytedance/adsdk/kgy/ahm/kgy/kgy;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->rz:Lcom/bytedance/adsdk/kgy/ahm/kgy/kgy;

    .line 41
    iget-object v1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->ahm:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/bytedance/adsdk/kgy/ahm/kgy/kgy;->kgy(Ljava/lang/String;)V

    .line 42
    iget-object v0, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->kgy:[Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 43
    :goto_0
    iget-object v2, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->kgy:[Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 44
    aget-object v2, v2, v1

    if-eqz v2, :cond_0

    .line 47
    invoke-interface {v2, p1}, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;->kgy(Ljava/util/Map;)Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v0, v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 50
    :cond_1
    iget-object v1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->rz:Lcom/bytedance/adsdk/kgy/ahm/kgy/kgy;

    invoke-virtual {v1, v0}, Lcom/bytedance/adsdk/kgy/ahm/kgy/kgy;->kgy([Ljava/lang/Object;)V

    .line 51
    iget-object v1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->ahm:Ljava/lang/String;

    invoke-static {v1}, Lcom/bytedance/adsdk/kgy/lqi;->kgy(Ljava/lang/String;)Lcom/bytedance/adsdk/kgy/dg;

    move-result-object v1

    .line 53
    const-string v2, "default_key"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    invoke-interface {v1, p1, v0}, Lcom/bytedance/adsdk/kgy/dg;->kgy(Lorg/json/JSONObject;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Z)V
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->uq:Z

    return-void
.end method

.method public kgy([Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->kgy:[Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy;

    return-void
.end method

.method public rz()Z
    .locals 1

    .line 35
    iget-boolean v0, p0, Lcom/bytedance/adsdk/kgy/ahm/ahm/kgy/ra;->uq:Z

    return v0
.end method
