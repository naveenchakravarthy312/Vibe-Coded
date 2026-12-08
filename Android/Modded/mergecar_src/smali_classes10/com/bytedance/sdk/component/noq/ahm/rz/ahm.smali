.class public Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/noq/vs;


# instance fields
.field private volatile kgy:Lcom/bytedance/sdk/component/noq/ahm/rz/noq;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private ahm(Landroid/content/Context;Lcom/bytedance/sdk/component/noq/twf;)V
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;->kgy:Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    if-eqz v0, :cond_0

    .line 47
    const-string v0, "ImageLoader"

    const-string v1, "already init!"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-nez p2, :cond_1

    .line 50
    invoke-static {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/ct;->kgy(Landroid/content/Context;)Lcom/bytedance/sdk/component/noq/ahm/rz/ct;

    move-result-object p2

    .line 52
    :cond_1
    new-instance v0, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    invoke-direct {v0, p1, p2}, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;-><init>(Landroid/content/Context;Lcom/bytedance/sdk/component/noq/twf;)V

    iput-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;->kgy:Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    return-void
.end method

.method public static kgy(Landroid/content/Context;Lcom/bytedance/sdk/component/noq/twf;)Lcom/bytedance/sdk/component/noq/vs;
    .locals 1

    .line 37
    new-instance v0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;

    invoke-direct {v0}, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;-><init>()V

    .line 38
    invoke-direct {v0, p0, p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;->ahm(Landroid/content/Context;Lcom/bytedance/sdk/component/noq/twf;)V

    return-object v0
.end method


# virtual methods
.method public kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;
    .locals 2

    .line 62
    new-instance v0, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$ahm;

    iget-object v1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;->kgy:Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$ahm;-><init>(Lcom/bytedance/sdk/component/noq/ahm/rz/noq;)V

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/rz$ahm;->rz(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/ra;

    move-result-object p1

    return-object p1
.end method

.method public kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;->kgy:Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 120
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 122
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-object v1

    .line 126
    :cond_0
    invoke-static {p1}, Lcom/bytedance/sdk/component/utils/dg;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 130
    :cond_1
    iget-object p1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;->kgy:Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->rz()Lcom/bytedance/sdk/component/noq/um;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 132
    invoke-interface {p1, p2}, Lcom/bytedance/sdk/component/noq/um;->kgy(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    if-eqz p1, :cond_2

    .line 134
    new-instance p2, Ljava/io/ByteArrayInputStream;

    invoke-direct {p2, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object p2

    .line 139
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;->kgy:Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    invoke-virtual {p1}, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->uq()Ljava/util/Collection;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 143
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/component/noq/rz;

    .line 145
    invoke-interface {v0, p2}, Lcom/bytedance/sdk/component/noq/rz;->kgy(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_3

    return-object v0

    :cond_4
    return-object v1
.end method

.method public kgy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 183
    iget-object v0, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;->kgy:Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 185
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 189
    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 191
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    return v1

    .line 195
    :cond_1
    invoke-static {p1}, Lcom/bytedance/sdk/component/utils/dg;->kgy(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 198
    :cond_2
    iget-object p1, p0, Lcom/bytedance/sdk/component/noq/ahm/rz/ahm;->kgy:Lcom/bytedance/sdk/component/noq/ahm/rz/noq;

    invoke-virtual {p1, p3}, Lcom/bytedance/sdk/component/noq/ahm/rz/noq;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/component/noq/rz;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 202
    invoke-interface {p1, p2}, Lcom/bytedance/sdk/component/noq/rz;->ahm(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_3
    return v1
.end method
