.class public final Lcom/inmobi/media/ut;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/l50;
.implements Lcom/inmobi/media/mf0;
.implements Lcom/inmobi/media/cn0;


# instance fields
.field public final a:Lcom/inmobi/media/bm;

.field public final b:Lcom/inmobi/media/ot;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/inmobi/media/t20;Lcom/inmobi/media/vt;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    sget-object v0, Lcom/inmobi/media/d60;->a:Lcom/inmobi/media/lr;

    .line 13
    iget-object v0, p2, Lcom/inmobi/media/t20;->h:Ljava/lang/String;

    .line 14
    const-string v1, "native"

    invoke-static {v1, v0}, Lcom/inmobi/media/d60;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/inmobi/media/bm;

    move-result-object v0

    iput-object v0, p0, Lcom/inmobi/media/ut;->a:Lcom/inmobi/media/bm;

    .line 21
    new-instance v0, Lcom/inmobi/media/v3;

    invoke-direct {v0, p0, p2}, Lcom/inmobi/media/v3;-><init>(Lcom/inmobi/media/ut;Lcom/inmobi/media/t20;)V

    .line 28
    new-instance p2, Lcom/inmobi/media/u3;

    invoke-direct {p2, p1, p0, v0}, Lcom/inmobi/media/u3;-><init>(Landroid/content/Context;Lcom/inmobi/media/ut;Lcom/inmobi/media/v3;)V

    .line 29
    new-instance p1, Lcom/inmobi/media/ot;

    invoke-direct {p1, p2, p3}, Lcom/inmobi/media/ot;-><init>(Lcom/inmobi/media/u3;Lcom/inmobi/media/vt;)V

    iput-object p1, p0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    return-void
.end method


# virtual methods
.method public final a(D)Ljava/lang/String;
    .locals 1

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 4
    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/ot;->a(D)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final a(ID)Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 2
    invoke-virtual {v0, p1, p2, p3}, Lcom/inmobi/media/ot;->a(ID)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final a(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V
    .locals 1

    .line 5
    iget-object v0, p0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 6
    invoke-virtual {v0, p1}, Lcom/inmobi/media/ot;->a(Lcom/inmobi/media/ads/nativeAd/InMobiNativeViewData;)V

    return-void
.end method

.method public final f()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ut;->b:Lcom/inmobi/media/ot;

    .line 2
    invoke-virtual {v0}, Lcom/inmobi/media/ot;->f()V

    return-void
.end method
