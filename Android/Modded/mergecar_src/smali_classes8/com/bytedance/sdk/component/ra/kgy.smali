.class public Lcom/bytedance/sdk/component/ra/kgy;
.super Lcom/bytedance/sdk/component/ra/rz;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/utils/ft$kgy;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/component/ra/kgy$kgy;
    }
.end annotation


# instance fields
.field private final ahm:I

.field private at:J

.field private final ct:I

.field private dg:Z

.field private volatile fi:F

.field private fpp:Ljava/lang/String;

.field private gf:F

.field private gm:I

.field kgy:Lcom/bytedance/sdk/component/ra/kgy$kgy;

.field private final kus:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final noq:Landroid/content/Context;

.field private nu:J

.field private ra:F

.field private final rz:I

.field private sx:Landroid/view/View$OnTouchListener;

.field private twf:I

.field private um:F

.field private final uq:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final vs:Landroid/os/Handler;

.field private xh:F

.field private volatile yo:F


# direct methods
.method public constructor <init>(Landroid/content/Context;IILjava/util/List;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "II",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .line 83
    invoke-direct {p0}, Lcom/bytedance/sdk/component/ra/rz;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    .line 34
    iput v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->gf:F

    .line 35
    iput v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->ra:F

    .line 40
    new-instance v0, Lcom/bytedance/sdk/component/utils/ft;

    invoke-static {}, Lcom/bytedance/sdk/component/utils/gf;->kgy()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/bytedance/sdk/component/utils/ft;-><init>(Landroid/os/Looper;Lcom/bytedance/sdk/component/utils/ft$kgy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->vs:Landroid/os/Handler;

    .line 50
    new-instance v0, Lcom/bytedance/sdk/component/ra/kgy$1;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/component/ra/kgy$1;-><init>(Lcom/bytedance/sdk/component/ra/kgy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->kgy:Lcom/bytedance/sdk/component/ra/kgy$kgy;

    const/4 v0, -0x1

    .line 81
    iput v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->gm:I

    .line 84
    iput-object p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->noq:Landroid/content/Context;

    .line 85
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/bytedance/sdk/component/ra/kgy;->kus:Ljava/util/List;

    if-ne p2, v0, :cond_0

    .line 88
    invoke-static {p1}, Lcom/bytedance/sdk/component/utils/uf;->kgy(Landroid/content/Context;)I

    move-result p2

    iput p2, p0, Lcom/bytedance/sdk/component/ra/kgy;->ahm:I

    goto :goto_0

    :cond_0
    int-to-float p2, p2

    .line 90
    invoke-static {p1, p2}, Lcom/bytedance/sdk/component/utils/uf;->kgy(Landroid/content/Context;F)I

    move-result p2

    iput p2, p0, Lcom/bytedance/sdk/component/ra/kgy;->ahm:I

    :goto_0
    int-to-float p2, p3

    .line 92
    invoke-static {p1, p2}, Lcom/bytedance/sdk/component/utils/uf;->kgy(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->rz:I

    .line 93
    iput-object p4, p0, Lcom/bytedance/sdk/component/ra/kgy;->uq:Ljava/util/List;

    .line 94
    iput p5, p0, Lcom/bytedance/sdk/component/ra/kgy;->ct:I

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/component/ra/kgy;)F
    .locals 0

    .line 25
    iget p0, p0, Lcom/bytedance/sdk/component/ra/kgy;->ra:F

    return p0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/component/ra/kgy;F)F
    .locals 0

    .line 25
    iput p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->ra:F

    return p1
.end method

.method private ahm()V
    .locals 2

    const/high16 v0, -0x40800000    # -1.0f

    .line 208
    iput v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->gf:F

    .line 209
    iput v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->ra:F

    const-wide/16 v0, -0x1

    .line 210
    iput-wide v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->at:J

    return-void
.end method

.method static synthetic ct(Lcom/bytedance/sdk/component/ra/kgy;)F
    .locals 0

    .line 25
    iget p0, p0, Lcom/bytedance/sdk/component/ra/kgy;->fi:F

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/ra/kgy;)F
    .locals 0

    .line 25
    iget p0, p0, Lcom/bytedance/sdk/component/ra/kgy;->gf:F

    return p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/ra/kgy;F)F
    .locals 0

    .line 25
    iput p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->gf:F

    return p1
.end method

