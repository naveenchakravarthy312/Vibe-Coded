.class public final enum Lcom/inmobi/media/jd0;
.super Ljava/lang/Enum;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final enum a:Lcom/inmobi/media/jd0;

.field public static final enum b:Lcom/inmobi/media/jd0;

.field public static final enum c:Lcom/inmobi/media/jd0;

.field public static final synthetic d:[Lcom/inmobi/media/jd0;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Lcom/inmobi/media/jd0;

    const-string v1, "WAITING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/jd0;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/inmobi/media/jd0;->a:Lcom/inmobi/media/jd0;

    new-instance v1, Lcom/inmobi/media/jd0;

    const-string v2, "ACTIVE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/inmobi/media/jd0;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/inmobi/media/jd0;->b:Lcom/inmobi/media/jd0;

    new-instance v2, Lcom/inmobi/media/jd0;

    const-string v3, "DEAD"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/jd0;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/inmobi/media/jd0;->c:Lcom/inmobi/media/jd0;

    .line 2
    filled-new-array {v0, v1, v2}, [Lcom/inmobi/media/jd0;

    move-result-object v0

    .line 3
    sput-object v0, Lcom/inmobi/media/jd0;->d:[Lcom/inmobi/media/jd0;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/inmobi/media/jd0;
    .locals 1

    .line 1
    const-class v0, Lcom/inmobi/media/jd0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/jd0;

    return-object p0
.end method

.method public static values()[Lcom/inmobi/media/jd0;
    .locals 1

    .line 1
    sget-object v0, Lcom/inmobi/media/jd0;->d:[Lcom/inmobi/media/jd0;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/inmobi/media/jd0;

    return-object v0
.end method
