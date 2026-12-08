.class public final Lcom/inmobi/media/pe;
.super Landroid/widget/RelativeLayout;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Landroid/app/Activity;

.field public b:I

.field public c:Lcom/inmobi/media/ue;

.field public d:Lcom/inmobi/media/se;

.field public e:Lcom/inmobi/media/kg0;

.field public f:Lcom/inmobi/media/am;

.field public g:Lcom/inmobi/media/in0;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/inmobi/media/pe;->a:Landroid/app/Activity;

    const/4 p1, -0x1

    .line 9
    iput p1, p0, Lcom/inmobi/media/pe;->b:I

    return-void
.end method

.method public static final a(Lcom/inmobi/media/pe;Lorg/json/JSONObject;)Lkotlin/Unit;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 109
    iget-object p0, p0, Lcom/inmobi/media/pe;->d:Lcom/inmobi/media/se;

    if-eqz p0, :cond_1

    check-cast p0, Lcom/inmobi/media/wk;

    .line 110
    iget-object p0, p0, Lcom/inmobi/media/wk;->a:Lcom/inmobi/media/xk;

    .line 111
    iget-object p0, p0, Lcom/inmobi/media/xk;->b:Lcom/inmobi/media/j0;

    .line 112
    instance-of v0, p0, Lcom/inmobi/media/b70;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/inmobi/media/b70;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lcom/inmobi/media/b70;->c(Lorg/json/JSONObject;)V

    .line 113
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static final a(Lcom/inmobi/media/pe;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 139
    iget-object v0, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 140
    iget-object p0, p0, Lcom/inmobi/media/pe;->d:Lcom/inmobi/media/se;

    if-eqz p0, :cond_0

    check-cast p0, Lcom/inmobi/media/wk;

    .line 141
    iget-object p0, p0, Lcom/inmobi/media/wk;->a:Lcom/inmobi/media/xk;

    invoke-static {p0}, Lcom/inmobi/media/xk;->a(Lcom/inmobi/media/xk;)V

    :cond_0
    return v1

    .line 142
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-ne v2, v1, :cond_4

    const p2, -0x777778

    .line 143
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 144
    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 145
    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    .line 146
    :cond_2
    iget-object p0, p0, Lcom/inmobi/media/pe;->d:Lcom/inmobi/media/se;

    if-eqz p0, :cond_3

    check-cast p0, Lcom/inmobi/media/wk;

    .line 147
    iget-object p0, p0, Lcom/inmobi/media/wk;->a:Lcom/inmobi/media/xk;

    invoke-static {p0}, Lcom/inmobi/media/xk;->a(Lcom/inmobi/media/xk;)V

    :cond_3
    :goto_0
    return v1

    .line 148
    :cond_4
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_5

    const p0, -0xff0001

    .line 149
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_5
    return v1
.end method

.method public static final b(Lcom/inmobi/media/pe;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 18
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    const p2, -0x777778

    .line 19
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 20
    iget-object p1, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    if-eqz p1, :cond_0

    .line 21
    iget-object p1, p1, Lcom/inmobi/media/ue;->h:Lcom/inmobi/media/te;

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    const/16 v0, 0xc

    const/4 v2, 0x5

    .line 22
    invoke-static {p1, v2, v1, p2, v0}, Lcom/inmobi/media/te;->a(Lcom/inmobi/media/te;IZLjava/lang/String;I)V

    .line 23
    :cond_0
    iget-object p0, p0, Lcom/inmobi/media/pe;->d:Lcom/inmobi/media/se;

    if-eqz p0, :cond_1

    check-cast p0, Lcom/inmobi/media/wk;

    .line 24
    iget-object p0, p0, Lcom/inmobi/media/wk;->a:Lcom/inmobi/media/xk;

    invoke-static {p0}, Lcom/inmobi/media/xk;->a(Lcom/inmobi/media/xk;)V

    :cond_1
    return v1

    .line 25
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_3

    const p0, -0xff0001

    .line 26
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_3
    return v1
.end method

.method public static final c(Lcom/inmobi/media/pe;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 21
    iget-object p0, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 23
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_2

    const p2, -0x777778

    .line 24
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 25
    invoke-virtual {p0}, Landroid/webkit/WebView;->canGoForward()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 26
    invoke-virtual {p0}, Landroid/webkit/WebView;->goForward()V

    :cond_1
    return v0

    .line 29
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_3

    const p0, -0xff0001

    .line 30
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_3
    return v0
.end method

.method public static final d(Lcom/inmobi/media/pe;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 19
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    const p2, -0x777778

    .line 20
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 21
    iget-object p1, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    const/16 p2, 0xc

    const/4 v0, 0x0

    const/4 v2, 0x6

    if-eqz p1, :cond_0

    .line 22
    iget-object p1, p1, Lcom/inmobi/media/ue;->h:Lcom/inmobi/media/te;

    if-eqz p1, :cond_0

    .line 23
    invoke-static {p1, v2, v1, v0, p2}, Lcom/inmobi/media/te;->a(Lcom/inmobi/media/te;IZLjava/lang/String;I)V

    .line 24
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    if-eqz p1, :cond_1

    .line 25
    iget-object p1, p1, Lcom/inmobi/media/ue;->h:Lcom/inmobi/media/te;

    if-eqz p1, :cond_1

    .line 26
    invoke-static {p1, v2, v1, v0, p2}, Lcom/inmobi/media/te;->a(Lcom/inmobi/media/te;IZLjava/lang/String;I)V

    .line 27
    :cond_1
    iget-object p0, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/webkit/WebView;->reload()V

    :cond_2
    return v1

    .line 29
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_4

    const p0, -0xff0001

    .line 30
    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_4
    return v1
.end method


# virtual methods
.method public final a(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
    .locals 4

    .line 114
    new-instance v0, Lcom/inmobi/media/fd;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lcom/inmobi/media/pe;->f:Lcom/inmobi/media/am;

    const/4 v3, 0x4

    invoke-direct {v0, v1, v3, v2}, Lcom/inmobi/media/fd;-><init>(Landroid/content/Context;BLcom/inmobi/media/am;)V

    const v1, 0xffdf

    .line 115
    invoke-virtual {v0, v1}, Landroid/view/View;->setId(I)V

    .line 116
    new-instance v1, Lcom/inmobi/media/pe$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/inmobi/media/pe$$ExternalSyntheticLambda2;-><init>(Lcom/inmobi/media/pe;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 138
    invoke-virtual {p1, v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Lcom/inmobi/media/qe;ZJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/media/gq;)V
    .locals 12

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initBrowser called with {expandInput: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", bottomNavBarVisible: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 4
    iget-object v1, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    const v2, 0xffed

    if-nez v1, :cond_0

    .line 5
    new-instance v3, Lcom/inmobi/media/ue;

    .line 6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    new-instance v10, Lcom/inmobi/media/pe$$ExternalSyntheticLambda1;

    invoke-direct {v10, p0}, Lcom/inmobi/media/pe$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/pe;)V

    .line 14
    iget-object v11, p0, Lcom/inmobi/media/pe;->f:Lcom/inmobi/media/am;

    move-wide/from16 v5, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    .line 15
    invoke-direct/range {v3 .. v11}, Lcom/inmobi/media/ue;-><init>(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lcom/inmobi/media/am;)V

    iput-object v3, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    .line 24
    invoke-virtual {v3, v2}, Landroid/view/View;->setId(I)V

    .line 26
    :cond_0
    iget-object v1, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    if-eqz v1, :cond_1

    move-object/from16 v3, p9

    invoke-virtual {v1, v3}, Lcom/inmobi/media/ue;->setLandingPageTelemetryControlInfo(Lcom/inmobi/media/gq;)V

    .line 27
    :cond_1
    iget v1, p0, Lcom/inmobi/media/pe;->b:I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v4, 0xfffd

    const/4 v5, -0x1

    if-ne v1, v3, :cond_2

    goto :goto_1

    .line 30
    :cond_2
    sget-object v1, Lcom/inmobi/media/qe;->a:Lcom/inmobi/media/qe;

    .line 33
    iget-object v3, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    if-ne p2, v1, :cond_3

    if-eqz v3, :cond_4

    .line 34
    invoke-virtual {v3, p1}, Lcom/inmobi/media/ue;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    if-eqz v3, :cond_4

    .line 36
    const-string p2, "text/html"

    const-string v1, "UTF-8"

    invoke-virtual {v3, p1, p2, v1}, Lcom/inmobi/media/ue;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    :cond_4
    :goto_0
    new-instance p2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p2, v5, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xa

    .line 41
    invoke-virtual {p2, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/4 v1, 0x2

    .line 42
    invoke-virtual {p2, v1, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 43
    iget-object v1, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    if-eqz v1, :cond_5

    invoke-virtual {v1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    :cond_5
    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_6

    goto :goto_1

    .line 45
    :cond_6
    iget-object v1, p0, Lcom/inmobi/media/pe;->c:Lcom/inmobi/media/ue;

    invoke-virtual {p0, v1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 46
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    iput p1, p0, Lcom/inmobi/media/pe;->b:I

    if-eqz p3, :cond_a

    .line 47
    invoke-virtual {p0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_7

    goto :goto_2

    .line 48
    :cond_7
    invoke-static {}, Lcom/inmobi/media/ie;->d()Lcom/inmobi/media/ke;

    move-result-object p1

    .line 49
    iget p1, p1, Lcom/inmobi/media/ke;->c:F

    .line 50
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 51
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 52
    invoke-virtual {p2, v4}, Landroid/view/View;->setId(I)V

    const/high16 v0, 0x42c80000    # 100.0f

    .line 53
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    const v0, 0x108009a

    .line 54
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundResource(I)V

    const v0, -0x777778

    .line 55
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 57
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 58
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v1, 0x42400000    # 48.0f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    invoke-direct {v0, v5, p1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0xc

    .line 62
    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 63
    invoke-virtual {p0, p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 64
    iget-object p1, p0, Lcom/inmobi/media/pe;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/inmobi/media/ba;->a(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 66
    iget-object p1, p0, Lcom/inmobi/media/pe;->g:Lcom/inmobi/media/in0;

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/inmobi/media/in0;->a()V

    .line 67
    :cond_8
    new-instance p1, Lcom/inmobi/media/in0;

    .line 68
    iget-object v1, p0, Lcom/inmobi/media/pe;->a:Landroid/app/Activity;

    .line 69
    new-instance v2, Lcom/inmobi/media/oe;

    invoke-direct {v2, v0}, Lcom/inmobi/media/oe;-><init>(Landroid/widget/RelativeLayout$LayoutParams;)V

    .line 77
    iget-object v0, p0, Lcom/inmobi/media/pe;->f:Lcom/inmobi/media/am;

    .line 78
    invoke-direct {p1, v1, v2, v0}, Lcom/inmobi/media/in0;-><init>(Landroid/app/Activity;Lcom/inmobi/media/fn0;Lcom/inmobi/media/am;)V

    iput-object p1, p0, Lcom/inmobi/media/pe;->g:Lcom/inmobi/media/in0;

    .line 92
    :cond_9
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v0, 0x41c80000    # 25.0f

    .line 96
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 99
    invoke-virtual {p0, p2, p1}, Lcom/inmobi/media/pe;->b(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 101
    invoke-virtual {p0, p2, p1}, Lcom/inmobi/media/pe;->d(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 103
    invoke-virtual {p0, p2, p1}, Lcom/inmobi/media/pe;->a(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 105
    invoke-virtual {p0, p2, p1}, Lcom/inmobi/media/pe;->c(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    return-void

    .line 106
    :cond_a
    invoke-virtual {p0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_b

    .line 108
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_b
    :goto_2
    return-void
.end method

.method public final b(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
    .locals 4

    .line 1
    new-instance v0, Lcom/inmobi/media/fd;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lcom/inmobi/media/pe;->f:Lcom/inmobi/media/am;

    const/4 v3, 0x2

    invoke-direct {v0, v1, v3, v2}, Lcom/inmobi/media/fd;-><init>(Landroid/content/Context;BLcom/inmobi/media/am;)V

    const v1, 0xffec

    .line 2
    invoke-virtual {v0, v1}, Landroid/view/View;->setId(I)V

    .line 3
    new-instance v1, Lcom/inmobi/media/pe$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/inmobi/media/pe$$ExternalSyntheticLambda4;-><init>(Lcom/inmobi/media/pe;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 17
    invoke-virtual {p1, v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final c(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
    .locals 4

    .line 1
    new-instance v0, Lcom/inmobi/media/fd;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lcom/inmobi/media/pe;->f:Lcom/inmobi/media/am;

    const/4 v3, 0x6

    invoke-direct {v0, v1, v3, v2}, Lcom/inmobi/media/fd;-><init>(Landroid/content/Context;BLcom/inmobi/media/am;)V

    const v1, 0xffedb

    .line 2
    invoke-virtual {v0, v1}, Landroid/view/View;->setId(I)V

    .line 3
    new-instance v1, Lcom/inmobi/media/pe$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/inmobi/media/pe$$ExternalSyntheticLambda3;-><init>(Lcom/inmobi/media/pe;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 20
    invoke-virtual {p1, v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final d(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
    .locals 4

    .line 1
    new-instance v0, Lcom/inmobi/media/fd;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lcom/inmobi/media/pe;->f:Lcom/inmobi/media/am;

    const/4 v3, 0x3

    invoke-direct {v0, v1, v3, v2}, Lcom/inmobi/media/fd;-><init>(Landroid/content/Context;BLcom/inmobi/media/am;)V

    const v1, 0xffde

    .line 2
    invoke-virtual {v0, v1}, Landroid/view/View;->setId(I)V

    .line 3
    new-instance v1, Lcom/inmobi/media/pe$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/inmobi/media/pe$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/pe;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 18
    invoke-virtual {p1, v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "me"    # Landroid/view/MotionEvent;

    const-string v0, "com.inmobi"

    invoke-static {v0, p0, p1}, Lcom/safedk/android/analytics/brandsafety/DetectTouchUtils;->viewOnTouch(Ljava/lang/String;Landroid/view/View;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public final getUserLeftApplicationListener()Lcom/inmobi/media/kg0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/pe;->e:Lcom/inmobi/media/kg0;

    return-object v0
.end method

.method protected onMeasure(II)V
    .locals 1
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    const-string v0, "com.inmobi"

    const/4 v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/inmobi/media/pe;->setMeasuredDimension(II)V

    return-void

    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    return-void
.end method

.method public final setEmbeddedBrowserUpdateListener(Lcom/inmobi/media/se;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/pe;->d:Lcom/inmobi/media/se;

    return-void
.end method

.method public final setLogger(Lcom/inmobi/media/am;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/pe;->f:Lcom/inmobi/media/am;

    return-void
.end method

.method public final setUserLeftApplicationListener(Lcom/inmobi/media/kg0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/pe;->e:Lcom/inmobi/media/kg0;

    return-void
.end method
