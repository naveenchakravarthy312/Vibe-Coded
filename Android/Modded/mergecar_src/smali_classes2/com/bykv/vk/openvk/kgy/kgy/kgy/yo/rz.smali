.class public Lcom/bykv/vk/openvk/kgy/kgy/kgy/yo/rz;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static ahm:I = 0x4

.field private static kgy:Z = false

.field private static rz:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static ahm()V
    .locals 1

    const/4 v0, 0x0

    .line 34
    sput-boolean v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/yo/rz;->kgy:Z

    const/4 v0, 0x7

    .line 35
    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/yo/rz;->kgy(I)V

    return-void
.end method

.method public static kgy()V
    .locals 1

    const/4 v0, 0x1

    .line 29
    sput-boolean v0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/yo/rz;->kgy:Z

    const/4 v0, 0x3

    .line 30
    invoke-static {v0}, Lcom/bykv/vk/openvk/kgy/kgy/kgy/yo/rz;->kgy(I)V

    return-void
.end method

.method public static kgy(I)V
    .locals 0

    .line 17
    sput p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/yo/rz;->ahm:I

    return-void
.end method

.method public static kgy(Ljava/lang/String;)V
    .locals 0

    .line 13
    sput-object p0, Lcom/bykv/vk/openvk/kgy/kgy/kgy/yo/rz;->rz:Ljava/lang/String;

    return-void
.end method
