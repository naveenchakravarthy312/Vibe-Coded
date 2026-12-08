.class public final enum Lcom/inmobi/media/up;
.super Ljava/lang/Enum;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final enum d:Lcom/inmobi/media/up;

.field public static final enum e:Lcom/inmobi/media/up;

.field public static final enum f:Lcom/inmobi/media/up;

.field public static final enum g:Lcom/inmobi/media/up;

.field public static final enum h:Lcom/inmobi/media/up;

.field public static final enum i:Lcom/inmobi/media/up;

.field public static final enum j:Lcom/inmobi/media/up;

.field public static final synthetic k:[Lcom/inmobi/media/up;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:I


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 1
    new-instance v0, Lcom/inmobi/media/up;

    const-string v4, "clickStartCalled"

    const-string v5, "sdk_click_detected"

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "LPClickStart"

    invoke-direct/range {v0 .. v5}, Lcom/inmobi/media/up;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/inmobi/media/up;->d:Lcom/inmobi/media/up;

    .line 2
    new-instance v1, Lcom/inmobi/media/up;

    const-string v5, "landingsStartFailed"

    const-string v6, "valid_click_failed"

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-string v4, "LPStartFailed"

    invoke-direct/range {v1 .. v6}, Lcom/inmobi/media/up;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/inmobi/media/up;->e:Lcom/inmobi/media/up;

    .line 3
    new-instance v2, Lcom/inmobi/media/up;

    const-string v6, "landingsStartSuccess"

    const-string v7, "browser_open_success"

    const/4 v3, 0x2

    const/4 v4, 0x2

    const-string v5, "LPStartSuccess"

    invoke-direct/range {v2 .. v7}, Lcom/inmobi/media/up;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/inmobi/media/up;->f:Lcom/inmobi/media/up;

    .line 4
    new-instance v3, Lcom/inmobi/media/up;

    const-string v7, "browserOpenFailed"

    const-string v8, "browser_open_failed"

    const/4 v4, 0x3

    const/4 v5, 0x2

    const-string v6, "LPBrowserOpenFailed"

    invoke-direct/range {v3 .. v8}, Lcom/inmobi/media/up;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lcom/inmobi/media/up;->g:Lcom/inmobi/media/up;

    .line 9
    new-instance v4, Lcom/inmobi/media/up;

    const-string v8, "landingsPageStarted"

    const-string v9, "on_page_started"

    const/4 v5, 0x4

    const/4 v6, 0x3

    const-string v7, "LPPageStart"

    invoke-direct/range {v4 .. v9}, Lcom/inmobi/media/up;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v4, Lcom/inmobi/media/up;->h:Lcom/inmobi/media/up;

    .line 10
    new-instance v5, Lcom/inmobi/media/up;

    const-string v9, "landingsCompleteSuccess"

    const-string v10, "landing_success"

    const/4 v6, 0x5

    const/4 v7, 0x4

    const-string v8, "LPCompleteSuccess"

    invoke-direct/range {v5 .. v10}, Lcom/inmobi/media/up;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v5, Lcom/inmobi/media/up;->i:Lcom/inmobi/media/up;

    .line 11
    new-instance v6, Lcom/inmobi/media/up;

    const-string v10, "landingsCompleteFailed"

    const-string v11, "landing_failed"

    const/4 v7, 0x6

    const/4 v8, 0x4

    const-string v9, "LPCompleteFailed"

    invoke-direct/range {v6 .. v11}, Lcom/inmobi/media/up;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lcom/inmobi/media/up;->j:Lcom/inmobi/media/up;

    .line 12
    filled-new-array/range {v0 .. v6}, [Lcom/inmobi/media/up;

    move-result-object v0

    .line 13
    sput-object v0, Lcom/inmobi/media/up;->k:[Lcom/inmobi/media/up;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p3, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    iput-object p4, p0, Lcom/inmobi/media/up;->a:Ljava/lang/String;

    .line 3
    iput-object p5, p0, Lcom/inmobi/media/up;->b:Ljava/lang/String;

    .line 4
    iput p2, p0, Lcom/inmobi/media/up;->c:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/inmobi/media/up;
    .locals 1

    .line 1
    const-class v0, Lcom/inmobi/media/up;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/up;

    return-object p0
.end method

.method public static values()[Lcom/inmobi/media/up;
    .locals 1

    .line 1
    sget-object v0, Lcom/inmobi/media/up;->k:[Lcom/inmobi/media/up;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/inmobi/media/up;

    return-object v0
.end method
