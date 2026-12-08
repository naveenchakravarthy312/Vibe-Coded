.class public Lcom/safedk/android/a/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final a:Ljava/lang/String; = "ConfigDownload"

.field private static final b:I = 0x2

.field private static final c:[I


# instance fields
.field private d:Lcom/safedk/android/a/e;

.field private final e:Ljava/lang/String;

.field private final f:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/safedk/android/a/b;->c:[I

    return-void

    nop

    :array_0
    .array-data 4
        0xea60
        0x493e0
    .end array-data
.end method

.method public constructor <init>(Lcom/safedk/android/a/e;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lcom/safedk/android/a/e;

    invoke-direct {v0}, Lcom/safedk/android/a/e;-><init>()V

    iput-object v0, p0, Lcom/safedk/android/a/b;->d:Lcom/safedk/android/a/e;

    .line 33
    iput-object p1, p0, Lcom/safedk/android/a/b;->d:Lcom/safedk/android/a/e;

    .line 34
    iput-object p2, p0, Lcom/safedk/android/a/b;->e:Ljava/lang/String;

    .line 35
    iput-object p3, p0, Lcom/safedk/android/a/b;->f:Ljava/lang/String;

    .line 36
    return-void
.end method

.method private a(I)I
    .locals 1

    .line 182
    sget-object v0, Lcom/safedk/android/a/b;->c:[I

    aget p1, v0, p1

    return p1
.end method

.method private a(Lcom/safedk/android/a/f;)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/net/HttpRetryException;
        }
    .end annotation

    .line 129
    nop

    .line 130
    invoke-virtual {p1}, Lcom/safedk/android/a/f;->b()I

    move-result v0

    .line 131
    const-string v1, "ConfigDownload"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "response code = "

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-static {v1, v3}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 133
    const/4 v1, 0x0

    const/16 v3, 0x12c

    if-ge v0, v3, :cond_1

    .line 137
    :try_start_0
    invoke-virtual {p1}, Lcom/safedk/android/a/f;->e()Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 138
    :try_start_1
    invoke-direct {p0, v3}, Lcom/safedk/android/a/b;->a(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 139
    const-string v4, "ConfigDownload"

    new-array v7, v2, [Ljava/lang/Object;

    const-string v8, "response = "

    aput-object v8, v7, v5

    aput-object v1, v7, v6

    invoke-static {v4, v7}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 140
    iget-object v4, p0, Lcom/safedk/android/a/b;->d:Lcom/safedk/android/a/e;

    invoke-direct {p0, p1}, Lcom/safedk/android/a/b;->b(Lcom/safedk/android/a/f;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, v1, p1}, Lcom/safedk/android/a/e;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 154
    if-eqz v3, :cond_2

    .line 156
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    goto :goto_4

    .line 154
    :catchall_0
    move-exception p1

    move-object v1, v3

    goto :goto_3

    .line 147
    :catch_0
    move-exception p1

    move-object v1, v3

    goto :goto_0

    .line 142
    :catch_1
    move-exception p1

    move-object v1, v3

    goto :goto_1

    .line 154
    :catchall_1
    move-exception p1

    goto :goto_3

    .line 147
    :catch_2
    move-exception p1

    .line 149
    :goto_0
    :try_start_2
    const-string v3, "ConfigDownload"

    new-array v2, v2, [Ljava/lang/Object;

    const-string v4, "Caught exception"

    aput-object v4, v2, v5

    aput-object p1, v2, v6

    invoke-static {v3, v2}, Lcom/safedk/android/utils/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 150
    new-instance v2, Lcom/safedk/android/analytics/reporters/CrashReporter;

    invoke-direct {v2}, Lcom/safedk/android/analytics/reporters/CrashReporter;-><init>()V

    invoke-virtual {v2, p1}, Lcom/safedk/android/analytics/reporters/CrashReporter;->caughtException(Ljava/lang/Throwable;)V

    .line 154
    if-eqz v1, :cond_2

    goto :goto_2

    .line 142
    :catch_3
    move-exception p1

    .line 144
    :goto_1
    const-string v3, "ConfigDownload"

    new-array v2, v2, [Ljava/lang/Object;

    const-string v4, "Failed to get response from server"

    aput-object v4, v2, v5

    aput-object p1, v2, v6

    invoke-static {v3, v2}, Lcom/safedk/android/utils/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 145
    iget-object p1, p0, Lcom/safedk/android/a/b;->d:Lcom/safedk/android/a/e;

    const-string v2, "Failed to read data from connection"

    invoke-virtual {p1, v2}, Lcom/safedk/android/a/e;->a(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 154
    if-eqz v1, :cond_2

    .line 156
    :goto_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_4

    .line 154
    :goto_3
    if-eqz v1, :cond_0

    .line 156
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 158
    :cond_0
    throw p1

    .line 160
    :cond_1
    const/16 v2, 0x130

    if-ne v0, v2, :cond_3

    .line 162
    iget-object v2, p0, Lcom/safedk/android/a/b;->d:Lcom/safedk/android/a/e;

    invoke-direct {p0, p1}, Lcom/safedk/android/a/b;->b(Lcom/safedk/android/a/f;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v1, p1}, Lcom/safedk/android/a/e;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    :cond_2
    :goto_4
    return v0

    .line 167
    :cond_3
    invoke-virtual {p1}, Lcom/safedk/android/a/f;->g()Ljava/io/InputStream;

    move-result-object p1

    .line 168
    invoke-direct {p0, p1}, Lcom/safedk/android/a/b;->a(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 169
    iget-object v2, p0, Lcom/safedk/android/a/b;->d:Lcom/safedk/android/a/e;

    invoke-virtual {v2, v1}, Lcom/safedk/android/a/e;->a(Ljava/lang/String;)V

    .line 170
    if-eqz p1, :cond_4

    .line 172
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 174
    :cond_4
    new-instance p1, Ljava/net/HttpRetryException;

    invoke-direct {p1, v1, v0}, Ljava/net/HttpRetryException;-><init>(Ljava/lang/String;I)V

    throw p1
.end method

.method private a(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    if-nez p1, :cond_0

    .line 106
    const/4 p1, 0x0

    return-object p1

    .line 108
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 111
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/InputStreamReader;

    const-string v3, "UTF-8"

    invoke-direct {v2, p1, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 113
    const/high16 p1, 0x10000

    new-array p1, p1, [C

    .line 114
    :goto_0
    invoke-virtual {v2, p1}, Ljava/io/InputStreamReader;->read([C)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    .line 116
    invoke-virtual {v0, p1, v1, v3}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 122
    :cond_1
    goto :goto_1

    .line 119
    :catch_0
    move-exception p1

    .line 121
    const-string v2, "ConfigDownload"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "Failed to read configuration from input stream"

    aput-object v4, v3, v1

    const/4 v1, 0x1

    aput-object p1, v3, v1

    invoke-static {v2, v3}, Lcom/safedk/android/utils/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 123
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private a(Ljava/lang/Exception;)Z
    .locals 2

    .line 196
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/io/InterruptedIOException;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 197
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/net/UnknownHostException;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 198
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/net/MalformedURLException;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    const/4 p1, 0x1

    return p1

    .line 200
    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private b(Lcom/safedk/android/a/f;)Ljava/lang/String;
    .locals 1

    .line 207
    const-string v0, "ETag"

    invoke-virtual {p1, v0}, Lcom/safedk/android/a/f;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 42
    nop

    .line 43
    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, v1

    const/4 v1, 0x0

    :goto_0
    const/4 v3, 0x2

    if-gt v1, v3, :cond_4

    .line 47
    const/4 v4, 0x1

    :try_start_0
    new-instance v5, Ljava/net/URL;

    iget-object v6, p0, Lcom/safedk/android/a/b;->e:Ljava/lang/String;

    invoke-direct {v5, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 48
    const-string v6, "ConfigDownload"

    new-array v7, v3, [Ljava/lang/Object;

    const-string v8, "Config url: "

    aput-object v8, v7, v0

    aput-object v5, v7, v4

    invoke-static {v6, v7}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 49
    new-instance v6, Lcom/safedk/android/a/f;

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    invoke-direct {v6, v5}, Lcom/safedk/android/a/f;-><init>(Ljava/net/URLConnection;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 50
    :try_start_1
    invoke-virtual {v6, v0}, Lcom/safedk/android/a/f;->a(Z)V

    .line 51
    iget-object v2, p0, Lcom/safedk/android/a/b;->f:Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 53
    const-string v2, "If-None-Match"

    iget-object v5, p0, Lcom/safedk/android/a/b;->f:Ljava/lang/String;

    invoke-virtual {v6, v2, v5}, Lcom/safedk/android/a/f;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    :cond_0
    invoke-virtual {v6}, Lcom/safedk/android/a/f;->f()V

    .line 56
    invoke-direct {p0, v6}, Lcom/safedk/android/a/b;->a(Lcom/safedk/android/a/f;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 90
    if-eqz v6, :cond_4

    .line 92
    invoke-virtual {v6}, Lcom/safedk/android/a/f;->d()V

    goto/16 :goto_7

    .line 90
    :catchall_0
    move-exception v0

    move-object v2, v6

    goto/16 :goto_6

    .line 83
    :catch_0
    move-exception v2

    move-object v5, v2

    move-object v2, v6

    goto :goto_1

    .line 59
    :catch_1
    move-exception v2

    move-object v5, v2

    move-object v2, v6

    goto :goto_3

    .line 90
    :catchall_1
    move-exception v0

    goto/16 :goto_6

    .line 83
    :catch_2
    move-exception v5

    .line 85
    :goto_1
    :try_start_2
    const-string v6, "ConfigDownload"

    new-array v3, v3, [Ljava/lang/Object;

    const-string v7, "Caught exception"

    aput-object v7, v3, v0

    aput-object v5, v3, v4

    invoke-static {v6, v3}, Lcom/safedk/android/utils/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 86
    new-instance v3, Lcom/safedk/android/analytics/reporters/CrashReporter;

    invoke-direct {v3}, Lcom/safedk/android/analytics/reporters/CrashReporter;-><init>()V

    invoke-virtual {v3, v5}, Lcom/safedk/android/analytics/reporters/CrashReporter;->caughtException(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 90
    if-eqz v2, :cond_1

    .line 92
    :goto_2
    invoke-virtual {v2}, Lcom/safedk/android/a/f;->d()V

    goto :goto_5

    .line 59
    :catch_3
    move-exception v5

    .line 61
    :goto_3
    :try_start_3
    const-string v6, "ConfigDownload"

    new-array v7, v3, [Ljava/lang/Object;

    const-string v8, "Failed to download configuration"

    aput-object v8, v7, v0

    aput-object v5, v7, v4

    invoke-static {v6, v7}, Lcom/safedk/android/utils/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 62
    iget-object v6, p0, Lcom/safedk/android/a/b;->d:Lcom/safedk/android/a/e;

    invoke-virtual {v5}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/safedk/android/a/e;->b(Ljava/lang/String;)V

    .line 64
    if-ge v1, v3, :cond_2

    invoke-direct {p0, v5}, Lcom/safedk/android/a/b;->a(Ljava/lang/Exception;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 66
    invoke-direct {p0, v1}, Lcom/safedk/android/a/b;->a(I)I

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 69
    :try_start_4
    const-string v6, "ConfigDownload"

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    const-string v8, "Next retry in "

    aput-object v8, v7, v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v4

    const-string v8, " ms"

    aput-object v8, v7, v3

    invoke-static {v6, v7}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 70
    int-to-long v5, v5

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 76
    goto :goto_4

    .line 72
    :catch_4
    move-exception v5

    .line 74
    :try_start_5
    const-string v6, "ConfigDownload"

    new-array v3, v3, [Ljava/lang/Object;

    const-string v7, "Thread interrupted while sleeping: "

    aput-object v7, v3, v0

    aput-object v5, v3, v4

    invoke-static {v6, v3}, Lcom/safedk/android/utils/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)I

    .line 75
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 77
    :goto_4
    nop

    .line 90
    if-eqz v2, :cond_1

    goto :goto_2

    .line 43
    :cond_1
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 90
    :cond_2
    if-eqz v2, :cond_4

    .line 92
    invoke-virtual {v2}, Lcom/safedk/android/a/f;->d()V

    goto :goto_7

    .line 90
    :goto_6
    if-eqz v2, :cond_3

    .line 92
    invoke-virtual {v2}, Lcom/safedk/android/a/f;->d()V

    .line 94
    :cond_3
    throw v0

    .line 96
    :cond_4
    :goto_7
    return-void
.end method
