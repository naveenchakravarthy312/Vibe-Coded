.class Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/FileFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;->kgy(Lcom/bykv/vk/openvk/kgy/kgy/kgy/ct/kgy$kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;


# direct methods
.method constructor <init>(Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm$1;->kgy:Lcom/bykv/vk/openvk/kgy/kgy/ahm/kgy/ahm/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;)Z
    .locals 0

    .line 83
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    return p1
.end method
