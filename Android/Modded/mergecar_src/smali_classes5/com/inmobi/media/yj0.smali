.class public final Lcom/inmobi/media/yj0;
.super Lcom/inmobi/media/gs;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lkotlinx/coroutines/flow/Flow;

.field public final b:J


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/Flow;J)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Lcom/inmobi/media/gs;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/yj0;->a:Lkotlinx/coroutines/flow/Flow;

    .line 3
    iput-wide p2, p0, Lcom/inmobi/media/yj0;->b:J

    return-void
.end method
