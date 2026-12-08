.class public final Lcom/inmobi/media/tw;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic a:Lcom/inmobi/media/ix;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/inmobi/media/ix;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/inmobi/media/tw;->a:Lcom/inmobi/media/ix;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    .line 1
    check-cast p1, Lcom/inmobi/media/ns;

    .line 2
    iget-object p2, p0, Lcom/inmobi/media/tw;->a:Lcom/inmobi/media/ix;

    .line 3
    iget-object p2, p2, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 4
    iget-object p2, p2, Lcom/inmobi/media/jx;->f:Lcom/inmobi/media/bu;

    .line 5
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 108
    instance-of v0, p1, Lcom/inmobi/media/pj0;

    if-eqz v0, :cond_0

    .line 109
    iget-object p2, p2, Lcom/inmobi/media/bu;->a:Lcom/inmobi/media/au;

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/pj0;

    .line 110
    iget-object v0, v0, Lcom/inmobi/media/pj0;->a:Ljava/lang/String;

    .line 111
    invoke-static {v0}, Lcom/inmobi/media/rg0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 112
    iput-object v0, p2, Lcom/inmobi/media/au;->d:Ljava/lang/String;

    goto :goto_0

    .line 113
    :cond_0
    instance-of v0, p1, Lcom/inmobi/media/ik0;

    if-eqz v0, :cond_1

    .line 114
    iget-object p2, p2, Lcom/inmobi/media/bu;->a:Lcom/inmobi/media/au;

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/ik0;

    .line 115
    iget v0, v0, Lcom/inmobi/media/ik0;->a:I

    .line 116
    iput v0, p2, Lcom/inmobi/media/au;->e:I

    .line 117
    :cond_1
    :goto_0
    instance-of p2, p1, Lcom/inmobi/media/ik0;

    if-nez p2, :cond_a

    .line 119
    iget-object p2, p0, Lcom/inmobi/media/tw;->a:Lcom/inmobi/media/ix;

    .line 120
    iget-object p2, p2, Lcom/inmobi/media/f0;->a:Lcom/inmobi/media/e0;

    .line 121
    iget-object p2, p2, Lcom/inmobi/media/e0;->a:Lcom/inmobi/media/u3;

    .line 122
    iget-object p2, p2, Lcom/inmobi/media/u3;->c:Lcom/inmobi/media/bm;

    if-eqz p2, :cond_2

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "listenMediaEvents - processing media event: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeRenderedState"

    invoke-virtual {p2, v1, v0}, Lcom/inmobi/media/bm;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    :cond_2
    iget-object p2, p0, Lcom/inmobi/media/tw;->a:Lcom/inmobi/media/ix;

    .line 125
    iget-object p2, p2, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 126
    iget-object p2, p2, Lcom/inmobi/media/jx;->m:Lkotlin/Lazy;

    .line 127
    invoke-interface {p2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/gu;

    .line 128
    invoke-virtual {p2, p1}, Lcom/inmobi/media/gu;->a(Lcom/inmobi/media/ns;)V

    .line 129
    iget-object p2, p0, Lcom/inmobi/media/tw;->a:Lcom/inmobi/media/ix;

    .line 130
    iget-object p2, p2, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 131
    iget-object p2, p2, Lcom/inmobi/media/jx;->n:Lkotlin/Lazy;

    .line 132
    invoke-interface {p2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/m70;

    .line 133
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 134
    instance-of v0, p1, Lcom/inmobi/media/bi0;

    if-nez v0, :cond_3

    goto :goto_1

    .line 135
    :cond_3
    iget-object p2, p2, Lcom/inmobi/media/m70;->b:Lcom/inmobi/media/uh0;

    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/bi0;

    invoke-interface {p2, v0}, Lcom/inmobi/media/uh0;->a(Lcom/inmobi/media/bi0;)V

    .line 136
    :goto_1
    iget-object p2, p0, Lcom/inmobi/media/tw;->a:Lcom/inmobi/media/ix;

    .line 137
    iget-object p2, p2, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 138
    iget-object p2, p2, Lcom/inmobi/media/jx;->n:Lkotlin/Lazy;

    .line 139
    invoke-interface {p2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/m70;

    .line 140
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 141
    iget-object p2, p2, Lcom/inmobi/media/m70;->c:Lcom/inmobi/media/st;

    .line 142
    iget-object p2, p2, Lcom/inmobi/media/st;->c:Lcom/inmobi/media/ot;

    .line 143
    instance-of v0, p1, Lcom/inmobi/media/vk0;

    if-eqz v0, :cond_4

    .line 144
    invoke-virtual {p2}, Lcom/inmobi/media/ot;->h()V

    goto :goto_2

    .line 147
    :cond_4
    instance-of v0, p1, Lcom/inmobi/media/sk0;

    if-eqz v0, :cond_5

    .line 148
    invoke-virtual {p2}, Lcom/inmobi/media/ot;->i()V

    goto :goto_2

    .line 151
    :cond_5
    instance-of v0, p1, Lcom/inmobi/media/zj0;

    if-eqz v0, :cond_6

    .line 152
    invoke-virtual {p2}, Lcom/inmobi/media/ot;->b()V

    goto :goto_2

    .line 155
    :cond_6
    instance-of v0, p1, Lcom/inmobi/media/zh0;

    if-eqz v0, :cond_7

    .line 156
    invoke-virtual {p2}, Lcom/inmobi/media/ot;->e()V

    goto :goto_2

    .line 159
    :cond_7
    instance-of v0, p1, Lcom/inmobi/media/h6;

    if-eqz v0, :cond_8

    .line 160
    move-object v0, p1

    check-cast v0, Lcom/inmobi/media/h6;

    .line 161
    iget-boolean v0, v0, Lcom/inmobi/media/h6;->a:Z

    .line 162
    invoke-virtual {p2, v0}, Lcom/inmobi/media/ot;->a(Z)V

    .line 163
    :cond_8
    :goto_2
    iget-object p2, p0, Lcom/inmobi/media/tw;->a:Lcom/inmobi/media/ix;

    .line 164
    iget-object p2, p2, Lcom/inmobi/media/ix;->b:Lcom/inmobi/media/jx;

    .line 165
    iget-object p2, p2, Lcom/inmobi/media/jx;->n:Lkotlin/Lazy;

    .line 166
    invoke-interface {p2}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/inmobi/media/m70;

    .line 167
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 168
    instance-of p1, p1, Lcom/inmobi/media/zh0;

    if-nez p1, :cond_9

    goto :goto_3

    .line 169
    :cond_9
    iget-object p1, p2, Lcom/inmobi/media/m70;->a:Lcom/inmobi/media/yb;

    invoke-virtual {p1}, Lcom/inmobi/media/yb;->g()V

    .line 170
    :cond_a
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
