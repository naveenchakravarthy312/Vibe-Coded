.class public Lcom/google/android/play/deku/j$/util/concurrent/n;
.super Ljava/lang/Object;
.source "r8-map-id-bb91944b082bf4b7fbd41b6e2b3f121d681bdc5ad0cdf9802a2430155b14e3ec"


# instance fields
.field public a:[Lcom/google/android/play/deku/j$/util/concurrent/j;

.field public b:Lcom/google/android/play/deku/j$/util/concurrent/j;

.field public c:Lcom/google/android/play/deku/j$/util/concurrent/m;

.field public d:Lcom/google/android/play/deku/j$/util/concurrent/m;

.field public e:I

.field public f:I

.field public final g:I

.field public final h:I


# direct methods
.method public constructor <init>([Lcom/google/android/play/deku/j$/util/concurrent/j;II)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->a:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 5
    .line 6
    iput p2, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->h:I

    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    iput p1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->e:I

    .line 10
    .line 11
    iput p1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->f:I

    .line 12
    .line 13
    iput p3, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->g:I

    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    iput-object p1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->b:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final a()Lcom/google/android/play/deku/j$/util/concurrent/j;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->b:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, v0, Lcom/google/android/play/deku/j$/util/concurrent/j;->d:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 6
    .line 7
    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iput-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->b:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 10
    .line 11
    return-object v0

    .line 12
    :cond_1
    iget v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->f:I

    .line 13
    .line 14
    iget v1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->g:I

    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    if-ge v0, v1, :cond_9

    .line 18
    .line 19
    iget-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->a:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 20
    .line 21
    if-eqz v0, :cond_9

    .line 22
    .line 23
    array-length v1, v0

    .line 24
    iget v3, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->e:I

    .line 25
    .line 26
    if-le v1, v3, :cond_9

    .line 27
    .line 28
    if-gez v3, :cond_2

    .line 29
    .line 30
    goto/16 :goto_4

    .line 31
    .line 32
    :cond_2
    invoke-static {v0, v3}, Lcom/google/android/play/deku/j$/util/concurrent/ConcurrentHashMap;->j([Lcom/google/android/play/deku/j$/util/concurrent/j;I)Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    if-eqz v4, :cond_6

    .line 37
    .line 38
    iget v5, v4, Lcom/google/android/play/deku/j$/util/concurrent/j;->a:I

    .line 39
    .line 40
    if-gez v5, :cond_6

    .line 41
    .line 42
    instance-of v5, v4, Lcom/google/android/play/deku/j$/util/concurrent/f;

    .line 43
    .line 44
    if-eqz v5, :cond_4

    .line 45
    .line 46
    check-cast v4, Lcom/google/android/play/deku/j$/util/concurrent/f;

    .line 47
    .line 48
    iget-object v4, v4, Lcom/google/android/play/deku/j$/util/concurrent/f;->e:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 49
    .line 50
    iput-object v4, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->a:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 51
    .line 52
    iget-object v4, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->d:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 53
    .line 54
    if-eqz v4, :cond_3

    .line 55
    .line 56
    iget-object v5, v4, Lcom/google/android/play/deku/j$/util/concurrent/m;->d:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 57
    .line 58
    iput-object v5, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->d:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_3
    new-instance v4, Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 62
    .line 63
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 64
    .line 65
    .line 66
    :goto_1
    iput-object v0, v4, Lcom/google/android/play/deku/j$/util/concurrent/m;->c:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 67
    .line 68
    iput v1, v4, Lcom/google/android/play/deku/j$/util/concurrent/m;->a:I

    .line 69
    .line 70
    iput v3, v4, Lcom/google/android/play/deku/j$/util/concurrent/m;->b:I

    .line 71
    .line 72
    iget-object v0, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->c:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 73
    .line 74
    iput-object v0, v4, Lcom/google/android/play/deku/j$/util/concurrent/m;->d:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 75
    .line 76
    iput-object v4, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->c:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 77
    .line 78
    move-object v0, v2

    .line 79
    goto :goto_0

    .line 80
    :cond_4
    instance-of v0, v4, Lcom/google/android/play/deku/j$/util/concurrent/o;

    .line 81
    .line 82
    if-eqz v0, :cond_5

    .line 83
    .line 84
    check-cast v4, Lcom/google/android/play/deku/j$/util/concurrent/o;

    .line 85
    .line 86
    iget-object v0, v4, Lcom/google/android/play/deku/j$/util/concurrent/o;->f:Lcom/google/android/play/deku/j$/util/concurrent/p;

    .line 87
    .line 88
    goto :goto_2

    .line 89
    :cond_5
    move-object v0, v2

    .line 90
    goto :goto_2

    .line 91
    :cond_6
    move-object v0, v4

    .line 92
    :goto_2
    iget-object v4, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->c:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 93
    .line 94
    if-eqz v4, :cond_8

    .line 95
    .line 96
    :goto_3
    iget-object v3, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->c:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 97
    .line 98
    iget v4, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->e:I

    .line 99
    .line 100
    if-eqz v3, :cond_7

    .line 101
    .line 102
    iget v5, v3, Lcom/google/android/play/deku/j$/util/concurrent/m;->a:I

    .line 103
    .line 104
    add-int/2addr v4, v5

    .line 105
    iput v4, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->e:I

    .line 106
    .line 107
    if-lt v4, v1, :cond_0

    .line 108
    .line 109
    iget v1, v3, Lcom/google/android/play/deku/j$/util/concurrent/m;->b:I

    .line 110
    .line 111
    iput v1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->e:I

    .line 112
    .line 113
    iget-object v1, v3, Lcom/google/android/play/deku/j$/util/concurrent/m;->c:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 114
    .line 115
    iput-object v1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->a:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 116
    .line 117
    iput-object v2, v3, Lcom/google/android/play/deku/j$/util/concurrent/m;->c:[Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 118
    .line 119
    iget-object v1, v3, Lcom/google/android/play/deku/j$/util/concurrent/m;->d:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 120
    .line 121
    iget-object v4, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->d:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 122
    .line 123
    iput-object v4, v3, Lcom/google/android/play/deku/j$/util/concurrent/m;->d:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 124
    .line 125
    iput-object v1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->c:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 126
    .line 127
    iput-object v3, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->d:Lcom/google/android/play/deku/j$/util/concurrent/m;

    .line 128
    .line 129
    move v1, v5

    .line 130
    goto :goto_3

    .line 131
    :cond_7
    iget v2, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->h:I

    .line 132
    .line 133
    add-int/2addr v4, v2

    .line 134
    iput v4, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->e:I

    .line 135
    .line 136
    if-lt v4, v1, :cond_0

    .line 137
    .line 138
    iget v1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->f:I

    .line 139
    .line 140
    add-int/lit8 v1, v1, 0x1

    .line 141
    .line 142
    iput v1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->f:I

    .line 143
    .line 144
    iput v1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->e:I

    .line 145
    .line 146
    goto/16 :goto_0

    .line 147
    .line 148
    :cond_8
    iget v2, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->h:I

    .line 149
    .line 150
    add-int/2addr v3, v2

    .line 151
    iput v3, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->e:I

    .line 152
    .line 153
    if-lt v3, v1, :cond_0

    .line 154
    .line 155
    iget v1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->f:I

    .line 156
    .line 157
    add-int/lit8 v1, v1, 0x1

    .line 158
    .line 159
    iput v1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->f:I

    .line 160
    .line 161
    iput v1, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->e:I

    .line 162
    .line 163
    goto/16 :goto_0

    .line 164
    .line 165
    :cond_9
    :goto_4
    iput-object v2, p0, Lcom/google/android/play/deku/j$/util/concurrent/n;->b:Lcom/google/android/play/deku/j$/util/concurrent/j;

    .line 166
    .line 167
    return-object v2
.end method
