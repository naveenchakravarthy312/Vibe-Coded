.class public final Lcom/inmobi/media/qx;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Landroid/widget/ImageView;

.field public final c:Lcom/inmobi/media/ads/nativeAd/MediaView;

.field public final d:Ljava/util/List;

.field public final e:Lcom/inmobi/media/ux;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroid/widget/ImageView;Lcom/inmobi/media/ads/nativeAd/MediaView;Ljava/util/List;Lcom/inmobi/media/ux;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/qx;->a:Landroid/view/View;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/qx;->b:Landroid/widget/ImageView;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/qx;->c:Lcom/inmobi/media/ads/nativeAd/MediaView;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/qx;->d:Ljava/util/List;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/qx;->e:Lcom/inmobi/media/ux;

    return-void
.end method
