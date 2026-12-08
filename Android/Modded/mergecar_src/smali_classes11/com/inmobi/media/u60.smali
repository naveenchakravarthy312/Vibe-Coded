.class public final Lcom/inmobi/media/u60;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/i0;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/b70;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/b70;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/u60;->a:Lcom/inmobi/media/b70;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/u60;->a:Lcom/inmobi/media/b70;

    .line 2
    iget-object v0, v0, Lcom/inmobi/media/b70;->i:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    .line 3
    sget-object v1, Lcom/inmobi/media/b70;->k1:Ljava/lang/String;

    .line 4
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "onAdScreenDisplayFailed"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/u60;->a:Lcom/inmobi/media/b70;

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/d70;->c()V

    return-void
.end method
