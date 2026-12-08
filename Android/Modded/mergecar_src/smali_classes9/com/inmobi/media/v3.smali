.class public final Lcom/inmobi/media/v3;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/t20;

.field public final b:Lcom/inmobi/media/core/config/models/AdConfig;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ut;Lcom/inmobi/media/t20;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/v3;->a:Lcom/inmobi/media/t20;

    .line 4
    sget-object p1, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class p2, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {p1, p2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object p1

    .line 5
    check-cast p1, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 6
    iput-object p1, p0, Lcom/inmobi/media/v3;->b:Lcom/inmobi/media/core/config/models/AdConfig;

    return-void
.end method
