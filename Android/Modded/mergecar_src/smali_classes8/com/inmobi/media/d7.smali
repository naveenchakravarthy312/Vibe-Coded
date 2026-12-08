.class public abstract Lcom/inmobi/media/d7;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/o90;
.implements Lcom/inmobi/media/g;


# instance fields
.field public final a:Lcom/inmobi/media/y3;

.field public final b:Lcom/inmobi/media/zj;

.field public final c:Lcom/inmobi/media/h;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/y3;Lcom/inmobi/media/zj;Lcom/inmobi/media/h;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/d7;->a:Lcom/inmobi/media/y3;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/d7;->b:Lcom/inmobi/media/zj;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/d7;->c:Lcom/inmobi/media/h;

    return-void
.end method


# virtual methods
.method public final c()V
    .locals 0

    return-void
.end method

.method public final j()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/d7;->c:Lcom/inmobi/media/h;

    new-instance v1, Lcom/inmobi/media/nd;

    iget-object v2, p0, Lcom/inmobi/media/d7;->b:Lcom/inmobi/media/zj;

    invoke-direct {v1, v2}, Lcom/inmobi/media/nd;-><init>(Lcom/inmobi/media/zj;)V

    invoke-virtual {v0, v1, p0}, Lcom/inmobi/media/r90;->a(Lcom/inmobi/media/o90;Lcom/inmobi/media/o90;)V

    return-void
.end method
