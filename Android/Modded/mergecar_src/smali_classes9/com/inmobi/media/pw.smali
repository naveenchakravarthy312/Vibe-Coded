.class public final Lcom/inmobi/media/pw;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Landroid/widget/RelativeLayout;

.field public final b:Lkotlinx/coroutines/CoroutineScope;

.field public final c:Landroid/media/MediaPlayer;

.field public final d:Lcom/inmobi/media/bk0;

.field public final e:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final f:Lcom/inmobi/media/f6;

.field public final g:Landroid/widget/RelativeLayout;

.field public final h:F

.field public i:Z

.field public final j:Lcom/inmobi/media/fd;

.field public final k:Lcom/inmobi/media/fd;

.field public final l:Lcom/inmobi/media/mk0;


# direct methods
.method public constructor <init>(Landroid/widget/RelativeLayout;Lkotlinx/coroutines/CoroutineScope;Landroid/media/MediaPlayer;Lcom/inmobi/media/bk0;Lkotlinx/coroutines/flow/MutableSharedFlow;)V
    .locals 2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/pw;->a:Landroid/widget/RelativeLayout;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/pw;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 4
    iput-object p3, p0, Lcom/inmobi/media/pw;->c:Landroid/media/MediaPlayer;

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/pw;->d:Lcom/inmobi/media/bk0;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/pw;->e:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 9
    new-instance v0, Lcom/inmobi/media/f6;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, v1}, Lcom/inmobi/media/f6;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/inmobi/media/pw;->f:Lcom/inmobi/media/f6;

    .line 11
    new-instance v1, Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v1, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/inmobi/media/pw;->g:Landroid/widget/RelativeLayout;

    .line 12
    invoke-static {}, Lcom/inmobi/media/ie;->b()F

    move-result p1

    iput p1, p0, Lcom/inmobi/media/pw;->h:F

    .line 21
    new-instance p1, Lcom/inmobi/media/mk0;

    .line 22
    iget-object p4, p4, Lcom/inmobi/media/bk0;->c:Lcom/inmobi/media/p20;

    .line 23
    invoke-direct {p1, p2, v1, p4, p5}, Lcom/inmobi/media/mk0;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/widget/RelativeLayout;Lcom/inmobi/media/p20;Lkotlinx/coroutines/flow/MutableSharedFlow;)V

    iput-object p1, p0, Lcom/inmobi/media/pw;->l:Lcom/inmobi/media/mk0;

    .line 30
    new-instance p1, Lcom/inmobi/media/kw;

    invoke-direct {p1, p0}, Lcom/inmobi/media/kw;-><init>(Lcom/inmobi/media/pw;)V

    .line 31
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, v0, Lcom/inmobi/media/f6;->c:Ljava/lang/ref/WeakReference;

    .line 32
    new-instance p1, Lcom/inmobi/media/fd;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 p4, 0x9

    const/4 p5, 0x0

    .line 33
    invoke-direct {p1, p2, p4, p5}, Lcom/inmobi/media/fd;-><init>(Landroid/content/Context;BLcom/inmobi/media/am;)V

    .line 34
    iput-object p1, p0, Lcom/inmobi/media/pw;->j:Lcom/inmobi/media/fd;

    .line 35
    new-instance p1, Lcom/inmobi/media/fd;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 p4, 0xa

    .line 36
    invoke-direct {p1, p2, p4, p5}, Lcom/inmobi/media/fd;-><init>(Landroid/content/Context;BLcom/inmobi/media/am;)V

    .line 37
    iput-object p1, p0, Lcom/inmobi/media/pw;->k:Lcom/inmobi/media/fd;

    .line 38
    invoke-virtual {p0}, Lcom/inmobi/media/pw;->b()V

    const/4 p1, 0x1

    .line 40
    invoke-virtual {v1, p1}, Landroid/view/View;->setWillNotDraw(Z)V

    const/4 p1, 0x0

    .line 41
    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 43
    invoke-static {p3, v0}, Lcom/inmobi/media/ck0;->a(Landroid/media/MediaPlayer;Lcom/inmobi/media/f6;)V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/pw;Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/inmobi/media/pw;->b:Lkotlinx/coroutines/CoroutineScope;

    .line 2
    new-instance v0, Lcom/inmobi/media/ow;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/inmobi/media/ow;-><init>(Lcom/inmobi/media/pw;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v0}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final b(Lcom/inmobi/media/pw;Landroid/view/View;)V
    .locals 0

    .line 5
    invoke-virtual {p0}, Lcom/inmobi/media/pw;->a()V

    .line 6
    iget-object p0, p0, Lcom/inmobi/media/pw;->f:Lcom/inmobi/media/f6;

    invoke-virtual {p0}, Lcom/inmobi/media/f6;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/pw;->c:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    .line 4
    :try_start_0
    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    :catch_0
    iget-object v0, p0, Lcom/inmobi/media/pw;->j:Lcom/inmobi/media/fd;

    iget-object v2, p0, Lcom/inmobi/media/pw;->k:Lcom/inmobi/media/fd;

    invoke-virtual {p0, v0, v2}, Lcom/inmobi/media/pw;->a(Lcom/inmobi/media/fd;Lcom/inmobi/media/fd;)V

    .line 6
    iget-object v0, p0, Lcom/inmobi/media/pw;->e:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v2, p0, Lcom/inmobi/media/pw;->b:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/inmobi/media/h6;

    const/4 v4, 0x1

    invoke-direct {v3, v1, v4}, Lcom/inmobi/media/h6;-><init>(FZ)V

    invoke-static {v0, v2, v3}, Lcom/inmobi/media/kc;->a(Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ns;)V

    .line 7
    iput-boolean v4, p0, Lcom/inmobi/media/pw;->i:Z

    return-void
