.class public Lcom/bytedance/sdk/openadsdk/core/settings/nu;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/openadsdk/core/settings/gf$kgy;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/openadsdk/core/settings/nu$kgy;
    }
.end annotation


# static fields
.field public static final ahm:Ljava/lang/String;

.field public static ct:I

.field private static final fpp:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Lcom/bytedance/sdk/openadsdk/core/settings/ra$kgy;",
            ">;"
        }
    .end annotation
.end field

.field private static fpz:Ljava/lang/String;

.field private static final gf:Ljava/lang/String;

.field public static final kgy:Ljava/lang/String;

.field public static noq:Ljava/lang/String;

.field private static nu:Z

.field public static final rz:Ljava/lang/String;

.field public static uq:Ljava/lang/String;

.field static final yo:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final at:Lcom/bytedance/sdk/openadsdk/core/settings/kgy;

.field private final ay:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dg:I

.field fi:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm<",
            "Lcom/bytedance/sdk/openadsdk/uq/kgy/at;",
            ">;"
        }
    .end annotation
.end field

.field private final gm:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final ioy:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final kus:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private lqi:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private ra:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final sx:Ljava/lang/Runnable;

.field private final twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

.field private um:Z

.field private volatile vs:Z

.field private xh:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/4 v0, 0x2

    .line 310
    new-array v1, v0, [Ljava/lang/CharSequence;

    const-string v2, "bus_con_collect"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->vg()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "_"

    invoke-static {v2, v1}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kgy:Ljava/lang/String;

    const/4 v1, 0x4

    .line 312
    new-array v5, v1, [Ljava/lang/CharSequence;

    const-string v6, "bus_con"

    aput-object v6, v5, v3

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->vg()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v4

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->uf()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v0

    const-string v7, "timeout"

    const/4 v8, 0x3

    aput-object v7, v5, v8

    invoke-static {v2, v5}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm:Ljava/lang/String;

    .line 314
    new-array v1, v1, [Ljava/lang/CharSequence;

    aput-object v6, v1, v3

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->vg()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->uf()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v0

    const-string v0, "alpha"

    aput-object v0, v1, v8

    invoke-static {v2, v1}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->rz:Ljava/lang/String;

    .line 367
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->ioy()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->gf:Ljava/lang/String;

    .line 369
    const-string v0, ""

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->uq:Ljava/lang/String;

    const/4 v0, -0x2

    .line 370
    sput v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ct:I

    .line 371
    const-string v0, "IABTCF_TCString"

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->noq:Ljava/lang/String;

    .line 374
    sput-boolean v3, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->nu:Z

    .line 415
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fpp:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 1507
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->yo:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 418
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 368
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ra:Ljava/util/Set;

    .line 376
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/settings/kgy;

    invoke-direct {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/kgy;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->at:Lcom/bytedance/sdk/openadsdk/core/settings/kgy;

    .line 380
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/settings/nu$1;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu$1;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)V

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/ra$kgy;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    .line 408
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kus:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 409
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vs:Z

    const/16 v0, 0x1388

    .line 411
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->dg:I

    const/16 v0, 0xa

    .line 412
    iput v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->xh:I

    .line 1497
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$7;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu$7;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->sx:Ljava/lang/Runnable;

    .line 1509
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$8;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu$8;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->gm:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    .line 1543
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ay:Ljava/util/Set;

    .line 1544
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$9;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu$9;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ioy:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    .line 1630
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$10;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu$10;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->lqi:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    .line 1706
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu$2;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)V

    iput-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fi:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    return-void
.end method

.method synthetic constructor <init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu$1;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;-><init>()V

    return-void
.end method

.method public static af()Z
    .locals 1

    .line 1741
    sget-boolean v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->nu:Z

    return v0
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/settings/nu;I)I
    .locals 0

    .line 68
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->dg:I

    return p1
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)Lcom/bytedance/sdk/openadsdk/core/settings/kgy;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->at:Lcom/bytedance/sdk/openadsdk/core/settings/kgy;

    return-object p0
.end method

.method public static ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;
    .locals 1

    .line 517
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu$kgy;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    return-object v0
.end method

