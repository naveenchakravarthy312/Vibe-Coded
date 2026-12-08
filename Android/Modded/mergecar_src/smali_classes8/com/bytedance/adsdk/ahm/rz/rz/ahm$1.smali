.class synthetic Lcom/bytedance/adsdk/ahm/rz/rz/ahm$1;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/adsdk/ahm/rz/rz/ahm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic kgy:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 82
    invoke-static {}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->values()[Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/ahm$1;->kgy:[I

    :try_start_0
    sget-object v1, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->ahm:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/bytedance/adsdk/ahm/rz/rz/ahm$1;->kgy:[I

    sget-object v1, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->rz:Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;

    invoke-virtual {v1}, Lcom/bytedance/adsdk/ahm/rz/rz/ct$ahm;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
