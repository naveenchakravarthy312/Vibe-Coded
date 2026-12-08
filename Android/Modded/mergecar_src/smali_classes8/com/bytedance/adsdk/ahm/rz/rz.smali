.class public Lcom/bytedance/adsdk/ahm/rz/rz;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final ahm:Ljava/lang/String;

.field private ct:Landroid/graphics/Typeface;

.field private final kgy:Ljava/lang/String;

.field private final rz:Ljava/lang/String;

.field private final uq:F


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;F)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz;->kgy:Ljava/lang/String;

    .line 24
    iput-object p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz;->ahm:Ljava/lang/String;

    .line 25
    iput-object p3, p0, Lcom/bytedance/adsdk/ahm/rz/rz;->rz:Ljava/lang/String;

    .line 26
    iput p4, p0, Lcom/bytedance/adsdk/ahm/rz/rz;->uq:F

    return-void
.end method


# virtual methods
.method public ahm()Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz;->ahm:Ljava/lang/String;

    return-object v0
.end method

.method public kgy()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz;->kgy:Ljava/lang/String;

    return-object v0
.end method

.method public kgy(Landroid/graphics/Typeface;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz;->ct:Landroid/graphics/Typeface;

    return-void
.end method

.method public rz()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz;->rz:Ljava/lang/String;

    return-object v0
.end method

.method public uq()Landroid/graphics/Typeface;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz;->ct:Landroid/graphics/Typeface;

    return-object v0
.end method
