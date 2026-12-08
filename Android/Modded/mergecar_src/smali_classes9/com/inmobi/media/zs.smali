.class public final Lcom/inmobi/media/zs;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:Ljava/lang/Integer;

.field public final e:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(IIILjava/lang/Integer;I)V
    .locals 7

    and-int/lit8 p5, p5, 0x8

    const/4 v0, 0x0

    .line 8
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    if-eqz p5, :cond_0

    move-object v5, v6

    goto :goto_0

    :cond_0
    move-object v5, p4

    :goto_0
    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    .line 9
    invoke-direct/range {v1 .. v6}, Lcom/inmobi/media/zs;-><init>(IIILjava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public constructor <init>(IIILjava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/inmobi/media/zs;->a:I

    .line 3
    iput p2, p0, Lcom/inmobi/media/zs;->b:I

    .line 4
    iput p3, p0, Lcom/inmobi/media/zs;->c:I

    .line 5
    iput-object p4, p0, Lcom/inmobi/media/zs;->d:Ljava/lang/Integer;

    .line 6
    iput-object p5, p0, Lcom/inmobi/media/zs;->e:Ljava/lang/Integer;

    return-void
.end method
