.class public final synthetic Lcom/moloco/sdk/internal/error/crash/model/d$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/serialization/internal/GeneratedSerializer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moloco/sdk/internal/error/crash/model/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlinx/serialization/internal/GeneratedSerializer<",
        "Lcom/moloco/sdk/internal/error/crash/model/d;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Deprecated;
    level = .enum Lkotlin/DeprecationLevel;->HIDDEN:Lkotlin/DeprecationLevel;
    message = "This synthesized declaration should not be used directly"
.end annotation


# static fields
.field public static final a:Lcom/moloco/sdk/internal/error/crash/model/d$a;

.field public static final b:I

.field private static final descriptor:Lkotlinx/serialization/descriptors/SerialDescriptor;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/moloco/sdk/internal/error/crash/model/d$a;

    invoke-direct {v0}, Lcom/moloco/sdk/internal/error/crash/model/d$a;-><init>()V

    sput-object v0, Lcom/moloco/sdk/internal/error/crash/model/d$a;->a:Lcom/moloco/sdk/internal/error/crash/model/d$a;

    const/16 v1, 0x8

    sput v1, Lcom/moloco/sdk/internal/error/crash/model/d$a;->b:I

    .line 1
    new-instance v1, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;

    const-string v2, "com.moloco.sdk.internal.error.crash.model.CrashReport"

    const/16 v3, 0xe

    invoke-direct {v1, v2, v0, v3}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;-><init>(Ljava/lang/String;Lkotlinx/serialization/internal/GeneratedSerializer;I)V

    const-string v0, "event_id"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "timestamp"

    invoke-virtual {v1, v0, v2}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "platform"

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v3}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "level"

    invoke-virtual {v1, v0, v3}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "environment"

    invoke-virtual {v1, v0, v3}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "release"

    invoke-virtual {v1, v0, v2}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "sdk"

    invoke-virtual {v1, v0, v2}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "user"

    invoke-virtual {v1, v0, v3}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "exception"

    invoke-virtual {v1, v0, v2}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "threads"

    invoke-virtual {v1, v0, v3}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "debug_meta"

    invoke-virtual {v1, v0, v3}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "contexts"

    invoke-virtual {v1, v0, v2}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "tags"

    invoke-virtual {v1, v0, v3}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    const-string v0, "extra"

    invoke-virtual {v1, v0, v3}, Lkotlinx/serialization/internal/PluginGeneratedSerialDescriptor;->addElement(Ljava/lang/String;Z)V

    sput-object v1, Lcom/moloco/sdk/internal/error/crash/model/d$a;->descriptor:Lkotlinx/serialization/descriptors/SerialDescriptor;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lkotlinx/serialization/encoding/Decoder;)Lcom/moloco/sdk/internal/error/crash/model/d;
    .locals 31

    move-object/from16 v0, p1

    const-string v1, "decoder"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    sget-object v1, Lcom/moloco/sdk/internal/error/crash/model/d$a;->descriptor:Lkotlinx/serialization/descriptors/SerialDescriptor;

    invoke-interface {v0, v1}, Lkotlinx/serialization/encoding/Decoder;->beginStructure(Lkotlinx/serialization/descriptors/SerialDescriptor;)Lkotlinx/serialization/encoding/CompositeDecoder;

    move-result-object v0

    invoke-static {}, Lcom/moloco/sdk/internal/error/crash/model/d;->a()[Lkotlinx/serialization/KSerializer;

    move-result-object v2

    invoke-interface {v0}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSequentially()Z

    move-result v3

    const/16 v6, 0x9

    const/4 v7, 0x7

    const/4 v8, 0x6

    const/4 v9, 0x5

    const/4 v10, 0x3

    const/16 v11, 0x8

    const/4 v12, 0x4

    const/4 v13, 0x2

    const/16 p1, 0xd

    const/4 v14, 0x1

    const/16 v16, 0xc

    const/4 v15, 0x0

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    invoke-interface {v0, v1, v15}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeStringElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v14}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeLongElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)J

    move-result-wide v14

    invoke-interface {v0, v1, v13}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeStringElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v0, v1, v10}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeStringElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v0, v1, v12}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeStringElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v0, v1, v9}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeStringElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)Ljava/lang/String;

    move-result-object v9

    sget-object v5, Lcom/moloco/sdk/internal/error/crash/model/m$a;->a:Lcom/moloco/sdk/internal/error/crash/model/m$a;

    invoke-interface {v0, v1, v8, v5, v4}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/moloco/sdk/internal/error/crash/model/m;

    sget-object v8, Lcom/moloco/sdk/internal/error/crash/model/t$a;->a:Lcom/moloco/sdk/internal/error/crash/model/t$a;

    invoke-interface {v0, v1, v7, v8, v4}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/moloco/sdk/internal/error/crash/model/t;

    sget-object v8, Lcom/moloco/sdk/internal/error/crash/model/i$a;->a:Lcom/moloco/sdk/internal/error/crash/model/i$a;

    invoke-interface {v0, v1, v11, v8, v4}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/moloco/sdk/internal/error/crash/model/i;

    sget-object v11, Lcom/moloco/sdk/internal/error/crash/model/u$a;->a:Lcom/moloco/sdk/internal/error/crash/model/u$a;

    invoke-interface {v0, v1, v6, v11, v4}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeNullableSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/moloco/sdk/internal/error/crash/model/u;

    sget-object v11, Lcom/moloco/sdk/internal/error/crash/model/g$a;->a:Lcom/moloco/sdk/internal/error/crash/model/g$a;

    move-object/from16 v19, v2

    const/16 v2, 0xa

    invoke-interface {v0, v1, v2, v11, v4}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeNullableSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moloco/sdk/internal/error/crash/model/g;

    sget-object v11, Lcom/moloco/sdk/internal/error/crash/model/b$a;->a:Lcom/moloco/sdk/internal/error/crash/model/b$a;

    move-object/from16 v18, v2

    const/16 v2, 0xb

    invoke-interface {v0, v1, v2, v11, v4}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moloco/sdk/internal/error/crash/model/b;

    aget-object v11, v19, v16

    move-object/from16 v17, v2

    move/from16 v2, v16

    invoke-interface {v0, v1, v2, v11, v4}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    aget-object v11, v19, p1

    move-wide/from16 v20, v14

    move/from16 v15, p1

    invoke-interface {v0, v1, v15, v11, v4}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    const/16 v11, 0x3fff

    move-object/from16 v22, v2

    move-object/from16 v23, v4

    move-object/from16 v16, v5

    move-object/from16 v19, v6

    move-object v15, v9

    move-object v14, v12

    move-object v12, v13

    move-object v9, v3

    move-object v13, v10

    move-object/from16 v29, v17

    move-object/from16 v17, v7

    move-object/from16 v30, v18

    move-object/from16 v18, v8

    move v8, v11

    move-wide/from16 v10, v20

    move-object/from16 v21, v29

    move-object/from16 v20, v30

    goto/16 :goto_5

    :cond_0
    move-object/from16 v19, v2

    move v2, v15

    move/from16 v15, p1

    const-wide/16 v20, 0x0

    move v11, v2

    move-object v2, v4

    move-object v3, v2

    move-object v5, v3

    move-object v7, v5

    move-object v8, v7

    move-object v9, v8

    move-object v10, v9

    move-object v12, v10

    move-object v13, v12

    move/from16 v27, v14

    move-wide/from16 v25, v20

    move-object v14, v13

    move-object/from16 v20, v14

    move-object/from16 v21, v20

    :goto_0
    if-eqz v27, :cond_1

    invoke-interface {v0, v1}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeElementIndex(Lkotlinx/serialization/descriptors/SerialDescriptor;)I

    move-result v6

    packed-switch v6, :pswitch_data_0

    new-instance v0, Lkotlinx/serialization/UnknownFieldException;

    invoke-direct {v0, v6}, Lkotlinx/serialization/UnknownFieldException;-><init>(I)V

    throw v0

    :pswitch_0
    aget-object v6, v19, v15

    invoke-interface {v0, v1, v15, v6, v7}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/util/Map;

    or-int/lit16 v11, v11, 0x2000

    goto/16 :goto_4

    :pswitch_1
    const/16 v6, 0xc

    aget-object v15, v19, v6

    invoke-interface {v0, v1, v6, v15, v8}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map;

    or-int/lit16 v11, v11, 0x1000

    goto/16 :goto_2

    :pswitch_2
    const/16 v6, 0xc

    sget-object v15, Lcom/moloco/sdk/internal/error/crash/model/b$a;->a:Lcom/moloco/sdk/internal/error/crash/model/b$a;

    move-object/from16 v28, v3

    const/16 v3, 0xb

    invoke-interface {v0, v1, v3, v15, v9}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/moloco/sdk/internal/error/crash/model/b;

    or-int/lit16 v11, v11, 0x800

    goto/16 :goto_1

    :pswitch_3
    move-object/from16 v28, v3

    const/16 v3, 0xb

    const/16 v6, 0xc

    sget-object v15, Lcom/moloco/sdk/internal/error/crash/model/g$a;->a:Lcom/moloco/sdk/internal/error/crash/model/g$a;

    const/16 v3, 0xa

    invoke-interface {v0, v1, v3, v15, v12}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeNullableSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/moloco/sdk/internal/error/crash/model/g;

    or-int/lit16 v11, v11, 0x400

    goto/16 :goto_1

    :pswitch_4
    move-object/from16 v28, v3

    const/16 v3, 0xa

    const/16 v6, 0xc

    sget-object v15, Lcom/moloco/sdk/internal/error/crash/model/u$a;->a:Lcom/moloco/sdk/internal/error/crash/model/u$a;

    const/16 v3, 0x9

    invoke-interface {v0, v1, v3, v15, v10}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeNullableSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/moloco/sdk/internal/error/crash/model/u;

    or-int/lit16 v11, v11, 0x200

    move v6, v3

    move-object/from16 v3, v28

    goto/16 :goto_3

    :pswitch_5
    move-object/from16 v28, v3

    const/16 v3, 0x9

    const/16 v6, 0xc

    sget-object v15, Lcom/moloco/sdk/internal/error/crash/model/i$a;->a:Lcom/moloco/sdk/internal/error/crash/model/i$a;

    const/16 v3, 0x8

    invoke-interface {v0, v1, v3, v15, v13}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/moloco/sdk/internal/error/crash/model/i;

    or-int/lit16 v11, v11, 0x100

    goto/16 :goto_1

    :pswitch_6
    move-object/from16 v28, v3

    const/16 v3, 0x8

    const/16 v6, 0xc

    sget-object v15, Lcom/moloco/sdk/internal/error/crash/model/t$a;->a:Lcom/moloco/sdk/internal/error/crash/model/t$a;

    const/4 v3, 0x7

    invoke-interface {v0, v1, v3, v15, v14}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/moloco/sdk/internal/error/crash/model/t;

    or-int/lit16 v11, v11, 0x80

    goto/16 :goto_1

    :pswitch_7
    move-object/from16 v28, v3

    const/4 v3, 0x7

    const/16 v6, 0xc

    sget-object v15, Lcom/moloco/sdk/internal/error/crash/model/m$a;->a:Lcom/moloco/sdk/internal/error/crash/model/m$a;

    const/4 v3, 0x6

    invoke-interface {v0, v1, v3, v15, v2}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeSerializableElement(Lkotlinx/serialization/descriptors/SerialDescriptor;ILkotlinx/serialization/DeserializationStrategy;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moloco/sdk/internal/error/crash/model/m;

    or-int/lit8 v11, v11, 0x40

    goto :goto_1

    :pswitch_8
    move-object/from16 v28, v3

    const/4 v3, 0x6

    const/16 v6, 0xc

    const/4 v15, 0x5

    invoke-interface {v0, v1, v15}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeStringElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)Ljava/lang/String;

    move-result-object v21

    or-int/lit8 v11, v11, 0x20

    goto :goto_1

    :pswitch_9
    move-object/from16 v28, v3

    const/4 v3, 0x4

    const/16 v6, 0xc

    const/4 v15, 0x5

    invoke-interface {v0, v1, v3}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeStringElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)Ljava/lang/String;

    move-result-object v20

    or-int/lit8 v11, v11, 0x10

    goto :goto_1

    :pswitch_a
    move-object/from16 v28, v3

    const/4 v3, 0x4

    const/4 v5, 0x3

    const/16 v6, 0xc

    const/4 v15, 0x5

    invoke-interface {v0, v1, v5}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeStringElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)Ljava/lang/String;

    move-result-object v24

    or-int/lit8 v11, v11, 0x8

    move-object/from16 v5, v24

    goto :goto_1

    :pswitch_b
    const/4 v3, 0x2

    const/16 v6, 0xc

    const/4 v15, 0x5

    const/16 v24, 0x3

    invoke-interface {v0, v1, v3}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeStringElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)Ljava/lang/String;

    move-result-object v23

    or-int/lit8 v11, v11, 0x4

    move-object/from16 v3, v23

    goto :goto_2

    :pswitch_c
    move-object/from16 v28, v3

    const/4 v3, 0x1

    const/16 v6, 0xc

    const/4 v15, 0x5

    const/16 v24, 0x3

    invoke-interface {v0, v1, v3}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeLongElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)J

    move-result-wide v25

    or-int/lit8 v11, v11, 0x2

    goto :goto_1

    :pswitch_d
    move-object/from16 v28, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/16 v6, 0xc

    const/4 v15, 0x5

    const/16 v24, 0x3

    invoke-interface {v0, v1, v4}, Lkotlinx/serialization/encoding/CompositeDecoder;->decodeStringElement(Lkotlinx/serialization/descriptors/SerialDescriptor;I)Ljava/lang/String;

    move-result-object v22

    or-int/lit8 v11, v11, 0x1

    move-object/from16 v4, v22

    :goto_1
    move-object/from16 v3, v28

    :goto_2
    const/16 v6, 0x9

    :goto_3
    const/16 v15, 0xd

    goto/16 :goto_0

    :pswitch_e
    move-object/from16 v28, v3

    const/4 v3, 0x1

    const/16 v6, 0xc

    const/16 v22, 0x0

    const/16 v24, 0x3

    move/from16 v27, v22

    move-object/from16 v3, v28

    :goto_4
    const/16 v6, 0x9

    goto/16 :goto_0

    :cond_1
    move-object/from16 v28, v3

    move-object/from16 v16, v2

    move-object/from16 v23, v7

    move-object/from16 v22, v8

    move-object/from16 v19, v10

    move v8, v11

    move-object/from16 v18, v13

    move-object/from16 v17, v14

    move-object/from16 v14, v20

    move-object/from16 v15, v21

    move-wide/from16 v10, v25

    move-object v13, v5

    move-object/from16 v21, v9

    move-object/from16 v20, v12

    move-object/from16 v12, v28

    move-object v9, v4

    :goto_5
    invoke-interface {v0, v1}, Lkotlinx/serialization/encoding/CompositeDecoder;->endStructure(Lkotlinx/serialization/descriptors/SerialDescriptor;)V

    new-instance v7, Lcom/moloco/sdk/internal/error/crash/model/d;

    const/16 v24, 0x0

    invoke-direct/range {v7 .. v24}, Lcom/moloco/sdk/internal/error/crash/model/d;-><init>(ILjava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/moloco/sdk/internal/error/crash/model/m;Lcom/moloco/sdk/internal/error/crash/model/t;Lcom/moloco/sdk/internal/error/crash/model/i;Lcom/moloco/sdk/internal/error/crash/model/u;Lcom/moloco/sdk/internal/error/crash/model/g;Lcom/moloco/sdk/internal/error/crash/model/b;Ljava/util/Map;Ljava/util/Map;Lkotlinx/serialization/internal/SerializationConstructorMarker;)V

    return-object v7

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final a(Lkotlinx/serialization/encoding/Encoder;Lcom/moloco/sdk/internal/error/crash/model/d;)V
    .locals 1

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object v0, Lcom/moloco/sdk/internal/error/crash/model/d$a;->descriptor:Lkotlinx/serialization/descriptors/SerialDescriptor;

    invoke-interface {p1, v0}, Lkotlinx/serialization/encoding/Encoder;->beginStructure(Lkotlinx/serialization/descriptors/SerialDescriptor;)Lkotlinx/serialization/encoding/CompositeEncoder;

    move-result-object p1

    invoke-static {p2, p1, v0}, Lcom/moloco/sdk/internal/error/crash/model/d;->a(Lcom/moloco/sdk/internal/error/crash/model/d;Lkotlinx/serialization/encoding/CompositeEncoder;Lkotlinx/serialization/descriptors/SerialDescriptor;)V

    invoke-interface {p1, v0}, Lkotlinx/serialization/encoding/CompositeEncoder;->endStructure(Lkotlinx/serialization/descriptors/SerialDescriptor;)V

    return-void
