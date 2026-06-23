.class public La/h;
.super Ljava/lang/Object;
.source ""


# static fields
.field private static final a:[B

.field private static b:La/a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x5

    new-array v0, v0, [B

    .line 22
    fill-array-data v0, :array_0

    sput-object v0, La/h;->a:[B

    .line 29
    new-instance v0, La/a;

    invoke-direct {v0}, La/a;-><init>()V

    sput-object v0, La/h;->b:La/a;

    return-void

    :array_0
    .array-data 1
        -0x43t
        0x0t
        0x15t
        0x0t
        -0x58t
    .end array-data
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1

    .line 121
    new-instance v0, La/c;

    invoke-direct {v0}, La/c;-><init>()V

    invoke-virtual {v0, p0, p1}, La/c;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public static a()[B
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [B

    const/4 v1, 0x0

    const/4 v2, 0x4

    aput-byte v2, v0, v1

    return-object v0
.end method

.method private static a(BB)[B
    .locals 4

    .line 126
    rem-int/lit16 p0, p0, 0x256

    int-to-byte p0, p0

    not-int v0, p0

    int-to-byte v0, v0

    const/4 v1, 0x1

    new-array v2, v1, [B

    const/4 v3, 0x0

    aput-byte p1, v2, v3

    new-array p1, v1, [B

    aput-byte p0, p1, v3

    new-array p0, v1, [B

    aput-byte v0, p0, v3

    .line 129
    invoke-static {v2, p1, p0}, La/h;->a([B[B[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/String;ILjava/lang/String;)[B
    .locals 3

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 52
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "byteFileSize = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/d;->a(Ljava/lang/String;)V

    .line 55
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    const/4 v0, 0x1

    new-array v1, v0, [B

    const/4 v2, 0x0

    aput-byte v2, v1, v2

    invoke-static {p0, v1, p1}, La/h;->a([B[B[B)[B

    move-result-object p0

    new-array p1, v0, [B

    aput-byte v2, p1, v2

    .line 61
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    .line 59
    invoke-static {p0, p1, p2}, La/h;->a([B[B[B)[B

    move-result-object p0

    const/16 p1, 0x400

    invoke-static {p0, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    .line 64
    invoke-static {p0, p1, v2}, La/h;->a([BIB)[B

    move-result-object p0

    return-object p0
.end method

.method public static a([BIB)[B
    .locals 2

    .line 77
    array-length v0, p0

    const/16 v1, 0x400

    if-ne v0, v1, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    invoke-static {p2, v0}, La/h;->a(BB)[B

    move-result-object p2

    .line 80
    array-length v0, p0

    if-ge p1, v0, :cond_1

    .line 82
    :goto_1
    array-length v0, p0

    if-ge p1, v0, :cond_1

    const/16 v0, 0x1a

    .line 83
    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 89
    :cond_1
    sget-object p1, La/h;->b:La/a;

    invoke-virtual {p1, p0}, La/a;->a([B)J

    move-result-wide v0

    long-to-int p1, v0

    int-to-short p1, p1

    .line 90
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 91
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 92
    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 93
    invoke-virtual {v1}, Ljava/io/DataOutputStream;->close()V

    .line 95
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 97
    invoke-static {p2, p0, p1}, La/h;->a([B[B[B)[B

    move-result-object p0

    return-object p0
.end method

.method private static a([B[B[B)[B
    .locals 6

    .line 135
    array-length v0, p0

    .line 136
    array-length v1, p1

    .line 137
    array-length v2, p2

    add-int v3, v0, v1

    add-int v4, v3, v2

    .line 138
    new-array v4, v4, [B

    const/4 v5, 0x0

    .line 139
    invoke-static {p0, v5, v4, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 140
    invoke-static {p1, v5, v4, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 141
    invoke-static {p2, v5, v4, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v4
.end method

.method public static b()[B
    .locals 3

    const/16 v0, 0x400

    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 112
    invoke-static {v1, v0, v2}, La/h;->a([BIB)[B

    move-result-object v0

    return-object v0
.end method

.method public static c()[B
    .locals 1

    .line 36
    sget-object v0, La/h;->a:[B

    return-object v0
.end method