.end method

.method public final a(Lcom/inmobi/media/fd;Lcom/inmobi/media/fd;)V
    .locals 8

    .line 8
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/inmobi/media/pw;->g:Landroid/widget/RelativeLayout;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 13
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/pw;->g:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 14
    iget-object p2, p0, Lcom/inmobi/media/pw;->d:Lcom/inmobi/media/bk0;

    .line 15
    iget-object p2, p2, Lcom/inmobi/media/bk0;->d:Lcom/inmobi/media/d6;

    .line 16
    iget v0, p0, Lcom/inmobi/media/pw;->h:F

    .line 17
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 146
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 147
    iget v2, p2, Lcom/inmobi/media/d6;->b:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-int v2, v2

    .line 148
    iget v3, p2, Lcom/inmobi/media/d6;->c:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    float-to-int v3, v3

    .line 149
    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 150
    iget v2, p2, Lcom/inmobi/media/d6;->e:I

    const/16 v3, 0xa

    const/16 v4, 0x9

    const/4 v5, -0x1

    if-eqz v2, :cond_4

    const/4 v6, 0x1

    const/16 v7, 0xb

    if-eq v2, v6, :cond_3

    const/4 v3, 0x2

    const/16 v6, 0xc

    if-eq v2, v3, :cond_2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 151
    :cond_1
    invoke-virtual {v1, v7, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 152
    invoke-virtual {v1, v6, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_0

    .line 153
    :cond_2
    invoke-virtual {v1, v4, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 154
    invoke-virtual {v1, v6, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_0

    .line 155
    :cond_3
    invoke-virtual {v1, v7, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 156
    invoke-virtual {v1, v3, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_0

    .line 157
    :cond_4
    invoke-virtual {v1, v4, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 158
    invoke-virtual {v1, v3, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 159
    :goto_0
    iget-object p2, p2, Lcom/inmobi/media/d6;->d:Lcom/inmobi/media/ks;

    .line 160
    iget v2, p2, Lcom/inmobi/media/ks;->a:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-int v2, v2

    .line 161
    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 162
    iget v2, p2, Lcom/inmobi/media/ks;->b:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-int v2, v2

    .line 163
    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 164
    iget v2, p2, Lcom/inmobi/media/ks;->c:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-int v2, v2

    .line 165
    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 166
    iget p2, p2, Lcom/inmobi/media/ks;->d:I

    int-to-float p2, p2

    mul-float/2addr p2, v0

    float-to-int p2, p2

    .line 167
    iput p2, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 168
    invoke-virtual {p1, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    iget-object p2, p0, Lcom/inmobi/media/pw;->g:Landroid/widget/RelativeLayout;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public final b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/pw;->j:Lcom/inmobi/media/fd;

    new-instance v1, Lcom/inmobi/media/pw$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/inmobi/media/pw$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/pw;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4
    iget-object v0, p0, Lcom/inmobi/media/pw;->k:Lcom/inmobi/media/fd;

    new-instance v1, Lcom/inmobi/media/pw$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/inmobi/media/pw$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/pw;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
