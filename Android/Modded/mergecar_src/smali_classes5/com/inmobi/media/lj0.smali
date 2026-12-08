.class public final enum Lcom/inmobi/media/lj0;
.super Ljava/lang/Enum;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final enum b:Lcom/inmobi/media/lj0;

.field public static final enum c:Lcom/inmobi/media/lj0;

.field public static final enum d:Lcom/inmobi/media/lj0;

.field public static final enum e:Lcom/inmobi/media/lj0;

.field public static final enum f:Lcom/inmobi/media/lj0;

.field public static final synthetic g:[Lcom/inmobi/media/lj0;


# instance fields
.field public final a:Lcom/inmobi/media/cj;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 1
    new-instance v0, Lcom/inmobi/media/lj0;

    sget-object v1, Lcom/inmobi/media/cj;->b:Lcom/inmobi/media/cj;

    const-string v2, "UNKNOWN"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/inmobi/media/lj0;-><init>(Ljava/lang/String;ILcom/inmobi/media/cj;)V

    sput-object v0, Lcom/inmobi/media/lj0;->b:Lcom/inmobi/media/lj0;

    .line 2
    new-instance v1, Lcom/inmobi/media/lj0;

    sget-object v2, Lcom/inmobi/media/cj;->d:Lcom/inmobi/media/cj;

    const-string v3, "MALFORMED_URL"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v2}, Lcom/inmobi/media/lj0;-><init>(Ljava/lang/String;ILcom/inmobi/media/cj;)V

    sput-object v1, Lcom/inmobi/media/lj0;->c:Lcom/inmobi/media/lj0;

    .line 3
    new-instance v2, Lcom/inmobi/media/lj0;

    sget-object v3, Lcom/inmobi/media/cj;->e:Lcom/inmobi/media/cj;

    const-string v4, "TIMEOUT"

    const/4 v5, 0x2

    invoke-direct {v2, v4, v5, v3}, Lcom/inmobi/media/lj0;-><init>(Ljava/lang/String;ILcom/inmobi/media/cj;)V

    .line 4
    new-instance v3, Lcom/inmobi/media/lj0;

    sget-object v4, Lcom/inmobi/media/cj;->f:Lcom/inmobi/media/cj;

    const-string v5, "NETWORK"

    const/4 v6, 0x3

    invoke-direct {v3, v5, v6, v4}, Lcom/inmobi/media/lj0;-><init>(Ljava/lang/String;ILcom/inmobi/media/cj;)V

    sput-object v3, Lcom/inmobi/media/lj0;->d:Lcom/inmobi/media/lj0;

    .line 5
    new-instance v4, Lcom/inmobi/media/lj0;

    sget-object v5, Lcom/inmobi/media/cj;->g:Lcom/inmobi/media/cj;

    const-string v6, "NO_URL_FOUND"

    const/4 v7, 0x4

    invoke-direct {v4, v6, v7, v5}, Lcom/inmobi/media/lj0;-><init>(Ljava/lang/String;ILcom/inmobi/media/cj;)V

    sput-object v4, Lcom/inmobi/media/lj0;->e:Lcom/inmobi/media/lj0;

    .line 6
    new-instance v5, Lcom/inmobi/media/lj0;

    sget-object v6, Lcom/inmobi/media/cj;->c:Lcom/inmobi/media/cj;

    const-string v7, "INVALID_STATE"

    const/4 v8, 0x5

    invoke-direct {v5, v7, v8, v6}, Lcom/inmobi/media/lj0;-><init>(Ljava/lang/String;ILcom/inmobi/media/cj;)V

    sput-object v5, Lcom/inmobi/media/lj0;->f:Lcom/inmobi/media/lj0;

    .line 7
    filled-new-array/range {v0 .. v5}, [Lcom/inmobi/media/lj0;

    move-result-object v0

    .line 8
    sput-object v0, Lcom/inmobi/media/lj0;->g:[Lcom/inmobi/media/lj0;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILcom/inmobi/media/cj;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/inmobi/media/lj0;->a:Lcom/inmobi/media/cj;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/inmobi/media/lj0;
    .locals 1

    .line 1
    const-class v0, Lcom/inmobi/media/lj0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/lj0;

    return-object p0
.end method

.method public static values()[Lcom/inmobi/media/lj0;
    .locals 1

    .line 1
    sget-object v0, Lcom/inmobi/media/lj0;->g:[Lcom/inmobi/media/lj0;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/inmobi/media/lj0;

    return-object v0
.end method
