.class public Lcom/bytedance/sdk/openadsdk/utils/dg;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/oem/kgy;


# static fields
.field private static ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

.field private static ct:Z

.field private static final kgy:Lcom/bytedance/sdk/openadsdk/utils/dg;

.field private static noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

.field private static rz:Landroid/content/Context;

.field private static uq:Ljava/lang/String;

.field private static yo:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Lcom/bytedance/sdk/openadsdk/utils/dg;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/utils/dg;-><init>()V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->kgy:Lcom/bytedance/sdk/openadsdk/utils/dg;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic ahm()Lcom/bytedance/sdk/openadsdk/core/model/ioy;
    .locals 1

    .line 36
    sget-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    return-object v0
.end method

.method static synthetic ct()Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;
    .locals 1

    .line 36
    sget-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    return-object v0
.end method

.method public static kgy()V
    .locals 2

    .line 82
    sget-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-nez v0, :cond_0

    return-void

    .line 88
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/bytedance/sdk/openadsdk/utils/dg;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    invoke-static {v0, v1}, Lcom/bytedance/sdk/openadsdk/oem/IPBroadcastReceiver;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/oem/IPBroadcastReceiver;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 90
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/oem/IPBroadcastReceiver;->kgy()V

    :cond_1
    const/4 v0, 0x0

    .line 92
    sput-boolean v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->ct:Z

    const/4 v0, 0x0

    .line 93
    sput-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 94
    sput-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->rz:Landroid/content/Context;

    .line 95
    sput-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->uq:Ljava/lang/String;

    .line 96
    sput-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    .line 97
    sput-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/content/Context;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V
    .locals 1

    const/4 v0, 0x0

    .line 53
    invoke-static {p0, p1, p2, v0, p3}, Lcom/bytedance/sdk/openadsdk/utils/dg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/content/Context;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/content/Context;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;)V
    .locals 1

    const/4 v0, 0x0

    .line 49
    invoke-static {p0, p1, p2, p3, v0}, Lcom/bytedance/sdk/openadsdk/utils/dg;->kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/content/Context;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/model/ioy;Landroid/content/Context;Ljava/lang/String;Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;)V
    .locals 2

    .line 58
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->op()Lcom/bytedance/sdk/openadsdk/core/model/wy;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 59
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/wy;->yo()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/wy;->fi()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 62
    :cond_0
    sput-object p0, Lcom/bytedance/sdk/openadsdk/utils/dg;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    .line 63
    sput-object p1, Lcom/bytedance/sdk/openadsdk/utils/dg;->rz:Landroid/content/Context;

    .line 64
    sput-object p2, Lcom/bytedance/sdk/openadsdk/utils/dg;->uq:Ljava/lang/String;

    .line 65
    sput-object p3, Lcom/bytedance/sdk/openadsdk/utils/dg;->noq:Lcom/bytedance/sdk/openadsdk/core/kus/uq/ahm;

    .line 66
    sput-object p4, Lcom/bytedance/sdk/openadsdk/utils/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    .line 68
    invoke-static {p1, p0}, Lcom/bytedance/sdk/openadsdk/oem/IPBroadcastReceiver;->kgy(Landroid/content/Context;Lcom/bytedance/sdk/openadsdk/core/model/ioy;)Lcom/bytedance/sdk/openadsdk/oem/IPBroadcastReceiver;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 70
    sget-object p1, Lcom/bytedance/sdk/openadsdk/utils/dg;->kgy:Lcom/bytedance/sdk/openadsdk/utils/dg;

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/oem/IPBroadcastReceiver;->kgy(Lcom/bytedance/sdk/openadsdk/oem/kgy;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic noq()Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;
    .locals 1

    .line 36
    sget-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->yo:Lcom/bytedance/sdk/openadsdk/component/reward/rz/ahm;

    return-object v0
.end method

.method static synthetic rz()Landroid/content/Context;
    .locals 1

    .line 36
    sget-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->rz:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic uq()Z
    .locals 1

    .line 36
    sget-boolean v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->ct:Z

    return v0
.end method

.method static synthetic yo()Ljava/lang/String;
    .locals 1

    .line 36
    sget-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->uq:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public kgy(Ljava/lang/String;I)V
    .locals 2

    .line 113
    sget-object v0, Lcom/bytedance/sdk/openadsdk/utils/dg;->ahm:Lcom/bytedance/sdk/openadsdk/core/model/ioy;

    if-eqz v0, :cond_3

    sget-object v1, Lcom/bytedance/sdk/openadsdk/utils/dg;->rz:Landroid/content/Context;

    if-nez v1, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/ioy;->yv()Lcom/bytedance/sdk/openadsdk/core/model/noq;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 126
    :cond_1
    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/model/noq;->rz()Ljava/lang/String;

    move-result-object v0

    .line 127
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 133
    :cond_2
    new-instance p1, Lcom/bytedance/sdk/openadsdk/utils/dg$1;

    invoke-direct {p1, p0, p2}, Lcom/bytedance/sdk/openadsdk/utils/dg$1;-><init>(Lcom/bytedance/sdk/openadsdk/utils/dg;I)V

    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/utils/mw;->kgy(Ljava/lang/Runnable;)V

    :cond_3
    :goto_0
    return-void
.end method
