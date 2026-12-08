.class public abstract Lcom/inmobi/media/fn;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static a:Lcom/inmobi/media/lp;


# direct methods
.method public static final a()Lcom/inmobi/media/lp;
    .locals 2

    .line 1
    sget-object v0, Lcom/inmobi/media/fn;->a:Lcom/inmobi/media/lp;

    if-nez v0, :cond_1

    .line 2
    sget-object v0, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 3
    sget-object v1, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v1, "CrashSession-store"

    invoke-static {v0, v1}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 4
    :goto_0
    sput-object v0, Lcom/inmobi/media/fn;->a:Lcom/inmobi/media/lp;

    .line 8
    :cond_1
    sget-object v0, Lcom/inmobi/media/fn;->a:Lcom/inmobi/media/lp;

    return-object v0
.end method
