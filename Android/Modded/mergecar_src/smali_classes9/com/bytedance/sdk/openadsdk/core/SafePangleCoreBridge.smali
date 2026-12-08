.class public Lcom/bytedance/sdk/openadsdk/core/SafePangleCoreBridge;
.super Ljava/lang/Object;
.source "SafePangleCoreBridge.java"


# direct methods
.method public static com_bytedance_sdk_openadsdk_core_uq$kgy_jsonObjectInit(Z)Lcom/bytedance/sdk/openadsdk/core/uq$kgy;
    .locals 1
    .param p0, "p0"    # Z

    const-string v0, "PangleNetwork|SafeDK: Partial-Network> Lcom/bytedance/sdk/openadsdk/core/SafePangleCoreBridge;->com_bytedance_sdk_openadsdk_core_uq$kgy_jsonObjectInit(Z)Lcom/bytedance/sdk/openadsdk/core/uq$kgy;"

    invoke-static {v0}, Lcom/safedk/android/utils/Logger;->d(Ljava/lang/String;)I

    nop

    nop

    nop

    .line 847
    new-instance v0, Lcom/bytedance/sdk/openadsdk/core/uq$kgy;

    invoke-direct/range {v0 .. v1}, Lcom/bytedance/sdk/openadsdk/core/uq$kgy;-><init>(Z)V

    return-object v0
.end method
