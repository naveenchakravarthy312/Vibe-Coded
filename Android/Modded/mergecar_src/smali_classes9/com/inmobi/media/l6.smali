.class public final Lcom/inmobi/media/l6;
.super Lcom/inmobi/media/nf0;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public h:Lcom/inmobi/media/c6;

.field public i:Lcom/inmobi/media/c6;

.field public j:Lcom/inmobi/media/c6;

.field public k:Lcom/inmobi/media/c6;


# direct methods
.method public constructor <init>(Lcom/inmobi/ads/InMobiAudio$a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/inmobi/media/nf0;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/nf0;->c:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    return-void
.end method

.method public static final a(Lcom/inmobi/media/l6;)V
    .locals 3

    .line 78
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 79
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v2, "callback - onAdDisplayFailed"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/nf0;->c:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    if-eqz v0, :cond_1

    .line 81
    invoke-virtual {v0}, Lcom/inmobi/ads/controllers/PublisherCallbacks;->onAdDisplayFailed()V

    .line 82
    :cond_1
    iget-object p0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz p0, :cond_2

    .line 83
    invoke-virtual {p0}, Lcom/inmobi/media/bm;->a()V

    :cond_2
    return-void
.end method

.method public static final a(Lcom/inmobi/media/l6;Landroid/widget/RelativeLayout;)V
    .locals 0

    .line 155
    invoke-virtual {p0, p1}, Lcom/inmobi/media/l6;->b(Landroid/widget/RelativeLayout;)V

    return-void
.end method

.method public static final a(Lcom/inmobi/media/l6;Lcom/inmobi/ads/AdMetaInfo;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/nf0;->c:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    if-eqz p0, :cond_0

    .line 2
    invoke-virtual {p0, p1}, Lcom/inmobi/ads/controllers/PublisherCallbacks;->onAdFetchSuccessful(Lcom/inmobi/ads/AdMetaInfo;)V

    :cond_0
    return-void
.end method

.method public static final b(Lcom/inmobi/media/l6;Lcom/inmobi/ads/AdMetaInfo;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/inmobi/media/nf0;->c:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    if-eqz p0, :cond_0

    .line 2
    invoke-virtual {p0, p1}, Lcom/inmobi/ads/controllers/PublisherCallbacks;->onAdLoadSucceeded(Lcom/inmobi/ads/AdMetaInfo;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    .line 62
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 63
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onAdDismissed "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 64
    iput-byte v0, p0, Lcom/inmobi/media/nf0;->a:B

    .line 65
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_1

    .line 66
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v2, "AdManager state - CREATED"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_2

    .line 68
    invoke-virtual {v0}, Lcom/inmobi/media/bm;->a()V

    .line 69
    :cond_2
    invoke-super {p0}, Lcom/inmobi/media/nf0;->a()V

    return-void
.end method

.method public final a(Landroid/content/Context;Lcom/inmobi/media/t20;Ljava/lang/String;)V
    .locals 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 107
    sget-object v0, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initialize "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 108
    new-instance v1, Lcom/inmobi/media/z1;

    const-string v2, "audio"

    invoke-direct {v1, v2}, Lcom/inmobi/media/z1;-><init>(Ljava/lang/String;)V

    .line 109
    instance-of v3, p1, Landroid/app/Activity;

    if-eqz v3, :cond_0

    .line 110
    const-string v3, "activity"

    goto :goto_0

    .line 112
    :cond_0
    const-string v3, "others"

    .line 113
    :goto_0
    iput-object v3, v1, Lcom/inmobi/media/z1;->j:Ljava/lang/String;

    .line 114
    iget-wide v3, p2, Lcom/inmobi/media/t20;->a:J

    .line 115
    iput-wide v3, v1, Lcom/inmobi/media/z1;->b:J

    .line 116
    iget-object v3, p2, Lcom/inmobi/media/t20;->c:Ljava/lang/String;

    .line 117
    iput-object v3, v1, Lcom/inmobi/media/z1;->d:Ljava/lang/String;

    .line 118
    iget-object v3, p2, Lcom/inmobi/media/t20;->d:Ljava/util/Map;

    .line 119
    iput-object v3, v1, Lcom/inmobi/media/z1;->c:Ljava/util/Map;

    .line 120
    iput-object p3, v1, Lcom/inmobi/media/z1;->g:Ljava/lang/String;

    .line 121
    iget-boolean p3, p2, Lcom/inmobi/media/t20;->e:Z

    .line 122
    iput-boolean p3, v1, Lcom/inmobi/media/z1;->i:Z

    .line 123
    iget-object p3, p2, Lcom/inmobi/media/t20;->h:Ljava/lang/String;

    .line 124
    iput-object p3, v1, Lcom/inmobi/media/z1;->e:Ljava/lang/String;

    .line 125
    iget-object p3, p2, Lcom/inmobi/media/t20;->f:Ljava/lang/String;

    .line 126
    iput-object p3, v1, Lcom/inmobi/media/z1;->k:Ljava/lang/String;

    .line 127
    invoke-virtual {v1}, Lcom/inmobi/media/z1;->a()Lcom/inmobi/media/b2;

    move-result-object p3

    .line 129
    iget-object v1, p0, Lcom/inmobi/media/l6;->h:Lcom/inmobi/media/c6;

    if-eqz v1, :cond_2

    iget-object v3, p0, Lcom/inmobi/media/l6;->i:Lcom/inmobi/media/c6;

    if-nez v3, :cond_1

    goto :goto_1

    .line 135
    :cond_1
    invoke-virtual {v1, p1, p3, p0}, Lcom/inmobi/media/r3;->a(Landroid/content/Context;Lcom/inmobi/media/b2;Lcom/inmobi/media/m3;)V

    .line 136
    iget-object v1, p0, Lcom/inmobi/media/l6;->i:Lcom/inmobi/media/c6;

    if-eqz v1, :cond_3

    invoke-virtual {v1, p1, p3, p0}, Lcom/inmobi/media/r3;->a(Landroid/content/Context;Lcom/inmobi/media/b2;Lcom/inmobi/media/m3;)V

    goto :goto_2

    .line 137
    :cond_2
    :goto_1
    new-instance v1, Lcom/inmobi/media/c6;

    invoke-direct {v1, p1, p3, p0}, Lcom/inmobi/media/c6;-><init>(Landroid/content/Context;Lcom/inmobi/media/b2;Lcom/inmobi/media/l6;)V

    iput-object v1, p0, Lcom/inmobi/media/l6;->h:Lcom/inmobi/media/c6;

    .line 138
    new-instance v1, Lcom/inmobi/media/c6;

    invoke-direct {v1, p1, p3, p0}, Lcom/inmobi/media/c6;-><init>(Landroid/content/Context;Lcom/inmobi/media/b2;Lcom/inmobi/media/l6;)V

    iput-object v1, p0, Lcom/inmobi/media/l6;->i:Lcom/inmobi/media/c6;

    .line 140
    iget-object p1, p0, Lcom/inmobi/media/l6;->h:Lcom/inmobi/media/c6;

    iput-object p1, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    .line 141
    :cond_3
    :goto_2
    iget-object p1, p2, Lcom/inmobi/media/t20;->h:Ljava/lang/String;

    if-eqz p1, :cond_7

    .line 142
    iget-object p2, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz p2, :cond_4

    .line 143
    invoke-virtual {p2}, Lcom/inmobi/media/bm;->a()V

    .line 144
    :cond_4
    invoke-static {v2, p1}, Lcom/inmobi/media/d60;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/inmobi/media/bm;

    move-result-object p1

    .line 145
    iput-object p1, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_5

    .line 146
    const-string p2, "adding audioAdUnit1 to reference tracker"

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    :cond_5
    iget-object p1, p0, Lcom/inmobi/media/l6;->h:Lcom/inmobi/media/c6;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 148
    iget-object p2, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    .line 149
    invoke-static {p1, p2}, Lcom/inmobi/media/d60;->a(Ljava/lang/Object;Lcom/inmobi/media/am;)V

    .line 150
    iget-object p1, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_6

    .line 151
    const-string p2, "adding audioAdUnit2 to reference tracker"

    invoke-virtual {p1, v0, p2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    :cond_6
    iget-object p1, p0, Lcom/inmobi/media/l6;->i:Lcom/inmobi/media/c6;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 153
    iget-object p2, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    .line 154
    invoke-static {p1, p2}, Lcom/inmobi/media/d60;->a(Ljava/lang/Object;Lcom/inmobi/media/am;)V

    :cond_7
    return-void
.end method

.method public final a(Landroid/widget/RelativeLayout;)V
    .locals 5

    .line 32
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 33
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "displayAd "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->j:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/inmobi/media/r3;->j()Lcom/inmobi/media/b70;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 36
    :cond_1
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->getViewableAd()Lcom/inmobi/media/ql0;

    move-result-object v1

    .line 38
    iget-object v2, p0, Lcom/inmobi/media/l6;->j:Lcom/inmobi/media/c6;

    if-eqz v2, :cond_2

    .line 39
    iget-object v2, v2, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    if-eqz v2, :cond_2

    .line 40
    iget-boolean v2, v2, Lcom/inmobi/media/b2;->l:Z

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    .line 41
    invoke-virtual {v0}, Lcom/inmobi/media/b70;->n()V

    .line 44
    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v2, v0, Landroid/view/ViewGroup;

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_3
    move-object v0, v3

    .line 45
    :goto_0
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 49
    invoke-virtual {v1}, Lcom/inmobi/media/ql0;->c()Landroid/view/View;

    move-result-object v4

    .line 50
    invoke-virtual {v1, v3}, Lcom/inmobi/media/ql0;->a(Ljava/util/Map;)V

    .line 52
    iget-object v1, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/inmobi/media/p6;->X()V

    :cond_4
    if-nez v0, :cond_5

    .line 55
    invoke-virtual {p1, v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 57
    :cond_5
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 58
    invoke-virtual {v0, v4, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    :goto_1
    iget-object p1, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Lcom/inmobi/media/p6;->d()V

    :cond_6
    :goto_2
    return-void
.end method

.method public final a(Lcom/inmobi/ads/AdMetaInfo;)V
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 71
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v2, "onAdDisplayed"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    :cond_0
    invoke-super {p0, p1}, Lcom/inmobi/media/nf0;->a(Lcom/inmobi/ads/AdMetaInfo;)V

    .line 73
    invoke-virtual {p0}, Lcom/inmobi/media/l6;->f()Lcom/inmobi/media/r3;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/inmobi/media/r3;->S()V

    :cond_1
    return-void
.end method

.method public final a(Lcom/inmobi/ads/InMobiAudio;)V
    .locals 5

    .line 84
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 85
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v2, "show called"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 88
    invoke-virtual {p0, p1}, Lcom/inmobi/media/l6;->b(Landroid/widget/RelativeLayout;)V

    return-void

    .line 89
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->d:Landroid/os/Handler;

    .line 90
    new-instance v1, Lcom/inmobi/media/l6$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/inmobi/media/l6$$ExternalSyntheticLambda0;-><init>(Lcom/inmobi/media/l6;Landroid/widget/RelativeLayout;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 95
    iget-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_2

    const/16 v1, 0x1a

    invoke-virtual {v0, v1}, Lcom/inmobi/media/c6;->f(S)V

    .line 98
    :cond_2
    sget-object v0, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const/4 v1, 0x1

    .line 99
    const-string v2, "Unable to show ad; SDK encountered an unexpected error"

    invoke-static {v1, v0, v2}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 100
    iget-object v1, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_3

    .line 101
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Show failed with unexpected error: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    :cond_3
    sget-object v0, Lcom/inmobi/media/cn;->a:Lkotlin/Lazy;

    .line 103
    invoke-static {p1}, Lcom/inmobi/media/wl;->a(Ljava/lang/Exception;)V

    return-void
.end method

.method public final a(Lcom/inmobi/media/r3;Lcom/inmobi/ads/InMobiAdRequestStatus;)V
    .locals 1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    iget-object p1, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_0

    .line 75
    sget-object p2, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v0, "onAdLoadFailed"

    invoke-virtual {p1, p2, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_1

    .line 77
    invoke-virtual {p1}, Lcom/inmobi/media/bm;->a()V

    :cond_1
    return-void
.end method

.method public final a(S)V
    .locals 4

    .line 104
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 105
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "submitAdLoadDroppedAtSDK "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/inmobi/media/r3;->b(S)V

    :cond_1
    return-void
.end method

.method public final a(J)Z
    .locals 7

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checkForRefreshRate "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    .line 6
    :cond_1
    sget-object v0, Lcom/inmobi/media/ua;->a:Lcom/inmobi/media/eb;

    const-class v2, Lcom/inmobi/media/core/config/models/AdConfig;

    invoke-virtual {v0, v2}, Lcom/inmobi/media/eb;->a(Ljava/lang/Class;)Lcom/inmobi/media/core/config/models/Config;

    move-result-object v0

    .line 7
    check-cast v0, Lcom/inmobi/media/core/config/models/AdConfig;

    .line 8
    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig;->getAudio()Lcom/inmobi/media/core/config/models/AdConfig$AudioConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/inmobi/media/core/config/models/AdConfig$AudioConfig;->getMinRefreshInterval()I

    move-result v0

    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, p1

    mul-int/lit16 p1, v0, 0x3e8

    int-to-long p1, p1

    cmp-long p1, v2, p1

    const/4 p2, 0x1

    if-gez p1, :cond_5

    const/16 p1, 0x87f

    .line 10
    invoke-virtual {p0, p1}, Lcom/inmobi/media/l6;->a(S)V

    .line 12
    iget-object p1, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    .line 13
    new-instance v2, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v3, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->EARLY_REFRESH_REQUEST:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {v2, v3}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    .line 14
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Ad cannot be refreshed before "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " seconds"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/inmobi/ads/InMobiAdRequestStatus;->setCustomMessage(Ljava/lang/String;)Lcom/inmobi/ads/InMobiAdRequestStatus;

    move-result-object v2

    .line 15
    invoke-virtual {p0, p1, v2}, Lcom/inmobi/media/nf0;->b(Lcom/inmobi/media/r3;Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    .line 22
    sget-object p1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    .line 23
    iget-object v2, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 24
    iget-object v2, v2, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    goto :goto_0

    :cond_2
    move-object v2, v3

    .line 25
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " seconds (AdPlacement Id = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ")"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 26
    invoke-static {p2, p1, v2}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 27
    iget-object p2, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz p2, :cond_4

    .line 28
    iget-object v2, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz v2, :cond_3

    .line 29
    iget-object v3, v2, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 30
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 31
    invoke-virtual {p2, p1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return v1

    :cond_5
    return p2
.end method

.method public final b()V
    .locals 4

    .line 36
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 37
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onAdShowFailed "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/nf0;->d:Landroid/os/Handler;

    .line 39
    new-instance v1, Lcom/inmobi/media/l6$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/inmobi/media/l6$$ExternalSyntheticLambda2;-><init>(Lcom/inmobi/media/l6;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final b(Landroid/widget/RelativeLayout;)V
    .locals 9

    .line 40
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 41
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v2, "showAudioAd"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->j:Lcom/inmobi/media/c6;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 43
    iget-byte v0, v0, Lcom/inmobi/media/r3;->b:B

    const/4 v2, 0x7

    if-ne v0, v2, :cond_2

    .line 44
    sget-object p1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v0, "An ad is currently being viewed by the user. Please wait for the user to close the ad before showing another ad."

    invoke-static {v1, p1, v0}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 45
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_1

    .line 46
    const-string v1, "ad is active"

    invoke-virtual {v0, p1, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    :cond_1
    iget-object p1, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz p1, :cond_10

    const/16 v0, 0xf

    invoke-virtual {p1, v0}, Lcom/inmobi/media/c6;->f(S)V

    return-void

    .line 51
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_10

    .line 52
    iget-object v2, v0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    const-string v3, "r3"

    if-eqz v2, :cond_3

    .line 53
    const-string v4, "canProceedToShow"

    invoke-virtual {v2, v3, v4}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    :cond_3
    invoke-virtual {v0}, Lcom/inmobi/media/r3;->z()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 55
    const-string p1, "Ad Show has failed because current ad is expired. Please call load() again."

    invoke-static {v1, v3, p1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 56
    iget-object p1, v0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_4

    .line 57
    const-string v1, "ad is expired"

    invoke-virtual {p1, v3, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    :cond_4
    invoke-virtual {v0}, Lcom/inmobi/media/c6;->d0()V

    return-void

    .line 59
    :cond_5
    iget-byte v2, v0, Lcom/inmobi/media/r3;->b:B

    const-string v4, "callback - onShowFailure"

    const-string v5, "InMobi"

    if-eq v2, v1, :cond_d

    const/4 v6, 0x2

    if-ne v2, v6, :cond_6

    goto :goto_0

    :cond_6
    const/4 v6, 0x3

    const-string v7, "Ad Load has Failed. Please call load() again."

    const/4 v8, 0x0

    if-ne v2, v6, :cond_8

    .line 60
    invoke-static {v1, v5, v7}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 61
    invoke-virtual {v0, v8}, Lcom/inmobi/media/c6;->f(S)V

    .line 62
    iget-object p1, v0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_7

    .line 63
    invoke-virtual {p1, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    :cond_7
    iget-object p1, v0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_10

    .line 65
    const-string v0, "ad is failed"

    invoke-virtual {p1, v3, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_8
    const/16 v6, 0x8

    if-ne v2, v6, :cond_a

    .line 69
    invoke-static {v1, v5, v7}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-virtual {v0, v8}, Lcom/inmobi/media/c6;->f(S)V

    .line 71
    iget-object p1, v0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_9

    .line 72
    invoke-virtual {p1, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    :cond_9
    iget-object p1, v0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_10

    .line 74
    const-string v0, "ad is unloaded"

    invoke-virtual {p1, v3, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    if-nez v2, :cond_c

    .line 78
    const-string p1, "Ad Show has Failed. Please call load() before calling show()."

    invoke-static {v1, v5, p1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 79
    invoke-virtual {v0, v8}, Lcom/inmobi/media/c6;->f(S)V

    .line 80
    iget-object p1, v0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_b

    .line 81
    invoke-virtual {p1, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    :cond_b
    iget-object p1, v0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_10

    .line 83
    const-string v0, "show called before load"

    invoke-virtual {p1, v3, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 84
    :cond_c
    invoke-virtual {p0}, Lcom/inmobi/media/l6;->o()V

    .line 85
    invoke-virtual {p0, p1}, Lcom/inmobi/media/l6;->a(Landroid/widget/RelativeLayout;)V

    return-void

    .line 86
    :cond_d
    :goto_0
    const-string p1, "Ad Load is not complete. Please wait for the Ad to be in a ready state before calling show."

    invoke-static {v1, v5, p1}, Lcom/inmobi/media/vr;->a(BLjava/lang/String;Ljava/lang/String;)V

    .line 87
    iget-object p1, v0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_e

    .line 88
    const-string v1, "ad is not ready"

    invoke-virtual {p1, v3, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    :cond_e
    iget-object p1, v0, Lcom/inmobi/media/r3;->j:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_f

    .line 90
    invoke-virtual {p1, v3, v4}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    const/16 p1, 0x868

    .line 91
    invoke-virtual {v0, p1}, Lcom/inmobi/media/c6;->f(S)V

    :cond_10
    return-void
.end method

.method public final b(Lcom/inmobi/ads/AdMetaInfo;)V
    .locals 4

    .line 18
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 19
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onAdFetchSuccess "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    .line 21
    invoke-virtual {v0, v2}, Lcom/inmobi/media/r3;->b(I)Lcom/inmobi/media/ads/network/common/model/Ad;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    .line 22
    :goto_0
    iget-object v2, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-nez v0, :cond_3

    if-eqz v2, :cond_2

    .line 23
    sget-object p1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v0, "adObject is null, fetch failed"

    invoke-virtual {v2, p1, v0}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    :cond_2
    new-instance p1, Lcom/inmobi/ads/InMobiAdRequestStatus;

    sget-object v0, Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;->INTERNAL_ERROR:Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;

    invoke-direct {p1, v0}, Lcom/inmobi/ads/InMobiAdRequestStatus;-><init>(Lcom/inmobi/ads/InMobiAdRequestStatus$StatusCode;)V

    .line 27
    invoke-virtual {p0, v1, p1}, Lcom/inmobi/media/l6;->a(Lcom/inmobi/media/r3;Lcom/inmobi/ads/InMobiAdRequestStatus;)V

    return-void

    :cond_3
    if-eqz v2, :cond_4

    .line 32
    sget-object v0, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v1, "Ad fetch successful, calling loadIntoView()"

    invoke-virtual {v2, v0, v1}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    :cond_4
    invoke-super {p0, p1}, Lcom/inmobi/media/nf0;->b(Lcom/inmobi/ads/AdMetaInfo;)V

    .line 34
    iget-object v0, p0, Lcom/inmobi/media/nf0;->d:Landroid/os/Handler;

    .line 35
    new-instance v1, Lcom/inmobi/media/l6$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/inmobi/media/l6$$ExternalSyntheticLambda3;-><init>(Lcom/inmobi/media/l6;Lcom/inmobi/ads/AdMetaInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 4
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "load 1 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_2

    .line 6
    iget-object v1, v0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 7
    iget-wide v1, v1, Lcom/inmobi/media/b2;->a:J

    .line 8
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    .line 9
    iget-object v2, p0, Lcom/inmobi/media/nf0;->c:Lcom/inmobi/ads/controllers/PublisherCallbacks;

    .line 10
    const-string v3, "InMobi"

    invoke-virtual {p0, v3, v1, v2}, Lcom/inmobi/media/nf0;->a(Ljava/lang/String;Ljava/lang/String;Lcom/inmobi/ads/controllers/PublisherCallbacks;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    .line 11
    invoke-virtual {v0, v1}, Lcom/inmobi/media/r3;->d(B)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 12
    iput-byte v1, p0, Lcom/inmobi/media/nf0;->a:B

    .line 13
    iget-object v1, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_1

    .line 14
    sget-object v2, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v3, "AdManager state - LOADING"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v1, 0x0

    .line 15
    iput-object v1, p0, Lcom/inmobi/media/nf0;->e:Lcom/inmobi/ads/AdMetaInfo;

    .line 16
    invoke-virtual {v0, p1}, Lcom/inmobi/media/p6;->e(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 17
    invoke-virtual {v0, p1}, Lcom/inmobi/media/p6;->b(Z)V

    :cond_2
    return-void
.end method

.method public final b(S)V
    .locals 3

    .line 92
    iget-object p1, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz p1, :cond_0

    .line 93
    sget-object v0, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "submitAdLoadFailed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/inmobi/media/bm;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz p1, :cond_1

    const/16 v0, 0xf

    invoke-virtual {p1, v0}, Lcom/inmobi/media/r3;->c(S)V

    :cond_1
    return-void
.end method

.method public final c(Lcom/inmobi/ads/AdMetaInfo;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onAdLoadSucceeded "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    invoke-super {p0, p1}, Lcom/inmobi/media/nf0;->c(Lcom/inmobi/ads/AdMetaInfo;)V

    const/4 v0, 0x0

    .line 4
    iput-byte v0, p0, Lcom/inmobi/media/nf0;->a:B

    .line 5
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_1

    .line 6
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v2, "AdManager state - CREATED"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_2

    .line 8
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v2, "Ad load successful, providing callback"

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_2
    iget-object v0, p0, Lcom/inmobi/media/nf0;->d:Landroid/os/Handler;

    .line 10
    new-instance v1, Lcom/inmobi/media/l6$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/inmobi/media/l6$$ExternalSyntheticLambda1;-><init>(Lcom/inmobi/media/l6;Lcom/inmobi/ads/AdMetaInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final f()Lcom/inmobi/media/r3;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lcom/inmobi/media/l6;->m()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/inmobi/media/l6;->j:Lcom/inmobi/media/c6;

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    return-object v0
.end method

.method public final g()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "submitAdLoadCalled "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/r3;->P()V

    :cond_1
    return-void
.end method

.method public final h()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "clear "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    invoke-virtual {p0}, Lcom/inmobi/media/l6;->p()V

    .line 5
    iget-object v0, p0, Lcom/inmobi/media/l6;->h:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/p6;->d()V

    :cond_1
    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Lcom/inmobi/media/l6;->h:Lcom/inmobi/media/c6;

    .line 8
    iget-object v1, p0, Lcom/inmobi/media/l6;->i:Lcom/inmobi/media/c6;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/inmobi/media/p6;->d()V

    .line 9
    :cond_2
    iput-object v0, p0, Lcom/inmobi/media/l6;->i:Lcom/inmobi/media/c6;

    .line 11
    iput-object v0, p0, Lcom/inmobi/media/l6;->j:Lcom/inmobi/media/c6;

    .line 12
    iput-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    .line 13
    iput-object v0, p0, Lcom/inmobi/media/nf0;->b:Ljava/lang/Boolean;

    return-void
.end method

.method public final i()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "pause "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->j:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/p6;->X()V

    :cond_1
    return-void
.end method

.method public final j()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "registerLifeCycleCallbacks "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->h:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/p6;->Z()V

    .line 4
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/l6;->i:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/inmobi/media/p6;->Z()V

    :cond_2
    return-void
.end method

.method public final k()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "loadIntoView "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_3

    .line 4
    iget-object v1, v0, Lcom/inmobi/media/r3;->m:Lcom/inmobi/media/b2;

    .line 5
    iget-wide v1, v1, Lcom/inmobi/media/b2;->a:J

    .line 6
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    .line 7
    const-string v2, "InMobi"

    invoke-virtual {p0, v2, v1}, Lcom/inmobi/media/nf0;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x8

    .line 8
    iput-byte v1, p0, Lcom/inmobi/media/nf0;->a:B

    .line 9
    iget-object v1, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_1

    .line 10
    sget-object v2, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    const-string v3, "AdManager state - LOADING_INTO_VIEW"

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_1
    invoke-virtual {v0}, Lcom/inmobi/media/p6;->a0()V

    :cond_2
    return-void

    .line 12
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Please make an ad request first in order to start loading the ad."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final l()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "resume "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->j:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/p6;->Y()V

    :cond_1
    return-void
.end method

.method public final m()Z
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "shouldUseForegroundUnit "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->j:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_1

    .line 4
    iget-byte v0, v0, Lcom/inmobi/media/r3;->b:B

    .line 5
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 6
    :goto_0
    iget-object v1, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v1, :cond_2

    .line 7
    sget-object v2, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "State - "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/inmobi/media/bm;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    if-eqz v0, :cond_3

    .line 8
    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_3

    goto :goto_1

    :cond_3
    if-eqz v0, :cond_4

    .line 9
    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    const/4 v2, 0x7

    if-ne v1, v2, :cond_4

    goto :goto_1

    :cond_4
    if-eqz v0, :cond_5

    .line 10
    invoke-virtual {v0}, Ljava/lang/Byte;->byteValue()B

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_5

    :goto_1
    const/4 v0, 0x1

    return v0

    :cond_5
    const/4 v0, 0x0

    return v0
.end method

.method public final n()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "submitAdShowCalled "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/r3;->R()V

    :cond_1
    return-void
.end method

.method public final o()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "swapAdUnits "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->j:Lcom/inmobi/media/c6;

    .line 4
    iget-object v1, p0, Lcom/inmobi/media/l6;->h:Lcom/inmobi/media/c6;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    .line 9
    iget-object v2, p0, Lcom/inmobi/media/l6;->i:Lcom/inmobi/media/c6;

    if-eqz v1, :cond_1

    .line 10
    iput-object v2, p0, Lcom/inmobi/media/l6;->j:Lcom/inmobi/media/c6;

    .line 11
    iget-object v0, p0, Lcom/inmobi/media/l6;->h:Lcom/inmobi/media/c6;

    iput-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    return-void

    .line 14
    :cond_1
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    return-void

    .line 15
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->h:Lcom/inmobi/media/c6;

    iput-object v0, p0, Lcom/inmobi/media/l6;->j:Lcom/inmobi/media/c6;

    .line 16
    iget-object v0, p0, Lcom/inmobi/media/l6;->i:Lcom/inmobi/media/c6;

    iput-object v0, p0, Lcom/inmobi/media/l6;->k:Lcom/inmobi/media/c6;

    return-void
.end method

.method public final p()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/nf0;->f:Lcom/inmobi/media/bm;

    if-eqz v0, :cond_0

    .line 2
    sget-object v1, Lcom/inmobi/media/m6;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "unregisterLifecycleCallbacks "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/inmobi/media/bm;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/l6;->h:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/inmobi/media/p6;->c0()V

    .line 4
    :cond_1
    iget-object v0, p0, Lcom/inmobi/media/l6;->i:Lcom/inmobi/media/c6;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/inmobi/media/p6;->c0()V

    :cond_2
    return-void
.end method
