.class public final Lcom/inmobi/media/ru;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/cn0;


# instance fields
.field public final a:Lcom/inmobi/media/t20;

.field public final b:Lcom/inmobi/media/h30;

.field public final c:Lcom/inmobi/media/vt;

.field public final d:Lcom/inmobi/media/ut;

.field public e:Lcom/inmobi/media/qw;


# direct methods
.method public constructor <init>(Lcom/inmobi/ads/InMobiNative;Landroid/content/Context;J)V
    .locals 2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Lcom/inmobi/media/t20;

    invoke-direct {v0}, Lcom/inmobi/media/t20;-><init>()V

    .line 9
    iput-wide p3, v0, Lcom/inmobi/media/t20;->a:J

    .line 10
    iput-object v0, p0, Lcom/inmobi/media/ru;->a:Lcom/inmobi/media/t20;

    .line 19
    new-instance p3, Lcom/inmobi/media/qu;

    invoke-direct {p3, p0}, Lcom/inmobi/media/qu;-><init>(Lcom/inmobi/media/ru;)V

    .line 30
    new-instance p4, Lcom/inmobi/media/h30;

    invoke-direct {p4}, Lcom/inmobi/media/h30;-><init>()V

    iput-object p4, p0, Lcom/inmobi/media/ru;->b:Lcom/inmobi/media/h30;

    .line 33
    new-instance v1, Lcom/inmobi/media/vt;

    invoke-direct {v1, p1, p4, p3}, Lcom/inmobi/media/vt;-><init>(Lcom/inmobi/ads/InMobiNative;Lcom/inmobi/media/h30;Lcom/inmobi/media/qu;)V

    iput-object v1, p0, Lcom/inmobi/media/ru;->c:Lcom/inmobi/media/vt;

    .line 40
    new-instance p1, Lcom/inmobi/media/ut;

    invoke-direct {p1, p2, v0, v1}, Lcom/inmobi/media/ut;-><init>(Landroid/content/Context;Lcom/inmobi/media/t20;Lcom/inmobi/media/vt;)V

    iput-object p1, p0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    return-void
.end method


# virtual methods
.method public final a(D)Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    invoke-virtual {v0, p1, p2}, Lcom/inmobi/media/ut;->a(D)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final a(ID)Ljava/lang/String;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/inmobi/media/ru;->d:Lcom/inmobi/media/ut;

    invoke-virtual {v0, p1, p2, p3}, Lcom/inmobi/media/ut;->a(ID)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
