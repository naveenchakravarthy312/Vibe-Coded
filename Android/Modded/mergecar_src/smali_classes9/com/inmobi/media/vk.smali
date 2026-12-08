.class public final Lcom/inmobi/media/vk;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/re;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/xk;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/xk;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/vk;->a:Lcom/inmobi/media/xk;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lcom/inmobi/media/qe;FZJLcom/inmobi/media/gq;)V
    .locals 13

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/vk;->a:Lcom/inmobi/media/xk;

    .line 2
    iget-object v1, v0, Lcom/inmobi/media/xk;->a:Ljava/lang/ref/WeakReference;

    .line 3
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    if-nez v1, :cond_0

    return-void

    .line 9
    :cond_0
    iget-object v2, v0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    if-nez v2, :cond_2

    .line 10
    new-instance v2, Lcom/inmobi/media/pe;

    invoke-direct {v2, v1}, Lcom/inmobi/media/pe;-><init>(Landroid/app/Activity;)V

    .line 11
    iget-object v1, v0, Lcom/inmobi/media/xk;->h:Lcom/inmobi/media/am;

    if-eqz v1, :cond_1

    invoke-virtual {v2, v1}, Lcom/inmobi/media/pe;->setLogger(Lcom/inmobi/media/am;)V

    :cond_1
    const v1, 0xffee

    .line 12
    invoke-virtual {v2, v1}, Landroid/view/View;->setId(I)V

    .line 13
    iget-object v1, v0, Lcom/inmobi/media/xk;->i:Lcom/inmobi/media/wk;

    invoke-virtual {v2, v1}, Lcom/inmobi/media/pe;->setEmbeddedBrowserUpdateListener(Lcom/inmobi/media/se;)V

    .line 14
    iput-object v2, v0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    .line 22
    :cond_2
    iget-object v1, v0, Lcom/inmobi/media/xk;->b:Lcom/inmobi/media/j0;

    .line 23
    instance-of v2, v1, Lcom/inmobi/media/b70;

    if-eqz v2, :cond_3

    .line 24
    iget-object v2, v0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    if-eqz v2, :cond_3

    check-cast v1, Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getListener()Lcom/inmobi/media/d70;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/inmobi/media/pe;->setUserLeftApplicationListener(Lcom/inmobi/media/kg0;)V

    .line 25
    :cond_3
    iget-object v3, v0, Lcom/inmobi/media/xk;->e:Lcom/inmobi/media/pe;

    if-eqz v3, :cond_a

    .line 30
    iget-object v1, v0, Lcom/inmobi/media/xk;->b:Lcom/inmobi/media/j0;

    if-eqz v1, :cond_4

    check-cast v1, Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getAdType()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    :cond_4
    const-string v1, "banner"

    :cond_5
    move-object v9, v1

    .line 31
    iget-object v1, v0, Lcom/inmobi/media/xk;->b:Lcom/inmobi/media/j0;

    const-string v2, ""

    if-eqz v1, :cond_7

    check-cast v1, Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getImpressionId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    move-object v10, v1

    goto :goto_1

    :cond_7
    :goto_0
    move-object v10, v2

    .line 32
    :goto_1
    iget-object v1, v0, Lcom/inmobi/media/xk;->b:Lcom/inmobi/media/j0;

    if-eqz v1, :cond_9

    check-cast v1, Lcom/inmobi/media/b70;

    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getCreativeId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_8

    goto :goto_2

    :cond_8
    move-object v11, v1

    goto :goto_3

    :cond_9
    :goto_2
    move-object v11, v2

    :goto_3
    move-object v4, p1

    move-object v5, p2

    move/from16 v6, p4

    move-wide/from16 v7, p5

    move-object/from16 v12, p7

    .line 33
    invoke-virtual/range {v3 .. v12}, Lcom/inmobi/media/pe;->a(Ljava/lang/String;Lcom/inmobi/media/qe;ZJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)V

    :cond_a
    const/high16 p1, 0x3f800000    # 1.0f

    sub-float p1, p1, p3

    .line 45
    iput p1, v0, Lcom/inmobi/media/xk;->g:F

    .line 46
    iget-object p2, v0, Lcom/inmobi/media/xk;->c:Lcom/inmobi/media/th;

    if-eqz p2, :cond_b

    .line 47
    iput p1, p2, Lcom/inmobi/media/th;->c:F

    .line 48
    invoke-virtual {p2}, Lcom/inmobi/media/th;->c()V

    .line 50
    :cond_b
    invoke-virtual {v0}, Lcom/inmobi/media/xk;->c()V

    return-void
.end method
