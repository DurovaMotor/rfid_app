.class public La/f;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements La/b$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        La/f$b;
    }
.end annotation


# static fields
.field private static j:I


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:La/g;

.field private f:La/b;

.field private g:I

.field private h:[B

.field private i:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;La/g;)V
    .locals 2

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 54
    iput-object v0, p0, La/f;->c:Ljava/lang/String;

    .line 55
    iput-object v0, p0, La/f;->d:Ljava/lang/String;

    const/4 v0, 0x0

    .line 62
    iput v0, p0, La/f;->g:I

    const/4 v1, 0x0

    .line 64
    iput-object v1, p0, La/f;->h:[B

    .line 65
    iput v0, p0, La/f;->i:I

    .line 336
    new-instance v0, La/f$a;

    invoke-direct {v0, p0}, La/f$a;-><init>(La/f;)V

    .line 79
    iput-object p2, p0, La/f;->b:Ljava/lang/String;

    .line 80
    iput-object p3, p0, La/f;->c:Ljava/lang/String;

    .line 81
    iput-object p1, p0, La/f;->a:Landroid/content/Context;

    .line 82
    iput-object p4, p0, La/f;->e:La/g;

    return-void
.end method

.method private a(I)V
    .locals 1

    const/16 v0, 0x15

    if-ne p1, v0, :cond_0

    const-string p1, "Received \'NAK\'"

    .line 302
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    const-string p1, "Received NAK"

    .line 303
    invoke-direct {p0, p1}, La/f;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x18

    if-ne p1, v0, :cond_2

    const-string p1, "Received \'CAN\'"

    .line 305
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    .line 306
    iget-object p1, p0, La/f;->e:La/g;

    if-eqz p1, :cond_1

    const-string v0, "Received CAN"

    .line 307
    invoke-interface {p1, v0}, La/g;->a(Ljava/lang/String;)V

    .line 309
    :cond_1
    invoke-virtual {p0}, La/f;->c()V

    :cond_2
    :goto_0
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 2

    .line 316
    iget v0, p0, La/f;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, La/f;->i:I

    .line 317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Fail:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, La/f;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " times"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/d;->b(Ljava/lang/String;)V

    .line 318
    iget v0, p0, La/f;->i:I

    const/4 v1, 0x6

    if-ge v0, v1, :cond_0

    .line 319
    iget-object p1, p0, La/f;->h:[B

    invoke-direct {p0, p1}, La/f;->h([B)V

    goto :goto_0

    .line 322
    :cond_0
    invoke-virtual {p0}, La/f;->c()V

    .line 323
    iget-object v0, p0, La/f;->e:La/g;

    if-eqz v0, :cond_1

    .line 324
    invoke-interface {v0, p1}, La/g;->a(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private c([B)V
    .locals 3

    const/4 v0, 0x0

    .line 263
    aget-byte v1, p1, v0

    const/4 v2, 0x6

    if-ne v1, v2, :cond_0

    const-string p1, "Received \'ACK\'"

    .line 264
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    .line 265
    iput v0, p0, La/f;->i:I

    .line 266
    invoke-direct {p0}, La/f;->e()V

    goto :goto_0

    .line 267
    :cond_0
    aget-byte v1, p1, v0

    const/16 v2, 0x43

    if-ne v1, v2, :cond_1

    const-string p1, "Received \'C\' after sent EOT"

    .line 268
    invoke-direct {p0, p1}, La/f;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 270
    :cond_1
    aget-byte p1, p1, v0

    invoke-direct {p0, p1}, La/f;->a(I)V

    :goto_0
    return-void
.end method

.method private d()V
    .locals 3

    .line 148
    new-instance v0, La/b;

    iget-object v1, p0, La/f;->a:Landroid/content/Context;

    iget-object v2, p0, La/f;->b:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p0}, La/b;-><init>(Landroid/content/Context;Ljava/lang/String;La/b$a;)V

    iput-object v0, p0, La/f;->f:La/b;

    const/4 v0, 0x0

    .line 149
    sput v0, La/f;->j:I

    .line 150
    invoke-static {}, La/h;->c()[B

    move-result-object v0

    .line 151
    invoke-direct {p0, v0}, La/f;->h([B)V

    return-void
.end method

.method private d([B)V
    .locals 3

    const/4 v0, 0x0

    .line 275
    aget-byte v1, p1, v0

    const/4 v2, 0x6

    if-ne v1, v2, :cond_1

    const-string p1, "Received \'ACK\'"

    .line 276
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    .line 277
    invoke-virtual {p0}, La/f;->c()V

    .line 278
    iget-object p1, p0, La/f;->e:La/g;

    if-eqz p1, :cond_0

    const-string p1, "TAG"

    const-string v1, "handleEnd: sendEnd"

    .line 279
    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    iget-object p1, p0, La/f;->e:La/g;

    invoke-interface {p1}, La/g;->a()V

    .line 282
    :cond_0
    iput v0, p0, La/f;->i:I

    goto :goto_0

    .line 283
    :cond_1
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1}, Ljava/lang/String;-><init>([B)V

    const-string v2, "MD5_OK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p1, "Received \'MD5_OK\'"

    .line 284
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    .line 285
    invoke-virtual {p0}, La/f;->c()V

    .line 286
    iget-object p1, p0, La/f;->e:La/g;

    if-eqz p1, :cond_4

    .line 287
    invoke-interface {p1}, La/g;->a()V

    goto :goto_0

    .line 289
    :cond_2
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1}, Ljava/lang/String;-><init>([B)V

    const-string v2, "MD5_ERR"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string p1, "Received \'MD5_ERR\'"

    .line 290
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    .line 291
    invoke-virtual {p0}, La/f;->c()V

    .line 292
    iget-object p1, p0, La/f;->e:La/g;

    if-eqz p1, :cond_4

    const-string v0, "MD5 check failed!!!"

    .line 293
    invoke-interface {p1, v0}, La/g;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 296
    :cond_3
    aget-byte p1, p1, v0

    invoke-direct {p0, p1}, La/f;->a(I)V

    :cond_4
    :goto_0
    return-void
.end method

.method private e()V
    .locals 2

    const/4 v0, 0x4

    .line 188
    sput v0, La/f;->j:I

    const-string v0, "sendEND"

    .line 189
    invoke-static {v0}, La/d;->b(Ljava/lang/String;)V

    .line 190
    iget-object v0, p0, La/f;->e:La/g;

    if-eqz v0, :cond_0

    .line 192
    :try_start_0
    invoke-static {}, La/h;->b()[B

    move-result-object v1

    invoke-interface {v0, v1}, La/g;->a([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 194
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private e([B)V
    .locals 4

    .line 240
    array-length v0, p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    aget-byte v0, p1, v2

    const/4 v3, 0x6

    if-ne v0, v3, :cond_1

    const-string p1, "Received \'ACK\'"

    .line 241
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    .line 242
    iput v2, p0, La/f;->i:I

    .line 243
    iget p1, p0, La/f;->g:I

    iget-object v0, p0, La/f;->h:[B

    array-length v0, v0

    add-int/2addr p1, v0

    iput p1, p0, La/f;->g:I

    .line 245
    :try_start_0
    iget-object v0, p0, La/f;->e:La/g;

    if-eqz v0, :cond_0

    .line 246
    iget-object v0, p0, La/f;->e:La/g;

    iget-object v1, p0, La/f;->f:La/b;

    invoke-virtual {v1}, La/b;->a()I

    move-result v1

    invoke-interface {v0, p1, v1}, La/g;->a(II)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 249
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 251
    :cond_0
    :goto_0
    iget-object p1, p0, La/f;->f:La/b;

    invoke-virtual {p1}, La/b;->b()V

    goto :goto_1

    .line 253
    :cond_1
    array-length v0, p1

    if-ne v0, v1, :cond_2

    aget-byte v0, p1, v2

    const/16 v1, 0x43

    if-ne v0, v1, :cond_2

    const-string p1, "Received \'C\'"

    .line 254
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    const-string p1, "Received \'C\' after sent file data"

    .line 256
    invoke-direct {p0, p1}, La/f;->a(Ljava/lang/String;)V

    goto :goto_1

    .line 258
    :cond_2
    aget-byte p1, p1, v2

    invoke-direct {p0, p1}, La/f;->a(I)V

    :goto_1
    return-void
.end method

.method private f()V
    .locals 2

    const/4 v0, 0x3

    .line 180
    sput v0, La/f;->j:I

    const-string v0, "sendEOT"

    .line 181
    invoke-static {v0}, La/d;->b(Ljava/lang/String;)V

    .line 182
    iget-object v0, p0, La/f;->e:La/g;

    if-eqz v0, :cond_0

    .line 183
    invoke-static {}, La/h;->a()[B

    move-result-object v1

    invoke-interface {v0, v1}, La/g;->a([B)V

    :cond_0
    return-void
.end method

.method private f([B)V
    .locals 4

    .line 227
    array-length v0, p1

    const/16 v1, 0x43

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    aget-byte v0, p1, v2

    const/4 v3, 0x6

    if-ne v0, v3, :cond_0

    const/4 v0, 0x1

    aget-byte v0, p1, v0

    if-ne v0, v1, :cond_0

    const-string p1, "Received \'ACK C\'"

    .line 228
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    .line 229
    iput v2, p0, La/f;->i:I

    .line 230
    invoke-direct {p0}, La/f;->h()V

    goto :goto_0

    .line 231
    :cond_0
    aget-byte v0, p1, v2

    if-ne v0, v1, :cond_1

    const-string p1, "Received \'C\'"

    .line 232
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    const-string p1, "Received \'C\' without \'ACK\' after sent file name"

    .line 233
    invoke-direct {p0, p1}, La/f;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 235
    :cond_1
    aget-byte p1, p1, v2

    invoke-direct {p0, p1}, La/f;->a(I)V

    :goto_0
    return-void
.end method

.method private g()V
    .locals 3

    const/4 v0, 0x1

    .line 155
    sput v0, La/f;->j:I

    const-string v0, "sendFileName"

    .line 156
    invoke-static {v0}, La/d;->b(Ljava/lang/String;)V

    .line 158
    :try_start_0
    iget-object v0, p0, La/f;->f:La/b;

    invoke-virtual {v0}, La/b;->a()I

    move-result v0

    .line 159
    iget-object v1, p0, La/f;->c:Ljava/lang/String;

    iget-object v2, p0, La/f;->d:Ljava/lang/String;

    invoke-static {v1, v0, v2}, La/h;->a(Ljava/lang/String;ILjava/lang/String;)[B

    move-result-object v0

    .line 161
    invoke-direct {p0, v0}, La/f;->h([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 163
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private g([B)V
    .locals 2

    const/4 v0, 0x0

    .line 215
    aget-byte p1, p1, v0

    const/16 v1, 0x43

    if-ne p1, v1, :cond_0

    const-string p1, "Received \'C\'"

    .line 217
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    .line 218
    iput v0, p0, La/f;->i:I

    .line 219
    invoke-direct {p0}, La/f;->g()V

    goto :goto_0

    .line 221
    :cond_0
    invoke-direct {p0, p1}, La/f;->a(I)V

    :goto_0
    return-void
.end method

.method private h()V
    .locals 1

    const/4 v0, 0x2

    .line 168
    sput v0, La/f;->j:I

    const-string v0, "startSendFileData"

    .line 169
    invoke-static {v0}, La/d;->b(Ljava/lang/String;)V

    .line 170
    iget-object v0, p0, La/f;->f:La/b;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private h([B)V
    .locals 1

    .line 200
    iget-object v0, p0, La/f;->e:La/g;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 201
    iput-object p1, p0, La/f;->h:[B

    .line 205
    invoke-interface {v0, p1}, La/g;->a([B)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a()V
    .locals 0

    .line 332
    invoke-direct {p0}, La/f;->f()V

    return-void
.end method

.method public a([B)V
    .locals 0

    .line 176
    invoke-direct {p0, p1}, La/f;->h([B)V

    return-void
.end method

.method public b()V
    .locals 0

    .line 90
    invoke-direct {p0}, La/f;->d()V

    return-void
.end method

.method public b([B)V
    .locals 2

    if-eqz p1, :cond_5

    .line 116
    array-length v0, p1

    if-lez v0, :cond_5

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "YModem received "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " bytes."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/d;->b(Ljava/lang/String;)V

    .line 118
    sget v0, La/f;->j:I

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 132
    :cond_0
    invoke-direct {p0, p1}, La/f;->d([B)V

    goto :goto_0

    .line 129
    :cond_1
    invoke-direct {p0, p1}, La/f;->c([B)V

    goto :goto_0

    .line 126
    :cond_2
    invoke-direct {p0, p1}, La/f;->e([B)V

    goto :goto_0

    .line 123
    :cond_3
    invoke-direct {p0, p1}, La/f;->f([B)V

    goto :goto_0

    .line 120
    :cond_4
    invoke-direct {p0, p1}, La/f;->g([B)V

    goto :goto_0

    :cond_5
    const-string p1, "The terminal do responsed something, but received nothing??"

    .line 138
    invoke-static {p1}, La/d;->b(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public c()V
    .locals 2

    const/4 v0, 0x0

    .line 100
    iput v0, p0, La/f;->g:I

    const/4 v1, 0x0

    .line 101
    iput-object v1, p0, La/f;->h:[B

    .line 102
    iput v0, p0, La/f;->i:I

    .line 103
    iget-object v0, p0, La/f;->f:La/b;

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0}, La/b;->c()V

    :cond_0
    return-void
.end method
