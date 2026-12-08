.class Lcom/bytedance/adsdk/ahm/rz/rz/gf$kgy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ahm/rz/rz/gf;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "kgy"
.end annotation


# instance fields
.field private ahm:F

.field private kgy:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 614
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 615
    const-string v0, ""

    iput-object v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/gf$kgy;->kgy:Ljava/lang/String;

    const/4 v0, 0x0

    .line 616
    iput v0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/gf$kgy;->ahm:F

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/adsdk/ahm/rz/rz/gf$1;)V
    .locals 0

    .line 614
    invoke-direct {p0}, Lcom/bytedance/adsdk/ahm/rz/rz/gf$kgy;-><init>()V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/adsdk/ahm/rz/rz/gf$kgy;)Ljava/lang/String;
    .locals 0

    .line 614
    iget-object p0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/gf$kgy;->kgy:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic kgy(Lcom/bytedance/adsdk/ahm/rz/rz/gf$kgy;)F
    .locals 0

    .line 614
    iget p0, p0, Lcom/bytedance/adsdk/ahm/rz/rz/gf$kgy;->ahm:F

    return p0
.end method


# virtual methods
.method kgy(Ljava/lang/String;F)V
    .locals 0

    .line 619
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/rz/rz/gf$kgy;->kgy:Ljava/lang/String;

    .line 620
    iput p2, p0, Lcom/bytedance/adsdk/ahm/rz/rz/gf$kgy;->ahm:F

    return-void
.end method