.method private kgy(FFJ)I
    .locals 14

    .line 174
    iget v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->gf:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->ra:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget-wide v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->at:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 178
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->uq:Ljava/util/List;

    iget v1, p0, Lcom/bytedance/sdk/component/ra/kgy;->twf:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "mInterceptorPageList: "

    const-string v3, "mPageIndex:"

    filled-new-array {v2, v0, v3, v1}, [Ljava/lang/Object;

    .line 179
    iget-object v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->uq:Ljava/util/List;

    iget v1, p0, Lcom/bytedance/sdk/component/ra/kgy;->twf:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p1, 0x2

    return p1

    .line 183
    :cond_1
    iget-wide v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->at:J

    sub-long v0, p3, v0

    .line 184
    iget v2, p0, Lcom/bytedance/sdk/component/ra/kgy;->ct:I

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    .line 185
    invoke-direct {p0}, Lcom/bytedance/sdk/component/ra/kgy;->ahm()V

    const/4 p1, 0x3

    return p1

    .line 190
    :cond_2
    iget v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->gf:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 191
    iget v1, p0, Lcom/bytedance/sdk/component/ra/kgy;->ra:F

    sub-float v1, p2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 193
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iget p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->gf:F

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const-string v6, " ,x distance\uff1a"

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    const-string v2, "mTouchX: "

    const-string v4, ", mTriggerX : "

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    .line 194
    invoke-static/range {p2 .. p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    iget p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->ra:F

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    const-string v12, " ,y distance\uff1a"

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    const-string v8, "mTouchY: "

    const-string v10, ", mTriggerY: "

    filled-new-array/range {v8 .. v13}, [Ljava/lang/Object;

    .line 195
    iget p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->ahm:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget v2, p0, Lcom/bytedance/sdk/component/ra/kgy;->rz:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "mInterceptorXPx: "

    const-string v4, ", mInterceptorYPx: "

    filled-new-array {v3, p1, v4, v2}, [Ljava/lang/Object;

    .line 197
    iget p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->ahm:I

    int-to-float p1, p1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p1, v2

    cmpl-float p1, v0, p1

    if-gtz p1, :cond_4

    iget p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->rz:I

    int-to-float p1, p1

    div-float/2addr p1, v2

    cmpl-float p1, v1, p1

    if-lez p1, :cond_3

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    return p1

    .line 199
    :cond_4
    :goto_0
    invoke-direct {p0}, Lcom/bytedance/sdk/component/ra/kgy;->ahm()V

    const/4 p1, 0x4

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/ra/kgy;I)I
    .locals 0

    .line 25
    iput p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->twf:I

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/ra/kgy;J)J
    .locals 0

    .line 25
    iput-wide p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->at:J

    return-wide p1
.end method

.method private kgy(Landroid/view/View;Landroid/view/MotionEvent;IZ)V
    .locals 3

    .line 146
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 148
    instance-of v1, p1, Landroid/webkit/WebView;

    if-eqz v1, :cond_0

    .line 149
    check-cast p1, Landroid/webkit/WebView;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 152
    :goto_0
    :try_start_0
    const-string v1, "arbi_current_url"

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    const-string p1, ""

    :goto_1
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 153
    const-string p1, "click_x"

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-double v1, v1

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 154
    const-string p1, "click_y"

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-double v1, p2

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 155
    const-string p1, "is_interceptor"

    const/4 p2, 0x1

    const/4 v1, 0x0

    if-nez p3, :cond_2

    goto :goto_2

    :cond_2
    move p2, v1

    :goto_2
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 156
    const-string p1, "is_first_click"

    invoke-virtual {v0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 157
    const-string p1, "click_timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 158
    const-string p1, "arbi_interceptor_type"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 159
    const-string p1, "current_url_index"

    iget p2, p0, Lcom/bytedance/sdk/component/ra/kgy;->twf:I

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    .line 160
    const-string p2, "S/wilgaveuSMQ9RWqQelJk8="

    const/16 p3, 0xa0

    const-string p4, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE5sYpC9e+g=="

    const-string v1, "evwvnBeuaMCFZdlpgwSjIHfnPoEGsmzV"

    invoke-static {p1, p4, v1, p2, p3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 162
    :goto_3
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p1

    const/16 p2, 0x64

    .line 163
    iput p2, p1, Landroid/os/Message;->what:I

    .line 164
    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 165
    iget-object p2, p0, Lcom/bytedance/sdk/component/ra/kgy;->vs:Landroid/os/Handler;

    const-wide/16 p3, 0xc8

    invoke-virtual {p2, p1, p3, p4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/ra/kgy;Z)Z
    .locals 0

    .line 25
    iput-boolean p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->dg:Z

    return p1
.end method

.method static synthetic noq(Lcom/bytedance/sdk/component/ra/kgy;)J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->nu:J

    return-wide v0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/component/ra/kgy;)J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->at:J

    return-wide v0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/component/ra/kgy;)F
    .locals 0

    .line 25
    iget p0, p0, Lcom/bytedance/sdk/component/ra/kgy;->yo:F

    return p0
.end method

.method static synthetic yo(Lcom/bytedance/sdk/component/ra/kgy;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/bytedance/sdk/component/ra/kgy;->ahm()V

    return-void
.end method


# virtual methods
.method public kgy()Lcom/bytedance/sdk/component/ra/kgy$kgy;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->kgy:Lcom/bytedance/sdk/component/ra/kgy$kgy;

    return-object v0
.end method

.method public kgy(Landroid/os/Message;)V
    .locals 5

    .line 215
    iget v0, p1, Landroid/os/Message;->what:I

    .line 216
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 217
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/16 v2, 0x64

    if-ne v0, v2, :cond_1

    .line 219
    instance-of v0, p1, Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    .line 220
    move-object v1, p1

    check-cast v1, Lorg/json/JSONObject;

    .line 222
    :try_start_0
    const-string p1, "is_trigger_jump"

    iget-boolean v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->dg:Z

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 223
    iput-boolean v2, p0, Lcom/bytedance/sdk/component/ra/kgy;->dg:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 224
    const-string v0, "U+8jkQ+5RNSH"

    const/16 v2, 0xe0

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTDE5sYpC9e+g=="

    const-string v4, "evwvnBeuaMCFZdlpgwSjIHfnPoEGsmzV"

    invoke-static {p1, v3, v4, v0, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 227
    :cond_0
    :goto_0
    invoke-static {}, Lcom/bytedance/sdk/component/ra/kgy/kgy;->kgy()Lcom/bytedance/sdk/component/ra/kgy/kgy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/kgy/kgy;->ahm()Lcom/bytedance/sdk/component/ra/kgy/ahm;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 228
    invoke-static {}, Lcom/bytedance/sdk/component/ra/kgy/kgy;->kgy()Lcom/bytedance/sdk/component/ra/kgy/kgy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ra/kgy/kgy;->ahm()Lcom/bytedance/sdk/component/ra/kgy/ahm;

    move-result-object p1

    iget-object v0, p0, Lcom/bytedance/sdk/component/ra/kgy;->fpp:Ljava/lang/String;

    const-string v2, "arbitrage_click_event"

    invoke-interface {p1, v0, v2, v1}, Lcom/bytedance/sdk/component/ra/kgy/ahm;->kgy(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_1
    return-void
.end method

.method public kgy(Landroid/view/View$OnTouchListener;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->sx:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public kgy(Ljava/lang/String;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/bytedance/sdk/component/ra/kgy;->fpp:Ljava/lang/String;

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 13

    .line 101
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 102
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    const-string v1, "action: "

    const-string v3, ", x: "

    const-string v5, ",y: "

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    .line 103
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v8

    .line 104
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    .line 105
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/bytedance/sdk/component/ra/kgy;->nu:J

    .line 106
    iput v8, p0, Lcom/bytedance/sdk/component/ra/kgy;->yo:F

    .line 107
    iput v9, p0, Lcom/bytedance/sdk/component/ra/kgy;->fi:F

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    move-object v7, p0

    goto :goto_0

    .line 116
    :cond_0
    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const-string v1, "upY: "

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const-string v3, "ACTION_UP: "

    const-string v4, "upX: "

    filled-new-array {v3, v4, v0, v1, v2}, [Ljava/lang/Object;

    .line 117
    iget v10, p0, Lcom/bytedance/sdk/component/ra/kgy;->xh:F

    iget v11, p0, Lcom/bytedance/sdk/component/ra/kgy;->um:F

    iget-object v12, p0, Lcom/bytedance/sdk/component/ra/kgy;->noq:Landroid/content/Context;

    move-object v7, p0

    invoke-virtual/range {v7 .. v12}, Lcom/bytedance/sdk/component/ra/kgy;->kgy(FFFFLandroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 118
    iget v0, v7, Lcom/bytedance/sdk/component/ra/kgy;->yo:F

    iget v1, v7, Lcom/bytedance/sdk/component/ra/kgy;->fi:F

    iget-wide v2, v7, Lcom/bytedance/sdk/component/ra/kgy;->nu:J

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/bytedance/sdk/component/ra/kgy;->kgy(FFJ)I

    move-result v0

    .line 119
    iget-object v1, v7, Lcom/bytedance/sdk/component/ra/kgy;->kus:Ljava/util/List;

    iget v2, v7, Lcom/bytedance/sdk/component/ra/kgy;->twf:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v2, v1, 0x1

    .line 120
    invoke-direct {p0, p1, p2, v0, v2}, Lcom/bytedance/sdk/component/ra/kgy;->kgy(Landroid/view/View;Landroid/view/MotionEvent;IZ)V

    if-nez v1, :cond_1

    .line 122
    iget-object v1, v7, Lcom/bytedance/sdk/component/ra/kgy;->kus:Ljava/util/List;

    iget v2, v7, Lcom/bytedance/sdk/component/ra/kgy;->twf:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    if-nez v0, :cond_3

    const/4 v0, 0x3

    .line 125
    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->setAction(I)V

    goto :goto_0

    :cond_2
    move-object v7, p0

    .line 111
    iput v8, v7, Lcom/bytedance/sdk/component/ra/kgy;->xh:F

    .line 112
    iput v9, v7, Lcom/bytedance/sdk/component/ra/kgy;->um:F

    .line 113
    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget v1, v7, Lcom/bytedance/sdk/component/ra/kgy;->um:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "ACTION_DOWN: "

    const-string v3, "downX: "

    const-string v4, "downY: "

    filled-new-array {v2, v3, v0, v4, v1}, [Ljava/lang/Object;

    .line 130
    :cond_3
    :goto_0
    iget-object v0, v7, Lcom/bytedance/sdk/component/ra/kgy;->sx:Landroid/view/View$OnTouchListener;

    if-eqz v0, :cond_4

    .line 132
    invoke-interface {v0, p1, p2}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_4
    const/4 p1, 0x0

    return p1
.end method
