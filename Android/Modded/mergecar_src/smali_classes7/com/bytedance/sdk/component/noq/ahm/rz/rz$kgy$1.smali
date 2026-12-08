.class Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;->kgy(Lcom/bytedance/sdk/component/noq/nu;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Landroid/graphics/Bitmap;

.field final synthetic kgy:Landroid/widget/ImageView;

.field final synthetic rz:Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 592
    iput-object p1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$1;->rz:Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy;

    iput-object p2, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$1;->kgy:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$1;->ahm:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 595
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$1;->kgy:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$kgy$1;->ahm:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method
