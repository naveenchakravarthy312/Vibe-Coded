.class Lcom/bytedance/adsdk/ahm/gf$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/adsdk/ahm/gf$kgy;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/adsdk/ahm/gf;->kgy(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:I

.field final synthetic kgy:I

.field final synthetic rz:Lcom/bytedance/adsdk/ahm/gf;


# direct methods
.method constructor <init>(Lcom/bytedance/adsdk/ahm/gf;II)V
    .locals 0

    .line 866
    iput-object p1, p0, Lcom/bytedance/adsdk/ahm/gf$3;->rz:Lcom/bytedance/adsdk/ahm/gf;

    iput p2, p0, Lcom/bytedance/adsdk/ahm/gf$3;->kgy:I

    iput p3, p0, Lcom/bytedance/adsdk/ahm/gf$3;->ahm:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/adsdk/ahm/yo;)V
    .locals 2

    .line 869
    iget-object p1, p0, Lcom/bytedance/adsdk/ahm/gf$3;->rz:Lcom/bytedance/adsdk/ahm/gf;

    iget v0, p0, Lcom/bytedance/adsdk/ahm/gf$3;->kgy:I

    iget v1, p0, Lcom/bytedance/adsdk/ahm/gf$3;->ahm:I

    invoke-virtual {p1, v0, v1}, Lcom/bytedance/adsdk/ahm/gf;->kgy(II)V

    return-void
.end method
