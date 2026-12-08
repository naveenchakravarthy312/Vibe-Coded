.class public final Lcom/inmobi/media/rc;
.super Lcom/inmobi/media/tc;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final d:Lcom/inmobi/media/rc;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/inmobi/media/rc;

    invoke-direct {v0}, Lcom/inmobi/media/rc;-><init>()V

    sput-object v0, Lcom/inmobi/media/rc;->d:Lcom/inmobi/media/rc;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    const-string v0, "inmobi"

    invoke-direct {p0, v0}, Lcom/inmobi/media/tc;-><init>(Ljava/lang/String;)V

    return-void
.end method
