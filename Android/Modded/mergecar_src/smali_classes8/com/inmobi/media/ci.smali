.class public final Lcom/inmobi/media/ci;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/rz;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/qi;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/qi;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/ci;->a:Lcom/inmobi/media/qi;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(IIII)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ci;->a:Lcom/inmobi/media/qi;

    new-instance v1, Lcom/inmobi/media/jj0;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/inmobi/media/jj0;-><init>(IIII)V

    .line 2
    iput-object v1, v0, Lcom/inmobi/media/qi;->v:Lcom/inmobi/media/jj0;

    .line 3
    invoke-virtual {v0}, Lcom/inmobi/media/qi;->a()V

    return-void
.end method
