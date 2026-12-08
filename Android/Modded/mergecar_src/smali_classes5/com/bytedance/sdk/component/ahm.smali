.class public Lcom/bytedance/sdk/component/ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/bytedance/sdk/component/ahm$rz;,
        Lcom/bytedance/sdk/component/ahm$ahm;,
        Lcom/bytedance/sdk/component/ahm$kgy;
    }
.end annotation


# static fields
.field private static ahm:Z

.field private static at:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field protected static kgy:Lcom/bytedance/sdk/component/ahm$kgy;

.field private static twf:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/io/File;",
            "Lcom/bytedance/sdk/component/ahm;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private ct:Ljava/util/Properties;

.field private fi:J

.field private gf:J

.field private volatile noq:Z

.field private final nu:Ljava/io/File;

.field private final ra:Ljava/io/File;

.field private final rz:Ljava/lang/Object;

.field private final uq:Ljava/lang/Object;

.field private yo:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Ljava/io/File;)V
    .locals 2

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    .line 48
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/bytedance/sdk/component/ahm;->uq:Ljava/lang/Object;

    .line 49
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    iput-object v1, p0, Lcom/bytedance/sdk/component/ahm;->ct:Ljava/util/Properties;

    const/4 v1, 0x0

    .line 51
    iput-boolean v1, p0, Lcom/bytedance/sdk/component/ahm;->noq:Z

    .line 52
    iput v1, p0, Lcom/bytedance/sdk/component/ahm;->yo:I

    .line 116
    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    .line 117
    invoke-static {p1}, Lcom/bytedance/sdk/component/ahm;->kgy(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm;->nu:Ljava/io/File;

    .line 118
    monitor-enter v0

    .line 119
    :try_start_0
    iput-boolean v1, p0, Lcom/bytedance/sdk/component/ahm;->noq:Z

    .line 120
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 122
    sget-object p1, Lcom/bytedance/sdk/component/ahm;->kgy:Lcom/bytedance/sdk/component/ahm$kgy;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lcom/bytedance/sdk/component/ahm$kgy;->kgy()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 131
    :cond_0
    sget-object p1, Lcom/bytedance/sdk/component/ahm;->kgy:Lcom/bytedance/sdk/component/ahm$kgy;

    invoke-interface {p1}, Lcom/bytedance/sdk/component/ahm$kgy;->kgy()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/bytedance/sdk/component/ahm$2;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/component/ahm$2;-><init>(Lcom/bytedance/sdk/component/ahm;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 124
    :cond_1
    :goto_0
    new-instance p1, Lcom/bytedance/sdk/component/ahm$1;

    const-string v0, "TTPropHelper"

    invoke-direct {p1, p0, v0}, Lcom/bytedance/sdk/component/ahm$1;-><init>(Lcom/bytedance/sdk/component/ahm;Ljava/lang/String;)V

    .line 129
    invoke-virtual {p1}, Lcom/bytedance/sdk/component/ahm$1;->start()V

    return-void

    :catchall_0
    move-exception p1

    .line 120
    monitor-exit v0

    throw p1
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/component/ahm;)Ljava/lang/Object;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    return-object p0
.end method

.method private ahm(Lcom/bytedance/sdk/component/ahm$ahm;Z)V
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 536
    sget-boolean v0, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    if-eqz v0, :cond_0

    .line 537
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    goto :goto_0

    :cond_0
    const-wide/16 v5, 0x0

    .line 540
    :goto_0
    iget-object v0, v1, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    .line 542
    sget-boolean v7, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    if-eqz v7, :cond_1

    .line 543
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    move-wide v9, v7

    goto :goto_1

    :cond_1
    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    :goto_1
    if-eqz v0, :cond_8

    .line 554
    iget-wide v13, v1, Lcom/bytedance/sdk/component/ahm;->gf:J

    iget-wide v3, v2, Lcom/bytedance/sdk/component/ahm$ahm;->kgy:J

    cmp-long v0, v13, v3

    if-gez v0, :cond_4

    if-eqz p2, :cond_2

    const/4 v0, 0x1

    goto :goto_3

    .line 558
    :cond_2
    iget-object v3, v1, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    monitor-enter v3

    .line 561
    :try_start_0
    iget-wide v13, v1, Lcom/bytedance/sdk/component/ahm;->fi:J

    iget-wide v11, v2, Lcom/bytedance/sdk/component/ahm$ahm;->kgy:J

    cmp-long v0, v13, v11

    if-nez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    .line 564
    :goto_2
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0

    :cond_4
    const/4 v0, 0x0

    :goto_3
    if-nez v0, :cond_5

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 569
    invoke-virtual {v2, v3, v4}, Lcom/bytedance/sdk/component/ahm$ahm;->kgy(ZZ)V

    return-void

    .line 573
    :cond_5
    iget-object v0, v1, Lcom/bytedance/sdk/component/ahm;->nu:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    .line 575
    sget-boolean v3, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    if-eqz v3, :cond_6

    .line 576
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    :cond_6
    if-nez v0, :cond_7

    .line 580
    iget-object v0, v1, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    iget-object v3, v1, Lcom/bytedance/sdk/component/ahm;->nu:Ljava/io/File;

    invoke-virtual {v0, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 581
    const-string v0, "TTPropHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Couldn\'t rename file "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " to backup file "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/bytedance/sdk/component/ahm;->nu:Ljava/io/File;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    .line 583
    invoke-virtual {v2, v3, v3}, Lcom/bytedance/sdk/component/ahm$ahm;->kgy(ZZ)V

    return-void

    .line 587
    :cond_7
    iget-object v0, v1, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 596
    :cond_8
    :try_start_1
    iget-object v3, v1, Lcom/bytedance/sdk/component/ahm;->uq:Ljava/lang/Object;

    monitor-enter v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    const/4 v11, 0x0

    const/16 v12, 0x267

    .line 599
    :try_start_2
    iget-object v0, v1, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-static {v0}, Lcom/safedk/android/internal/partials/PangleFilesBridge;->fileOutputStreamCtor(Ljava/io/File;)Ljava/io/FileOutputStream;

    move-result-object v13
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 600
    :try_start_3
    sget-boolean v0, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    if-eqz v0, :cond_9

    .line 601
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_4

    :cond_9
    const-wide/16 v16, 0x0

    .line 603
    :goto_4
    :try_start_4
    iget-object v0, v2, Lcom/bytedance/sdk/component/ahm$ahm;->ahm:Ljava/util/Properties;

    invoke-virtual {v0, v13, v11}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 604
    sget-boolean v0, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    if-eqz v0, :cond_a

    .line 605
    const-string v0, "TTPropHelper"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v14, "save: "

    invoke-direct {v11, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v14, v2, Lcom/bytedance/sdk/component/ahm$ahm;->ahm:Ljava/util/Properties;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    const-string v0, "TTPropHelper"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v14, "saveToLocal: save to"

    invoke-direct {v11, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v14, v1, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v14}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, "success"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 614
    :cond_a
    :try_start_5
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    .line 615
    :try_start_6
    const-string v11, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v13, "b9odhwysQcKMWtJP"

    const-string v14, "TPwkgQaIZuGJRtI="

    invoke-static {v0, v11, v13, v14, v12}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 616
    const-string v11, "TTPropHelper"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_7

    :catch_0
    move-exception v0

    move-object v11, v13

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object v4, v0

    move-object v11, v13

    goto/16 :goto_a

    :catch_1
    move-exception v0

    move-object v11, v13

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object v4, v0

    goto/16 :goto_a

    :catch_2
    move-exception v0

    :goto_5
    const-wide/16 v16, 0x0

    .line 608
    :goto_6
    :try_start_7
    const-string v13, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v14, "b9odhwysQcKMWtJP"

    const-string v4, "TPwkgQaIZuGJRtI="

    const/16 v15, 0x260

    invoke-static {v0, v13, v14, v4, v15}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 609
    const-string v4, "TTPropHelper"

    const-string v13, "saveToLocal: "

    invoke-static {v4, v13, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v4, 0x0

    .line 610
    invoke-virtual {v2, v4, v4}, Lcom/bytedance/sdk/component/ahm$ahm;->kgy(ZZ)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    if-eqz v11, :cond_b

    .line 614
    :try_start_8
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception v0

    .line 615
    :try_start_9
    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v11, "b9odhwysQcKMWtJP"

    const-string v13, "TPwkgQaIZuGJRtI="

    invoke-static {v0, v4, v11, v13, v12}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 616
    const-string v4, "TTPropHelper"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 620
    :cond_b
    :goto_7
    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 622
    :try_start_a
    sget-boolean v0, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    if-eqz v0, :cond_c

    .line 623
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    goto :goto_8

    :cond_c
    const-wide/16 v3, 0x0

    .line 627
    :goto_8
    iget-object v0, v1, Lcom/bytedance/sdk/component/ahm;->nu:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 629
    sget-boolean v0, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    if-eqz v0, :cond_d

    .line 630
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    move-wide/from16 v18, v11

    goto :goto_9

    :cond_d
    const-wide/16 v18, 0x0

    .line 633
    :goto_9
    iget-wide v11, v2, Lcom/bytedance/sdk/component/ahm$ahm;->kgy:J

    iput-wide v11, v1, Lcom/bytedance/sdk/component/ahm;->gf:J

    const/4 v11, 0x1

    .line 635
    invoke-virtual {v2, v11, v11}, Lcom/bytedance/sdk/component/ahm$ahm;->kgy(ZZ)V

    .line 637
    sget-boolean v0, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    if-eqz v0, :cond_e

    .line 638
    const-string v0, "TTPropHelper"

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "write: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-long/2addr v7, v5

    invoke-virtual {v11, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sub-long/2addr v9, v5

    invoke-virtual {v7, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sub-long v8, v16, v5

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sub-long/2addr v3, v5

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sub-long v4, v18, v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    :cond_e
    return-void

    :goto_a
    if-eqz v11, :cond_f

    .line 614
    :try_start_b
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_b

    :catchall_5
    move-exception v0

    .line 615
    :try_start_c
    const-string v5, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v6, "b9odhwysQcKMWtJP"

    const-string v7, "TPwkgQaIZuGJRtI="

    invoke-static {v0, v5, v6, v7, v12}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 616
    const-string v5, "TTPropHelper"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 617
    :cond_f
    :goto_b
    throw v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :catchall_6
    move-exception v0

    .line 620
    :try_start_d
    monitor-exit v3

    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    :catchall_7
    move-exception v0

    .line 646
    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v4, "b9odhwysQcKMWtJP"

    const-string v5, "TPwkgQaIZuGJRtI="

    const/16 v6, 0x286

    invoke-static {v0, v3, v4, v5, v6}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 647
    const-string v3, "TTPropHelper"

    const-string v4, "writeToFile: Got exception:"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 651
    iget-object v0, v1, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 652
    iget-object v0, v1, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_10

    .line 653
    const-string v0, "TTPropHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Couldn\'t clean up partially-written file "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    const/4 v3, 0x0

    .line 656
    invoke-virtual {v2, v3, v3}, Lcom/bytedance/sdk/component/ahm$ahm;->kgy(ZZ)V

    return-void
.end method

.method static synthetic ahm(Lcom/bytedance/sdk/component/ahm;Lcom/bytedance/sdk/component/ahm$ahm;Z)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/component/ahm;->ahm(Lcom/bytedance/sdk/component/ahm$ahm;Z)V

    return-void
.end method

.method static synthetic ct(Lcom/bytedance/sdk/component/ahm;)I
    .locals 2

    .line 44
    iget v0, p0, Lcom/bytedance/sdk/component/ahm;->yo:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/bytedance/sdk/component/ahm;->yo:I

    return v0
.end method

.method static synthetic fi(Lcom/bytedance/sdk/component/ahm;)Ljava/lang/Object;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/bytedance/sdk/component/ahm;->uq:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic gf(Lcom/bytedance/sdk/component/ahm;)I
    .locals 2

    .line 44
    iget v0, p0, Lcom/bytedance/sdk/component/ahm;->yo:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/bytedance/sdk/component/ahm;->yo:I

    return v0
.end method

.method public static kgy(Landroid/content/Context;Ljava/lang/String;)Lcom/bytedance/sdk/component/ahm;
    .locals 2

    .line 86
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    const-string p1, "tt_prop"

    .line 91
    :cond_0
    const-class v0, Lcom/bytedance/sdk/component/ahm;

    monitor-enter v0

    .line 92
    :try_start_0
    sget-object v1, Lcom/bytedance/sdk/component/ahm;->at:Landroid/util/ArrayMap;

    if-nez v1, :cond_1

    .line 93
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    sput-object v1, Lcom/bytedance/sdk/component/ahm;->at:Landroid/util/ArrayMap;

    .line 95
    :cond_1
    sget-object v1, Lcom/bytedance/sdk/component/ahm;->at:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    if-nez v1, :cond_2

    .line 97
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 98
    sget-object p0, Lcom/bytedance/sdk/component/ahm;->at:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    :cond_2
    sget-object p0, Lcom/bytedance/sdk/component/ahm;->twf:Landroid/util/ArrayMap;

    if-nez p0, :cond_3

    .line 102
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    sput-object p0, Lcom/bytedance/sdk/component/ahm;->twf:Landroid/util/ArrayMap;

    .line 104
    :cond_3
    sget-object p0, Lcom/bytedance/sdk/component/ahm;->twf:Landroid/util/ArrayMap;

    invoke-virtual {p0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/bytedance/sdk/component/ahm;

    if-nez p0, :cond_4

    .line 106
    new-instance p0, Lcom/bytedance/sdk/component/ahm;

    invoke-direct {p0, v1}, Lcom/bytedance/sdk/component/ahm;-><init>(Ljava/io/File;)V

    .line 107
    sget-object p1, Lcom/bytedance/sdk/component/ahm;->twf:Landroid/util/ArrayMap;

    invoke-virtual {p1, v1, p0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 110
    :cond_4
    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/ahm;)Ljava/io/File;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    return-object p0
.end method

.method static kgy(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 142
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ".bak"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/ahm;Ljava/util/Properties;)Ljava/util/Properties;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm;->ct:Ljava/util/Properties;

    return-object p1
.end method

.method private kgy(Lcom/bytedance/sdk/component/ahm$ahm;Z)V
    .locals 3

    .line 494
    new-instance v0, Lcom/bytedance/sdk/component/ahm$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/bytedance/sdk/component/ahm$3;-><init>(Lcom/bytedance/sdk/component/ahm;Lcom/bytedance/sdk/component/ahm$ahm;Z)V

    const/4 p1, 0x1

    if-eqz p2, :cond_1

    .line 514
    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    monitor-enter v1

    .line 515
    :try_start_0
    iget v2, p0, Lcom/bytedance/sdk/component/ahm;->yo:I

    if-ne v2, p1, :cond_0

    move v2, p1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 516
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    .line 518
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :catchall_0
    move-exception p1

    .line 516
    monitor-exit v1

    throw p1

    :cond_1
    xor-int/2addr p1, p2

    .line 523
    invoke-static {v0, p1}, Lcom/bytedance/sdk/component/rz;->kgy(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/component/ahm$kgy;)V
    .locals 0

    .line 76
    sput-object p0, Lcom/bytedance/sdk/component/ahm;->kgy:Lcom/bytedance/sdk/component/ahm$kgy;

    return-void
.end method

.method static synthetic kgy(Lcom/bytedance/sdk/component/ahm;Lcom/bytedance/sdk/component/ahm$ahm;Z)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/bytedance/sdk/component/ahm;->kgy(Lcom/bytedance/sdk/component/ahm$ahm;Z)V

    return-void
.end method

.method static synthetic noq(Lcom/bytedance/sdk/component/ahm;)J
    .locals 4

    .line 44
    iget-wide v0, p0, Lcom/bytedance/sdk/component/ahm;->fi:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/bytedance/sdk/component/ahm;->fi:J

    return-wide v0
.end method

.method static synthetic rz(Lcom/bytedance/sdk/component/ahm;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/bytedance/sdk/component/ahm;->yo:I

    return p0
.end method

.method static synthetic rz()Z
    .locals 1

    .line 44
    sget-boolean v0, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    return v0
.end method

.method static synthetic uq(Lcom/bytedance/sdk/component/ahm;)Ljava/util/Properties;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/bytedance/sdk/component/ahm;->ct:Ljava/util/Properties;

    return-object p0
.end method

.method private uq()V
    .locals 5

    .line 193
    :goto_0
    iget-boolean v0, p0, Lcom/bytedance/sdk/component/ahm;->noq:Z

    if-nez v0, :cond_0

    .line 195
    :try_start_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 196
    const-string v1, "WvksnBeQZsaET9NxgxKrLV8="

    const/16 v2, 0xc4

    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v4, "b9odhwysQcKMWtJP"

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic yo(Lcom/bytedance/sdk/component/ahm;)J
    .locals 2

    .line 44
    iget-wide v0, p0, Lcom/bytedance/sdk/component/ahm;->fi:J

    return-wide v0
.end method


# virtual methods
.method public ahm()Lcom/bytedance/sdk/component/ahm$rz;
    .locals 1

    .line 292
    new-instance v0, Lcom/bytedance/sdk/component/ahm$rz;

    invoke-direct {v0, p0}, Lcom/bytedance/sdk/component/ahm$rz;-><init>(Lcom/bytedance/sdk/component/ahm;)V

    return-object v0
.end method

.method public kgy(Ljava/lang/String;I)I
    .locals 5

    .line 213
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 216
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    monitor-enter v0

    .line 218
    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/sdk/component/ahm;->uq()V

    .line 219
    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm;->ct:Ljava/util/Properties;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 220
    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v2, "b9odhwysQcKMWtJP"

    const-string v3, "XOs5vA2o"

    const/16 v4, 0xdc

    invoke-static {p1, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 221
    const-string v1, "TTPropHelper"

    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    return p2

    .line 224
    :goto_1
    monitor-exit v0

    throw p1
.end method

.method public kgy(Ljava/lang/String;J)J
    .locals 5

    .line 229
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 232
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    monitor-enter v0

    .line 234
    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/sdk/component/ahm;->uq()V

    .line 235
    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm;->ct:Ljava/util/Properties;

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    monitor-exit v0

    return-wide p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 236
    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v2, "b9odhwysQcKMWtJP"

    const-string v3, "XOs5uQyybg=="

    const/16 v4, 0xec

    invoke-static {p1, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 237
    const-string v1, "TTPropHelper"

    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    return-wide p2

    .line 240
    :goto_1
    monitor-exit v0

    throw p1
.end method

.method public kgy(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 202
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p2

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    monitor-enter v0

    .line 206
    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/sdk/component/ahm;->uq()V

    .line 207
    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm;->ct:Ljava/util/Properties;

    invoke-virtual {v1, p1, p2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 208
    monitor-exit v0

    throw p1
.end method

.method public kgy()V
    .locals 9

    .line 146
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    monitor-enter v0

    .line 147
    :try_start_0
    iget-boolean v1, p0, Lcom/bytedance/sdk/component/ahm;->noq:Z

    if-eqz v1, :cond_1

    .line 148
    sget-boolean v1, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    if-eqz v1, :cond_0

    .line 149
    const-string v1, "TTPropHelper"

    const-string v2, "reload: already loaded, ignore"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    :cond_0
    monitor-exit v0

    return-void

    .line 153
    :cond_1
    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm;->nu:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 154
    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 155
    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm;->nu:Ljava/io/File;

    iget-object v2, p0, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 157
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 158
    sget-boolean v0, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    if-eqz v0, :cond_3

    .line 159
    const-string v0, "TTPropHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "reload: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", exist? "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    :cond_3
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    .line 163
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    const/16 v2, 0xb1

    .line 166
    :try_start_1
    new-instance v3, Ljava/io/FileInputStream;

    iget-object v4, p0, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 167
    :try_start_2
    invoke-virtual {v0, v3}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 168
    sget-boolean v1, Lcom/bytedance/sdk/component/ahm;->ahm:Z

    if-eqz v1, :cond_4

    .line 169
    const-string v1, "TTPropHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "reload: find "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/Properties;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ,items from "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/bytedance/sdk/component/ahm;->ra:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 176
    :cond_4
    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 177
    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v4, "b9odhwysQcKMWtJP"

    const-string v5, "V+EskSWuZsqkQ8RW"

    invoke-static {v1, v3, v4, v5, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 178
    const-string v2, "TTPropHelper"

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :catchall_1
    move-exception v1

    goto :goto_0

    :catchall_2
    move-exception v3

    move-object v8, v3

    move-object v3, v1

    move-object v1, v8

    .line 171
    :goto_0
    :try_start_4
    const-string v4, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v5, "b9odhwysQcKMWtJP"

    const-string v6, "V+EskSWuZsqkQ8RW"

    const/16 v7, 0xab

    invoke-static {v1, v4, v5, v6, v7}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 172
    const-string v4, "TTPropHelper"

    const-string v5, "reload: "

    invoke-static {v4, v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v3, :cond_5

    .line 176
    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_5
    :goto_1
    move-object v1, v0

    goto :goto_3

    :catchall_3
    move-exception v0

    if-eqz v3, :cond_6

    :try_start_6
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_2

    :catchall_4
    move-exception v1

    .line 177
    const-string v3, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v4, "b9odhwysQcKMWtJP"

    const-string v5, "V+EskSWuZsqkQ8RW"

    invoke-static {v1, v3, v4, v5, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 178
    const-string v2, "TTPropHelper"

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    :cond_6
    :goto_2
    throw v0

    .line 183
    :cond_7
    :goto_3
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    monitor-enter v0

    if-eqz v1, :cond_8

    .line 184
    :try_start_7
    invoke-virtual {v1}, Ljava/util/Properties;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    .line 185
    iput-object v1, p0, Lcom/bytedance/sdk/component/ahm;->ct:Ljava/util/Properties;

    :cond_8
    const/4 v1, 0x1

    .line 187
    iput-boolean v1, p0, Lcom/bytedance/sdk/component/ahm;->noq:Z

    .line 188
    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 189
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    return-void

    :catchall_5
    move-exception v1

    monitor-exit v0

    throw v1

    :catchall_6
    move-exception v1

    .line 157
    monitor-exit v0

    throw v1
.end method

.method public kgy(Ljava/lang/String;Z)Z
    .locals 5

    .line 260
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 263
    :cond_0
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm;->rz:Ljava/lang/Object;

    monitor-enter v0

    .line 265
    :try_start_0
    invoke-direct {p0}, Lcom/bytedance/sdk/component/ahm;->uq()V

    .line 266
    iget-object v1, p0, Lcom/bytedance/sdk/component/ahm;->ct:Ljava/util/Properties;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 267
    const-string v1, "WOEg2wGlfcKES9leiV+zLFCgLpoOrGbJhUTD"

    const-string v2, "b9odhwysQcKMWtJP"

    const-string v3, "XOs5twyzZcKBRA=="

    const/16 v4, 0x10b

    invoke-static {p1, v1, v2, v3, v4}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 268
    const-string v1, "TTPropHelper"

    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    return p2

    .line 271
    :goto_1
    monitor-exit v0

    throw p1
.end method
