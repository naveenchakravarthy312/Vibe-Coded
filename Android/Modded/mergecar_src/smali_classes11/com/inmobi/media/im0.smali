.class public final Lcom/inmobi/media/im0;
.super Lcom/inmobi/media/dn;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final g:[Ljava/lang/StackTraceElement;


# direct methods
.method public constructor <init>([Ljava/lang/StackTraceElement;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1
    invoke-static {p1}, Lcom/inmobi/media/sg0;->a([Ljava/lang/StackTraceElement;)Ljava/lang/String;

    move-result-object v0

    .line 2
    const-string v1, "ANRWatchDog"

    const-string v2, "ANRWatchDogEvent"

    invoke-direct {p0, v1, v2, v0}, Lcom/inmobi/media/dn;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/inmobi/media/im0;->g:[Ljava/lang/StackTraceElement;

    return-void
.end method
