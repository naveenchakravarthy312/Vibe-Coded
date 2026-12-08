.class public final Lcom/inmobi/media/nb;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x5

    .line 1
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "root"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "ads"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "signals"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "telemetry"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "crashReporting"

    aput-object v2, v0, v1

    sput-object v0, Lcom/inmobi/media/nb;->a:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