.method public static ahm(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 491
    const-string v0, ""

    if-eqz p0, :cond_0

    .line 492
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->rz(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 494
    sget-object v1, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->noq:Ljava/lang/String;

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method static synthetic ahm(Z)Z
    .locals 0

    .line 68
    sput-boolean p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->nu:Z

    return p0
.end method

.method private any()Ljava/lang/String;
    .locals 3

    .line 785
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "force_language"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static jw()Ljava/lang/String;
    .locals 3

    .line 1814
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fpz:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 1815
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/rz;->kgy()Lcom/bytedance/sdk/openadsdk/core/rz;

    move-result-object v0

    const-string v1, "settings_host_from_meta"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/rz;->ahm(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1816
    sput-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fpz:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 1817
    sput-object v2, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fpz:Ljava/lang/String;

    .line 1820
    :cond_0
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fpz:Ljava/lang/String;

    return-object v0
.end method

.method public static kgy(Landroid/content/Context;)I
    .locals 5

    const/4 v0, -0x2

    if-eqz p0, :cond_3

    .line 465
    :try_start_0
    invoke-static {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->rz(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 468
    const-string v1, "IABTCF_gdprApplies"

    const/high16 v2, -0x80000000

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eq v1, v2, :cond_0

    return v1

    .line 472
    :cond_0
    const-string v1, "IABTCF_CmpSdkID"

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 473
    const-string v3, "IABTCF_CmpSdkVersion"

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v1, v2, :cond_2

    if-eq p0, v2, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, -0x1

    return p0

    :catchall_0
    move-exception p0

    .line 483
    const-string v1, "XOs5sieMW+aQWttUiQI="

    const/16 v2, 0x1e3

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V/SiBF7VnwJM="

    const-string v4, "b9oekQiPbNOUQ9lanw=="

    invoke-static {p0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_3
    return v0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/settings/nu;I)I
    .locals 0

    .line 68
    iput p1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->xh:I

    return p1
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)Lcom/bytedance/sdk/openadsdk/core/settings/fi;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    return-object p0
.end method

.method public static kgy(Lcom/bytedance/sdk/openadsdk/core/settings/ra$kgy;)V
    .locals 2

    .line 1745
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fpp:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1746
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method static synthetic kt()Ljava/util/concurrent/ConcurrentLinkedQueue;
    .locals 1

    .line 68
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fpp:Ljava/util/concurrent/ConcurrentLinkedQueue;

    return-object v0
.end method

.method private mv()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1583
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ay:Ljava/util/Set;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ioy:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    const-string v3, "perf_con_applog_send"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method private static rz(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 4

    .line 503
    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 504
    const-string v0, "XOs5sQa6aNKMXuRVjQOlLGv8KJMGrmzJg0/Ebo0XpQ=="

    const/16 v1, 0x1f8

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V/SiBF7VnwJM="

    const-string v3, "b9oekQiPbNOUQ9lanw=="

    invoke-static {p0, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kus:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method public static vg(Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    .line 1825
    const-string p0, ""

    .line 1827
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->jw()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1828
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 1832
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/rz;->kgy()Lcom/bytedance/sdk/openadsdk/core/rz;

    move-result-object v0

    const-string v1, "settings_host_from_meta"

    invoke-virtual {v0, v1, p0}, Lcom/bytedance/sdk/openadsdk/core/rz;->kgy(Ljava/lang/String;Ljava/lang/String;)V

    .line 1833
    sput-object p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fpz:Ljava/lang/String;

    .line 1836
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object p0

    const/16 v0, 0x8

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kgy(IZ)V

    return-void
.end method

.method static synthetic ywg()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->gf:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public ac()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1699
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/bytedance/sdk/openadsdk/core/settings/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    const-string v3, "perf_con_drop2rt_skip_label_list"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public ahm(I)I
    .locals 0

    .line 1020
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 1021
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ahm:I

    return p1
.end method

.method public ahm(Ljava/lang/String;)I
    .locals 4

    .line 618
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->gm:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    const-string v3, "perf_con_applog_rate"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    const/16 v1, 0x64

    if-eqz v0, :cond_0

    .line 620
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_0

    .line 621
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gt v0, v1, :cond_0

    .line 622
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    return v1
.end method

.method public at(Ljava/lang/String;)I
    .locals 0

    .line 878
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 879
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->at:I

    return p1
.end method

.method public at()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 633
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->mv()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public ax()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1767
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/bytedance/sdk/openadsdk/core/settings/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    const-string v3, "privacy_fields_allowed"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public ay(Ljava/lang/String;)I
    .locals 0

    .line 1058
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 1059
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fpz:I

    return p1
.end method

.method public ay()Z
    .locals 3

    .line 687
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "bus_con_url_check"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    return v2

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public bgd()Z
    .locals 3

    .line 1657
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "perf_con_adlog_turn_off_retry_ad"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    return v2
.end method

.method public bmz()I
    .locals 3

    .line 723
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "max"

    const/16 v2, 0x32

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public cc()I
    .locals 3

    .line 1129
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "privacy_personalized_ad"

    const v2, 0x7fffffff

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v2, :cond_0

    return v0

    .line 1135
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->fpz()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v1, :cond_2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    return v1

    :cond_2
    return v2
.end method

.method public ct()I
    .locals 3

    .line 558
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "max_tpl_cnts"

    const/16 v2, 0x64

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public ct(Ljava/lang/String;)Z
    .locals 3

    .line 811
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 813
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ct:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq p1, v1, :cond_0

    return v2

    .line 818
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/sdk/component/utils/um;->rz(Landroid/content/Context;)I

    move-result p1

    if-eqz p1, :cond_1

    return v0

    :cond_1
    return v2

    .line 815
    :cond_2
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/bytedance/sdk/component/utils/um;->uq(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public dg(Ljava/lang/String;)I
    .locals 0

    .line 947
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 948
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ra:I

    return p1
.end method

.method public dg()Z
    .locals 3

    .line 652
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "support_gzip"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public dpp()Z
    .locals 3

    .line 1166
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "bus_con_sec_type"

    const v2, 0x7fffffff

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1167
    :goto_0
    const-string v1, "secSdk type: "

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    return v0
.end method

.method public dr()I
    .locals 3

    .line 1682
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "bus_con_auto_click_delay"

    const/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-gtz v0, :cond_0

    return v2

    :cond_0
    return v0
.end method

.method public dta()I
    .locals 3

    .line 994
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "ivrv_downward"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public ebs()Lorg/json/JSONObject;
    .locals 4

    .line 1647
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->lqi:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    const-string v3, "perf_con_thread_pool_config"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method public fi()V
    .locals 2

    .line 574
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;

    move-result-object v0

    const-string v1, "ab_test_param"

    invoke-interface {v0, v1}, Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;

    move-result-object v0

    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;->kgy()V

    return-void
.end method

.method public fi(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 853
    :cond_0
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 854
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->kus:I

    if-ne p1, v0, :cond_1

    return v0

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public fpp()Ljava/lang/String;
    .locals 3

    .line 675
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "bus_con_express_host"

    const-string v2, "https://lf-static.tiktokpangle-cdn-us.com/obj/ad-pattern-tx/"

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public fpp(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 5

    .line 1035
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "core_settings"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 1037
    :try_start_0
    invoke-static {v0}, Lcom/safedk/android/internal/partials/PangleNetworkBridge;->jsonObjectInit(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    .line 1038
    :try_start_1
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 1039
    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ikw:Lorg/json/JSONObject;

    .line 1040
    const-string v0, "ad_slot_setting"

    invoke-virtual {v2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v2

    :catch_0
    move-exception p1

    move-object v1, v2

    goto :goto_0

    :catch_1
    move-exception p1

    .line 1041
    :goto_0
    const-string v0, "XOs5tgyubPSFXsNUghaKO1TgApcJ"

    const/16 v2, 0x411

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V/SiBF7VnwJM="

    const-string v4, "b9oekQiPbNOUQ9lanw=="

    invoke-static {p1, v3, v4, v0, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1042
    const-string v0, "getCoreSettingJsonObj"

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "TTAD.SdkSettings"

    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method public fpz()F
    .locals 3

    .line 699
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    sget-object v1, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->rz:Ljava/lang/String;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;F)F

    move-result v0

    return v0
.end method

.method public fpz(Ljava/lang/String;)Z
    .locals 0

    .line 1078
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 1079
    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->vg:Z

    return p1
.end method

.method public ft()I
    .locals 3

    .line 707
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "loadedCallbackOpportunity"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;
    .locals 0

    .line 1095
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/rz;->kgy(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    return-object p1
.end method

.method public ftg()Ljava/lang/String;
    .locals 3

    .line 981
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "settings_url"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public fxy()Ljava/lang/String;
    .locals 3

    .line 1665
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "dual_event_url"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gbb()Ljava/lang/String;
    .locals 3

    .line 990
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "policy_url"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gc()J
    .locals 4

    .line 1325
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "last_req_time"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public gf(Ljava/lang/String;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 859
    :cond_0
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 860
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->kus:I

    return p1
.end method

.method public gf()Ljava/lang/String;
    .locals 3

    .line 610
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "ab_test_version"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gg()I
    .locals 3

    .line 1030
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "vbtt"

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public gm()Ljava/lang/String;
    .locals 3

    .line 683
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "bus_con_check_clz"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public gm(Ljava/lang/String;)Z
    .locals 0

    .line 1053
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 1054
    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->gm:Z

    return p1
.end method

.method public ib()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1786
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    .line 1788
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/bytedance/sdk/openadsdk/core/settings/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    .line 1786
    const-string v3, "token_adx_ids"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public idg()J
    .locals 4

    .line 1619
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "perf_con_adlog_expire_time"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public ikw()Lcom/bytedance/sdk/openadsdk/core/settings/noq;
    .locals 4

    .line 731
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    sget-object v1, Lcom/bytedance/sdk/openadsdk/core/settings/noq;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/noq;

    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/settings/nu$5;

    invoke-direct {v2, p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu$5;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)V

    const-string v3, "insert_js_config"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/core/settings/noq;

    return-object v0
.end method

.method public ioy(Ljava/lang/String;)I
    .locals 0

    .line 1063
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 1064
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->jpc:I

    return p1
.end method

.method public ioy()Z
    .locals 3

    .line 691
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    sget-object v1, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kgy:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public jc()Ljava/lang/String;
    .locals 3

    .line 1009
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "dc"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public jpc()I
    .locals 3

    .line 703
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "bus_con_slide_num"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public jpc(Ljava/lang/String;)Z
    .locals 1

    .line 1089
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 1090
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->vs:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public jvt()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1674
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/bytedance/sdk/openadsdk/core/settings/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    const-string v3, "dual_event_url_backup"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_1

    .line 1675
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    .line 1676
    :cond_1
    :goto_0
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public kgy(I)I
    .locals 0

    .line 1015
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 1016
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->bmz:I

    return p1
.end method

.method public kgy(Ljava/lang/String;)I
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 604
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->uq()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 605
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fpp:I

    return p1
.end method

.method public kgy()V
    .locals 5

    .line 427
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/rz;->ahm()V

    .line 428
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->uq()V

    .line 429
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->at:Lcom/bytedance/sdk/openadsdk/core/settings/kgy;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/kgy;->uq()V

    .line 431
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    .line 434
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getDataDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "shared_prefs"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 440
    new-instance v2, Ljava/io/File;

    const-string v3, "tt_sdk_settings.xml"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 441
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 442
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 443
    const-string v2, ".xml"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 445
    invoke-virtual {v0, v1}, Landroid/content/Context;->deleteSharedPreferences(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    .line 453
    const-string v1, "WOIolBGdZcujS9RViQ=="

    const/16 v2, 0x1c5

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V/SiBF7VnwJM="

    const-string v4, "b9oekQiPbNOUQ9lanw=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public kgy(IZ)V
    .locals 9

    .line 1351
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->kgy()Lcom/bytedance/sdk/openadsdk/core/ra/ahm;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/ra/ahm;->uq()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1354
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ct()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    if-eq p1, v1, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    if-eqz p2, :cond_5

    .line 1360
    iput-boolean v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->um:Z

    return-void

    .line 1365
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/ra;->ahm()Lcom/bytedance/sdk/openadsdk/core/ra;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/ra;->uq()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 1371
    :cond_2
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->um:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 1372
    iput-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->um:Z

    if-nez p2, :cond_3

    move p2, v1

    .line 1380
    :cond_3
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->gc()J

    move-result-wide v3

    .line 1381
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 1382
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->yx()J

    move-result-wide v7

    sub-long/2addr v5, v3

    if-nez p2, :cond_4

    cmp-long p2, v5, v7

    if-gez p2, :cond_4

    goto :goto_0

    .line 1392
    :cond_4
    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kus:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p2

    if-nez p2, :cond_6

    :cond_5
    :goto_0
    return-void

    .line 1400
    :cond_6
    new-instance p2, Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;

    const-string v0, "setting_req"

    invoke-direct {p2, p0, v0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu$6;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;Ljava/lang/String;I)V

    invoke-static {p2}, Lcom/bytedance/sdk/openadsdk/utils/mw;->rz(Ljava/lang/Runnable;)V

    .line 1417
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ahm()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->sx:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 1418
    const-string p2, "Xes5lguObMqPXtJuiBqTLU/6JJsErw=="

    const/16 v0, 0x58a

    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V/SiBF7VnwJM="

    const-string v2, "b9oekQiPbNOUQ9lanw=="

    invoke-static {p1, v1, v2, p2, v0}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1422
    const-string p2, "settings request error"

    const-string v0, "settings"

    invoke-static {p2, v0, p1}, Lcom/bytedance/sdk/openadsdk/ApmHelper;->reportCustomError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public kgy(J)V
    .locals 2

    .line 1329
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;

    move-result-object v0

    const-string v1, "last_req_time"

    invoke-interface {v0, v1, p1, p2}, Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;->kgy(Ljava/lang/String;J)Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;

    move-result-object p1

    invoke-interface {p1}, Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;->kgy()V

    return-void
.end method

.method public kgy(Lorg/json/JSONObject;Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;)V
    .locals 5

    if-eqz p1, :cond_2

    .line 578
    const-string v0, "dyn_draw_engine_url"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 580
    :cond_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    sget-object v2, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->gf:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 582
    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 584
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 585
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ahm()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/bytedance/sdk/openadsdk/core/settings/nu$4;

    invoke-direct {v2, p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu$4;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;Ljava/lang/String;)V

    const-wide/16 v3, 0x1388

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 597
    :cond_1
    invoke-interface {p2, v0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;->kgy(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;

    :cond_2
    :goto_0
    return-void
.end method

.method public kgy(Z)V
    .locals 3

    .line 1431
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kus:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1432
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->yjf()V

    if-eqz p1, :cond_4

    .line 1434
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 1435
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ax()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1436
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1437
    const-string v1, "fields_allowed"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1439
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->um()Ljava/lang/String;

    move-result-object v0

    .line 1440
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1441
    const-string v1, "key_transfer_host"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1443
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ahm;->ahm()Z

    move-result v0

    const-string v1, "key_ads_url_backup"

    if-eqz v0, :cond_3

    .line 1444
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/nu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->sa()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1445
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 1446
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1448
    :cond_2
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1451
    :cond_3
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1454
    :goto_0
    const-string v0, "target-idc"

    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->xxq()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1455
    invoke-static {p1}, Lcom/bytedance/sdk/openadsdk/core/nu/rz;->kgy(Ljava/util/Map;)V

    :cond_4
    return-void
.end method

.method public ko()Z
    .locals 1

    .line 1341
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kus:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public kus()I
    .locals 1

    .line 643
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->mv()Ljava/util/Set;

    .line 644
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->dg:I

    return v0
.end method

.method public kus(Ljava/lang/String;)I
    .locals 0

    .line 919
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 920
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->fi:I

    return p1
.end method

.method public lb()Ljava/lang/String;
    .locals 3

    .line 1002
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "dc"

    const-string v2, "TX"

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public lqi()I
    .locals 3

    .line 695
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    sget-object v1, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ahm:Ljava/lang/String;

    const/16 v2, 0x2710

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public lqi(Ljava/lang/String;)I
    .locals 0

    .line 1068
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 1069
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ft:I

    return p1
.end method

.method public mca()Ljava/lang/String;
    .locals 3

    .line 977
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "ads_url"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public mh()V
    .locals 3

    .line 1759
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->ahm()Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;

    move-result-object v0

    .line 1760
    const-string v1, "settings_url"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;->kgy(Ljava/lang/String;Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;

    .line 1761
    invoke-interface {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/ct$kgy;->kgy()V

    .line 1763
    invoke-static {v2}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vg(Ljava/lang/String;)V

    return-void
.end method

.method public muf()I
    .locals 3

    .line 754
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "fetch_tpl_second"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-gtz v0, :cond_0

    return v2

    :cond_0
    return v0
.end method

.method public mw()Z
    .locals 1

    .line 909
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    invoke-virtual {v0}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->rz()Z

    move-result v0

    return v0
.end method

.method public naw()Z
    .locals 3

    .line 1220
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "read_video_from_cache"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_0

    return v2

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public noq()Lorg/json/JSONObject;
    .locals 4

    .line 563
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const/4 v1, 0x0

    sget-object v2, Lcom/bytedance/sdk/openadsdk/core/settings/ct;->kgy:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    const-string v3, "digest"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method public noq(Ljava/lang/String;)Z
    .locals 1

    .line 839
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 840
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->yo:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public nu()I
    .locals 3

    .line 629
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "perf_con_drawable_code"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public nu(Ljava/lang/String;)I
    .locals 0

    .line 873
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 874
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->nu:I

    return p1
.end method

.method public owk()Z
    .locals 3

    .line 1771
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "token_enable"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    return v2
.end method

.method public oyj()Z
    .locals 3

    .line 1485
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bytedance/sdk/component/adexpress/uq/ahm;->kgy(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1490
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v2, "support_rtl"

    invoke-virtual {v0, v2, v1}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public pft()Z
    .locals 3

    .line 1176
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "privacy_debug_unlock"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    return v2

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public pxt()Z
    .locals 3

    .line 1160
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "perf_con_apm_native"

    const v2, 0x7fffffff

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public qdr()Z
    .locals 1

    .line 1212
    iget-boolean v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vs:Z

    return v0
.end method

.method public qi()Z
    .locals 3

    .line 1625
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "perf_con_is_new_net_thread"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    return v2
.end method

.method public qjb()Lcom/bytedance/sdk/openadsdk/uq/kgy/at;
    .locals 4

    .line 1690
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    sget-object v1, Lcom/bytedance/sdk/openadsdk/uq/kgy/at;->kgy:Lcom/bytedance/sdk/openadsdk/uq/kgy/at;

    iget-object v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->fi:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    const-string v3, "perf_con_track_url_strategy"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/bytedance/sdk/openadsdk/uq/kgy/at;

    return-object v0
.end method

.method public ra()I
    .locals 3

    .line 614
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "splash_video_load_strategy"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public ra(Ljava/lang/String;)I
    .locals 0

    if-nez p1, :cond_0

    const/16 p1, 0x1388

    return p1

    .line 868
    :cond_0
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 869
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->dg:I

    return p1
.end method

.method public rz(I)I
    .locals 0

    .line 1025
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 1026
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->gf:I

    return p1
.end method

.method public declared-synchronized rz()V
    .locals 7

    monitor-enter p0

    .line 523
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 524
    iget-boolean v2, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vs:Z

    const/4 v3, 0x1

    xor-int/lit8 v4, v2, 0x1

    .line 527
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->at:Lcom/bytedance/sdk/openadsdk/core/settings/kgy;

    iget-boolean v6, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vs:Z

    invoke-virtual {v5, v6}, Lcom/bytedance/sdk/openadsdk/core/settings/kgy;->kgy(Z)V

    .line 529
    iget-object v5, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    iget-boolean v6, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vs:Z

    invoke-virtual {v5, v6}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Z)V

    .line 531
    invoke-static {v4}, Lcom/bytedance/sdk/openadsdk/core/settings/rz;->kgy(Z)V

    .line 534
    iput-boolean v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->vs:Z

    .line 535
    const-string v3, "loadLocalData: finished, used"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "ms"

    filled-new-array {v3, v0, v1}, [Ljava/lang/Object;

    if-nez v2, :cond_0

    .line 540
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ahm()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/bytedance/sdk/openadsdk/core/settings/nu$3;

    invoke-direct {v1, p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu$3;-><init>(Lcom/bytedance/sdk/openadsdk/core/settings/nu;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 551
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public rz(Ljava/lang/String;)Z
    .locals 1

    .line 792
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 793
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->rz:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public sa()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1800
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/bytedance/sdk/openadsdk/core/settings/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    const-string v3, "ads_url_backup"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_1

    .line 1801
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    .line 1802
    :cond_1
    :goto_0
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public sm()Z
    .locals 4

    .line 1099
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "privacy_ad_enable"

    const v2, 0x7fffffff

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    if-nez v0, :cond_1

    return v2

    .line 1108
    :cond_1
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->fpz()I

    move-result v0

    if-eq v0, v1, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method public sx()I
    .locals 3

    .line 679
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "bus_con_behavior_count"

    const/16 v2, 0x12c

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public sx(Ljava/lang/String;)I
    .locals 0

    .line 1048
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 1049
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->sx:I

    return p1
.end method

.method public tp()Ljava/lang/String;
    .locals 3

    .line 998
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "dyn_draw_engine_url"

    sget-object v2, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->gf:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public twf()I
    .locals 1

    .line 638
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->mv()Ljava/util/Set;

    .line 639
    iget v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->xh:I

    return v0
.end method

.method public twf(Ljava/lang/String;)Z
    .locals 4

    .line 884
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 885
    iget-object p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ioy:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 888
    const-string v0, "U+87kDesZe6EWQ=="

    const/16 v1, 0x378

    const-string v2, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V/SiBF7VnwJM="

    const-string v3, "b9oekQiPbNOUQ9lanw=="

    invoke-static {p1, v2, v3, v0, v1}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public uf()Z
    .locals 3

    .line 715
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "landingpage_new_style"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public uf(Ljava/lang/String;)Z
    .locals 3

    .line 1775
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 1778
    :cond_0
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ib()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1779
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 1782
    :cond_1
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    return v1
.end method

.method public uh()[Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    .line 1287
    :try_start_0
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ra:Ljava/util/Set;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    if-nez v1, :cond_2

    .line 1289
    :cond_0
    new-instance v1, Lorg/json/JSONArray;

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v4, "gecko_hosts"

    invoke-virtual {v3, v4, v0}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1290
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-eqz v3, :cond_1

    move v3, v2

    .line 1291
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 1292
    iget-object v4, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ra:Ljava/util/Set;

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1295
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ra:Ljava/util/Set;

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ra:Ljava/util/Set;

    if-eqz v1, :cond_3

    .line 1296
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 1300
    :cond_2
    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ra:Ljava/util/Set;

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :cond_3
    :goto_1
    return-object v0

    :catchall_0
    move-exception v1

    .line 1301
    const-string v2, "XOs5sga/YsioRcRJnw=="

    const/16 v3, 0x515

    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V/SiBF7VnwJM="

    const-string v5, "b9oekQiPbNOUQ9lanw=="

    invoke-static {v1, v4, v5, v2, v3}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method

.method public um()Z
    .locals 3

    .line 660
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "bus_con_adshow_check_enable"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public um(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 969
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/bytedance/sdk/openadsdk/utils/DeviceUtils;->ra(Landroid/content/Context;)I

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 972
    :cond_1
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 973
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->twf:I

    if-ne p1, v0, :cond_2

    return v0

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public uq()Ljava/lang/String;
    .locals 3

    .line 554
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "aes_key"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public uq(Ljava/lang/String;)Z
    .locals 0

    .line 803
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 804
    iget-boolean p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->wy:Z

    return p1
.end method

.method public uxe()I
    .locals 3

    .line 744
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "fetch_tpl_timeout_ctrl"

    const/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-gtz v0, :cond_0

    return v2

    :cond_0
    return v0
.end method

.method public vf()Z
    .locals 8

    .line 1601
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->at:Lcom/bytedance/sdk/openadsdk/core/settings/kgy;

    const-string v1, "perf_con_apm"

    const/16 v2, 0x64

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/kgy;->kgy(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v3, 0x1

    if-ltz v0, :cond_3

    if-lt v0, v2, :cond_1

    goto :goto_0

    .line 1611
    :cond_1
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v4

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v4, v6

    double-to-int v2, v4

    if-le v0, v2, :cond_2

    return v3

    :cond_2
    return v1

    :cond_3
    :goto_0
    return v3
.end method

.method public vg()J
    .locals 4

    .line 719
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "duration"

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public vrj()V
    .locals 5

    .line 766
    invoke-direct {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->any()Ljava/lang/String;

    move-result-object v0

    .line 767
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 769
    const-string v1, "zh-Hant"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 770
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v0

    const-string v1, "zh"

    const-string v2, "tw"

    invoke-static {v0, v1, v2}, Lcom/bytedance/sdk/component/utils/at;->kgy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 772
    :cond_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/xh;->kgy()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lcom/bytedance/sdk/component/utils/at;->kgy(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 776
    :goto_0
    :try_start_0
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/common/TTAdDislikeToast;->onResourceUpdated()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 777
    const-string v1, "SOs5swyuasKsS9lamRCnLW/hH5AQs3zVg0//WIAB"

    const/16 v2, 0x309

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgIoUGsmjDk07cE48esi0V/SiBF7VnwJM="

    const-string v4, "b9oekQiPbNOUQ9lanw=="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 778
    const-string v1, "TTAD.SdkSettings"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/bytedance/sdk/component/utils/sx;->rz(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public vs()Z
    .locals 3

    .line 648
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "allow_blind_mode_request_ad"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public vs(Ljava/lang/String;)Z
    .locals 1

    .line 931
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->kus(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public vz()Z
    .locals 3

    .line 1755
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "bus_con_video_keep_screen_on"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_0

    return v2

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public wbb()I
    .locals 3

    .line 1703
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "perf_con_sync_gaid"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public wl()Ljava/lang/String;
    .locals 3

    .line 985
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "app_log_url"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public wy()Ljava/lang/String;
    .locals 3

    .line 711
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "ab_test_param"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public wy(Ljava/lang/String;)Z
    .locals 4

    .line 1183
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    sget-object v2, Lcom/bytedance/sdk/openadsdk/core/settings/ct;->ahm:Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;

    const-string v3, "privacy_fields_allowed"

    invoke-virtual {v0, v3, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/Object;Lcom/bytedance/sdk/openadsdk/core/settings/ct$ahm;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 1185
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1187
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/utils/ftg;->fpz()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq v0, v2, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    return v3

    .line 1193
    :cond_0
    const-string v0, "mcc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "mnc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    return v3

    :cond_2
    :goto_0
    return v1

    .line 1202
    :cond_3
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public xh()Z
    .locals 3

    .line 656
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "ad_revenue_enable"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public xh(Ljava/lang/String;)Z
    .locals 0

    .line 957
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->ay:I

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public xkh()I
    .locals 3

    .line 1237
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "perf_con_webview_cache_count_v3"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_0

    return v2

    :cond_0
    return v0
.end method

.method public xlt()Z
    .locals 3

    .line 1661
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "perf_con_adlog_turn_off_retry_stats"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    return v2
.end method

.method public xrn()Ljava/lang/String;
    .locals 3

    .line 1208
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "privacy_app_reg"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public xts()I
    .locals 3

    .line 1307
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "blank_detect_rate"

    const/16 v2, 0x1e

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public xxq()Ljava/lang/String;
    .locals 3

    .line 1808
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "target_region"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method yjf()V
    .locals 4

    .line 1334
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ahm()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->sx:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1336
    invoke-virtual {p0}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->yx()J

    move-result-wide v0

    .line 1337
    invoke-static {}, Lcom/bytedance/sdk/openadsdk/core/kus;->ahm()Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->sx:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public yo(Ljava/lang/String;)I
    .locals 0

    .line 847
    invoke-virtual {p0, p1}, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->ft(Ljava/lang/String;)Lcom/bytedance/sdk/openadsdk/core/settings/ahm;

    move-result-object p1

    .line 848
    iget p1, p1, Lcom/bytedance/sdk/openadsdk/core/settings/ahm;->um:I

    return p1
.end method

.method public yo()J
    .locals 4

    .line 567
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "data_time"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public yx()J
    .locals 6

    .line 1315
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "req_inter_min"

    const-wide/32 v2, 0x927c0

    invoke-virtual {v0, v1, v2, v3}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-ltz v4, :cond_1

    const-wide/32 v4, 0x5265c00

    cmp-long v4, v0, v4

    if-lez v4, :cond_0

    goto :goto_0

    :cond_0
    return-wide v0

    :cond_1
    :goto_0
    return-wide v2
.end method

.method public zjw()Z
    .locals 3

    .line 1216
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "global_rate"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;F)F

    move-result v0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public znm()I
    .locals 3

    .line 1229
    iget-object v0, p0, Lcom/bytedance/sdk/openadsdk/core/settings/nu;->twf:Lcom/bytedance/sdk/openadsdk/core/settings/fi;

    const-string v1, "perf_con_webview_cache_count"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/bytedance/sdk/openadsdk/core/settings/fi;->kgy(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_0

    return v2

    :cond_0
    return v0
.end method
