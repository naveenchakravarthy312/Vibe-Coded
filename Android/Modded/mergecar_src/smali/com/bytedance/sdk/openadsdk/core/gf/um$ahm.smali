.class final Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/openadsdk/core/gf/um;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ahm"
.end annotation


# instance fields
.field final ahm:Ljava/lang/String;

.field final kgy:Ljava/lang/String;

.field final rz:Z


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 183
    iput-object p1, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;->kgy:Ljava/lang/String;

    .line 184
    iput-object p2, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;->ahm:Ljava/lang/String;

    .line 185
    iput-boolean p3, p0, Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;->rz:Z

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;ZLcom/bytedance/sdk/openadsdk/core/gf/um$1;)V
    .locals 0

    .line 177
    invoke-direct {p0, p1, p2, p3}, Lcom/bytedance/sdk/openadsdk/core/gf/um$ahm;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
