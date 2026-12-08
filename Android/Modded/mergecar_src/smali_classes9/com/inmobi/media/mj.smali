.class public final enum Lcom/inmobi/media/mj;
.super Ljava/lang/Enum;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final synthetic a:[Lcom/inmobi/media/mj;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 1
    new-instance v0, Lcom/inmobi/media/mj;

    const/4 v1, 0x0

    const-string v2, "loading"

    const-string v3, "LOADING"

    invoke-direct {v0, v3, v1, v2}, Lcom/inmobi/media/mj;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 2
    new-instance v1, Lcom/inmobi/media/mj;

    const/4 v2, 0x1

    const-string v3, "playing"

    const-string v4, "PLAYING"

    invoke-direct {v1, v4, v2, v3}, Lcom/inmobi/media/mj;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 3
    new-instance v2, Lcom/inmobi/media/mj;

    const/4 v3, 0x2

    const-string v4, "paused"

    const-string v5, "PAUSED"

    invoke-direct {v2, v5, v3, v4}, Lcom/inmobi/media/mj;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 4
    new-instance v3, Lcom/inmobi/media/mj;

    const/4 v4, 0x3

    const-string v5, "stopped"

    const-string v6, "STOPPED"

    invoke-direct {v3, v6, v4, v5}, Lcom/inmobi/media/mj;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 5
    new-instance v4, Lcom/inmobi/media/mj;

    const/4 v5, 0x4

    const-string v6, "failed"

    const-string v7, "FAILED"

    invoke-direct {v4, v7, v5, v6}, Lcom/inmobi/media/mj;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 6
    new-instance v5, Lcom/inmobi/media/mj;

    const/4 v6, 0x5

    const-string v7, "ready"

    const-string v8, "READY"

    invoke-direct {v5, v8, v6, v7}, Lcom/inmobi/media/mj;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 7
    filled-new-array/range {v0 .. v5}, [Lcom/inmobi/media/mj;

    move-result-object v0

    .line 8
    sput-object v0, Lcom/inmobi/media/mj;->a:[Lcom/inmobi/media/mj;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/inmobi/media/mj;
    .locals 1

    .line 1
    const-class v0, Lcom/inmobi/media/mj;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/mj;

    return-object p0
.end method

.method public static values()[Lcom/inmobi/media/mj;
    .locals 1

    .line 1
    sget-object v0, Lcom/inmobi/media/mj;->a:[Lcom/inmobi/media/mj;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/inmobi/media/mj;

    return-object v0
.end method
