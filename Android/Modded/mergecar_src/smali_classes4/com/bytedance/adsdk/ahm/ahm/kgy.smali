.class public Lcom/bytedance/adsdk/ahm/ahm/kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final ahm:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/bytedance/adsdk/ahm/rz/yo<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field private ct:Lcom/bytedance/adsdk/ahm/rz;

.field private final kgy:Lcom/bytedance/adsdk/ahm/rz/yo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/adsdk/ahm/rz/yo<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private noq:Ljava/lang/String;

.field private final rz:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field

.field private final uq:Landroid/content/res/AssetManager;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable$Callback;Lcom/bytedance/adsdk/ahm/rz;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Lcom/bytedance/adsdk/ahm/rz/yo;

    invoke-direct {v0}, Lcom/bytedance/adsdk/ahm/rz/yo;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->kgy:Lcom/bytedance/adsdk/ahm/rz/yo;

    .line 28
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->ahm:Ljava/util/Map;

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->rz:Ljava/util/Map;

    .line 35
    const-string v0, ".ttf"

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->noq:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->ct:Lcom/bytedance/adsdk/ahm/rz;

    .line 39
    instance-of p2, p1, Landroid/view/View;

    if-nez p2, :cond_0

    const/4 p1, 0x0

    .line 41
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->uq:Landroid/content/res/AssetManager;

    return-void

    .line 45
    :cond_0
    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->uq:Landroid/content/res/AssetManager;

    return-void
.end method

.method private ahm(Lcom/bytedance/adsdk/ahm/rz/rz;)Landroid/graphics/Typeface;
    .locals 5

    .line 76
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->kgy()Ljava/lang/String;

    move-result-object v0

    .line 77
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->rz:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Typeface;

    if-eqz v1, :cond_0

    return-object v1

    .line 83
    :cond_0
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->rz()Ljava/lang/String;

    move-result-object v1

    .line 84
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->ahm()Ljava/lang/String;

    move-result-object v2

    .line 85
    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->ct:Lcom/bytedance/adsdk/ahm/rz;

    if-eqz v3, :cond_1

    .line 86
    invoke-virtual {v3, v0, v1, v2}, Lcom/bytedance/adsdk/ahm/rz;->kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3

    if-nez v3, :cond_2

    .line 88
    iget-object v3, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->ct:Lcom/bytedance/adsdk/ahm/rz;

    invoke-virtual {v3, v0}, Lcom/bytedance/adsdk/ahm/rz;->kgy(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 92
    :cond_2
    :goto_0
    iget-object v4, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->ct:Lcom/bytedance/adsdk/ahm/rz;

    if-eqz v4, :cond_4

    if-nez v3, :cond_4

    .line 93
    invoke-virtual {v4, v0, v1, v2}, Lcom/bytedance/adsdk/ahm/rz;->ahm(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    .line 95
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->ct:Lcom/bytedance/adsdk/ahm/rz;

    invoke-virtual {v1, v0}, Lcom/bytedance/adsdk/ahm/rz;->ahm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_3
    if-eqz v1, :cond_4

    .line 99
    :try_start_0
    iget-object v2, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->uq:Landroid/content/res/AssetManager;

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 101
    :catchall_0
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 107
    :cond_4
    :goto_1
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->uq()Landroid/graphics/Typeface;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 108
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->uq()Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1

    :cond_5
    if-nez v3, :cond_6

    .line 112
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "fonts/"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->noq:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 114
    :try_start_1
    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->uq:Landroid/content/res/AssetManager;

    invoke-static {v1, p1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 116
    :catchall_1
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 121
    :cond_6
    :goto_2
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->rz:Ljava/util/Map;

    invoke-interface {p1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v3
.end method

.method private kgy(Landroid/graphics/Typeface;Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 2

    .line 127
    const-string v0, "Italic"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 128
    const-string v1, "Bold"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    const/4 p2, 0x3

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    const/4 p2, 0x2

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    const/4 p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    .line 137
    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Typeface;->getStyle()I

    move-result v0

    if-ne v0, p2, :cond_3

    return-object p1

    .line 141
    :cond_3
    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public kgy(Lcom/bytedance/adsdk/ahm/rz/rz;)Landroid/graphics/Typeface;
    .locals 3

    .line 64
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->kgy:Lcom/bytedance/adsdk/ahm/rz/yo;

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->kgy()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->rz()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/adsdk/ahm/rz/yo;->kgy(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 65
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->ahm:Ljava/util/Map;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->kgy:Lcom/bytedance/adsdk/ahm/rz/yo;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Typeface;

    if-eqz v0, :cond_0

    return-object v0

    .line 69
    :cond_0
    invoke-direct {p0, p1}, Lcom/bytedance/adsdk/ahm/ahm/kgy;->ahm(Lcom/bytedance/adsdk/ahm/rz/rz;)Landroid/graphics/Typeface;

    move-result-object v0

    .line 70
    invoke-virtual {p1}, Lcom/bytedance/adsdk/ahm/rz/rz;->rz()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/bytedance/adsdk/ahm/ahm/kgy;->kgy(Landroid/graphics/Typeface;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    .line 71
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->ahm:Ljava/util/Map;

    iget-object v1, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->kgy:Lcom/bytedance/adsdk/ahm/rz/yo;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public kgy(Lcom/bytedance/adsdk/ahm/rz;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->ct:Lcom/bytedance/adsdk/ahm/rz;

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/ahm/kgy;->noq:Ljava/lang/String;

    return-void
.end method
