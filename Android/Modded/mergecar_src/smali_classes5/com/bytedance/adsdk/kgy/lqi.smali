.class public Lcom/bytedance/adsdk/kgy/lqi;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static kgy(Ljava/lang/String;)Lcom/bytedance/adsdk/kgy/dg;
    .locals 3

    .line 21
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 25
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v2, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "isEmpty"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v2, 0x14

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "isDigit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v2, 0x13

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "encodeUrl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v2, 0x12

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "compactFormatCurrency"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v2, 0x11

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "translate"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v2, 0x10

    goto/16 :goto_0

    :sswitch_5
    const-string v0, "formatCurrency"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto/16 :goto_0

    :cond_6
    const/16 v2, 0xf

    goto/16 :goto_0

    :sswitch_6
    const-string v0, "decodeUrl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto/16 :goto_0

    :cond_7
    const/16 v2, 0xe

    goto/16 :goto_0

    :sswitch_7
    const-string v0, "dateFormat"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto/16 :goto_0

    :cond_8
    const/16 v2, 0xd

    goto/16 :goto_0

    :sswitch_8
    const-string v0, "split"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto/16 :goto_0

    :cond_9
    const/16 v2, 0xc

    goto/16 :goto_0

    :sswitch_9
    const-string v0, "slice"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto/16 :goto_0

    :cond_a
    const/16 v2, 0xb

    goto/16 :goto_0

    :sswitch_a
    const-string v0, "exist"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto/16 :goto_0

    :cond_b
    const/16 v2, 0xa

    goto/16 :goto_0

    :sswitch_b
    const-string v0, "chunk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    goto/16 :goto_0

    :cond_c
    const/16 v2, 0x9

    goto/16 :goto_0

    :sswitch_c
    const-string v0, "includes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d

    goto/16 :goto_0

    :cond_d
    const/16 v2, 0x8

    goto/16 :goto_0

    :sswitch_d
    const-string v0, "size"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    goto :goto_0

    :cond_e
    const/4 v2, 0x7

    goto :goto_0

    :sswitch_e
    const-string v0, "join"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_0

    :cond_f
    const/4 v2, 0x6

    goto :goto_0

    :sswitch_f
    const-string v0, "find"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10

    goto :goto_0

    :cond_10
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_10
    const-string v0, "modArray"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_0

    :cond_11
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_11
    const-string v0, "feature"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    goto :goto_0

    :cond_12
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_12
    const-string v0, "formatDecimal"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13

    goto :goto_0

    :cond_13
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_13
    const-string v0, "toString"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_14

    goto :goto_0

    :cond_14
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_14
    const-string v0, "toNumber"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    goto :goto_0

    :cond_15
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    return-object v1

    .line 78
    :pswitch_0
    new-instance p0, Lcom/bytedance/adsdk/kgy/kus;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/kus;-><init>()V

    return-object p0

    .line 39
    :pswitch_1
    new-instance p0, Lcom/bytedance/adsdk/kgy/twf;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/twf;-><init>()V

    return-object p0

    .line 51
    :pswitch_2
    new-instance p0, Lcom/bytedance/adsdk/kgy/noq;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/noq;-><init>()V

    return-object p0

    .line 87
    :pswitch_3
    new-instance p0, Lcom/bytedance/adsdk/kgy/ahm;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/ahm;-><init>()V

    return-object p0

    .line 42
    :pswitch_4
    new-instance p0, Lcom/bytedance/adsdk/kgy/ioy;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/ioy;-><init>()V

    return-object p0

    .line 84
    :pswitch_5
    new-instance p0, Lcom/bytedance/adsdk/kgy/ra;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/ra;-><init>()V

    return-object p0

    .line 54
    :pswitch_6
    new-instance p0, Lcom/bytedance/adsdk/kgy/uq;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/uq;-><init>()V

    return-object p0

    .line 33
    :pswitch_7
    new-instance p0, Lcom/bytedance/adsdk/kgy/rz;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/rz;-><init>()V

    return-object p0

    .line 69
    :pswitch_8
    new-instance p0, Lcom/bytedance/adsdk/kgy/sx;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/sx;-><init>()V

    return-object p0

    .line 81
    :pswitch_9
    new-instance p0, Lcom/bytedance/adsdk/kgy/fpp;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/fpp;-><init>()V

    return-object p0

    .line 36
    :pswitch_a
    new-instance p0, Lcom/bytedance/adsdk/kgy/yo;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/yo;-><init>()V

    return-object p0

    .line 45
    :pswitch_b
    new-instance p0, Lcom/bytedance/adsdk/kgy/kgy;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/kgy;-><init>()V

    return-object p0

    .line 75
    :pswitch_c
    new-instance p0, Lcom/bytedance/adsdk/kgy/at;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/at;-><init>()V

    return-object p0

    .line 60
    :pswitch_d
    new-instance p0, Lcom/bytedance/adsdk/kgy/um;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/um;-><init>()V

    return-object p0

    .line 72
    :pswitch_e
    new-instance p0, Lcom/bytedance/adsdk/kgy/vs;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/vs;-><init>()V

    return-object p0

    .line 27
    :pswitch_f
    new-instance p0, Lcom/bytedance/adsdk/kgy/gf;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/gf;-><init>()V

    return-object p0

    .line 48
    :pswitch_10
    new-instance p0, Lcom/bytedance/adsdk/kgy/xh;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/xh;-><init>()V

    return-object p0

    .line 30
    :pswitch_11
    new-instance p0, Lcom/bytedance/adsdk/kgy/fi;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/fi;-><init>()V

    return-object p0

    .line 57
    :pswitch_12
    new-instance p0, Lcom/bytedance/adsdk/kgy/nu;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/nu;-><init>()V

    return-object p0

    .line 63
    :pswitch_13
    new-instance p0, Lcom/bytedance/adsdk/kgy/ay;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/ay;-><init>()V

    return-object p0

    .line 66
    :pswitch_14
    new-instance p0, Lcom/bytedance/adsdk/kgy/gm;

    invoke-direct {p0}, Lcom/bytedance/adsdk/kgy/gm;-><init>()V

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x7266325c -> :sswitch_14
        -0x69e9ad94 -> :sswitch_13
        -0x518be0a6 -> :sswitch_12
        -0x3a5d850a -> :sswitch_11
        -0x26de1389 -> :sswitch_10
        0x2ff5b9 -> :sswitch_f
        0x31dd2a -> :sswitch_e
        0x35e001 -> :sswitch_d
        0x56140cb -> :sswitch_c
        0x5a4226d -> :sswitch_b
        0x5c76af7 -> :sswitch_a
        0x6873d92 -> :sswitch_9
        0x6891b1a -> :sswitch_8
        0x940d945 -> :sswitch_7
        0x1eb54ca1 -> :sswitch_6
        0x20a66528 -> :sswitch_5
        0x3ec0f14e -> :sswitch_4
        0x47d0b32b -> :sswitch_3
        0x59e44f79 -> :sswitch_2
        0x7a9b2623 -> :sswitch_1
        0x7aab3243 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static kgy(Lcom/bytedance/adsdk/kgy/ahm/kgy/kgy;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 13
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/adsdk/kgy/ahm/kgy/kgy;->kgy()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/adsdk/kgy/lqi;->kgy(Ljava/lang/String;)Lcom/bytedance/adsdk/kgy/dg;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 17
    :cond_1
    invoke-virtual {p0}, Lcom/bytedance/adsdk/kgy/ahm/kgy/kgy;->ahm()[Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v1, v0, p0}, Lcom/bytedance/adsdk/kgy/dg;->kgy(Lorg/json/JSONObject;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
