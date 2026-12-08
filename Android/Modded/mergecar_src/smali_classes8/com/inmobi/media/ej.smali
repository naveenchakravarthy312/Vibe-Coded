.class public final enum Lcom/inmobi/media/ej;
.super Ljava/lang/Enum;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final synthetic a:[Lcom/inmobi/media/ej;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 1
    new-instance v0, Lcom/inmobi/media/ej;

    const/4 v1, 0x0

    const-string v2, "createVideoPlayer"

    const-string v3, "CREATE_VIDEO_PLAYER"

    invoke-direct {v0, v3, v1, v2}, Lcom/inmobi/media/ej;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 2
    new-instance v1, Lcom/inmobi/media/ej;

    const/4 v2, 0x1

    const-string v3, "executeVideoPlayerActions"

    const-string v4, "EXECUTE_VIDEO_PLAYER_ACTION"

    invoke-direct {v1, v4, v2, v3}, Lcom/inmobi/media/ej;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 3
    new-instance v2, Lcom/inmobi/media/ej;

    const/4 v3, 0x2

    const-string v4, "updateVideoPlayerPosition"

    const-string v5, "UPDATE_VIDEO_PLAYER_POSITION"

    invoke-direct {v2, v5, v3, v4}, Lcom/inmobi/media/ej;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 4
    new-instance v3, Lcom/inmobi/media/ej;

    const/4 v4, 0x3

    const-string v5, "getVideoPlayerState"

    const-string v6, "GET_VIDEO_PLAYER_STATE"

    invoke-direct {v3, v6, v4, v5}, Lcom/inmobi/media/ej;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 5
    new-instance v4, Lcom/inmobi/media/ej;

    const/4 v5, 0x4

    const-string v6, "unknown"

    const-string v7, "UNKNOWN"

    invoke-direct {v4, v7, v5, v6}, Lcom/inmobi/media/ej;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 6
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/inmobi/media/ej;

    move-result-object v0

    .line 7
    sput-object v0, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/inmobi/media/ej;
    .locals 1

    .line 1
    const-class v0, Lcom/inmobi/media/ej;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/ej;

    return-object p0
.end method

.method public static values()[Lcom/inmobi/media/ej;
    .locals 1

    .line 1
    sget-object v0, Lcom/inmobi/media/ej;->a:[Lcom/inmobi/media/ej;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/inmobi/media/ej;

    return-object v0
.end method
