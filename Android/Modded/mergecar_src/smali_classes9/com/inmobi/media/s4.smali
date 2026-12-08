.class public abstract Lcom/inmobi/media/s4;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Ljava/util/Set;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    const/16 v0, 0x9

    .line 1
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "u-id-map"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "u-yearofbirth"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "u-gender"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "u-location"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "u-postalcode"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string v2, "u-latlong-accu"

    const/4 v8, 0x5

    aput-object v2, v1, v8

    const-string v2, "u-latlong-accu-fine"

    const/4 v9, 0x6

    aput-object v2, v1, v9

    const-string v2, "u-ll-ts"

    const/4 v10, 0x7

    aput-object v2, v1, v10

    const-string v2, "u-ll-ts-fine"

    const/16 v11, 0x8

    aput-object v2, v1, v11

    .line 2
    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    sput-object v1, Lcom/inmobi/media/s4;->a:Ljava/util/Set;

    const/16 v1, 0x17

    .line 37
    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "ufid"

    aput-object v2, v1, v3

    const-string v2, "cip"

    aput-object v2, v1, v4

    const-string v2, "cip6"

    aput-object v2, v1, v5

    const-string v2, "d-t1"

    aput-object v2, v1, v6

    const-string v2, "d-app-set-id"

    aput-object v2, v1, v7

    const-string v2, "u-age"

    aput-object v2, v1, v8

    const-string v2, "u-agegroup"

    aput-object v2, v1, v9

    const-string v2, "loc-allowed"

    aput-object v2, v1, v10

    const-string v2, "loc-granularity"

    aput-object v2, v1, v11

    const-string v2, "s-ho"

    aput-object v2, v1, v0

    const/16 v0, 0xa

    const-string v2, "s-co"

    aput-object v2, v1, v0

    const/16 v0, 0xb

    const-string v2, "s-iso"

    aput-object v2, v1, v0

    const/16 v0, 0xc

    const-string v2, "s-cn"

    aput-object v2, v1, v0

    const/16 v0, 0xd

    const-string v2, "c-sc"

    aput-object v2, v1, v0

    const/16 v0, 0xe

    const-string v2, "v-sc"

    aput-object v2, v1, v0

    const/16 v0, 0xf

    const-string v2, "u-areacode"

    aput-object v2, v1, v0

    const/16 v0, 0x10

    const-string v2, "u-education"

    aput-object v2, v1, v0

    const/16 v0, 0x11

    const-string v2, "u-language"

    aput-object v2, v1, v0

    const/16 v0, 0x12

    const-string v2, "u-interests"

    aput-object v2, v1, v0

    const/16 v0, 0x13

    const-string v2, "n-h-id"

    aput-object v2, v1, v0

    const/16 v0, 0x14

    const-string v2, "age"

    aput-object v2, v1, v0

    const/16 v0, 0x15

    const-string v2, "email"

    aput-object v2, v1, v0

    const/16 v0, 0x16

    const-string v2, "phone"

    aput-object v2, v1, v0

    .line 38
    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    return-void
.end method