.end method

.method public final childSerializers()[Lkotlinx/serialization/KSerializer;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lkotlinx/serialization/KSerializer<",
            "*>;"
        }
    .end annotation

    .line 1
    invoke-static {}, Lcom/moloco/sdk/internal/error/crash/model/d;->a()[Lkotlinx/serialization/KSerializer;

    move-result-object v0

    sget-object v1, Lcom/moloco/sdk/internal/error/crash/model/u$a;->a:Lcom/moloco/sdk/internal/error/crash/model/u$a;

    invoke-static {v1}, Lkotlinx/serialization/builtins/BuiltinSerializersKt;->getNullable(Lkotlinx/serialization/KSerializer;)Lkotlinx/serialization/KSerializer;

    move-result-object v1

    sget-object v2, Lcom/moloco/sdk/internal/error/crash/model/g$a;->a:Lcom/moloco/sdk/internal/error/crash/model/g$a;

    invoke-static {v2}, Lkotlinx/serialization/builtins/BuiltinSerializersKt;->getNullable(Lkotlinx/serialization/KSerializer;)Lkotlinx/serialization/KSerializer;

    move-result-object v2

    const/16 v3, 0xc

    aget-object v4, v0, v3

    const/16 v5, 0xd

    aget-object v0, v0, v5

    const/16 v6, 0xe

    new-array v6, v6, [Lkotlinx/serialization/KSerializer;

    sget-object v7, Lkotlinx/serialization/internal/StringSerializer;->INSTANCE:Lkotlinx/serialization/internal/StringSerializer;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    sget-object v8, Lkotlinx/serialization/internal/LongSerializer;->INSTANCE:Lkotlinx/serialization/internal/LongSerializer;

    const/4 v9, 0x1

    aput-object v8, v6, v9

    const/4 v8, 0x2

    aput-object v7, v6, v8

    const/4 v8, 0x3

    aput-object v7, v6, v8

    const/4 v8, 0x4

    aput-object v7, v6, v8

    const/4 v8, 0x5

    aput-object v7, v6, v8

    sget-object v7, Lcom/moloco/sdk/internal/error/crash/model/m$a;->a:Lcom/moloco/sdk/internal/error/crash/model/m$a;

    const/4 v8, 0x6

    aput-object v7, v6, v8

    sget-object v7, Lcom/moloco/sdk/internal/error/crash/model/t$a;->a:Lcom/moloco/sdk/internal/error/crash/model/t$a;

    const/4 v8, 0x7

    aput-object v7, v6, v8

    sget-object v7, Lcom/moloco/sdk/internal/error/crash/model/i$a;->a:Lcom/moloco/sdk/internal/error/crash/model/i$a;

    const/16 v8, 0x8

    aput-object v7, v6, v8

    const/16 v7, 0x9

    aput-object v1, v6, v7

    const/16 v1, 0xa

    aput-object v2, v6, v1

    sget-object v1, Lcom/moloco/sdk/internal/error/crash/model/b$a;->a:Lcom/moloco/sdk/internal/error/crash/model/b$a;

    const/16 v2, 0xb

    aput-object v1, v6, v2

    aput-object v4, v6, v3

    aput-object v0, v6, v5

    return-object v6
.end method

.method public bridge synthetic deserialize(Lkotlinx/serialization/encoding/Decoder;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/moloco/sdk/internal/error/crash/model/d$a;->a(Lkotlinx/serialization/encoding/Decoder;)Lcom/moloco/sdk/internal/error/crash/model/d;

    move-result-object p1

    return-object p1
.end method

.method public final getDescriptor()Lkotlinx/serialization/descriptors/SerialDescriptor;
    .locals 1

    sget-object v0, Lcom/moloco/sdk/internal/error/crash/model/d$a;->descriptor:Lkotlinx/serialization/descriptors/SerialDescriptor;

    return-object v0
.end method

.method public bridge synthetic serialize(Lkotlinx/serialization/encoding/Encoder;Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p2, Lcom/moloco/sdk/internal/error/crash/model/d;

    invoke-virtual {p0, p1, p2}, Lcom/moloco/sdk/internal/error/crash/model/d$a;->a(Lkotlinx/serialization/encoding/Encoder;Lcom/moloco/sdk/internal/error/crash/model/d;)V

    return-void
.end method
