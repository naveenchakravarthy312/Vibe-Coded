.class public final Lcom/inmobi/media/e90;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/vm0;

.field public final b:Lcom/inmobi/media/am;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/vm0;Lcom/inmobi/media/am;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/e90;->a:Lcom/inmobi/media/vm0;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/b70;Ljava/lang/String;Lcom/inmobi/media/e90;Lcom/inmobi/media/b70;Landroid/content/Context;J)Lcom/inmobi/media/j70;
    .locals 17

    .line 509
    invoke-virtual/range {p0 .. p0}, Lcom/inmobi/media/b70;->getAdMetaData()Lcom/inmobi/media/u1;

    move-result-object v0

    const/16 v16, 0x0

    if-eqz v0, :cond_1

    .line 511
    invoke-virtual/range {p0 .. p0}, Lcom/inmobi/media/b70;->getAdMetaData()Lcom/inmobi/media/u1;

    move-result-object v1

    .line 512
    iget-object v1, v1, Lcom/inmobi/media/u1;->s:Lcom/inmobi/media/f70;

    if-eqz v1, :cond_0

    .line 513
    iget-object v2, v1, Lcom/inmobi/media/f70;->a:Lcom/inmobi/media/b2;

    move-object v3, v2

    iget-object v2, v1, Lcom/inmobi/media/f70;->b:Ljava/lang/String;

    move-object v4, v3

    iget-object v3, v1, Lcom/inmobi/media/f70;->c:Ljava/lang/String;

    move-object v5, v4

    iget-object v4, v1, Lcom/inmobi/media/f70;->d:Ljava/lang/String;

    move-object v6, v5

    iget v5, v1, Lcom/inmobi/media/f70;->e:I

    move-object v7, v6

    iget-object v6, v1, Lcom/inmobi/media/f70;->f:Ljava/lang/String;

    move-object v8, v7

    iget-object v7, v1, Lcom/inmobi/media/f70;->g:Ljava/lang/String;

    move-object v9, v8

    iget-boolean v8, v1, Lcom/inmobi/media/f70;->h:Z

    move-object v10, v9

    iget v9, v1, Lcom/inmobi/media/f70;->i:I

    move-object v11, v10

    iget-object v10, v1, Lcom/inmobi/media/f70;->j:Lcom/inmobi/media/w3;

    move-object v12, v11

    iget-object v11, v1, Lcom/inmobi/media/f70;->k:Lcom/inmobi/media/k70;

    iget-object v13, v1, Lcom/inmobi/media/f70;->m:Lcom/inmobi/media/ads/network/common/model/InlineParams;

    iget-boolean v14, v1, Lcom/inmobi/media/f70;->n:Z

    .line 514
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object v1, v0

    new-instance v0, Lcom/inmobi/media/f70;

    move-object v15, v1

    move-object v1, v12

    move-object/from16 v12, p1

    invoke-direct/range {v0 .. v14}, Lcom/inmobi/media/f70;-><init>(Lcom/inmobi/media/b2;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZILcom/inmobi/media/w3;Lcom/inmobi/media/k70;Ljava/lang/String;Lcom/inmobi/media/ads/network/common/model/InlineParams;Z)V

    goto :goto_0

    :cond_0
    move-object/from16 v12, p1

    move-object v15, v0

    move-object/from16 v0, v16

    :goto_0
    const v1, 0x37eeff

    .line 515
    invoke-static {v15, v0, v1}, Lcom/inmobi/media/u1;->a(Lcom/inmobi/media/u1;Lcom/inmobi/media/f70;I)Lcom/inmobi/media/u1;

    move-result-object v0

    move-object v5, v0

    goto :goto_1

    :cond_1
    move-object/from16 v12, p1

    move-object/from16 v5, v16

    :goto_1
    const-string v0, "e90"

    if-nez v5, :cond_3

    move-object/from16 v15, p2

    .line 521
    iget-object v1, v15, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v1, :cond_2

    check-cast v1, Lcom/inmobi/media/bm;

    const-string v2, "AdMetaData is null, cannot initialize webview."

    invoke-virtual {v1, v0, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-object v16

    :cond_3
    move-object/from16 v15, p2

    .line 525
    iget-object v1, v15, Lcom/inmobi/media/e90;->a:Lcom/inmobi/media/vm0;

    .line 526
    new-instance v2, Lcom/inmobi/media/c80;

    invoke-virtual/range {p3 .. p3}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object v3

    .line 527
    iget-object v3, v3, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 528
    invoke-direct {v2, v3, v12}, Lcom/inmobi/media/c80;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 532
    invoke-virtual/range {p0 .. p0}, Lcom/inmobi/media/b70;->getAdConfig()Lcom/inmobi/media/core/config/models/AdConfig;

    move-result-object v6

    const/4 v4, 0x1

    move-object/from16 v3, p4

    .line 533
    invoke-virtual/range {v1 .. v6}, Lcom/inmobi/media/vm0;->a(Lcom/inmobi/media/c80;Landroid/content/Context;SLcom/inmobi/media/u1;Lcom/inmobi/media/core/config/models/AdConfig;)Lcom/inmobi/media/b70;

    move-result-object v1

    instance-of v2, v1, Lcom/inmobi/media/j70;

    if-eqz v2, :cond_4

    check-cast v1, Lcom/inmobi/media/j70;

    goto :goto_2

    :cond_4
    move-object/from16 v1, v16

    :goto_2
    const-string v2, "loadWebView"

    const-string v3, "errorCode"

    const-string v4, "id"

    if-nez v1, :cond_6

    .line 540
    iget-object v1, v15, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v1, :cond_5

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed to create Sibling WebView with ID: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v1, Lcom/inmobi/media/bm;

    invoke-virtual {v1, v0, v5}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 542
    :cond_5
    sget-object v0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 v0, 0x139

    .line 543
    invoke-static {v4, v12, v3, v0}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v5, p3

    .line 544
    invoke-virtual {v5, v0, v2}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-object v16

    :cond_6
    move-object/from16 v5, p3

    .line 551
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getWvStateMachine()Lcom/inmobi/media/s90;

    move-result-object v0

    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Lcom/inmobi/media/s90;->a(I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 552
    sget-object v6, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    .line 553
    invoke-static {v4, v12, v3, v0}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 554
    invoke-virtual {v5, v0, v2}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 558
    :cond_7
    invoke-virtual {v1}, Lcom/inmobi/media/j70;->a0()V

    .line 559
    invoke-virtual {v1}, Lcom/inmobi/media/b70;->getRenderViewTelemetry()Lcom/inmobi/media/l70;

    move-result-object v0

    if-eqz v0, :cond_8

    move-wide/from16 v2, p5

    .line 560
    iput-wide v2, v0, Lcom/inmobi/media/l70;->b:J

    :cond_8
    return-object v1
.end method


# virtual methods
.method public final a()Lcom/inmobi/media/b70;
    .locals 3

    .line 1
    const-string v0, "default"

    invoke-virtual {p0, v0}, Lcom/inmobi/media/e90;->a(Ljava/lang/String;)Lcom/inmobi/media/b70;

    move-result-object v0

    if-nez v0, :cond_1

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "e90"

    const-string v2, "AdRenderView is null, cannot initialize webview."

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    :cond_1
    return-object v0
.end method

.method public final a(Ljava/lang/String;)Lcom/inmobi/media/b70;
    .locals 3

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/e90;->a:Lcom/inmobi/media/vm0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 122
    iget-object v0, v0, Lcom/inmobi/media/vm0;->b:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/inmobi/media/b70;

    if-nez v0, :cond_1

    .line 123
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "View with ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " not found."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v1, "e90"

    invoke-virtual {v0, v1, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    return-object p1

    :cond_1
    return-object v0
.end method

.method public final a(Lcom/inmobi/media/b70;)V
    .locals 3

    .line 158
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Add renderViewSibling as friendlyView for omsdkTracking  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "e90"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    move-object p1, v0

    .line 160
    :goto_1
    invoke-virtual {p0}, Lcom/inmobi/media/e90;->a()Lcom/inmobi/media/b70;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getViewableAd()Lcom/inmobi/media/ql0;

    move-result-object v0

    if-eqz v0, :cond_3

    sget-object v1, Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;->OTHER:Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;

    invoke-virtual {v0, p1, v1}, Lcom/inmobi/media/ql0;->a(Landroid/view/View;Lcom/iab/omid/library/inmobi/adsession/FriendlyObstructionPurpose;)V

    :cond_3
    return-void
.end method

.method public final a(Lcom/inmobi/media/b70;Lcom/inmobi/media/b70;Ljava/lang/String;)V
    .locals 5

    .line 1145
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_1

    move-object v0, p1

    .line 1146
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v3, v1, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    move-object v2, v1

    check-cast v2, Landroid/view/ViewGroup;

    :cond_2
    if-nez v2, :cond_3

    const/16 p1, 0x133

    .line 1148
    invoke-static {p3, p1}, Lcom/inmobi/media/s70;->a(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    .line 1149
    const-string p3, "showWebView"

    invoke-virtual {p2, p1, p3}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 1182
    :cond_3
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    const/4 v3, -0x1

    const-string v4, "e90"

    if-eq v1, v3, :cond_4

    .line 1183
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    .line 1184
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Sibling view brought to front: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v4, p1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1186
    :cond_4
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Sibling view not found in parent: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v4, p1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 1188
    :cond_5
    :goto_1
    invoke-virtual {p2, p2, p3}, Lcom/inmobi/media/b70;->c(Lcom/inmobi/media/b70;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/inmobi/media/b70;Lcom/inmobi/media/j70;)V
    .locals 8

    .line 124
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    const-string v1, "e90"

    if-eqz v0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setUpLayoutForAd "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/e90;->a()Lcom/inmobi/media/b70;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_3

    .line 127
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v3, "Context is null, cannot initialize webview."

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    move-object v0, v2

    :cond_3
    if-nez v0, :cond_4

    goto/16 :goto_2

    .line 128
    :cond_4
    instance-of v3, v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    if-nez v3, :cond_6

    .line 129
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_5

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "Context is not an instance of InMobiAdActivity."

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    :cond_5
    invoke-virtual {p2}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object p2

    .line 131
    iget-object p2, p2, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 132
    const-string v0, "loadWebView"

    invoke-virtual {p0, p1, p2, v0}, Lcom/inmobi/media/e90;->a(Lcom/inmobi/media/b70;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 135
    :cond_6
    move-object p1, v0

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p2, p1}, Lcom/inmobi/media/b70;->setFullScreenActivityContext(Landroid/app/Activity;)V

    .line 136
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {p1, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xa

    .line 140
    invoke-virtual {p1, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 141
    iget-object v4, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v4, :cond_7

    invoke-virtual {p2}, Lcom/inmobi/media/j70;->getViewableAd()Lcom/inmobi/media/ql0;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "target View\'s Viewable ad - "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v4, Lcom/inmobi/media/bm;

    invoke-virtual {v4, v1, v5}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    :cond_7
    invoke-virtual {p2}, Lcom/inmobi/media/j70;->getViewableAd()Lcom/inmobi/media/ql0;

    move-result-object v4

    invoke-virtual {v4}, Lcom/inmobi/media/ql0;->c()Landroid/view/View;

    move-result-object v4

    .line 143
    check-cast v0, Lcom/inmobi/ads/rendering/InMobiAdActivity;

    const v5, 0xfffe

    invoke-virtual {v0, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 144
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 145
    new-instance v6, Landroid/widget/RelativeLayout;

    invoke-direct {v6, v5}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 146
    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    if-eqz v4, :cond_8

    .line 150
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    goto :goto_1

    :cond_8
    move-object v3, v2

    :goto_1
    if-eqz v3, :cond_a

    .line 151
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v7, v3, Landroid/view/ViewGroup;

    if-eqz v7, :cond_9

    move-object v2, v3

    check-cast v2, Landroid/view/ViewGroup;

    :cond_9
    if-eqz v2, :cond_a

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 153
    :cond_a
    invoke-virtual {v6, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    invoke-virtual {v0, v6, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    invoke-virtual {p2, v6}, Lcom/inmobi/media/b70;->a(Landroid/widget/RelativeLayout;)V

    .line 157
    iget-object p1, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz p1, :cond_b

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Target View added - the inflatedView is - "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v1, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    :goto_2
    return-void
.end method

.method public final a(Lcom/inmobi/media/b70;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1141
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cannot perform operations on default WebView with ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "e90"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/16 v0, 0x12f

    .line 1143
    invoke-static {p2, v0}, Lcom/inmobi/media/s70;->a(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 1144
    invoke-virtual {p1, p2, p3}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 561
    invoke-virtual {p0, p1}, Lcom/inmobi/media/e90;->a(Ljava/lang/String;)Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 562
    :cond_0
    invoke-virtual {p0, p2}, Lcom/inmobi/media/e90;->a(Ljava/lang/String;)Lcom/inmobi/media/b70;

    move-result-object v0

    const-string v1, "errorCode"

    const-string v2, "id"

    const-string v3, "destroyWebView"

    if-nez v0, :cond_1

    .line 564
    sget-object v0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 v0, 0x130

    .line 565
    invoke-static {v2, p2, v1, v0}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 836
    invoke-virtual {p1, p2, v3}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 843
    :cond_1
    const-string v4, "default"

    invoke-static {p2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 844
    invoke-virtual {p0, p1, p2, v3}, Lcom/inmobi/media/e90;->a(Lcom/inmobi/media/b70;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 848
    :cond_2
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getWvStateMachine()Lcom/inmobi/media/s90;

    move-result-object v4

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lcom/inmobi/media/s90;->a(I)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 849
    sget-object v4, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    .line 850
    invoke-static {v2, p2, v1, v0}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 1134
    invoke-virtual {p1, p2, v3}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 1138
    :cond_3
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->b()V

    .line 1139
    invoke-virtual {p1, p1, p2}, Lcom/inmobi/media/b70;->a(Lcom/inmobi/media/b70;Ljava/lang/String;)V

    .line 1140
    iget-object p1, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz p1, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WebView with ID: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " removed from parent."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p1, Lcom/inmobi/media/bm;

    const-string v0, "e90"

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 161
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    const-string v1, "e90"

    if-eqz v0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "loadWebView "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lcom/inmobi/media/bm;

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/e90;->a()Lcom/inmobi/media/b70;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getContainerContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_3

    .line 164
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_2

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v3, "Context is null, cannot initialize webview."

    invoke-virtual {v0, v1, v3}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    move-object v8, v2

    goto :goto_1

    :cond_3
    move-object v8, v0

    :goto_1
    if-nez v8, :cond_4

    goto :goto_2

    .line 165
    :cond_4
    invoke-virtual {p0, p1}, Lcom/inmobi/media/e90;->a(Ljava/lang/String;)Lcom/inmobi/media/b70;

    move-result-object v7

    if-nez v7, :cond_5

    goto :goto_2

    .line 167
    :cond_5
    const-string p1, "default"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const-string v0, "loadWebView"

    if-eqz p1, :cond_6

    .line 168
    invoke-virtual {p0, v7, p2, v0}, Lcom/inmobi/media/e90;->a(Lcom/inmobi/media/b70;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 172
    :cond_6
    invoke-virtual {p0}, Lcom/inmobi/media/e90;->a()Lcom/inmobi/media/b70;

    move-result-object v4

    const-string p1, "errorCode"

    const-string v1, "id"

    if-nez v4, :cond_7

    .line 174
    sget-object p3, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 p3, 0x130

    .line 175
    invoke-static {v1, p2, p1, p3}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    .line 307
    invoke-virtual {v7, p1, v0}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 314
    :cond_7
    invoke-virtual {p0, p2}, Lcom/inmobi/media/e90;->a(Ljava/lang/String;)Lcom/inmobi/media/b70;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 317
    invoke-virtual {v2}, Lcom/inmobi/media/b70;->getWvStateMachine()Lcom/inmobi/media/s90;

    move-result-object p3

    .line 318
    iget p3, p3, Lcom/inmobi/media/s90;->b:I

    .line 319
    sget-object v2, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    .line 320
    invoke-static {v1, p2, p1, p3}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p1

    .line 461
    invoke-virtual {v7, p1, v0}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 468
    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    move-object v6, p0

    move-object v5, p2

    .line 507
    invoke-static/range {v4 .. v10}, Lcom/inmobi/media/e90;->a(Lcom/inmobi/media/b70;Ljava/lang/String;Lcom/inmobi/media/e90;Lcom/inmobi/media/b70;Landroid/content/Context;J)Lcom/inmobi/media/j70;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 508
    invoke-virtual {p1, p3}, Lcom/inmobi/media/b70;->i(Ljava/lang/String;)V

    :cond_9
    :goto_2
    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "showWebView "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v0, Lcom/inmobi/media/bm;

    const-string v2, "e90"

    invoke-virtual {v0, v2, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0, p1}, Lcom/inmobi/media/e90;->a(Ljava/lang/String;)Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 3
    :cond_1
    invoke-virtual {p0, p2}, Lcom/inmobi/media/e90;->a(Ljava/lang/String;)Lcom/inmobi/media/b70;

    move-result-object v0

    const-string v1, "errorCode"

    const-string v2, "id"

    const-string v3, "showWebView"

    if-nez v0, :cond_2

    .line 5
    sget-object v0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 v0, 0x130

    .line 6
    invoke-static {v2, p2, v1, v0}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 202
    invoke-virtual {p1, p2, v3}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 209
    :cond_2
    const-string v4, "default"

    invoke-static {p2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 210
    invoke-virtual {p0, p1, p2, v3}, Lcom/inmobi/media/e90;->a(Lcom/inmobi/media/b70;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 214
    :cond_3
    instance-of v5, v0, Lcom/inmobi/media/j70;

    const/16 v6, 0x131

    if-nez v5, :cond_4

    .line 216
    sget-object v0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    .line 217
    invoke-static {v2, p2, v1, v6}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 426
    invoke-virtual {p1, p2, v3}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 433
    :cond_4
    invoke-virtual {p0}, Lcom/inmobi/media/e90;->a()Lcom/inmobi/media/b70;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 434
    invoke-virtual {v5}, Landroid/webkit/WebView;->isAttachedToWindow()Z

    move-result v5

    if-nez v5, :cond_5

    .line 436
    sget-object v0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    .line 437
    invoke-static {v2, p2, v1, v6}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 655
    invoke-virtual {p1, p2, v3}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 663
    :cond_5
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getWvStateMachine()Lcom/inmobi/media/s90;

    move-result-object v5

    const/4 v6, 0x5

    invoke-virtual {v5, v6}, Lcom/inmobi/media/s90;->a(I)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 664
    sget-object v4, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    .line 665
    invoke-static {v2, p2, v1, v0}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 892
    invoke-virtual {p1, p2, v3}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 893
    :cond_6
    iget-object v5, p0, Lcom/inmobi/media/e90;->a:Lcom/inmobi/media/vm0;

    .line 894
    iget-object v5, v5, Lcom/inmobi/media/vm0;->b:Ljava/util/concurrent/ConcurrentHashMap;

    .line 895
    invoke-static {v5}, Lkotlin/collections/MapsKt;->toMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    .line 896
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/inmobi/media/b70;

    .line 897
    invoke-virtual {v7}, Lcom/inmobi/media/b70;->getWvStateMachine()Lcom/inmobi/media/s90;

    move-result-object v8

    .line 898
    iget v8, v8, Lcom/inmobi/media/s90;->b:I

    const/16 v9, 0x69

    if-ne v8, v9, :cond_7

    .line 899
    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    .line 900
    invoke-virtual {v7}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object v7

    .line 901
    iget-object v7, v7, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 902
    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    goto :goto_0

    :cond_8
    const/4 v6, 0x0

    .line 903
    :goto_0
    check-cast v6, Lcom/inmobi/media/b70;

    if-nez v6, :cond_9

    goto :goto_1

    .line 908
    :cond_9
    invoke-virtual {v6}, Lcom/inmobi/media/b70;->getWvStateMachine()Lcom/inmobi/media/s90;

    move-result-object v4

    const/4 v5, 0x7

    invoke-virtual {v4, v5}, Lcom/inmobi/media/s90;->a(I)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 909
    sget-object v5, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    .line 910
    invoke-static {v2, p2, v1, v4}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 911
    invoke-virtual {p1, v1, v3}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 912
    :cond_a
    :goto_1
    move-object v1, v0

    check-cast v1, Lcom/inmobi/media/j70;

    invoke-virtual {v1}, Landroid/webkit/WebView;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 913
    invoke-virtual {p0, v0, p1, p2}, Lcom/inmobi/media/e90;->a(Lcom/inmobi/media/b70;Lcom/inmobi/media/b70;Ljava/lang/String;)V

    return-void

    .line 915
    :cond_b
    invoke-virtual {p0, p1, v1}, Lcom/inmobi/media/e90;->a(Lcom/inmobi/media/b70;Lcom/inmobi/media/j70;)V

    .line 918
    invoke-virtual {p0, v0}, Lcom/inmobi/media/e90;->a(Lcom/inmobi/media/b70;)V

    .line 919
    invoke-virtual {v1}, Lcom/inmobi/media/j70;->getViewableAd()Lcom/inmobi/media/ql0;

    move-result-object p1

    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getFriendlyViews()Ljava/util/Map;

    move-result-object p2

    if-nez p2, :cond_c

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    :cond_c
    invoke-virtual {p1, p2}, Lcom/inmobi/media/ql0;->a(Ljava/util/Map;)V

    return-void
.end method

.method public final b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 920
    invoke-virtual {p0, p1}, Lcom/inmobi/media/e90;->a(Ljava/lang/String;)Lcom/inmobi/media/b70;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 921
    :cond_0
    invoke-virtual {p0, p2}, Lcom/inmobi/media/e90;->a(Ljava/lang/String;)Lcom/inmobi/media/b70;

    move-result-object v0

    const-string v1, "sendMessage"

    const-string v2, "errorCode"

    const-string v3, "id"

    if-nez v0, :cond_1

    .line 923
    sget-object p3, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    const/16 p3, 0x130

    .line 924
    invoke-static {v3, p2, v2, p3}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 1170
    invoke-virtual {p1, p2, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 1177
    :cond_1
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getWvStateMachine()Lcom/inmobi/media/s90;

    move-result-object v4

    .line 1178
    iget v4, v4, Lcom/inmobi/media/s90;->b:I

    .line 1179
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getRoute()Lcom/inmobi/media/c80;

    move-result-object v5

    .line 1180
    iget-object v5, v5, Lcom/inmobi/media/c80;->b:Ljava/lang/String;

    .line 1181
    const-string v6, "default"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "e90"

    if-nez v5, :cond_3

    const/16 v5, 0x65

    .line 1182
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v7, 0x68

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v8, 0x6b

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/Integer;

    const/4 v10, 0x0

    aput-object v5, v9, v10

    const/4 v5, 0x1

    aput-object v7, v9, v5

    const/4 v5, 0x2

    aput-object v8, v9, v5

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1184
    iget-object p3, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz p3, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "WebView is not in state to receive messages: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast p3, Lcom/inmobi/media/bm;

    invoke-virtual {p3, v6, v4}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 1186
    :cond_2
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getWvStateMachine()Lcom/inmobi/media/s90;

    move-result-object p3

    .line 1187
    iget p3, p3, Lcom/inmobi/media/s90;->b:I

    .line 1188
    sget-object v0, Lcom/inmobi/media/s70;->a:Lkotlin/Lazy;

    .line 1189
    invoke-static {v3, p2, v2, p3}, Lcom/inmobi/media/d90;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    .line 1447
    invoke-virtual {p1, p2, v1}, Lcom/inmobi/media/b70;->b(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void

    .line 1453
    :cond_3
    iget-object p1, p0, Lcom/inmobi/media/e90;->b:Lcom/inmobi/media/am;

    if-eqz p1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Sending message to WebView ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p1, Lcom/inmobi/media/bm;

    invoke-virtual {p1, v6, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 1454
    :cond_4
    invoke-virtual {v0, p3}, Lcom/inmobi/media/b70;->h(Ljava/lang/String;)V

    return-void
.end method
