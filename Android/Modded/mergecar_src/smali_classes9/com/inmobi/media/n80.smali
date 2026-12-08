.class public abstract Lcom/inmobi/media/n80;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# static fields
.field public static final a:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static final b:Ljava/util/concurrent/atomic/AtomicLong;

.field public static c:B

.field public static d:Z

.field public static final e:Ljava/util/ArrayList;

.field public static f:B

.field public static volatile g:Lcom/inmobi/media/f30;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/inmobi/media/n80;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 8
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v2, -0x1

    invoke-direct {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lcom/inmobi/media/n80;->b:Ljava/util/concurrent/atomic/AtomicLong;

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/inmobi/media/n80;->e:Ljava/util/ArrayList;

    .line 42
    new-instance v0, Lcom/inmobi/media/f30;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lcom/inmobi/media/f30;-><init>(Ljava/lang/String;Z)V

    sput-object v0, Lcom/inmobi/media/n80;->g:Lcom/inmobi/media/f30;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/inmobi/media/m80;
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 170
    :try_start_0
    invoke-static {p0}, Lcom/inmobi/media/r80;->a(Landroid/content/Context;)Z

    move-result v2

    .line 171
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 172
    sget-object v4, Lcom/inmobi/media/lp;->b:Ljava/util/concurrent/ConcurrentHashMap;

    const-string v4, "sdk_pre_init_config"

    invoke-static {v4}, Lcom/inmobi/media/kp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 173
    invoke-virtual {v3, v4, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 174
    const-string v4, "enabled"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 175
    invoke-static {p0}, Lcom/inmobi/media/r80;->b(Landroid/content/Context;)Z

    move-result v4

    .line 176
    sget-object v5, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    .line 177
    const-string v5, "coppa_store"

    invoke-static {p0, v5}, Lcom/inmobi/media/kp;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/inmobi/media/lp;

    move-result-object p0

    .line 178
    const-string v5, "im_accid"

    .line 179
    iget-object p0, p0, Lcom/inmobi/media/lp;->a:Landroid/content/SharedPreferences;

    invoke-interface {p0, v5, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 180
    invoke-static {p0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 182
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v1

    :goto_0
    if-eqz v2, :cond_1

    const/16 v3, 0x977

    .line 184
    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    goto :goto_1

    :cond_1
    if-nez v3, :cond_2

    const/16 v3, 0x978

    .line 185
    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    goto :goto_1

    :cond_2
    if-nez p0, :cond_3

    const/16 v3, 0x974

    .line 186
    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    goto :goto_1

    :cond_3
    move-object v3, v1

    .line 189
    :goto_1
    new-instance v5, Lcom/inmobi/media/m80;

    invoke-direct {v5, p0, v2, v4, v3}, Lcom/inmobi/media/m80;-><init>(Ljava/lang/String;ZZLjava/lang/Short;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v5

    :catch_0
    move-exception p0

    .line 196
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Provider full init failed to read settings: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 197
    new-instance p0, Lcom/inmobi/media/m80;

    const/16 v2, 0x976

    .line 201
    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    .line 202
    invoke-direct {p0, v1, v0, v0, v2}, Lcom/inmobi/media/m80;-><init>(Ljava/lang/String;ZZLjava/lang/Short;)V

    return-object p0
.end method

.method public static a()Ljava/lang/Long;
    .locals 4

    .line 1
    sget-object v0, Lcom/inmobi/media/n80;->b:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    .line 2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Provider ts from PUB INIT="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 6
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public static a(Landroid/content/Context;JJLcom/inmobi/media/m80;Lkotlin/jvm/functions/Function1;)V
    .locals 6

    .line 7
    sget-boolean v0, Lcom/inmobi/media/n80;->d:Z

    const/4 v1, 0x1

    if-nez v0, :cond_2

    .line 11
    sget-byte p0, Lcom/inmobi/media/n80;->c:B

    if-ne p0, v1, :cond_0

    .line 12
    const-string p0, "PROVIDER"

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    if-ne p0, p1, :cond_1

    .line 13
    const-string p0, "PUBLISHER"

    goto :goto_0

    .line 14
    :cond_1
    const-string p0, "NONE"

    .line 15
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Provider settings read ignored; activeSource="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void

    .line 16
    :cond_2
    iget-object v0, p5, Lcom/inmobi/media/m80;->d:Ljava/lang/Short;

    .line 17
    invoke-static {p3, p4, v0}, Lcom/inmobi/media/o80;->a(JLjava/lang/Short;)V

    .line 18
    iget-object v0, p5, Lcom/inmobi/media/m80;->d:Ljava/lang/Short;

    const-string v2, "PreInitCompleted"

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 19
    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result v0

    const/16 v4, 0x978

    if-ne v0, v4, :cond_3

    .line 20
    iget-object p1, p5, Lcom/inmobi/media/m80;->d:Ljava/lang/Short;

    .line 21
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 22
    invoke-static {p0, v2, p2, p1}, Lcom/inmobi/media/un;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Short;)V

    .line 23
    sput-boolean v3, Lcom/inmobi/media/n80;->d:Z

    return-void

    .line 24
    :cond_3
    iget-boolean v0, p5, Lcom/inmobi/media/m80;->c:Z

    if-eqz v0, :cond_5

    .line 25
    sget-object v0, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    const-wide/16 v4, 0x0

    cmp-long v0, p1, v4

    if-gtz v0, :cond_4

    goto :goto_1

    .line 26
    :cond_4
    sget-object v0, Lcom/inmobi/media/k80;->f:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, v4, v5, p1, p2}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    .line 27
    :cond_5
    :goto_1
    sget-object p1, Lcom/inmobi/media/k80;->a:Lkotlin/text/Regex;

    .line 28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 147
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Lcom/inmobi/media/k80;->b:Landroid/content/Context;

    .line 148
    invoke-static {}, Lcom/inmobi/media/k80;->c()Z

    move-result p1

    if-nez p1, :cond_9

    .line 149
    sget p1, Lcom/inmobi/media/k80;->k:I

    if-ne p1, v1, :cond_6

    goto :goto_2

    .line 150
    :cond_6
    iget-object p1, p5, Lcom/inmobi/media/m80;->d:Ljava/lang/Short;

    if-eqz p1, :cond_7

    .line 151
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 152
    invoke-static {p0, v2, p2, p1}, Lcom/inmobi/media/un;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Short;)V

    .line 153
    sput-boolean v3, Lcom/inmobi/media/n80;->d:Z

    return-void

    .line 154
    :cond_7
    iget-object p1, p5, Lcom/inmobi/media/m80;->a:Ljava/lang/String;

    if-nez p1, :cond_8

    const/16 p1, 0x974

    .line 155
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    .line 156
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 157
    invoke-static {p0, v2, p2, p1}, Lcom/inmobi/media/un;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Short;)V

    .line 158
    sput-boolean v3, Lcom/inmobi/media/n80;->d:Z

    return-void

    .line 161
    :cond_8
    sput-boolean v3, Lcom/inmobi/media/n80;->d:Z

    .line 162
    sput-byte v1, Lcom/inmobi/media/n80;->c:B

    .line 163
    sget-object p0, Lcom/inmobi/media/n80;->b:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p2

    invoke-virtual {p0, p2, p3}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 164
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide p2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p4, "Provider ts="

    invoke-direct {p0, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 165
    invoke-interface {p6, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_9
    :goto_2
    const/16 p1, 0x975

    .line 166
    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    .line 167
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 168
    invoke-static {p0, v2, p2, p1}, Lcom/inmobi/media/un;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Short;)V

    .line 169
    sput-boolean v3, Lcom/inmobi/media/n80;->d:Z

    return-void
.end method

.method public static a(Landroid/content/Context;JJLkotlin/jvm/functions/Function1;)Z
    .locals 9

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 203
    sget-byte v0, Lcom/inmobi/media/n80;->c:B

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 204
    invoke-static {}, Lcom/inmobi/media/k80;->c()Z

    move-result v0

    if-nez v0, :cond_1

    .line 205
    sget v0, Lcom/inmobi/media/k80;->k:I

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 206
    :cond_0
    sput-boolean v1, Lcom/inmobi/media/n80;->d:Z

    .line 207
    new-instance v2, Lcom/inmobi/media/n80$$ExternalSyntheticLambda1;

    move-object v3, p0

    move-wide v6, p1

    move-wide v4, p3

    move-object v8, p5

    invoke-direct/range {v2 .. v8}, Lcom/inmobi/media/n80$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;JJLkotlin/jvm/functions/Function1;)V

    .line 365
    sget-object p0, Lcom/inmobi/media/k80;->i:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return v1

    :cond_1
    :goto_0
    move-object v3, p0

    move-wide v4, p3

    .line 366
    sget-byte p0, Lcom/inmobi/media/n80;->c:B

    if-ne p0, v1, :cond_2

    .line 367
    const-string p0, "PROVIDER"

    goto :goto_1

    :cond_2
    const/4 p1, 0x2

    if-ne p0, p1, :cond_3

    .line 368
    const-string p0, "PUBLISHER"

    goto :goto_1

    .line 369
    :cond_3
    const-string p0, "NONE"

    .line 370
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Provider full init skipped; reason=sdk_init_active activeSource="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 374
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    sub-long/2addr p0, v4

    const/16 p2, 0x975

    .line 375
    invoke-static {p2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p2

    .line 376
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    .line 377
    const-string p1, "PreInitCompleted"

    invoke-static {v3, p1, p0, p2}, Lcom/inmobi/media/un;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Short;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static final b(Landroid/content/Context;JJLcom/inmobi/media/m80;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    .line 11
    invoke-static/range {p0 .. p6}, Lcom/inmobi/media/n80;->a(Landroid/content/Context;JJLcom/inmobi/media/m80;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static final b(Landroid/content/Context;JJLkotlin/jvm/functions/Function1;)V
    .locals 8

    .line 1
    invoke-static {p0}, Lcom/inmobi/media/n80;->a(Landroid/content/Context;)Lcom/inmobi/media/m80;

    move-result-object v6

    .line 2
    new-instance v0, Lcom/inmobi/media/f30;

    .line 3
    iget-object v1, v6, Lcom/inmobi/media/m80;->a:Ljava/lang/String;

    .line 4
    iget-boolean v2, v6, Lcom/inmobi/media/m80;->b:Z

    .line 5
    invoke-direct {v0, v1, v2}, Lcom/inmobi/media/f30;-><init>(Ljava/lang/String;Z)V

    sput-object v0, Lcom/inmobi/media/n80;->g:Lcom/inmobi/media/f30;

    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long v4, v0, p1

    .line 10
    new-instance v0, Lcom/inmobi/media/n80$$ExternalSyntheticLambda0;

    move-object v1, p0

    move-wide v2, p3

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/inmobi/media/n80$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;JJLcom/inmobi/media/m80;Lkotlin/jvm/functions/Function1;)V

    invoke-static {v0}, Lcom/inmobi/media/wd0;->a(Ljava/lang/Runnable;)V

    return-void
.end method
