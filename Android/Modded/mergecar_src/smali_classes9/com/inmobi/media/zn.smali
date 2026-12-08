.class public final Lcom/inmobi/media/zn;
.super Lcom/inmobi/media/bo;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/l00;

.field public final b:Lcom/inmobi/media/l00;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/l00;Lcom/inmobi/media/l00;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Lcom/inmobi/media/bo;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/zn;->a:Lcom/inmobi/media/l00;

    iput-object p2, p0, Lcom/inmobi/media/zn;->b:Lcom/inmobi/media/l00;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 1
    :cond_0
    instance-of v1, p1, Lcom/inmobi/media/zn;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/inmobi/media/zn;

    iget-object v1, p0, Lcom/inmobi/media/zn;->a:Lcom/inmobi/media/l00;

    iget-object v3, p1, Lcom/inmobi/media/zn;->a:Lcom/inmobi/media/l00;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/inmobi/media/zn;->b:Lcom/inmobi/media/l00;

    iget-object p1, p1, Lcom/inmobi/media/zn;->b:Lcom/inmobi/media/l00;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final hashCode()I
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/zn;->a:Lcom/inmobi/media/l00;

    invoke-virtual {v0}, Lcom/inmobi/media/l00;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/inmobi/media/zn;->b:Lcom/inmobi/media/l00;

    invoke-virtual {v1}, Lcom/inmobi/media/l00;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/zn;->a:Lcom/inmobi/media/l00;

    iget-object v1, p0, Lcom/inmobi/media/zn;->b:Lcom/inmobi/media/l00;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "InsertedWithEviction(ping="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", evicted="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
