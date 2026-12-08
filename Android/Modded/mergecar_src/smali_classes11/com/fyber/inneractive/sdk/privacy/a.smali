.class public final Lcom/fyber/inneractive/sdk/privacy/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/fyber/inneractive/sdk/privacy/c;


# direct methods
.method public constructor <init>(Lcom/fyber/inneractive/sdk/privacy/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/fyber/inneractive/sdk/privacy/a;->a:Lcom/fyber/inneractive/sdk/privacy/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 1
    sget-object v0, Lcom/fyber/inneractive/sdk/privacy/c;->g:Ljava/lang/Object;

    monitor-enter v0

    .line 2
    :try_start_0
    iget-object v1, p0, Lcom/fyber/inneractive/sdk/privacy/a;->a:Lcom/fyber/inneractive/sdk/privacy/c;

    .line 3
    iget-boolean v2, v1, Lcom/fyber/inneractive/sdk/privacy/c;->c:Z

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 4
    iget-object v1, v1, Lcom/fyber/inneractive/sdk/privacy/c;->b:Ljava/util/concurrent/atomic/AtomicReference;

    .line 5
    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 6
    monitor-exit v0

    return-void

    .line 7
    :cond_0
    iget-object v1, v1, Lcom/fyber/inneractive/sdk/privacy/c;->b:Ljava/util/concurrent/atomic/AtomicReference;

    .line 8
    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 10
    iget-object v2, p0, Lcom/fyber/inneractive/sdk/privacy/a;->a:Lcom/fyber/inneractive/sdk/privacy/c;

    .line 11
    iget-object v2, v2, Lcom/fyber/inneractive/sdk/privacy/c;->a:Lcom/fyber/inneractive/sdk/privacy/d;

    .line 12
    check-cast v2, Lcom/fyber/inneractive/sdk/config/h;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    const-string v3, "%sIAB app default preference updated (%s) \u2014 refreshing cached GDPR/GPP state"

    const-string v4, "ConfigDataProtectionProvider: "

    filled-new-array {v4, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/fyber/inneractive/sdk/util/IAlog;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 15
    invoke-virtual {v2}, Lcom/fyber/inneractive/sdk/config/h;->h()V

    .line 16
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 17
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
