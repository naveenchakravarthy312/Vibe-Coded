.class public Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;
.super Lcom/bytedance/sdk/component/kgy/um;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bytedance/sdk/component/kgy/um<",
        "Lorg/json/JSONObject;",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final kgy:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private ahm:Lcom/bytedance/sdk/component/ra/fi;

.field private rz:Lcom/bytedance/sdk/openadsdk/core/uxe;

.field private uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 32
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "closeWebview"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "makeVisible"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "getCurrentVisibleState"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->kgy:Ljava/util/HashSet;

    return-void
.end method

.method public constructor <init>(Lcom/bytedance/sdk/component/ra/fi;Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/bytedance/sdk/component/kgy/um;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    .line 42
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->rz:Lcom/bytedance/sdk/openadsdk/core/uxe;

    .line 43
    iput-object p3, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;)Lcom/bytedance/sdk/component/ra/fi;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    return-object p0
.end method

.method public static kgy(Lcom/bytedance/sdk/component/kgy/vs;Lcom/bytedance/sdk/component/ra/fi;Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V
    .locals 2

    .line 36
    sget-object v0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->kgy:Ljava/util/HashSet;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;

    invoke-direct {v1, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;-><init>(Lcom/bytedance/sdk/component/ra/fi;Lcom/bytedance/sdk/openadsdk/core/uxe;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)V

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/component/kgy/vs;->kgy(Ljava/util/Set;Lcom/bytedance/sdk/component/kgy/um;)Lcom/bytedance/sdk/component/kgy/vs;

    return-void
.end method


# virtual methods
.method public bridge synthetic kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/component/kgy/ct;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->kgy(Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/sdk/component/kgy/ct;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Ljava/lang/String;Lorg/json/JSONObject;Lcom/bytedance/sdk/component/kgy/ct;)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 49
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p3

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, -0x1

    sparse-switch p3, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p3, "makeVisible"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_1
    const-string p3, "closeWebview"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    move v2, v1

    goto :goto_0

    :sswitch_2
    const-string p3, "getCurrentVisibleState"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    move v2, v0

    :goto_0
    const-string p1, "success"

    packed-switch v2, :pswitch_data_0

    goto :goto_1

    .line 66
    :pswitch_0
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    if-eqz p3, :cond_3

    .line 67
    invoke-virtual {p2, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 68
    new-instance p1, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi$2;

    invoke-direct {p1, p0}, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi$2;-><init>(Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    return-object p2

    .line 77
    :cond_3
    invoke-virtual {p2, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    return-object p2

    .line 51
    :pswitch_1
    new-instance p3, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi$1;

    invoke-direct {p3, p0}, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi$1;-><init>(Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;)V

    invoke-static {p3}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    .line 63
    invoke-virtual {p2, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    return-object p2

    .line 81
    :pswitch_2
    iget-object p1, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->uq:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz p1, :cond_4

    .line 82
    iget-object p3, p0, Lcom/bytedance/sdk/openadsdk/at/kgy/lqi;->ahm:Lcom/bytedance/sdk/component/ra/fi;

    const/16 v2, 0x14

    invoke-virtual {p1}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->ezq()I

    move-result p1

    invoke-static {p3, v2, p1, v0}, Lcom/bytedance/sdk/openadsdk/core/muf;->kgy(Landroid/view/View;IIZ)Z

    move-result p1

    xor-int/2addr p1, v1

    .line 83
    const-string p3, "visibleState"

    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_4
    :goto_1
    return-object p2

    :sswitch_data_0
    .sparse-switch
        -0x5a6a23de -> :sswitch_2
        -0x731311f -> :sswitch_1
        0x68af9aa4 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
