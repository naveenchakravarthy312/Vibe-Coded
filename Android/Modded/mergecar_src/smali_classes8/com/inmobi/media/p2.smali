.class public final Lcom/inmobi/media/p2;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lcom/inmobi/media/l20;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/r2;

.field public final synthetic b:Z

.field public final synthetic c:Lcom/inmobi/media/qa0;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/r2;ZLcom/inmobi/media/qa0;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/inmobi/media/p2;->a:Lcom/inmobi/media/r2;

    iput-boolean p2, p0, Lcom/inmobi/media/p2;->b:Z

    iput-object p3, p0, Lcom/inmobi/media/p2;->c:Lcom/inmobi/media/qa0;

    iput-object p4, p0, Lcom/inmobi/media/p2;->d:Ljava/lang/String;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/p2;->a:Lcom/inmobi/media/r2;

    iget-boolean v1, p0, Lcom/inmobi/media/p2;->b:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "file saved - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " , isReporting - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2
    invoke-virtual {v0, v1}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/inmobi/media/p2;->a:Lcom/inmobi/media/r2;

    iget-object v1, p0, Lcom/inmobi/media/p2;->c:Lcom/inmobi/media/qa0;

    iget-object v2, p0, Lcom/inmobi/media/p2;->d:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/inmobi/media/p2;->b:Z

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/inmobi/media/r2;->a(Ljava/lang/String;Lcom/inmobi/media/s2;Ljava/lang/String;Z)V

    return-void
.end method

.method public final onError(Ljava/lang/Exception;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/p2;->a:Lcom/inmobi/media/r2;

    iget-object v1, p0, Lcom/inmobi/media/p2;->c:Lcom/inmobi/media/qa0;

    invoke-virtual {v0, p1, v1}, Lcom/inmobi/media/r2;->a(Ljava/lang/Exception;Lcom/inmobi/media/s2;)V

    return-void
.end method

.method public final bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/inmobi/media/p2;->a(Ljava/lang/String;)V

    return-void
.end method
