.class public final enum Lcom/inmobi/media/z10;
.super Ljava/lang/Enum;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final enum a:Lcom/inmobi/media/z10;

.field public static final enum b:Lcom/inmobi/media/z10;

.field public static final enum c:Lcom/inmobi/media/z10;

.field public static final enum d:Lcom/inmobi/media/z10;

.field public static final enum e:Lcom/inmobi/media/z10;

.field public static final enum f:Lcom/inmobi/media/z10;

.field public static final enum g:Lcom/inmobi/media/z10;

.field public static final enum h:Lcom/inmobi/media/z10;

.field public static final synthetic i:[Lcom/inmobi/media/z10;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 1
    new-instance v0, Lcom/inmobi/media/z10;

    const-string v1, "STATE_INITIALIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/z10;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/inmobi/media/z10;->a:Lcom/inmobi/media/z10;

    .line 4
    new-instance v1, Lcom/inmobi/media/z10;

    const-string v2, "STATE_PREPARING"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/inmobi/media/z10;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/inmobi/media/z10;->b:Lcom/inmobi/media/z10;

    .line 7
    new-instance v2, Lcom/inmobi/media/z10;

    const-string v3, "STATE_PREPARED"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/inmobi/media/z10;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/inmobi/media/z10;->c:Lcom/inmobi/media/z10;

    .line 10
    new-instance v3, Lcom/inmobi/media/z10;

    const-string v4, "STATE_PLAYING"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/inmobi/media/z10;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/inmobi/media/z10;->d:Lcom/inmobi/media/z10;

    .line 13
    new-instance v4, Lcom/inmobi/media/z10;

    const-string v5, "STATE_PAUSED"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/inmobi/media/z10;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/inmobi/media/z10;->e:Lcom/inmobi/media/z10;

    .line 16
    new-instance v5, Lcom/inmobi/media/z10;

    const-string v6, "STATE_PLAYBACK_COMPLETED"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcom/inmobi/media/z10;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/inmobi/media/z10;->f:Lcom/inmobi/media/z10;

    .line 19
    new-instance v6, Lcom/inmobi/media/z10;

    const-string v7, "STATE_ERROR"

    const/4 v8, 0x6

    invoke-direct {v6, v7, v8}, Lcom/inmobi/media/z10;-><init>(Ljava/lang/String;I)V

    sput-object v6, Lcom/inmobi/media/z10;->g:Lcom/inmobi/media/z10;

    .line 22
    new-instance v7, Lcom/inmobi/media/z10;

    const-string v8, "STATE_DESTROYED"

    const/4 v9, 0x7

    invoke-direct {v7, v8, v9}, Lcom/inmobi/media/z10;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/inmobi/media/z10;->h:Lcom/inmobi/media/z10;

    .line 23
    filled-new-array/range {v0 .. v7}, [Lcom/inmobi/media/z10;

    move-result-object v0

    .line 24
    sput-object v0, Lcom/inmobi/media/z10;->i:[Lcom/inmobi/media/z10;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/inmobi/media/z10;
    .locals 1

    .line 1
    const-class v0, Lcom/inmobi/media/z10;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/z10;

    return-object p0
.end method

.method public static values()[Lcom/inmobi/media/z10;
    .locals 1

    .line 1
    sget-object v0, Lcom/inmobi/media/z10;->i:[Lcom/inmobi/media/z10;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/inmobi/media/z10;

    return-object v0
.end method
