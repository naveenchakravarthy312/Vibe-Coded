.class public final Lcom/inmobi/media/eq;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/gq;

.field public final b:Lcom/inmobi/media/te;

.field public final c:Ljava/util/LinkedHashSet;

.field public d:Ljava/lang/String;

.field public e:Z


# direct methods
.method public constructor <init>(Lcom/inmobi/media/gq;Lcom/inmobi/media/te;)V
    .locals 0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/eq;->a:Lcom/inmobi/media/gq;

    .line 3
    iput-object p2, p0, Lcom/inmobi/media/eq;->b:Lcom/inmobi/media/te;

    .line 7
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lcom/inmobi/media/eq;->c:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public final a(IZLjava/lang/String;Ljava/lang/Integer;)V
    .locals 5

    .line 1
    :try_start_0
    iget-boolean v0, p0, Lcom/inmobi/media/eq;->e:Z

    if-eqz v0, :cond_0

    return-void

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/inmobi/media/eq;->a:Lcom/inmobi/media/gq;

    if-eqz v0, :cond_1

    const-string v1, "IN_CUSTOM"

    .line 3
    iput-object v1, v0, Lcom/inmobi/media/gq;->f:Ljava/lang/String;

    :cond_1
    const/16 v1, 0x1f46

    const/4 v2, 0x0

    const/16 v3, 0x1fa4

    const/4 v4, 0x1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_2

    .line 4
    :pswitch_0
    iput-boolean v4, p0, Lcom/inmobi/media/eq;->e:Z

    packed-switch p1, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    const/16 v3, 0x2134

    goto :goto_0

    :pswitch_2
    const/16 v3, 0x2198

    goto :goto_0

    :pswitch_3
    const/16 v3, 0x20d0

    goto :goto_0

    :pswitch_4
    const/16 v3, 0x206c

    goto :goto_0

    :pswitch_5
    const/16 v3, 0x2008

    .line 13
    :goto_0
    iget-object p2, p0, Lcom/inmobi/media/eq;->c:Ljava/util/LinkedHashSet;

    const/4 p3, 0x4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {p2, p4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    const/4 p3, 0x0

    :goto_1
    add-int/2addr v3, p3

    .line 15
    iget-object p2, p0, Lcom/inmobi/media/eq;->b:Lcom/inmobi/media/te;

    .line 16
    sget-object p3, Lcom/inmobi/media/up;->j:Lcom/inmobi/media/up;

    .line 17
    iget-object p4, p0, Lcom/inmobi/media/eq;->a:Lcom/inmobi/media/gq;

    .line 18
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 19
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    iget-object p2, p2, Lcom/inmobi/media/te;->i:Lkotlin/jvm/functions/Function2;

    .line 21
    invoke-static {p3, p4, v0, p2}, Lcom/inmobi/media/xp;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;Lkotlin/jvm/functions/Function2;)V

    goto/16 :goto_2

    :pswitch_6
    if-eqz p2, :cond_7

    .line 22
    iput-object p3, p0, Lcom/inmobi/media/eq;->d:Ljava/lang/String;

    goto/16 :goto_2

    :pswitch_7
    if-nez p2, :cond_3

    if-eqz p3, :cond_7

    .line 50
    iget-object p2, p0, Lcom/inmobi/media/eq;->d:Ljava/lang/String;

    invoke-static {p3, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 53
    :cond_3
    iput-boolean v4, p0, Lcom/inmobi/media/eq;->e:Z

    .line 55
    iget-object p2, p0, Lcom/inmobi/media/eq;->c:Ljava/util/LinkedHashSet;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 56
    iget-object p2, p0, Lcom/inmobi/media/eq;->b:Lcom/inmobi/media/te;

    .line 57
    sget-object p3, Lcom/inmobi/media/up;->h:Lcom/inmobi/media/up;

    .line 58
    iget-object v0, p0, Lcom/inmobi/media/eq;->a:Lcom/inmobi/media/gq;

    .line 59
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 60
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 61
    iget-object p2, p2, Lcom/inmobi/media/te;->i:Lkotlin/jvm/functions/Function2;

    .line 62
    invoke-static {p3, v0, v1, p2}, Lcom/inmobi/media/xp;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;Lkotlin/jvm/functions/Function2;)V

    .line 63
    :cond_4
    iget-object p2, p0, Lcom/inmobi/media/eq;->b:Lcom/inmobi/media/te;

    .line 64
    sget-object p3, Lcom/inmobi/media/up;->j:Lcom/inmobi/media/up;

    .line 65
    iget-object v0, p0, Lcom/inmobi/media/eq;->a:Lcom/inmobi/media/gq;

    if-eqz p4, :cond_5

    .line 66
    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_5
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    .line 67
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    iget-object p2, p2, Lcom/inmobi/media/te;->i:Lkotlin/jvm/functions/Function2;

    .line 69
    invoke-static {p3, v0, p4, p2}, Lcom/inmobi/media/xp;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;Lkotlin/jvm/functions/Function2;)V

    goto :goto_2

    :pswitch_8
    if-eqz p2, :cond_7

    .line 70
    iput-object p3, p0, Lcom/inmobi/media/eq;->d:Ljava/lang/String;

    .line 71
    iput-boolean v4, p0, Lcom/inmobi/media/eq;->e:Z

    .line 73
    iget-object p2, p0, Lcom/inmobi/media/eq;->c:Ljava/util/LinkedHashSet;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 74
    iget-object p2, p0, Lcom/inmobi/media/eq;->b:Lcom/inmobi/media/te;

    .line 75
    sget-object p3, Lcom/inmobi/media/up;->h:Lcom/inmobi/media/up;

    .line 76
    iget-object p4, p0, Lcom/inmobi/media/eq;->a:Lcom/inmobi/media/gq;

    .line 77
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 78
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 79
    iget-object p2, p2, Lcom/inmobi/media/te;->i:Lkotlin/jvm/functions/Function2;

    .line 80
    invoke-static {p3, p4, v0, p2}, Lcom/inmobi/media/xp;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;Lkotlin/jvm/functions/Function2;)V

    .line 81
    :cond_6
    iget-object p2, p0, Lcom/inmobi/media/eq;->b:Lcom/inmobi/media/te;

    .line 82
    iget-object p2, p2, Lcom/inmobi/media/te;->g:Lkotlin/jvm/functions/Function0;

    .line 83
    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 84
    iget-object p2, p0, Lcom/inmobi/media/eq;->b:Lcom/inmobi/media/te;

    .line 85
    sget-object p3, Lcom/inmobi/media/up;->i:Lcom/inmobi/media/up;

    .line 86
    iget-object p4, p0, Lcom/inmobi/media/eq;->a:Lcom/inmobi/media/gq;

    .line 87
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 88
    iget-object p2, p2, Lcom/inmobi/media/te;->i:Lkotlin/jvm/functions/Function2;

    .line 89
    invoke-static {p3, p4, v2, p2}, Lcom/inmobi/media/xp;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;Lkotlin/jvm/functions/Function2;)V

    goto :goto_2

    :pswitch_9
    if-eqz p2, :cond_7

    .line 90
    iput-object p3, p0, Lcom/inmobi/media/eq;->d:Ljava/lang/String;

    .line 92
    iget-object p2, p0, Lcom/inmobi/media/eq;->b:Lcom/inmobi/media/te;

    .line 93
    sget-object p3, Lcom/inmobi/media/up;->h:Lcom/inmobi/media/up;

    .line 94
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    iget-object p2, p2, Lcom/inmobi/media/te;->i:Lkotlin/jvm/functions/Function2;

    .line 96
    invoke-static {p3, v0, v2, p2}, Lcom/inmobi/media/xp;->a(Lcom/inmobi/media/up;Lcom/inmobi/media/gq;Ljava/lang/Integer;Lkotlin/jvm/functions/Function2;)V

    .line 97
    :cond_7
    :goto_2
    iget-object p2, p0, Lcom/inmobi/media/eq;->c:Ljava/util/LinkedHashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 99
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Error: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
