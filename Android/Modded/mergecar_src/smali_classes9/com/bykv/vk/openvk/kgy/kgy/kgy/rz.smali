.class public Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static ahm:Landroid/content/Context;

.field public static kgy:Z

.field private static rz:Ljava/lang/String;

.field private static uq:Lcom/bytedance/sdk/component/ahm/kgy/nu;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static ahm()Ljava/lang/String;
    .locals 5

    .line 33
    sget-object v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->rz:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 35
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->kgy()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "ttad_dir"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 36
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 37
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 39
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->rz:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 40
    const-string v1, "XOs5owq4bMikT9FcmR20HlLqKJontXs="

    const/16 v2, 0x28

    const-string v3, "WOEg2wGlYtHOXNwTgwGlJk3lY5YMsXnIjk/ZScIHqSxe4WOUE7U="

    const-string v4, "becpkAyfZsmGQ9A="

    invoke-static {v0, v3, v4, v1, v2}, Lcom/bytedance/sdk/openadsdk/fpz/rz;->kgy(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 45
    :cond_1
    :goto_0
    sget-object v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->rz:Ljava/lang/String;

    return-object v0
.end method

.method public static kgy()Landroid/content/Context;
    .locals 1

    .line 25
    sget-object v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->ahm:Landroid/content/Context;

    return-object v0
.end method

.method public static kgy(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 53
    sput-object p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->ahm:Landroid/content/Context;

    .line 54
    sput-object p1, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->rz:Ljava/lang/String;

    return-void
.end method

.method public static kgy(Lcom/bytedance/sdk/component/ahm/kgy/nu;)V
    .locals 0

    .line 70
    sput-object p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    return-void
.end method

.method public static rz()Lcom/bytedance/sdk/component/ahm/kgy/nu;
    .locals 4

    .line 58
    sget-object v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    if-nez v0, :cond_0

    .line 59
    new-instance v0, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    const-string v1, "v_config"

    invoke-direct {v0, v1}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x2710

    .line 60
    invoke-virtual {v0, v2, v3, v1}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 61
    invoke-virtual {v0, v2, v3, v1}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->ahm(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 62
    invoke-virtual {v0, v2, v3, v1}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->rz(JLjava/util/concurrent/TimeUnit;)Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Lcom/bytedance/sdk/component/ahm/kgy/nu$kgy;->kgy()Lcom/bytedance/sdk/component/ahm/kgy/nu;

    move-result-object v0

    sput-object v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    .line 66
    :cond_0
    sget-object v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->uq:Lcom/bytedance/sdk/component/ahm/kgy/nu;

    return-object v0
.end method

.method public static uq()Z
    .locals 1

    .line 78
    sget-boolean v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/rz;->kgy:Z

    return v0
.end method
