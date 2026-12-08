.class public final Lcom/inmobi/media/rd0;
.super Landroid/content/BroadcastReceiver;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public static final a(Landroid/content/Intent;Landroid/content/Context;)V
    .locals 1

    .line 1
    sget-object v0, Lcom/inmobi/media/td0;->a:Lcom/inmobi/media/td0;

    .line 2
    invoke-static {p1, p0}, Lcom/inmobi/media/td0;->a(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    new-instance v0, Lcom/inmobi/media/rd0$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2, p1}, Lcom/inmobi/media/rd0$$ExternalSyntheticLambda0;-><init>(Landroid/content/Intent;Landroid/content/Context;)V

    sget-object p1, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    .line 159
    sget-object p1, Lcom/inmobi/media/k80;->i:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method
