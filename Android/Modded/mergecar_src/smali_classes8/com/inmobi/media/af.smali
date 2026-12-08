.class public final Lcom/inmobi/media/af;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/dy;


# instance fields
.field public final a:Lcom/inmobi/media/ze;

.field public final b:Lokio/ByteString;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/inmobi/media/ze;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/af;->a:Lcom/inmobi/media/ze;

    .line 12
    sget-object p1, Lokio/ByteString;->EMPTY:Lokio/ByteString;

    iput-object p1, p0, Lcom/inmobi/media/af;->b:Lokio/ByteString;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/af;->a:Lcom/inmobi/media/ze;

    .line 2
    iget v0, v0, Lcom/inmobi/media/ze;->a:I

    return v0
.end method

.method public final b()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final c()Lcom/inmobi/media/xx;
    .locals 6

    .line 1
    new-instance v0, Lcom/inmobi/media/xx;

    .line 3
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v3

    const/4 v4, 0x0

    .line 4
    const-string v5, ""

    const-wide/16 v1, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/inmobi/media/xx;-><init>(JLjava/util/Map;ILjava/lang/String;)V

    return-object v0
.end method

.method public final d()Lokio/ByteString;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/af;->b:Lokio/ByteString;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/af;->a:Lcom/inmobi/media/ze;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
