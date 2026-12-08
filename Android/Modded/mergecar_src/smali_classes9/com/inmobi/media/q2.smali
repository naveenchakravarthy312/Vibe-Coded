.class public final Lcom/inmobi/media/q2;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/l20;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/r2;

.field public final synthetic b:Lcom/inmobi/media/m7;

.field public final synthetic c:Z

.field public final synthetic d:Lcom/inmobi/media/l60;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/r2;Lcom/inmobi/media/m7;ZLcom/inmobi/media/l60;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/q2;->a:Lcom/inmobi/media/r2;

    iput-object p2, p0, Lcom/inmobi/media/q2;->b:Lcom/inmobi/media/m7;

    iput-boolean p3, p0, Lcom/inmobi/media/q2;->c:Z

    iput-object p4, p0, Lcom/inmobi/media/q2;->d:Lcom/inmobi/media/l60;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onError(Ljava/lang/Exception;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/q2;->a:Lcom/inmobi/media/r2;

    iget-object v1, p0, Lcom/inmobi/media/q2;->b:Lcom/inmobi/media/m7;

    invoke-virtual {v0, p1, v1}, Lcom/inmobi/media/r2;->a(Ljava/lang/Exception;Lcom/inmobi/media/s2;)V

    return-void
.end method

.method public final onResult(Ljava/lang/Object;)V
    .locals 4

    .line 1
    check-cast p1, Landroid/graphics/Bitmap;

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/q2;->a:Lcom/inmobi/media/r2;

    iget-object v1, p0, Lcom/inmobi/media/q2;->b:Lcom/inmobi/media/m7;

    iget-boolean v2, p0, Lcom/inmobi/media/q2;->c:Z

    iget-object v3, p0, Lcom/inmobi/media/q2;->d:Lcom/inmobi/media/l60;

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/inmobi/media/r2;->a(Landroid/graphics/Bitmap;Lcom/inmobi/media/s2;ZLcom/inmobi/media/l60;)V

    return-void
.end method
