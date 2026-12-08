.class Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/bytedance/sdk/component/ahm/kgy/fi;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;->ahm()Lcom/bytedance/sdk/component/ahm/kgy/kus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;


# direct methods
.method constructor <init>(Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kgy(Lcom/bytedance/sdk/component/ahm/kgy/fi$kgy;)Lcom/bytedance/sdk/component/ahm/kgy/kus;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm$1;->kgy:Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;

    invoke-interface {p1}, Lcom/bytedance/sdk/component/ahm/kgy/fi$kgy;->kgy()Lcom/bytedance/sdk/component/ahm/kgy/at;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/bytedance/sdk/component/ahm/kgy/kgy/kgy/ahm;->kgy(Lcom/bytedance/sdk/component/ahm/kgy/at;)Lcom/bytedance/sdk/component/ahm/kgy/kus;

    move-result-object p1

    return-object p1
.end method
