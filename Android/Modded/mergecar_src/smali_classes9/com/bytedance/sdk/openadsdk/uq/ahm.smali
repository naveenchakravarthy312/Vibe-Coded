.class public Lcom/bytedance/sdk/openadsdk/uq/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/uq/ahm$rz;,
        Lcom/bytedance/sdk/openadsdk/uq/ahm$kgy;,
        Lcom/bytedance/sdk/openadsdk/uq/ahm$ahm;
    }
.end annotation


# static fields
.field public static final ahm:Ljava/lang/String;

.field public static final ct:Ljava/lang/String;

.field public static final kgy:Ljava/lang/String;

.field public static final noq:Ljava/lang/String;

.field public static final rz:Ljava/lang/String;

.field public static final uq:Ljava/lang/String;

.field public static final yo:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 87
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/rz/kgy$kgy;->kgy:Ljava/lang/String;

    sput-object v0, Lcom/bytedance/sdk/openadsdk/uq/ahm;->kgy:Ljava/lang/String;

    .line 88
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/rz/kgy$kgy;->ahm:Ljava/lang/String;

    sput-object v0, Lcom/bytedance/sdk/openadsdk/uq/ahm;->ahm:Ljava/lang/String;

    .line 89
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/rz/kgy$kgy;->rz:Ljava/lang/String;

    sput-object v0, Lcom/bytedance/sdk/openadsdk/uq/ahm;->rz:Ljava/lang/String;

    .line 90
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/rz/kgy$kgy;->uq:Ljava/lang/String;

    sput-object v0, Lcom/bytedance/sdk/openadsdk/uq/ahm;->uq:Ljava/lang/String;

    .line 91
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/rz/kgy$kgy;->ct:Ljava/lang/String;

    sput-object v0, Lcom/bytedance/sdk/openadsdk/uq/ahm;->ct:Ljava/lang/String;

    .line 92
    sget-object v0, Lcom/bytedance/sdk/openadsdk/uq/rz/kgy$kgy;->noq:Ljava/lang/String;

    sput-object v0, Lcom/bytedance/sdk/openadsdk/uq/ahm;->noq:Ljava/lang/String;

    .line 295
    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "click"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "show"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "insight_log"

    aput-object v3, v1, v2

    .line 296
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/uq/ahm;->yo:Ljava/util/Set;

    return-void
.end method

.method public static kgy(Ljava/lang/String;)Z
    .locals 1

    .line 415
    const-string v0, "embeded_ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "banner_ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "interaction"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "slide_banner_ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method
