.class public final enum Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ahm/rz/rz/ct;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ahm"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ahm:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

.field public static final enum ct:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

.field public static final enum kgy:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

.field public static final enum noq:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

.field public static final enum rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

.field public static final enum uq:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

.field private static final synthetic yo:[Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 31
    new-instance v0, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->kgy:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    .line 32
    new-instance v1, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    const-string v2, "ADD"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->ahm:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    .line 33
    new-instance v2, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    const-string v3, "INVERT"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    .line 34
    new-instance v3, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    const-string v4, "LUMA"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->uq:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    .line 35
    new-instance v4, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    const-string v5, "LUMA_INVERTED"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->ct:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    .line 36
    new-instance v5, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    const-string v6, "UNKNOWN"

    const/4 v7, 0x5

    invoke-direct {v5, v6, v7}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->noq:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    .line 30
    filled-new-array/range {v0 .. v5}, [Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    move-result-object v0

    sput-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->yo:[Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;
    .locals 1

    .line 30
    const-class v0, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;
    .locals 1

    .line 30
    sget-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->yo:[Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    invoke-virtual {v0}, [Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    return-object v0
.end method
