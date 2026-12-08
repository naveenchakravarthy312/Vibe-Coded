.class public Lcom/bytedance/adsdk/ahm/ra;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/adsdk/ahm/ra$kgy;
    }
.end annotation


# instance fields
.field private final ahm:I

.field private final ct:Ljava/lang/String;

.field private final fi:Ljava/lang/String;

.field private final gf:[[I

.field private final kgy:I

.field private final noq:Ljava/lang/String;

.field private nu:Landroid/graphics/Bitmap;

.field private final ra:Lorg/json/JSONArray;

.field private final rz:Ljava/lang/String;

.field private final uq:Ljava/lang/String;

.field private final yo:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/ra$kgy;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;[[ILorg/json/JSONArray;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/ra$kgy;",
            ">;",
            "Ljava/lang/String;",
            "[[I",
            "Lorg/json/JSONArray;",
            ")V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Lcom/bytedance/adsdk/ahm/ra;->kgy:I

    .line 40
    iput p2, p0, Lcom/bytedance/adsdk/ahm/ra;->ahm:I

    .line 41
    iput-object p3, p0, Lcom/bytedance/adsdk/ahm/ra;->rz:Ljava/lang/String;

    .line 42
    iput-object p4, p0, Lcom/bytedance/adsdk/ahm/ra;->uq:Ljava/lang/String;

    .line 43
    iput-object p5, p0, Lcom/bytedance/adsdk/ahm/ra;->ct:Ljava/lang/String;

    .line 44
    iput-object p6, p0, Lcom/bytedance/adsdk/ahm/ra;->noq:Ljava/lang/String;

    .line 45
    iput-object p7, p0, Lcom/bytedance/adsdk/ahm/ra;->yo:Ljava/util/List;

    .line 46
    iput-object p8, p0, Lcom/bytedance/adsdk/ahm/ra;->fi:Ljava/lang/String;

    .line 47
    iput-object p9, p0, Lcom/bytedance/adsdk/ahm/ra;->gf:[[I

    .line 48
    iput-object p10, p0, Lcom/bytedance/adsdk/ahm/ra;->ra:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public ahm()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/bytedance/adsdk/ahm/ra;->ahm:I

    return v0
.end method

.method public ct()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ra;->fi:Ljava/lang/String;

    return-object v0
.end method

.method public fi()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ra;->rz:Ljava/lang/String;

    return-object v0
.end method

.method public gf()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ra;->uq:Ljava/lang/String;

    return-object v0
.end method

.method public kgy()I
    .locals 1

    .line 52
    iget v0, p0, Lcom/bytedance/adsdk/ahm/ra;->kgy:I

    return v0
.end method

.method public kgy(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/ra;->nu:Landroid/graphics/Bitmap;

    return-void
.end method

.method public noq()[[I
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ra;->gf:[[I

    return-object v0
.end method

.method public nu()Landroid/graphics/Bitmap;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ra;->nu:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public ra()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ra;->ct:Ljava/lang/String;

    return-object v0
.end method

.method public rz()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/bytedance/adsdk/ahm/ra$kgy;",
            ">;"
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ra;->yo:Ljava/util/List;

    return-object v0
.end method

.method public uq()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ra;->noq:Ljava/lang/String;

    return-object v0
.end method

.method public yo()Lorg/json/JSONArray;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/ra;->ra:Lorg/json/JSONArray;

    return-object v0
.end method
