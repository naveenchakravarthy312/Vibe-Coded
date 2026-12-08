.class public final Lcom/inmobi/media/ce;
.super Ljava/lang/Object;
.source "r8-map-id-d8cf8b8423fd07c2320fbae759fcfd966e594c728d8962ad427aee9240ee2a09"


# instance fields
.field public final a:Lcom/inmobi/media/de;

.field public final b:[Z

.field public c:Z

.field public final synthetic d:Lcom/inmobi/media/ge;


# direct methods
.method public constructor <init>(Lcom/inmobi/media/ge;Lcom/inmobi/media/de;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/inmobi/media/ce;->d:Lcom/inmobi/media/ge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p2, p0, Lcom/inmobi/media/ce;->a:Lcom/inmobi/media/de;

    .line 3
    iget-boolean p2, p2, Lcom/inmobi/media/de;->c:Z

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/inmobi/media/ge;->h:I

    new-array p1, p1, [Z

    :goto_0
    iput-object p1, p0, Lcom/inmobi/media/ce;->b:[Z

    return-void
.end method


# virtual methods
.method public final a(I)Ljava/io/OutputStream;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/inmobi/media/ce;->d:Lcom/inmobi/media/ge;

    monitor-enter v0

    .line 2
    :try_start_0
    iget-object v1, p0, Lcom/inmobi/media/ce;->a:Lcom/inmobi/media/de;

    iget-object v2, v1, Lcom/inmobi/media/de;->d:Lcom/inmobi/media/ce;

    if-ne v2, p0, :cond_1

    .line 5
    iget-boolean v2, v1, Lcom/inmobi/media/de;->c:Z

    if-nez v2, :cond_0

    .line 6
    iget-object v2, p0, Lcom/inmobi/media/ce;->b:[Z

    const/4 v3, 0x1

    aput-boolean v3, v2, p1

    .line 8
    :cond_0
    invoke-virtual {v1, p1}, Lcom/inmobi/media/de;->b(I)Ljava/io/File;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    :try_start_1
    invoke-static {p1}, Lcom/safedk/android/internal/partials/InMobiFilesBridge;->fileOutputStreamCtor(Ljava/io/File;)Ljava/io/FileOutputStream;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 14
    :catch_0
    :try_start_2
    iget-object v1, p0, Lcom/inmobi/media/ce;->d:Lcom/inmobi/media/ge;

    iget-object v1, v1, Lcom/inmobi/media/ge;->b:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 16
    :try_start_3
    invoke-static {p1}, Lcom/safedk/android/internal/partials/InMobiFilesBridge;->fileOutputStreamCtor(Ljava/io/File;)Ljava/io/FileOutputStream;

    move-result-object v1
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 22
    :goto_0
    :try_start_4
    new-instance p1, Lcom/inmobi/media/be;

    invoke-direct {p1, p0, v1}, Lcom/inmobi/media/be;-><init>(Lcom/inmobi/media/ce;Ljava/io/FileOutputStream;)V

    monitor-exit v0

    return-object p1

    .line 23
    :catch_1
    sget-object p1, Lcom/inmobi/media/ge;->q:Lcom/inmobi/media/zd;

    monitor-exit v0

    return-object p1

    .line 24
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    .line 44
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method
