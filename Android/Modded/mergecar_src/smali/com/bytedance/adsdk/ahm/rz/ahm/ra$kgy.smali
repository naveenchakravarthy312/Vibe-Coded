.class public final enum Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ahm/rz/ahm/ra;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "kgy"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ahm:Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

.field public static final enum kgy:Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

.field private static final synthetic uq:[Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;


# instance fields
.field private final rz:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 15
    new-instance v0, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

    const-string v1, "STAR"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;->kgy:Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

    .line 16
    new-instance v1, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

    const-string v2, "POLYGON"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;->ahm:Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

    .line 14
    filled-new-array {v0, v1}, [Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

    move-result-object v0

    sput-object v0, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;->uq:[Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 21
    iput p3, p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;->rz:I

    return-void
.end method

.method public static kgy(I)Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;
    .locals 5

    .line 25
    invoke-static {}, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;->values()[Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 26
    iget v4, v3, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;->rz:I

    if-ne v4, p0, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;
    .locals 1

    .line 14
    const-class v0, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;
    .locals 1

    .line 14
    sget-object v0, Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;->uq:[Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

    invoke-virtual {v0}, [Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/adsdk/ahm/rz/ahm/ra$kgy;

    return-object v0
.end method
