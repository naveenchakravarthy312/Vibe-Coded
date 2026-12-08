.class public final Lcom/inmobi/media/v40;
.super Lcom/inmobi/media/x40;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:S

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(SLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/inmobi/media/x40;-><init>()V

    iput-short p1, p0, Lcom/inmobi/media/v40;->a:S

    iput-object p2, p0, Lcom/inmobi/media/v40;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/v40;->b:Ljava/lang/String;

    return-object v0
.end method
