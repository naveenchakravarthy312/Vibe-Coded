.class public final Lcom/inmobi/media/qb;
.super Lokhttp3/RequestBody;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final synthetic a:Lcom/inmobi/media/t70;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/t70;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/qb;->a:Lcom/inmobi/media/t70;

    .line 1
    invoke-direct {p0}, Lokhttp3/RequestBody;-><init>()V

    return-void
.end method


# virtual methods
.method public final contentType()Lokhttp3/MediaType;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qb;->a:Lcom/inmobi/media/t70;

    invoke-virtual {v0}, Lcom/inmobi/media/t70;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    return-object v0
.end method

.method public final writeTo(Lokio/BufferedSink;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/qb;->a:Lcom/inmobi/media/t70;

    invoke-virtual {v0, p1}, Lcom/inmobi/media/t70;->a(Lokio/BufferedSink;)V

    return-void
.end method
