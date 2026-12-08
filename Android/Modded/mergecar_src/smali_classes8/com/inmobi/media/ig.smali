.class public abstract Lcom/inmobi/media/ig;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/w7;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Lcom/inmobi/media/w7;

    invoke-direct {v0}, Lcom/inmobi/media/w7;-><init>()V

    iput-object v0, p0, Lcom/inmobi/media/ig;->a:Lcom/inmobi/media/w7;

    .line 6
    invoke-virtual {v0, p1}, Lcom/inmobi/media/w7;->a(Ljava/lang/String;)V

    return-void
.end method
