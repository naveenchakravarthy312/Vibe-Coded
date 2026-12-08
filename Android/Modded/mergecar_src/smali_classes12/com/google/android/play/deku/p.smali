.class public abstract Lcom/google/android/play/deku/p;
.super Lcom/google/android/play/deku/c;

# interfaces
.implements Lcom/google/android/play/deku/q;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/google/android/play/deku/c;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method protected final a(ILandroid/os/Parcel;)Z
    .locals 4

    .line 1
    const-string v0, "com.google.android.play.deku.protocol.IGameStateListener"

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x0

    .line 6
    packed-switch p1, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    return v2

    .line 10
    :pswitch_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    if-nez p1, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    instance-of v2, v0, Lcom/google/android/play/deku/t;

    .line 22
    .line 23
    if-eqz v2, :cond_1

    .line 24
    .line 25
    move-object v3, v0

    .line 26
    check-cast v3, Lcom/google/android/play/deku/t;

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    new-instance v3, Lcom/google/android/play/deku/t;

    .line 30
    .line 31
    invoke-direct {v3, p1}, Lcom/google/android/play/deku/t;-><init>(Landroid/os/IBinder;)V

    .line 32
    .line 33
    .line 34
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 39
    .line 40
    invoke-static {p2, v0}, Lcom/google/android/play/deku/d;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    check-cast v0, Landroid/os/Bundle;

    .line 45
    .line 46
    invoke-static {p2}, Lcom/google/android/play/deku/d;->b(Landroid/os/Parcel;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0, v3, p1}, Lcom/google/android/play/deku/p;->i(Lcom/google/android/play/deku/t;Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    goto/16 :goto_3

    .line 53
    .line 54
    :pswitch_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    if-nez p1, :cond_2

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_2
    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    instance-of v2, v0, Lcom/google/android/play/deku/t;

    .line 66
    .line 67
    if-eqz v2, :cond_3

    .line 68
    .line 69
    move-object v3, v0

    .line 70
    check-cast v3, Lcom/google/android/play/deku/t;

    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_3
    new-instance v3, Lcom/google/android/play/deku/t;

    .line 74
    .line 75
    invoke-direct {v3, p1}, Lcom/google/android/play/deku/t;-><init>(Landroid/os/IBinder;)V

    .line 76
    .line 77
    .line 78
    :goto_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 83
    .line 84
    invoke-static {p2, v0}, Lcom/google/android/play/deku/d;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    check-cast v0, Landroid/os/Bundle;

    .line 89
    .line 90
    invoke-static {p2}, Lcom/google/android/play/deku/d;->b(Landroid/os/Parcel;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {p0, v3, p1, v0}, Lcom/google/android/play/deku/p;->h(Lcom/google/android/play/deku/t;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 94
    .line 95
    .line 96
    goto/16 :goto_3

    .line 97
    .line 98
    :pswitch_2
    sget p1, Lcom/google/android/play/deku/d;->a:I

    .line 99
    .line 100
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 101
    .line 102
    .line 103
    move-result p1

    .line 104
    if-eqz p1, :cond_4

    .line 105
    .line 106
    move v2, v1

    .line 107
    :cond_4
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 108
    .line 109
    invoke-static {p2, p1}, Lcom/google/android/play/deku/d;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    check-cast p1, Landroid/os/Bundle;

    .line 114
    .line 115
    invoke-static {p2}, Lcom/google/android/play/deku/d;->b(Landroid/os/Parcel;)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {p0, v2}, Lcom/google/android/play/deku/p;->g(Z)V

    .line 119
    .line 120
    .line 121
    goto :goto_3

    .line 122
    :pswitch_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 123
    .line 124
    .line 125
    move-result p1

    .line 126
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 127
    .line 128
    invoke-static {p2, v0}, Lcom/google/android/play/deku/d;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    check-cast v0, Landroid/os/Bundle;

    .line 133
    .line 134
    invoke-static {p2}, Lcom/google/android/play/deku/d;->b(Landroid/os/Parcel;)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {p0, p1}, Lcom/google/android/play/deku/p;->f(I)V

    .line 138
    .line 139
    .line 140
    goto :goto_3

    .line 141
    :pswitch_4
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 142
    .line 143
    invoke-static {p2, p1}, Lcom/google/android/play/deku/d;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 144
    .line 145
    .line 146
    move-result-object p1

    .line 147
    check-cast p1, Landroid/os/Bundle;

    .line 148
    .line 149
    invoke-static {p2}, Lcom/google/android/play/deku/d;->b(Landroid/os/Parcel;)V

    .line 150
    .line 151
    .line 152
    invoke-virtual {p0, p1}, Lcom/google/android/play/deku/p;->d(Landroid/os/Bundle;)V

    .line 153
    .line 154
    .line 155
    goto :goto_3

    .line 156
    :pswitch_5
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 157
    .line 158
    invoke-static {p2, p1}, Lcom/google/android/play/deku/d;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 159
    .line 160
    .line 161
    move-result-object p1

    .line 162
    check-cast p1, Landroid/os/Bundle;

    .line 163
    .line 164
    invoke-static {p2}, Lcom/google/android/play/deku/d;->b(Landroid/os/Parcel;)V

    .line 165
    .line 166
    .line 167
    invoke-virtual {p0, p1}, Lcom/google/android/play/deku/p;->b(Landroid/os/Bundle;)V

    .line 168
    .line 169
    .line 170
    goto :goto_3

    .line 171
    :pswitch_6
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    .line 172
    .line 173
    .line 174
    move-result p1

    .line 175
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 176
    .line 177
    invoke-static {p2, v0}, Lcom/google/android/play/deku/d;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    check-cast v0, Landroid/os/Bundle;

    .line 182
    .line 183
    invoke-static {p2}, Lcom/google/android/play/deku/d;->b(Landroid/os/Parcel;)V

    .line 184
    .line 185
    .line 186
    invoke-virtual {p0, p1}, Lcom/google/android/play/deku/p;->e(I)V

    .line 187
    .line 188
    .line 189
    goto :goto_3

    .line 190
    :pswitch_7
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 191
    .line 192
    .line 193
    move-result-object p1

    .line 194
    if-nez p1, :cond_5

    .line 195
    .line 196
    goto :goto_2

    .line 197
    :cond_5
    const-string v0, "com.google.android.play.deku.protocol.IDekuServiceController"

    .line 198
    .line 199
    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 200
    .line 201
    .line 202
    move-result-object v0

    .line 203
    instance-of v2, v0, Lcom/google/android/play/deku/s;

    .line 204
    .line 205
    if-eqz v2, :cond_6

    .line 206
    .line 207
    move-object v3, v0

    .line 208
    check-cast v3, Lcom/google/android/play/deku/s;

    .line 209
    .line 210
    goto :goto_2

    .line 211
    :cond_6
    new-instance v3, Lcom/google/android/play/deku/r;

    .line 212
    .line 213
    invoke-direct {v3, p1}, Lcom/google/android/play/deku/r;-><init>(Landroid/os/IBinder;)V

    .line 214
    .line 215
    .line 216
    :goto_2
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 217
    .line 218
    invoke-static {p2, p1}, Lcom/google/android/play/deku/d;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 219
    .line 220
    .line 221
    move-result-object p1

    .line 222
    check-cast p1, Landroid/os/Bundle;

    .line 223
    .line 224
    invoke-static {p2}, Lcom/google/android/play/deku/d;->b(Landroid/os/Parcel;)V

    .line 225
    .line 226
    .line 227
    invoke-virtual {p0, v3, p1}, Lcom/google/android/play/deku/p;->c(Lcom/google/android/play/deku/s;Landroid/os/Bundle;)V

    .line 228
    .line 229
    .line 230
    :goto_3
    return v1

    :pswitch_data_0
    .packed-switch 0x1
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
