.class public abstract Lcom/inmobi/media/h90;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Ljava/util/Set;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0xc

    .line 1
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "cip"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "cip6"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "ufid"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "u-id-map"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "u-age"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "u-yearofbirth"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "u-location"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "u-agegroup"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "u-postalcode"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "u-gender"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "u-interests"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "d-t1"

    aput-object v2, v0, v1

    .line 2
    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/h90;->a:Ljava/util/Set;

    return-void
.end method
