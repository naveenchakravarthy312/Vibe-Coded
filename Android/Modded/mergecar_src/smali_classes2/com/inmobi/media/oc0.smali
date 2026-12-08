.class public final enum Lcom/inmobi/media/oc0;
.super Ljava/lang/Enum;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final b:Lcom/inmobi/media/nc0;

.field public static final enum c:Lcom/inmobi/media/oc0;

.field public static final enum d:Lcom/inmobi/media/oc0;

.field public static final enum e:Lcom/inmobi/media/oc0;

.field public static final enum f:Lcom/inmobi/media/oc0;

.field public static final synthetic g:[Lcom/inmobi/media/oc0;

.field public static final synthetic h:Lkotlin/enums/EnumEntries;


# instance fields
.field public final a:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Lcom/inmobi/media/oc0;

    const-string v1, "SDK_INIT"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v2, v3, v1}, Lcom/inmobi/media/oc0;-><init>(IILjava/lang/String;)V

    sput-object v0, Lcom/inmobi/media/oc0;->c:Lcom/inmobi/media/oc0;

    .line 2
    new-instance v1, Lcom/inmobi/media/oc0;

    const-string v2, "COLLECT_SIGNAL"

    const/4 v4, 0x2

    invoke-direct {v1, v3, v4, v2}, Lcom/inmobi/media/oc0;-><init>(IILjava/lang/String;)V

    sput-object v1, Lcom/inmobi/media/oc0;->d:Lcom/inmobi/media/oc0;

    .line 3
    new-instance v2, Lcom/inmobi/media/oc0;

    const-string v3, "IMPRESSION_TRIGGER"

    const/4 v5, 0x3

    invoke-direct {v2, v4, v5, v3}, Lcom/inmobi/media/oc0;-><init>(IILjava/lang/String;)V

    sput-object v2, Lcom/inmobi/media/oc0;->e:Lcom/inmobi/media/oc0;

    .line 4
    new-instance v3, Lcom/inmobi/media/oc0;

    const/4 v4, 0x4

    const-string v6, "FOREGROUND"

    invoke-direct {v3, v5, v4, v6}, Lcom/inmobi/media/oc0;-><init>(IILjava/lang/String;)V

    sput-object v3, Lcom/inmobi/media/oc0;->f:Lcom/inmobi/media/oc0;

    .line 5
    filled-new-array {v0, v1, v2, v3}, [Lcom/inmobi/media/oc0;

    move-result-object v0

    .line 6
    sput-object v0, Lcom/inmobi/media/oc0;->g:[Lcom/inmobi/media/oc0;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/inmobi/media/oc0;->h:Lkotlin/enums/EnumEntries;

    new-instance v0, Lcom/inmobi/media/nc0;

    invoke-direct {v0}, Lcom/inmobi/media/nc0;-><init>()V

    sput-object v0, Lcom/inmobi/media/oc0;->b:Lcom/inmobi/media/nc0;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p3, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p2, p0, Lcom/inmobi/media/oc0;->a:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/inmobi/media/oc0;
    .locals 1

    .line 1
    const-class v0, Lcom/inmobi/media/oc0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/inmobi/media/oc0;

    return-object p0
.end method

.method public static values()[Lcom/inmobi/media/oc0;
    .locals 1

    .line 1
    sget-object v0, Lcom/inmobi/media/oc0;->g:[Lcom/inmobi/media/oc0;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/inmobi/media/oc0;

    return-object v0
.end method
