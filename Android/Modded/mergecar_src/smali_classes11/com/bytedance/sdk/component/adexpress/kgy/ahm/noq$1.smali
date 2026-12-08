.class Lcom/bytedance/sdk/component/adexpress/kgy/ahm/noq$1;
.super Landroid/util/LruCache;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/sdk/component/adexpress/kgy/ahm/noq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache<",
        "Ljava/lang/String;",
        "Lcom/bytedance/sdk/component/adexpress/kgy/rz/ahm;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/component/adexpress/kgy/ahm/noq;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/adexpress/kgy/ahm/noq;I)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/noq$1;->kgy:Lcom/bytedance/sdk/component/adexpress/kgy/ahm/noq;

    invoke-direct {p0, p2}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/adexpress/kgy/rz/ahm;)I
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method protected synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 52
    check-cast p1, Ljava/lang/String;

    check-cast p2, Lcom/bytedance/sdk/component/adexpress/kgy/rz/ahm;

    invoke-virtual {p0, p1, p2}, Lcom/bytedance/sdk/component/adexpress/kgy/ahm/noq$1;->kgy(Ljava/lang/String;Lcom/bytedance/sdk/component/adexpress/kgy/rz/ahm;)I

    move-result p1

    return p1
.end method
