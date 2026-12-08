.class public final Lcom/inmobi/media/g80;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public a:D

.field public final b:D


# direct methods
.method public constructor <init>(D)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/inmobi/media/g80;->a:D

    .line 2
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide p1

    .line 3
    iput-wide p1, p0, Lcom/inmobi/media/g80;->b:D

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 4

    .line 1
    iget-wide v0, p0, Lcom/inmobi/media/g80;->b:D

    iget-wide v2, p0, Lcom/inmobi/media/g80;->a:D

    cmpg-double v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
