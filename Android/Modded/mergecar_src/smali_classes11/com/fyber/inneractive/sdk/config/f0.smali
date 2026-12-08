.class public final Lcom/fyber/inneractive/sdk/config/f0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/fyber/inneractive/sdk/network/f0;


# instance fields
.field public final synthetic a:Lcom/fyber/inneractive/sdk/config/IAConfigManager;


# direct methods
.method public constructor <init>(Lcom/fyber/inneractive/sdk/config/IAConfigManager;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/fyber/inneractive/sdk/config/f0;->a:Lcom/fyber/inneractive/sdk/config/IAConfigManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Exception;Z)V
    .locals 4

    .line 1
    check-cast p1, Lcom/fyber/inneractive/sdk/config/m0;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-eqz p3, :cond_0

    .line 2
    iget-object v1, p0, Lcom/fyber/inneractive/sdk/config/f0;->a:Lcom/fyber/inneractive/sdk/config/IAConfigManager;

    sget-object v2, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->Q:Lcom/fyber/inneractive/sdk/config/IAConfigManager;

    .line 3
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    iget-object v2, p1, Lcom/fyber/inneractive/sdk/config/m0;->c:Ljava/lang/String;

    iput-object v2, v1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->e:Ljava/lang/String;

    .line 5
    iget-object v2, p1, Lcom/fyber/inneractive/sdk/config/m0;->b:Ljava/lang/String;

    iput-object v2, v1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->d:Ljava/lang/String;

    .line 6
    iget-object v2, p1, Lcom/fyber/inneractive/sdk/config/m0;->d:Ljava/util/HashMap;

    iput-object v2, v1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->a:Ljava/util/HashMap;

    .line 7
    iget-object p1, p1, Lcom/fyber/inneractive/sdk/config/m0;->e:Ljava/util/HashMap;

    iput-object p1, v1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->b:Ljava/util/HashMap;

    goto :goto_0

    .line 8
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 9
    sput-wide v1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->R:J

    .line 10
    iget-object v1, p0, Lcom/fyber/inneractive/sdk/config/f0;->a:Lcom/fyber/inneractive/sdk/config/IAConfigManager;

    .line 11
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "Got new remote configuration from server:"

    invoke-static {v3, v2}, Lcom/fyber/inneractive/sdk/util/IAlog;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 13
    iget-object v2, p1, Lcom/fyber/inneractive/sdk/config/m0;->c:Ljava/lang/String;

    iput-object v2, v1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->e:Ljava/lang/String;

    .line 14
    iget-object v2, p1, Lcom/fyber/inneractive/sdk/config/m0;->b:Ljava/lang/String;

    iput-object v2, v1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->d:Ljava/lang/String;

    .line 15
    iget-object v2, p1, Lcom/fyber/inneractive/sdk/config/m0;->d:Ljava/util/HashMap;

    iput-object v2, v1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->a:Ljava/util/HashMap;

    .line 16
    iget-object p1, p1, Lcom/fyber/inneractive/sdk/config/m0;->e:Ljava/util/HashMap;

    iput-object p1, v1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->b:Ljava/util/HashMap;

    goto :goto_0

    .line 17
    :cond_1
    instance-of p1, p2, Lcom/fyber/inneractive/sdk/network/g;

    if-eqz p1, :cond_2

    .line 18
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 19
    sput-wide v1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->R:J

    :cond_2
    :goto_0
    if-nez p3, :cond_a

    .line 20
    iget-object p1, p0, Lcom/fyber/inneractive/sdk/config/f0;->a:Lcom/fyber/inneractive/sdk/config/IAConfigManager;

    .line 21
    sget-object p3, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->Q:Lcom/fyber/inneractive/sdk/config/IAConfigManager;

    iget-object v1, p3, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->e:Ljava/lang/String;

    if-eqz v1, :cond_3

    const/4 p2, 0x1

    const/4 v0, 0x0

    .line 22
    invoke-virtual {p1, p2, v0}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->a(ZLjava/lang/Exception;)V

    goto :goto_2

    .line 23
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    instance-of v1, p2, Lcom/fyber/inneractive/sdk/external/InvalidAppIdException;

    if-nez v1, :cond_8

    instance-of v1, p2, Ljava/io/FileNotFoundException;

    if-eqz v1, :cond_4

    goto :goto_1

    .line 26
    :cond_4
    instance-of v1, p2, Lcom/fyber/inneractive/sdk/network/k1;

    if-eqz v1, :cond_5

    .line 27
    move-object v1, p2

    check-cast v1, Lcom/fyber/inneractive/sdk/network/k1;

    .line 28
    iget v1, v1, Lcom/fyber/inneractive/sdk/network/k1;->a:I

    const/16 v2, 0x190

    if-lt v1, v2, :cond_6

    const/16 v2, 0x1f4

    if-ge v1, v2, :cond_6

    goto :goto_1

    .line 29
    :cond_5
    iget-object v1, p1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->c:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_1

    .line 30
    :cond_6
    instance-of v1, p2, Lcom/fyber/inneractive/sdk/network/b;

    if-eqz v1, :cond_7

    .line 31
    invoke-virtual {p1, v0, p2}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->a(ZLjava/lang/Exception;)V

    goto :goto_2

    .line 33
    :cond_7
    new-instance p2, Lcom/fyber/inneractive/sdk/config/n0;

    invoke-direct {p2}, Lcom/fyber/inneractive/sdk/config/n0;-><init>()V

    invoke-virtual {p1, v0, p2}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->a(ZLjava/lang/Exception;)V

    goto :goto_2

    .line 34
    :cond_8
    :goto_1
    new-instance p2, Lcom/fyber/inneractive/sdk/external/InvalidAppIdException;

    invoke-direct {p2}, Lcom/fyber/inneractive/sdk/external/InvalidAppIdException;-><init>()V

    invoke-virtual {p1, v0, p2}, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->a(ZLjava/lang/Exception;)V

    .line 35
    :goto_2
    iget-object p1, p3, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->e:Ljava/lang/String;

    if-eqz p1, :cond_a

    .line 36
    iget-object p1, p0, Lcom/fyber/inneractive/sdk/config/f0;->a:Lcom/fyber/inneractive/sdk/config/IAConfigManager;

    .line 37
    iget-object p2, p1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->D:Lcom/fyber/inneractive/sdk/network/v0;

    if-nez p2, :cond_9

    .line 38
    new-instance p2, Lcom/fyber/inneractive/sdk/network/v0;

    new-instance v0, Lcom/fyber/inneractive/sdk/config/i0;

    invoke-direct {v0, p1}, Lcom/fyber/inneractive/sdk/config/i0;-><init>(Lcom/fyber/inneractive/sdk/config/IAConfigManager;)V

    iget-object v1, p1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->g:Landroid/content/Context;

    new-instance v2, Lcom/fyber/inneractive/sdk/config/global/m;

    invoke-direct {v2}, Lcom/fyber/inneractive/sdk/config/global/m;-><init>()V

    invoke-direct {p2, v0, v1, v2}, Lcom/fyber/inneractive/sdk/network/v0;-><init>(Lcom/fyber/inneractive/sdk/network/f0;Landroid/content/Context;Lcom/fyber/inneractive/sdk/cache/a;)V

    iput-object p2, p1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->D:Lcom/fyber/inneractive/sdk/network/v0;

    .line 63
    :cond_9
    iget-object p2, p1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->D:Lcom/fyber/inneractive/sdk/network/v0;

    .line 64
    iget-object p2, p2, Lcom/fyber/inneractive/sdk/network/t0;->f:Lcom/fyber/inneractive/sdk/network/i1;

    .line 65
    sget-object v0, Lcom/fyber/inneractive/sdk/network/i1;->RUNNING:Lcom/fyber/inneractive/sdk/network/i1;

    if-eq p2, v0, :cond_a

    sget-object v0, Lcom/fyber/inneractive/sdk/network/i1;->QUEUED:Lcom/fyber/inneractive/sdk/network/i1;

    if-eq p2, v0, :cond_a

    .line 66
    iget-object p2, p3, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->s:Lcom/fyber/inneractive/sdk/network/l0;

    .line 67
    iget-object p1, p1, Lcom/fyber/inneractive/sdk/config/IAConfigManager;->D:Lcom/fyber/inneractive/sdk/network/v0;

    invoke-virtual {p2, p1}, Lcom/fyber/inneractive/sdk/network/l0;->a(Lcom/fyber/inneractive/sdk/network/t0;)V

    :cond_a
    return-void
.end method
