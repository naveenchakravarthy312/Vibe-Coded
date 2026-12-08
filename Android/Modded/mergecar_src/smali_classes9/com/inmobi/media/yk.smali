.class public final Lcom/inmobi/media/yk;
.super Lkotlin/properties/ObservableProperty;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final synthetic a:Lcom/inmobi/media/zk;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/wz;Lcom/inmobi/media/zk;)V
    .locals 0

    iput-object p2, p0, Lcom/inmobi/media/yk;->a:Lcom/inmobi/media/zk;

    .line 1
    invoke-direct {p0, p1}, Lkotlin/properties/ObservableProperty;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final afterChange(Lkotlin/reflect/KProperty;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    check-cast p3, Lcom/inmobi/media/wz;

    check-cast p2, Lcom/inmobi/media/wz;

    .line 41
    invoke-static {p2}, Lcom/inmobi/media/xz;->a(Lcom/inmobi/media/wz;)I

    move-result p1

    invoke-static {p3}, Lcom/inmobi/media/xz;->a(Lcom/inmobi/media/wz;)I

    move-result p2

    if-ne p1, p2, :cond_0

    goto :goto_1

    .line 44
    :cond_0
    iget-object p1, p0, Lcom/inmobi/media/yk;->a:Lcom/inmobi/media/zk;

    .line 45
    iget-object p1, p1, Lcom/inmobi/media/zk;->b:Ljava/util/HashSet;

    .line 46
    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/zz;

    .line 47
    invoke-interface {p2, p3}, Lcom/inmobi/media/zz;->a(Lcom/inmobi/media/wz;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method
