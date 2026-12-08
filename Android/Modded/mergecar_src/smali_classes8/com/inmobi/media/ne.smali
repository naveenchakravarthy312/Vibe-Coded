.class public final Lcom/inmobi/media/ne;
.super Lcom/inmobi/media/kx;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    const-string v0, "progress"

    invoke-direct {p0, p1, v0}, Lcom/inmobi/media/kx;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iput-object p2, p0, Lcom/inmobi/media/ne;->c:Ljava/lang/String;

    return-void
.end method
