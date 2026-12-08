.class public final enum Lcom/bytedance/adsdk/ugeno/yoga/fi;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/adsdk/ugeno/yoga/fi;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ahm:Lcom/bytedance/adsdk/ugeno/yoga/fi;

.field private static final synthetic ct:[Lcom/bytedance/adsdk/ugeno/yoga/fi;

.field public static final enum kgy:Lcom/bytedance/adsdk/ugeno/yoga/fi;

.field public static final enum rz:Lcom/bytedance/adsdk/ugeno/yoga/fi;


# instance fields
.field private final uq:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 13
    new-instance v0, Lcom/bytedance/adsdk/ugeno/yoga/fi;

    const-string v1, "UNDEFINED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedance/adsdk/ugeno/yoga/fi;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedance/adsdk/ugeno/yoga/fi;->kgy:Lcom/bytedance/adsdk/ugeno/yoga/fi;

    .line 14
    new-instance v0, Lcom/bytedance/adsdk/ugeno/yoga/fi;

    const-string v1, "EXACTLY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedance/adsdk/ugeno/yoga/fi;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedance/adsdk/ugeno/yoga/fi;->ahm:Lcom/bytedance/adsdk/ugeno/yoga/fi;

    .line 15
    new-instance v0, Lcom/bytedance/adsdk/ugeno/yoga/fi;

    const-string v1, "AT_MOST"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lcom/bytedance/adsdk/ugeno/yoga/fi;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedance/adsdk/ugeno/yoga/fi;->rz:Lcom/bytedance/adsdk/ugeno/yoga/fi;

    .line 12
    invoke-static {}, Lcom/bytedance/adsdk/ugeno/yoga/fi;->kgy()[Lcom/bytedance/adsdk/ugeno/yoga/fi;

    move-result-object v0

    sput-object v0, Lcom/bytedance/adsdk/ugeno/yoga/fi;->ct:[Lcom/bytedance/adsdk/ugeno/yoga/fi;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 20
    iput p3, p0, Lcom/bytedance/adsdk/ugeno/yoga/fi;->uq:I

    return-void
.end method

.method public static kgy(I)Lcom/bytedance/adsdk/ugeno/yoga/fi;
    .locals 2

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    .line 31
    sget-object p0, Lcom/bytedance/adsdk/ugeno/yoga/fi;->rz:Lcom/bytedance/adsdk/ugeno/yoga/fi;

    return-object p0

    .line 32
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unknown enum value: "

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 30
    :cond_1
    sget-object p0, Lcom/bytedance/adsdk/ugeno/yoga/fi;->ahm:Lcom/bytedance/adsdk/ugeno/yoga/fi;

    return-object p0

    .line 29
    :cond_2
    sget-object p0, Lcom/bytedance/adsdk/ugeno/yoga/fi;->kgy:Lcom/bytedance/adsdk/ugeno/yoga/fi;

    return-object p0
.end method

.method private static synthetic kgy()[Lcom/bytedance/adsdk/ugeno/yoga/fi;
    .locals 3

    .line 12
    sget-object v0, Lcom/bytedance/adsdk/ugeno/yoga/fi;->kgy:Lcom/bytedance/adsdk/ugeno/yoga/fi;

    sget-object v1, Lcom/bytedance/adsdk/ugeno/yoga/fi;->ahm:Lcom/bytedance/adsdk/ugeno/yoga/fi;

    sget-object v2, Lcom/bytedance/adsdk/ugeno/yoga/fi;->rz:Lcom/bytedance/adsdk/ugeno/yoga/fi;

    filled-new-array {v0, v1, v2}, [Lcom/bytedance/adsdk/ugeno/yoga/fi;

    move-result-object v0

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/adsdk/ugeno/yoga/fi;
    .locals 1

    .line 12
    const-class v0, Lcom/bytedance/adsdk/ugeno/yoga/fi;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/adsdk/ugeno/yoga/fi;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/adsdk/ugeno/yoga/fi;
    .locals 1

    .line 12
    sget-object v0, Lcom/bytedance/adsdk/ugeno/yoga/fi;->ct:[Lcom/bytedance/adsdk/ugeno/yoga/fi;

    invoke-virtual {v0}, [Lcom/bytedance/adsdk/ugeno/yoga/fi;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/adsdk/ugeno/yoga/fi;

    return-object v0
.end method
