.class Lcom/bytedance/kgy/kgy/ahm$3;
.super Lcom/bytedance/kgy/kgy/ahm$kgy;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bytedance/kgy/kgy/ahm;->ahm(Lcom/bytedance/kgy/kgy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic ahm:Lcom/bytedance/kgy/kgy/ahm;

.field final synthetic kgy:Lcom/bytedance/kgy/kgy;


# direct methods
.method constructor <init>(Lcom/bytedance/kgy/kgy/ahm;ILcom/bytedance/kgy/kgy;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/bytedance/kgy/kgy/ahm$3;->ahm:Lcom/bytedance/kgy/kgy/ahm;

    iput-object p3, p0, Lcom/bytedance/kgy/kgy/ahm$3;->kgy:Lcom/bytedance/kgy/kgy;

    invoke-direct {p0, p2}, Lcom/bytedance/kgy/kgy/ahm$kgy;-><init>(I)V

    return-void
.end method


# virtual methods
.method public kgy()V
    .locals 3

    .line 154
    iget-object v0, p0, Lcom/bytedance/kgy/kgy/ahm$3;->ahm:Lcom/bytedance/kgy/kgy/ahm;

    iget-object v1, p0, Lcom/bytedance/kgy/kgy/ahm$3;->kgy:Lcom/bytedance/kgy/kgy;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/bytedance/kgy/kgy/ahm;->kgy(Lcom/bytedance/kgy/kgy/ahm;Lcom/bytedance/kgy/kgy;Z)V

    return-void
.end method
