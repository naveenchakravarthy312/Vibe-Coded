.class public final Lcom/inmobi/media/br;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:J

.field public final c:I

.field public final d:J

.field public final e:Z

.field public final f:I


# direct methods
.method public constructor <init>(Ljava/lang/String;JIJZI)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/inmobi/media/br;->a:Ljava/lang/String;

    .line 3
    iput-wide p2, p0, Lcom/inmobi/media/br;->b:J

    .line 4
    iput p4, p0, Lcom/inmobi/media/br;->c:I

    .line 5
    iput-wide p5, p0, Lcom/inmobi/media/br;->d:J

    .line 6
    iput-boolean p7, p0, Lcom/inmobi/media/br;->e:Z

    .line 7
    iput p8, p0, Lcom/inmobi/media/br;->f:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;JIJZII)V
    .locals 2

    and-int/lit8 v0, p9, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p4, v1

    :cond_0
    and-int/lit8 v0, p9, 0x8

    if-eqz v0, :cond_1

    const-wide/16 p5, 0x0

    :cond_1
    and-int/lit8 v0, p9, 0x10

    if-eqz v0, :cond_2

    move p7, v1

    :cond_2
    and-int/lit8 p9, p9, 0x20

    if-eqz p9, :cond_3

    move p9, v1

    goto :goto_0

    :cond_3
    move p9, p8

    :goto_0
    move p8, p7

    move-wide p6, p5

    move p5, p4

    move-wide p3, p2

    move-object p2, p1

    move-object p1, p0

    .line 8
    invoke-direct/range {p1 .. p9}, Lcom/inmobi/media/br;-><init>(Ljava/lang/String;JIJZI)V

    return-void
.end method
