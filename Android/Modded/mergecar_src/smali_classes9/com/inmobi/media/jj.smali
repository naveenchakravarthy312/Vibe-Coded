.class public final Lcom/inmobi/media/jj;
.super Lcom/inmobi/media/ij;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:J

.field public final c:I


# direct methods
.method public constructor <init>(IJLjava/lang/String;)V
    .locals 0

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Lcom/inmobi/media/ij;-><init>()V

    iput-object p4, p0, Lcom/inmobi/media/jj;->a:Ljava/lang/String;

    iput-wide p2, p0, Lcom/inmobi/media/jj;->b:J

    iput p1, p0, Lcom/inmobi/media/jj;->c:I

    return-void
.end method
