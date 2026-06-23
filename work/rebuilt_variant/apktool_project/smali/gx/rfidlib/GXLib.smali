.class public Lgx/rfidlib/GXLib;
.super Lcom/uhf/base/UHFManager;
.source "GXLib.java"


# instance fields
.field private final client:Lcom/idata/gg/reader/api/dal/GClient;

.field private fasTidMode:Z

.field private queue:Ljava/util/concurrent/ConcurrentLinkedQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private readFilter:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

.field private readReserved:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;

.field private readTagMode:I

.field private readTid:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

.field private readUserdata:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;

.field private rfidProtocol:I

.field private final singleLock:[Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/uhf/base/UHFManager;-><init>()V

    .line 21
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/dal/GClient;-><init>()V

    iput-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lgx/rfidlib/GXLib;->readTagMode:I

    .line 27
    iput-boolean v0, p0, Lgx/rfidlib/GXLib;->fasTidMode:Z

    .line 28
    iput v0, p0, Lgx/rfidlib/GXLib;->rfidProtocol:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 31
    iput-object v0, p0, Lgx/rfidlib/GXLib;->singleLock:[Ljava/lang/Object;

    .line 34
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Lcom/uhf/base/UHFManager;-><init>()V

    .line 21
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/dal/GClient;-><init>()V

    iput-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lgx/rfidlib/GXLib;->readTagMode:I

    .line 27
    iput-boolean v0, p0, Lgx/rfidlib/GXLib;->fasTidMode:Z

    .line 28
    iput v0, p0, Lgx/rfidlib/GXLib;->rfidProtocol:I

    new-array v0, v0, [Ljava/lang/Object;

    .line 31
    iput-object v0, p0, Lgx/rfidlib/GXLib;->singleLock:[Ljava/lang/Object;

    .line 38
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    .line 39
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object p1, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    return-void
.end method

.method static synthetic access$000(Lgx/rfidlib/GXLib;)Z
    .locals 0

    .line 19
    iget-boolean p0, p0, Lgx/rfidlib/GXLib;->fasTidMode:Z

    return p0
.end method

.method static synthetic access$100(Lgx/rfidlib/GXLib;)Ljava/util/concurrent/ConcurrentLinkedQueue;
    .locals 0

    .line 19
    iget-object p0, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    return-object p0
.end method

.method static synthetic access$200(Lgx/rfidlib/GXLib;)I
    .locals 0

    .line 19
    iget p0, p0, Lgx/rfidlib/GXLib;->readTagMode:I

    return p0
.end method

.method static synthetic access$300(Lgx/rfidlib/GXLib;)[Ljava/lang/Object;
    .locals 0

    .line 19
    iget-object p0, p0, Lgx/rfidlib/GXLib;->singleLock:[Ljava/lang/Object;

    return-object p0
.end method

.method private callSingleTagEvent(I)V
    .locals 2

    .line 186
    iget v0, p0, Lgx/rfidlib/GXLib;->rfidProtocol:I

    if-nez v0, :cond_0

    .line 187
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$10;

    invoke-direct {v1, p0, p1}, Lgx/rfidlib/GXLib$10;-><init>(Lgx/rfidlib/GXLib;I)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTagEpcLog:Lcom/idata/gg/reader/api/dal/HandlerTagEpcLog;

    .line 208
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v0, Lgx/rfidlib/GXLib$11;

    invoke-direct {v0, p0}, Lgx/rfidlib/GXLib$11;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v0, p1, Lcom/idata/gg/reader/api/dal/GClient;->onTagEpcOver:Lcom/idata/gg/reader/api/dal/HandlerTagEpcOver;

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 218
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$12;

    invoke-direct {v1, p0, p1}, Lgx/rfidlib/GXLib$12;-><init>(Lgx/rfidlib/GXLib;I)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bLog:Lcom/idata/gg/reader/api/dal/HandlerTag6bLog;

    .line 230
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v0, Lgx/rfidlib/GXLib$13;

    invoke-direct {v0, p0}, Lgx/rfidlib/GXLib$13;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v0, p1, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bOver:Lcom/idata/gg/reader/api/dal/HandlerTag6bOver;

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 240
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$14;

    invoke-direct {v1, p0, p1}, Lgx/rfidlib/GXLib$14;-><init>(Lgx/rfidlib/GXLib;I)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGJbLog;

    .line 258
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v0, Lgx/rfidlib/GXLib$15;

    invoke-direct {v0, p0}, Lgx/rfidlib/GXLib$15;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v0, p1, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbOver:Lcom/idata/gg/reader/api/dal/HandlerTagGJbOver;

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 268
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$16;

    invoke-direct {v1, p0, p1}, Lgx/rfidlib/GXLib$16;-><init>(Lgx/rfidlib/GXLib;I)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGbLog;

    .line 286
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v0, Lgx/rfidlib/GXLib$17;

    invoke-direct {v0, p0}, Lgx/rfidlib/GXLib$17;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v0, p1, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbOver:Lcom/idata/gg/reader/api/dal/HandlerTagGbOver;

    :cond_3
    :goto_0
    return-void
.end method

.method private callTagEvent()V
    .locals 2

    .line 73
    iget v0, p0, Lgx/rfidlib/GXLib;->rfidProtocol:I

    if-nez v0, :cond_0

    .line 74
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$2;

    invoke-direct {v1, p0}, Lgx/rfidlib/GXLib$2;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTagEpcLog:Lcom/idata/gg/reader/api/dal/HandlerTagEpcLog;

    .line 105
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$3;

    invoke-direct {v1, p0}, Lgx/rfidlib/GXLib$3;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTagEpcOver:Lcom/idata/gg/reader/api/dal/HandlerTagEpcOver;

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 112
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$4;

    invoke-direct {v1, p0}, Lgx/rfidlib/GXLib$4;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bLog:Lcom/idata/gg/reader/api/dal/HandlerTag6bLog;

    .line 126
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$5;

    invoke-direct {v1, p0}, Lgx/rfidlib/GXLib$5;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bOver:Lcom/idata/gg/reader/api/dal/HandlerTag6bOver;

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 133
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$6;

    invoke-direct {v1, p0}, Lgx/rfidlib/GXLib$6;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbOver:Lcom/idata/gg/reader/api/dal/HandlerTagGJbOver;

    .line 139
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$7;

    invoke-direct {v1, p0}, Lgx/rfidlib/GXLib$7;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGJbLog;

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 158
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$8;

    invoke-direct {v1, p0}, Lgx/rfidlib/GXLib$8;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGbLog;

    .line 176
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$9;

    invoke-direct {v1, p0}, Lgx/rfidlib/GXLib$9;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bOver:Lcom/idata/gg/reader/api/dal/HandlerTag6bOver;

    :cond_3
    :goto_0
    return-void
.end method

.method private getPc(I)Ljava/lang/String;
    .locals 1

    shl-int/lit8 p1, p1, 0xb

    .line 1246
    invoke-static {}, Lcom/idata/gg/reader/api/utils/BitBuffer;->allocateDynamic()Lcom/idata/gg/reader/api/utils/BitBuffer;

    move-result-object v0

    .line 1247
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/utils/BitBuffer;->put(I)Lcom/idata/gg/reader/api/utils/BitBuffer;

    const/16 p1, 0x10

    .line 1248
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/utils/BitBuffer;->position(I)Lcom/idata/gg/reader/api/utils/BitBuffer;

    const/4 p1, 0x2

    new-array p1, p1, [B

    .line 1250
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/utils/BitBuffer;->get([B)[B

    .line 1251
    invoke-static {p1}, Lcom/idata/gg/reader/api/utils/HexUtils;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private padLeft(Ljava/lang/String;IC)Ljava/lang/String;
    .locals 4

    .line 1231
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int v0, p2, v0

    if-gtz v0, :cond_0

    return-object p1

    .line 1236
    :cond_0
    new-array v0, p2, [C

    .line 1237
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1238
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    :goto_0
    if-ge p1, p2, :cond_1

    .line 1239
    aput-char p3, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 1241
    :cond_1
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([C)V

    return-object p1
.end method


# virtual methods
.method public call6BAnd6CTagEvent()V
    .locals 2

    .line 300
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$18;

    invoke-direct {v1, p0}, Lgx/rfidlib/GXLib$18;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTagEpcLog:Lcom/idata/gg/reader/api/dal/HandlerTagEpcLog;

    .line 309
    iget-object v0, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v1, Lgx/rfidlib/GXLib$19;

    invoke-direct {v1, p0}, Lgx/rfidlib/GXLib$19;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bLog:Lcom/idata/gg/reader/api/dal/HandlerTag6bLog;

    return-void
.end method

.method public checkLockTag6B(ILjava/lang/String;)Z
    .locals 3

    .line 1060
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6bGet;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6bGet;-><init>()V

    const-wide/16 v1, 0x1

    .line 1061
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6bGet;->setAntennaEnable(Ljava/lang/Long;)V

    .line 1062
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6bGet;->setLockIndex(I)V

    .line 1063
    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6bGet;->setHexMatchTid(Ljava/lang/String;)V

    .line 1064
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1065
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6bGet;->getRtCode()B

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "-->"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6bGet;->getRtMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "lockTag6B"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1066
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6bGet;->getRtCode()B

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public filterSet(IIILjava/lang/String;I)Z
    .locals 0

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    const/4 p1, 0x0

    .line 550
    iput-object p1, p0, Lgx/rfidlib/GXLib;->readFilter:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    goto :goto_0

    .line 552
    :cond_0
    new-instance p5, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-direct {p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>()V

    iput-object p5, p0, Lgx/rfidlib/GXLib;->readFilter:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    .line 553
    invoke-virtual {p5, p1}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;->setArea(I)V

    .line 554
    iget-object p1, p0, Lgx/rfidlib/GXLib;->readFilter:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;->setBitStart(I)V

    .line 555
    iget-object p1, p0, Lgx/rfidlib/GXLib;->readFilter:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-virtual {p1, p3}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;->setBitLength(I)V

    .line 556
    iget-object p1, p0, Lgx/rfidlib/GXLib;->readFilter:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-virtual {p1, p4}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;->setHexData(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public filterSetGB(ILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public firmwareVerGet()Ljava/lang/String;
    .locals 2

    .line 717
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetBaseVersion;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetBaseVersion;-><init>()V

    .line 718
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 719
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetBaseVersion;->getRtCode()B

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetBaseVersion;->getBaseVersions()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public frequenceRange_Get()[I
    .locals 5

    .line 858
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetFrequency;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetFrequency;-><init>()V

    .line 859
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 860
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetFrequency;->getListFreqCursor()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 861
    new-array v2, v1, [I

    .line 862
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetFrequency;->getRtCode()B

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 864
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetFrequency;->getListFreqCursor()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 867
    :cond_0
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetFrequency;->getRtCode()B

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    return-object v2
.end method

.method public frequenceRange_Set(II[II)I
    .locals 2

    .line 843
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFrequency;

    invoke-direct {p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFrequency;-><init>()V

    const/4 p4, 0x0

    .line 844
    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFrequency;->setAutomatically(Ljava/lang/Boolean;)V

    .line 845
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 846
    :goto_0
    array-length v1, p3

    if-ge p4, v1, :cond_0

    .line 847
    aget v1, p3, p4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 849
    :cond_0
    invoke-virtual {p2, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFrequency;->setListFreqCursor(Ljava/util/List;)V

    .line 850
    invoke-virtual {p2, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFrequency;->setPowerDownSave(I)V

    .line 851
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 852
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFrequency;->getRtCode()B

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "-->"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFrequency;->getRtMsg()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "SetFrequency"

    invoke-static {p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 853
    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFrequency;->getRtCode()B

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, -0x1

    :goto_1
    return p1
.end method

.method public frequencyModeGet()I
    .locals 3

    .line 363
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetFreqRange;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetFreqRange;-><init>()V

    .line 364
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 365
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetFreqRange;->getFreqRangeIndex()I

    move-result v1

    .line 366
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetFreqRange;->getRtCode()B

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    if-ne v1, v2, :cond_2

    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    const/4 v0, 0x4

    if-ne v1, v0, :cond_3

    const/4 v1, 0x2

    :cond_3
    :goto_0
    return v1
.end method

.method public frequencyModeGetNotFixedFreq()I
    .locals 1

    .line 371
    invoke-virtual {p0}, Lgx/rfidlib/GXLib;->frequencyModeGet()I

    move-result v0

    return v0
.end method

.method public frequencyModeSet(I)Z
    .locals 4

    .line 339
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v2, :cond_2

    const/4 v3, 0x2

    if-eq p1, v3, :cond_1

    const/4 v3, 0x3

    if-eq p1, v3, :cond_0

    goto :goto_0

    .line 351
    :cond_0
    invoke-virtual {v0, v3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->setFreqRangeIndex(I)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x4

    .line 348
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->setFreqRangeIndex(I)V

    goto :goto_0

    .line 345
    :cond_2
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->setFreqRangeIndex(I)V

    goto :goto_0

    .line 342
    :cond_3
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->setFreqRangeIndex(I)V

    .line 357
    :goto_0
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 358
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->getRtCode()B

    move-result p1

    if-nez p1, :cond_4

    move v1, v2

    :cond_4
    return v1
.end method

.method public getGen2Decode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGen2Target()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGroupReadMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getLibVer()Ljava/lang/String;
    .locals 1

    const-string v0, "1.4.03"

    return-object v0
.end method

.method public getLossPower(I)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getModuleTemp()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPowerCompensationr()[I
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    return-object v0
.end method

.method public getRFIDProtocolStandard()I
    .locals 1

    .line 878
    iget v0, p0, Lgx/rfidlib/GXLib;->rfidProtocol:I

    return v0
.end method

.method public getReadWritePower()[I
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    return-object v0
.end method

.method public getUHFModuleType()Ljava/lang/String;
    .locals 1

    .line 818
    sget-object v0, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-virtual {v0}, Lcom/uhf/base/UHFModuleType;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hardwareVerGet()Ljava/lang/String;
    .locals 1

    .line 712
    invoke-virtual {p0}, Lgx/rfidlib/GXLib;->firmwareVerGet()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public inventoryISO6BAnd6CTag(ZII)Z
    .locals 6

    .line 471
    iget-object v0, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 472
    invoke-virtual {p0}, Lgx/rfidlib/GXLib;->call6BAnd6CTagEvent()V

    .line 474
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryHybrid;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryHybrid;-><init>()V

    const-wide/16 v1, 0x1

    .line 475
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryHybrid;->setAntennaEnable(Ljava/lang/Long;)V

    const/4 v1, 0x1

    .line 476
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryHybrid;->setInventoryMode(I)V

    .line 479
    new-instance v2, Lcom/idata/gg/reader/api/protocol/gx/HybridEpcParam;

    invoke-direct {v2}, Lcom/idata/gg/reader/api/protocol/gx/HybridEpcParam;-><init>()V

    .line 480
    new-instance v3, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    const/4 v4, 0x0

    const/4 v5, 0x6

    invoke-direct {v3, v4, v5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;-><init>(II)V

    invoke-virtual {v2, v3}, Lcom/idata/gg/reader/api/protocol/gx/HybridEpcParam;->setReadTid(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;)V

    if-eqz p1, :cond_0

    .line 482
    new-instance v3, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;

    invoke-direct {v3, p2, p3}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;-><init>(II)V

    invoke-virtual {v2, v3}, Lcom/idata/gg/reader/api/protocol/gx/HybridEpcParam;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;)V

    .line 483
    :cond_0
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryHybrid;->setHybridEpcParam(Lcom/idata/gg/reader/api/protocol/gx/HybridEpcParam;)V

    .line 486
    new-instance v2, Lcom/idata/gg/reader/api/protocol/gx/Hybrid6bParam;

    invoke-direct {v2}, Lcom/idata/gg/reader/api/protocol/gx/Hybrid6bParam;-><init>()V

    .line 487
    invoke-virtual {v2, v4}, Lcom/idata/gg/reader/api/protocol/gx/Hybrid6bParam;->setArea(I)V

    if-eqz p1, :cond_1

    .line 489
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;

    invoke-direct {p1, p2, p3}, Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;-><init>(II)V

    invoke-virtual {v2, p1}, Lcom/idata/gg/reader/api/protocol/gx/Hybrid6bParam;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;)V

    .line 490
    :cond_1
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryHybrid;->setHybrid6bParam(Lcom/idata/gg/reader/api/protocol/gx/Hybrid6bParam;)V

    .line 492
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 494
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryHybrid;->getRtCode()B

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    move v1, v4

    :goto_0
    return v1
.end method

.method public inventoryModelGet()I
    .locals 2

    .line 797
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetBaseband;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetBaseband;-><init>()V

    .line 798
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 799
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetBaseband;->getqValue()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public inventoryModelSet(IZ)Z
    .locals 2

    .line 789
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetBaseband;

    invoke-direct {p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetBaseband;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    if-ne p1, v1, :cond_1

    const/4 p1, 0x4

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    .line 790
    :goto_0
    invoke-virtual {p2, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetBaseband;->setqValue(I)V

    .line 791
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 792
    invoke-virtual {p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetBaseband;->getRtCode()B

    move-result p1

    if-nez p1, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method public inventoryWaitTime_Get()[I
    .locals 4

    .line 833
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetAutoDormancy;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetAutoDormancy;-><init>()V

    .line 834
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 835
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetAutoDormancy;->getRtCode()B

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x0

    .line 838
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetAutoDormancy;->getReadTime()I

    move-result v3

    if-gez v3, :cond_1

    const/4 v3, -0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetAutoDormancy;->getReadTime()I

    move-result v3

    :goto_0
    aput v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetAutoDormancy;->getFreeTime()I

    move-result v0

    aput v0, v1, v2

    return-object v1
.end method

.method public inventoryWaitTime_Set(IIZ)Z
    .locals 3

    .line 823
    new-instance p3, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetAutoDormancy;

    invoke-direct {p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetAutoDormancy;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gtz p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 824
    :goto_0
    invoke-virtual {p3, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetAutoDormancy;->setOnOff(I)V

    .line 825
    invoke-virtual {p3, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetAutoDormancy;->setFreeTime(I)V

    if-gez p1, :cond_1

    const/high16 p1, -0x80000000

    .line 826
    :cond_1
    invoke-virtual {p3, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetAutoDormancy;->setReadTime(I)V

    .line 827
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, p3}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 828
    invoke-virtual {p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetAutoDormancy;->getRtCode()B

    move-result p1

    if-nez p1, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method public killGBTag(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public killTag(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 4

    .line 685
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;-><init>()V

    const-wide/16 v1, 0x1

    .line 686
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setAntennaEnable(Ljava/lang/Long;)V

    const/4 v2, 0x0

    .line 687
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setArea(I)V

    .line 688
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setStart(I)V

    .line 689
    new-instance v3, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-direct {v3, p2, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    if-eqz p2, :cond_0

    .line 691
    invoke-virtual {v0, v3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 693
    :cond_0
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setHexWriteData(Ljava/lang/String;)V

    .line 694
    iget-object p3, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p3, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 695
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtCode()B

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, "-->"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtMsg()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p5, "killPass"

    invoke-static {p5, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 696
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtCode()B

    move-result p3

    if-nez p3, :cond_2

    .line 697
    new-instance p3, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyEpc;

    invoke-direct {p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyEpc;-><init>()V

    .line 698
    invoke-virtual {p3, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyEpc;->setAntennaEnable(Ljava/lang/Long;)V

    if-eqz p2, :cond_1

    .line 700
    invoke-virtual {p3, v3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyEpc;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 702
    :cond_1
    invoke-virtual {p3, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyEpc;->setHexPassword(Ljava/lang/String;)V

    .line 703
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, p3}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 704
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyEpc;->getRtCode()B

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyEpc;->getRtMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "destroy"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 705
    invoke-virtual {p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyEpc;->getRtCode()B

    move-result p1

    if-nez p1, :cond_2

    const/4 v2, 0x1

    :cond_2
    return v2
.end method

.method public killTagGB(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 3

    .line 1217
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGb;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGb;-><init>()V

    const-wide/16 v1, 0x1

    .line 1218
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGb;->setAntennaEnable(Ljava/lang/Long;)V

    if-eqz p3, :cond_1

    if-eqz p4, :cond_1

    .line 1219
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1220
    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    const/4 v2, 0x3

    if-ge p2, v2, :cond_0

    mul-int/lit8 p2, p2, 0x10

    goto :goto_0

    :cond_0
    add-int/lit8 p2, p2, 0x30

    sub-int/2addr p2, v2

    :goto_0
    invoke-direct {v1, p2, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGb;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 1221
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 1222
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGb;->setHexPassword(Ljava/lang/String;)V

    .line 1224
    :cond_2
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1225
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGb;->getRtCode()B

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "-->"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGb;->getRtMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "killTagGB"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1226
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGb;->getRtCode()B

    move-result p1

    if-nez p1, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

.method public killTagGJB(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 3

    .line 1137
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGJb;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGJb;-><init>()V

    const-wide/16 v1, 0x1

    .line 1138
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGJb;->setAntennaEnable(Ljava/lang/Long;)V

    if-eqz p3, :cond_0

    if-eqz p4, :cond_0

    .line 1139
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1140
    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-direct {v1, p2, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGJb;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 1141
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 1142
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGJb;->setHexPassword(Ljava/lang/String;)V

    .line 1143
    :cond_1
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1144
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGJb;->getRtCode()B

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "-->"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGJb;->getRtMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "killTagGJB"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1145
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseDestroyGJb;->getRtCode()B

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public lockGBTag(Ljava/lang/String;IIILjava/lang/String;III)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public lockMen(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 4

    .line 563
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;-><init>()V

    const-wide/16 v1, 0x1

    .line 564
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setAntennaEnable(Ljava/lang/Long;)V

    const/4 v2, 0x0

    .line 565
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setArea(I)V

    const/4 v3, 0x2

    .line 566
    invoke-virtual {v0, v3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setStart(I)V

    .line 567
    new-instance v3, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-direct {v3, p2, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    if-eqz p2, :cond_0

    .line 569
    invoke-virtual {v0, v3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 571
    :cond_0
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setHexWriteData(Ljava/lang/String;)V

    .line 572
    iget-object p3, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p3, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 573
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtCode()B

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p4, "-->"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtMsg()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p5, "lockPass"

    invoke-static {p5, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtCode()B

    move-result p3

    if-nez p3, :cond_4

    .line 575
    new-instance p3, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;

    invoke-direct {p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;-><init>()V

    .line 576
    invoke-virtual {p3, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->setAntennaEnable(Ljava/lang/Long;)V

    .line 577
    invoke-virtual {p3, p6}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->setArea(I)V

    const/4 p5, 0x1

    if-nez p7, :cond_2

    :cond_1
    move p6, p5

    goto :goto_0

    :cond_2
    if-ne p7, p5, :cond_1

    const/4 p6, 0x3

    .line 579
    :goto_0
    invoke-virtual {p3, p6}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->setMode(I)V

    if-eqz p2, :cond_3

    .line 581
    invoke-virtual {p3, v3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 583
    :cond_3
    invoke-virtual {p3, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->setHexPassword(Ljava/lang/String;)V

    .line 584
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, p3}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 585
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->getRtCode()B

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->getRtMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "lock"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 586
    invoke-virtual {p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->getRtCode()B

    move-result p1

    if-nez p1, :cond_4

    move v2, p5

    :cond_4
    return v2
.end method

.method public lockTag6B(ILjava/lang/String;)Z
    .locals 5

    .line 1047
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6b;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6b;-><init>()V

    .line 1048
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    :cond_0
    const-wide/16 v3, 0x1

    .line 1050
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6b;->setAntennaEnable(Ljava/lang/Long;)V

    .line 1051
    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6b;->setHexMatchTid(Ljava/lang/String;)V

    .line 1052
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6b;->setLockIndex(I)V

    .line 1053
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1054
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6b;->getRtCode()B

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "-->"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6b;->getRtMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "lockTag6B"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1055
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLock6b;->getRtCode()B

    move-result p1

    if-nez p1, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2
.end method

.method public lockTagGB(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 4

    .line 1201
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGb;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGb;-><init>()V

    const-wide/16 v1, 0x1

    .line 1202
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGb;->setAntennaEnable(Ljava/lang/Long;)V

    const/4 v1, 0x3

    if-eqz p3, :cond_1

    if-eqz p4, :cond_1

    .line 1203
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1204
    new-instance v2, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    if-ge p2, v1, :cond_0

    mul-int/lit8 v3, p2, 0x10

    goto :goto_0

    :cond_0
    add-int/lit8 v3, p2, 0x30

    sub-int/2addr v3, v1

    :goto_0
    invoke-direct {v2, v3, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGb;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 1205
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_2

    .line 1206
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGb;->setHexPassword(Ljava/lang/String;)V

    :cond_2
    if-ge p6, v1, :cond_3

    mul-int/lit8 p2, p2, 0x10

    goto :goto_1

    :cond_3
    add-int/lit8 p2, p2, 0x30

    sub-int/2addr p2, v1

    .line 1208
    :goto_1
    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGb;->setArea(I)V

    .line 1209
    invoke-virtual {v0, p7}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGb;->setLockParam(I)V

    .line 1210
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1211
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGb;->getRtCode()B

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "-->"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGb;->getRtMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "lockTagGB"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1212
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGb;->getRtCode()B

    move-result p1

    if-nez p1, :cond_4

    const/4 p1, 0x1

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    :goto_2
    return p1
.end method

.method public lockTagGJB(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 3

    .line 1122
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGJb;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGJb;-><init>()V

    const-wide/16 v1, 0x1

    .line 1123
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGJb;->setAntennaEnable(Ljava/lang/Long;)V

    if-eqz p3, :cond_0

    if-eqz p4, :cond_0

    .line 1124
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1125
    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-direct {v1, p2, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGJb;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 1126
    :cond_0
    invoke-virtual {v0, p6}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGJb;->setArea(I)V

    .line 1127
    invoke-virtual {v0, p7}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGJb;->setLockParam(I)V

    .line 1128
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 1129
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGJb;->setHexPassword(Ljava/lang/String;)V

    .line 1130
    :cond_1
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1131
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGJb;->getRtCode()B

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "-->"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGJb;->getRtMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "lockTagGJB"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1132
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockGJb;->getRtCode()B

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public powerGet()I
    .locals 2

    .line 322
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;-><init>()V

    .line 323
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 324
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->getRtCode()B

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->getDicPower()Ljava/util/Hashtable;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public powerOff()Z
    .locals 2

    .line 69
    invoke-super {p0}, Lcom/uhf/base/UHFManager;->powerOff()Z

    move-result v0

    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1}, Lcom/idata/gg/reader/api/dal/GClient;->close()Z

    move-result v1

    and-int/2addr v0, v1

    return v0
.end method

.method public powerOn()Z
    .locals 5

    .line 44
    invoke-super {p0}, Lcom/uhf/base/UHFManager;->powerOn()Z

    move-result v0

    .line 45
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lgx/rfidlib/GXLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v3}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":115200"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/idata/gg/reader/api/dal/GClient;->openAndroidSerial(Ljava/lang/String;I)Z

    move-result v1

    .line 46
    iget-object v2, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    new-instance v4, Lgx/rfidlib/GXLib$1;

    invoke-direct {v4, p0}, Lgx/rfidlib/GXLib$1;-><init>(Lgx/rfidlib/GXLib;)V

    iput-object v4, v2, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    .line 62
    iput v3, p0, Lgx/rfidlib/GXLib;->rfidProtocol:I

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    const/4 v3, 0x1

    :cond_0
    return v3
.end method

.method public powerSet(I)Z
    .locals 4

    .line 329
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetPower;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetPower;-><init>()V

    .line 330
    new-instance v1, Ljava/util/Hashtable;

    invoke-direct {v1}, Ljava/util/Hashtable;-><init>()V

    const/4 v2, 0x1

    .line 331
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, v3, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetPower;->setDicPower(Ljava/util/Hashtable;)V

    .line 333
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 334
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetPower;->getRtCode()B

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method public powerTransmitted(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public readGBTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 3

    .line 644
    iget-object v0, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 645
    invoke-direct {p0, p6}, Lgx/rfidlib/GXLib;->callSingleTagEvent(I)V

    .line 646
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;-><init>()V

    const-wide/16 v1, 0x1

    .line 647
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setAntennaEnable(Ljava/lang/Long;)V

    .line 648
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setHexPassword(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 650
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-direct {p1, p2, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    :cond_0
    const/4 p1, 0x0

    if-eqz p6, :cond_4

    const/4 p2, 0x1

    if-eq p6, p2, :cond_3

    const/4 p2, 0x2

    if-eq p6, p2, :cond_2

    const/4 p2, 0x3

    if-eq p6, p2, :cond_1

    goto :goto_0

    .line 663
    :cond_1
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;

    invoke-direct {p2, p7, p8}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;-><init>(II)V

    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;)V

    goto :goto_0

    .line 660
    :cond_2
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    invoke-direct {p2, p1, p8}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;-><init>(II)V

    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setReadTid(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;)V

    goto :goto_0

    .line 657
    :cond_3
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadEpc;

    invoke-direct {p2, p7, p8}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadEpc;-><init>(II)V

    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setReadEpc(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadEpc;)V

    goto :goto_0

    .line 654
    :cond_4
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;

    invoke-direct {p2, p7, p8}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;-><init>(II)V

    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setReadReserved(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;)V

    .line 666
    :goto_0
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setInventoryMode(I)V

    .line 667
    iget-object p2, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p2, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 668
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->getRtCode()B

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_5

    return-object p3

    .line 671
    :cond_5
    iget-object p2, p0, Lgx/rfidlib/GXLib;->singleLock:[Ljava/lang/Object;

    monitor-enter p2

    .line 673
    :try_start_0
    iget-object p4, p0, Lgx/rfidlib/GXLib;->singleLock:[Ljava/lang/Object;

    const-wide/16 p5, 0x7d0

    invoke-virtual {p4, p5, p6}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 677
    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 678
    iget-object p2, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    if-nez p2, :cond_6

    goto :goto_1

    .line 679
    :cond_6
    aget-object p3, p2, p1

    :goto_1
    return-object p3

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 675
    :try_start_2
    new-instance p3, Ljava/lang/RuntimeException;

    invoke-direct {p3, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    .line 677
    :goto_2
    monitor-exit p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public readTag6B(IIILjava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 999
    iget-object v0, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 1000
    invoke-direct {p0, p1}, Lgx/rfidlib/GXLib;->callSingleTagEvent(I)V

    .line 1001
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;-><init>()V

    const-wide/16 v1, 0x1

    .line 1002
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setAntennaEnable(Ljava/lang/Long;)V

    const/4 v1, 0x0

    .line 1003
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setInventoryMode(I)V

    if-nez p1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    .line 1004
    :goto_0
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setArea(I)V

    const/4 v2, 0x0

    if-lez p1, :cond_2

    if-ltz p2, :cond_1

    if-lez p3, :cond_1

    .line 1007
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;

    invoke-direct {p1, p2, p3}, Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;-><init>(II)V

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;)V

    goto :goto_1

    :cond_1
    return-object v2

    .line 1011
    :cond_2
    :goto_1
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 1012
    invoke-virtual {v0, p4}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setHexMatchTid(Ljava/lang/String;)V

    .line 1014
    :cond_3
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1015
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->getRtCode()B

    move-result p1

    if-eqz p1, :cond_4

    return-object v2

    .line 1018
    :cond_4
    iget-object p1, p0, Lgx/rfidlib/GXLib;->singleLock:[Ljava/lang/Object;

    monitor-enter p1

    .line 1020
    :try_start_0
    iget-object p2, p0, Lgx/rfidlib/GXLib;->singleLock:[Ljava/lang/Object;

    const-wide/16 p3, 0x7d0

    invoke-virtual {p2, p3, p4}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1024
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1025
    iget-object p1, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    if-nez p1, :cond_5

    goto :goto_2

    .line 1026
    :cond_5
    aget-object v2, p1, v1

    :goto_2
    return-object v2

    :catchall_0
    move-exception p2

    goto :goto_3

    :catch_0
    move-exception p2

    .line 1022
    :try_start_2
    new-instance p3, Ljava/lang/RuntimeException;

    invoke-direct {p3, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    .line 1024
    :goto_3
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public readTagFromBuffer()[Ljava/lang/String;
    .locals 1

    .line 544
    iget-object v0, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public readTagGB(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 4

    .line 1150
    iget-object v0, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 1151
    invoke-direct {p0, p6}, Lgx/rfidlib/GXLib;->callSingleTagEvent(I)V

    .line 1152
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;-><init>()V

    const-wide/16 v1, 0x1

    .line 1153
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->setAntennaEnable(Ljava/lang/Long;)V

    const/4 v1, 0x0

    .line 1154
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->setInventoryMode(I)V

    if-eqz p3, :cond_1

    if-eqz p4, :cond_1

    .line 1155
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1156
    new-instance v2, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    const/4 v3, 0x3

    if-ge p2, v3, :cond_0

    mul-int/lit8 p2, p2, 0x10

    goto :goto_0

    :cond_0
    add-int/lit8 p2, p2, 0x30

    sub-int/2addr p2, v3

    :goto_0
    invoke-direct {v2, p2, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    :cond_1
    if-nez p6, :cond_2

    .line 1158
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    invoke-direct {p2, p7, p8}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;-><init>(II)V

    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->setReadTid(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;)V

    goto :goto_1

    :cond_2
    const/4 p2, 0x2

    if-lt p6, p2, :cond_3

    .line 1160
    new-instance p3, Lcom/idata/gg/reader/api/protocol/gx/ParamGbReadUserdata;

    sub-int/2addr p6, p2

    invoke-direct {p3, p6, p7, p8}, Lcom/idata/gg/reader/api/protocol/gx/ParamGbReadUserdata;-><init>(III)V

    invoke-virtual {v0, p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/ParamGbReadUserdata;)V

    .line 1162
    :cond_3
    :goto_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 1163
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->setHexPassword(Ljava/lang/String;)V

    .line 1165
    :cond_4
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1166
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->getRtCode()B

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_5

    return-object p2

    .line 1169
    :cond_5
    iget-object p1, p0, Lgx/rfidlib/GXLib;->singleLock:[Ljava/lang/Object;

    monitor-enter p1

    .line 1171
    :try_start_0
    iget-object p3, p0, Lgx/rfidlib/GXLib;->singleLock:[Ljava/lang/Object;

    const-wide/16 p4, 0x7d0

    invoke-virtual {p3, p4, p5}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1175
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1176
    iget-object p1, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    if-nez p1, :cond_6

    goto :goto_2

    .line 1177
    :cond_6
    aget-object p2, p1, v1

    :goto_2
    return-object p2

    :catchall_0
    move-exception p2

    goto :goto_3

    :catch_0
    move-exception p2

    .line 1173
    :try_start_2
    new-instance p3, Ljava/lang/RuntimeException;

    invoke-direct {p3, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    .line 1175
    :goto_3
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public readTagGJB(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 3

    .line 1071
    iget-object v0, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 1072
    invoke-direct {p0, p6}, Lgx/rfidlib/GXLib;->callSingleTagEvent(I)V

    .line 1073
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;-><init>()V

    const-wide/16 v1, 0x1

    .line 1074
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->setAntennaEnable(Ljava/lang/Long;)V

    const/4 v1, 0x0

    .line 1075
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->setInventoryMode(I)V

    if-eqz p3, :cond_0

    if-eqz p4, :cond_0

    .line 1076
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1077
    new-instance v2, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-direct {v2, p2, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    :cond_0
    if-nez p6, :cond_1

    .line 1079
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    invoke-direct {p2, p7, p8}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;-><init>(II)V

    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->setReadTid(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;)V

    goto :goto_0

    :cond_1
    const/4 p2, 0x2

    if-ne p6, p2, :cond_2

    .line 1081
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;

    invoke-direct {p2, p7, p8}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;-><init>(II)V

    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;)V

    .line 1083
    :cond_2
    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 1084
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->setHexPassword(Ljava/lang/String;)V

    .line 1086
    :cond_3
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1087
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->getRtCode()B

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_4

    return-object p2

    .line 1090
    :cond_4
    iget-object p1, p0, Lgx/rfidlib/GXLib;->singleLock:[Ljava/lang/Object;

    monitor-enter p1

    .line 1092
    :try_start_0
    iget-object p3, p0, Lgx/rfidlib/GXLib;->singleLock:[Ljava/lang/Object;

    const-wide/16 p4, 0x7d0

    invoke-virtual {p3, p4, p5}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1096
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1097
    iget-object p1, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    if-nez p1, :cond_5

    goto :goto_1

    .line 1098
    :cond_5
    aget-object p2, p1, v1

    :goto_1
    return-object p2

    :catchall_0
    move-exception p2

    goto :goto_2

    :catch_0
    move-exception p2

    .line 1094
    :try_start_2
    new-instance p3, Ljava/lang/RuntimeException;

    invoke-direct {p3, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p3

    .line 1096
    :goto_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p2
.end method

.method public readTagModeGet()I
    .locals 1

    .line 758
    iget v0, p0, Lgx/rfidlib/GXLib;->readTagMode:I

    return v0
.end method

.method public readTagModeSet(IIII)Z
    .locals 3

    .line 729
    iput p1, p0, Lgx/rfidlib/GXLib;->readTagMode:I

    .line 730
    iget p4, p0, Lgx/rfidlib/GXLib;->rfidProtocol:I

    const/4 v0, 0x1

    if-nez p4, :cond_7

    const/4 p4, 0x6

    const/4 v1, 0x0

    if-eq p1, v0, :cond_6

    const/4 v2, 0x2

    if-eq p1, v2, :cond_5

    const/4 v2, 0x3

    if-eq p1, v2, :cond_4

    const/4 v2, 0x4

    if-eq p1, v2, :cond_2

    const/4 p4, 0x5

    if-eq p1, p4, :cond_0

    goto :goto_0

    .line 749
    :cond_0
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;

    if-nez p3, :cond_1

    move p3, v2

    :cond_1
    invoke-direct {p1, p2, p3}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;-><init>(II)V

    iput-object p1, p0, Lgx/rfidlib/GXLib;->readReserved:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;

    goto :goto_0

    .line 745
    :cond_2
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    invoke-direct {p1, v1, p4}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;-><init>(II)V

    iput-object p1, p0, Lgx/rfidlib/GXLib;->readTid:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    .line 746
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;

    if-nez p3, :cond_3

    move p3, v2

    :cond_3
    invoke-direct {p1, p2, p3}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;-><init>(II)V

    iput-object p1, p0, Lgx/rfidlib/GXLib;->readReserved:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;

    goto :goto_0

    .line 741
    :cond_4
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    invoke-direct {p1, v1, p4}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;-><init>(II)V

    iput-object p1, p0, Lgx/rfidlib/GXLib;->readTid:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    .line 742
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;

    invoke-direct {p1, p2, p3}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;-><init>(II)V

    iput-object p1, p0, Lgx/rfidlib/GXLib;->readUserdata:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;

    goto :goto_0

    .line 738
    :cond_5
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;

    invoke-direct {p1, p2, p3}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;-><init>(II)V

    iput-object p1, p0, Lgx/rfidlib/GXLib;->readUserdata:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;

    goto :goto_0

    .line 735
    :cond_6
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    invoke-direct {p1, v1, p4}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;-><init>(II)V

    iput-object p1, p0, Lgx/rfidlib/GXLib;->readTid:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    :cond_7
    :goto_0
    return v0
.end method

.method public sessionModeGet()I
    .locals 2

    .line 779
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetBaseband;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetBaseband;-><init>()V

    .line 780
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 781
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetBaseband;->getRtCode()B

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, -0x1

    return v0

    .line 784
    :cond_0
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetBaseband;->getSession()I

    move-result v0

    return v0
.end method

.method public sessionModeSet(I)Z
    .locals 3

    .line 763
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetBaseband;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetBaseband;-><init>()V

    .line 764
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 765
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetBaseband;->getRtCode()B

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 768
    :cond_0
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetBaseband;->getSession()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, p1, :cond_1

    return v1

    .line 771
    :cond_1
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetBaseband;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetBaseband;-><init>()V

    .line 772
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetBaseband;->setSession(I)V

    .line 773
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 774
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetBaseband;->getRtCode()B

    move-result p1

    if-nez p1, :cond_2

    move v2, v1

    :cond_2
    return v2
.end method

.method public setBaud(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setCustomParameter(IIIIII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setFasTidMode(I)Z
    .locals 1

    const/4 v0, 0x1

    if-lez p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 965
    :goto_0
    iput-boolean p1, p0, Lgx/rfidlib/GXLib;->fasTidMode:Z

    return v0
.end method

.method public setGen2Decode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setGen2Target(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setGroupReadMode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setPowerCompensationr(IIIIII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setQuickModeParams(IIIII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setRFIDProtocolStandard(I)Z
    .locals 1

    if-ltz p1, :cond_0

    const/4 v0, 0x3

    if-gt p1, v0, :cond_0

    .line 885
    iput p1, p0, Lgx/rfidlib/GXLib;->rfidProtocol:I

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setReadWritePower(II)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setRestartTime(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setTidRepetition(Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setWriteMode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public slrInventoryModeSet(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public slrInventoryModelGet()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public startInventoryTag()Z
    .locals 7

    .line 376
    iget-object v0, p0, Lgx/rfidlib/GXLib;->queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 377
    invoke-direct {p0}, Lgx/rfidlib/GXLib;->callTagEvent()V

    .line 378
    iget v0, p0, Lgx/rfidlib/GXLib;->rfidProtocol:I

    const/4 v1, 0x3

    const-wide/16 v2, 0x1

    .line 380
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v0, :cond_8

    .line 379
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;-><init>()V

    .line 380
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setAntennaEnable(Ljava/lang/Long;)V

    .line 381
    invoke-virtual {v0, v5}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setInventoryMode(I)V

    .line 382
    iget v2, p0, Lgx/rfidlib/GXLib;->readTagMode:I

    if-eq v2, v5, :cond_4

    if-eq v2, v3, :cond_3

    if-eq v2, v1, :cond_2

    const/4 v1, 0x4

    if-eq v2, v1, :cond_1

    const/4 v1, 0x5

    if-eq v2, v1, :cond_0

    goto :goto_0

    .line 398
    :cond_0
    iget-object v1, p0, Lgx/rfidlib/GXLib;->readReserved:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setReadReserved(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;)V

    goto :goto_0

    .line 394
    :cond_1
    iget-object v1, p0, Lgx/rfidlib/GXLib;->readTid:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setReadTid(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;)V

    .line 395
    iget-object v1, p0, Lgx/rfidlib/GXLib;->readReserved:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setReadReserved(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadReserved;)V

    goto :goto_0

    .line 390
    :cond_2
    iget-object v1, p0, Lgx/rfidlib/GXLib;->readTid:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setReadTid(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;)V

    .line 391
    iget-object v1, p0, Lgx/rfidlib/GXLib;->readUserdata:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;)V

    goto :goto_0

    .line 387
    :cond_3
    iget-object v1, p0, Lgx/rfidlib/GXLib;->readUserdata:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;)V

    goto :goto_0

    .line 384
    :cond_4
    iget-object v1, p0, Lgx/rfidlib/GXLib;->readTid:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setReadTid(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;)V

    .line 402
    :goto_0
    iget-boolean v1, p0, Lgx/rfidlib/GXLib;->fasTidMode:Z

    if-eqz v1, :cond_5

    .line 403
    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/ParamFastId;

    invoke-direct {v1, v5, v4}, Lcom/idata/gg/reader/api/protocol/gx/ParamFastId;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setParamFastId(Lcom/idata/gg/reader/api/protocol/gx/ParamFastId;)V

    .line 405
    :cond_5
    iget-object v1, p0, Lgx/rfidlib/GXLib;->readFilter:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    if-eqz v1, :cond_6

    .line 406
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 409
    :cond_6
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 410
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryEpc;->getRtCode()B

    move-result v0

    if-nez v0, :cond_7

    move v4, v5

    :cond_7
    return v4

    :cond_8
    if-ne v0, v3, :cond_d

    .line 412
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;-><init>()V

    .line 413
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setAntennaEnable(Ljava/lang/Long;)V

    .line 414
    invoke-virtual {v0, v5}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setInventoryMode(I)V

    .line 415
    iget v1, p0, Lgx/rfidlib/GXLib;->readTagMode:I

    if-nez v1, :cond_9

    .line 416
    invoke-virtual {v0, v4}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setArea(I)V

    goto :goto_1

    :cond_9
    const/16 v2, 0x18

    if-ne v1, v5, :cond_a

    .line 418
    invoke-virtual {v0, v5}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setArea(I)V

    .line 419
    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;

    invoke-direct {v1, v4, v2}, Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;)V

    goto :goto_1

    :cond_a
    if-ne v1, v3, :cond_b

    .line 421
    invoke-virtual {v0, v3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setArea(I)V

    .line 422
    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;

    invoke-direct {v1, v4, v2}, Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/Param6bReadUserdata;)V

    .line 424
    :cond_b
    :goto_1
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 425
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventory6b;->getRtCode()B

    move-result v0

    if-nez v0, :cond_c

    move v4, v5

    :cond_c
    return v4

    :cond_d
    const/4 v6, 0x6

    if-ne v0, v1, :cond_11

    .line 427
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;-><init>()V

    .line 428
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->setAntennaEnable(Ljava/lang/Long;)V

    .line 429
    invoke-virtual {v0, v5}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->setInventoryMode(I)V

    .line 430
    iget v1, p0, Lgx/rfidlib/GXLib;->readTagMode:I

    if-eq v1, v5, :cond_f

    if-eq v1, v3, :cond_e

    goto :goto_2

    .line 435
    :cond_e
    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;

    const/16 v2, 0xc

    invoke-direct {v1, v4, v2}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadUserdata;)V

    goto :goto_2

    .line 432
    :cond_f
    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    invoke-direct {v1, v4, v6}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->setReadTid(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;)V

    .line 438
    :goto_2
    iget-object v1, p0, Lgx/rfidlib/GXLib;->readFilter:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    if-eqz v1, :cond_10

    .line 439
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGJb;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 441
    :cond_10
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    goto :goto_4

    :cond_11
    if-ne v0, v5, :cond_15

    .line 443
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;-><init>()V

    .line 444
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->setAntennaEnable(Ljava/lang/Long;)V

    .line 445
    invoke-virtual {v0, v5}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->setInventoryMode(I)V

    .line 446
    iget v1, p0, Lgx/rfidlib/GXLib;->readTagMode:I

    if-eq v1, v5, :cond_13

    if-eq v1, v3, :cond_12

    goto :goto_3

    .line 451
    :cond_12
    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/ParamGbReadUserdata;

    invoke-direct {v1, v4, v4, v6}, Lcom/idata/gg/reader/api/protocol/gx/ParamGbReadUserdata;-><init>(III)V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->setReadUserdata(Lcom/idata/gg/reader/api/protocol/gx/ParamGbReadUserdata;)V

    goto :goto_3

    .line 448
    :cond_13
    new-instance v1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;

    invoke-direct {v1, v4, v6}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->setReadTid(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcReadTid;)V

    .line 454
    :goto_3
    iget-object v1, p0, Lgx/rfidlib/GXLib;->readFilter:Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    if-eqz v1, :cond_14

    .line 455
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseInventoryGb;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 457
    :cond_14
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    :cond_15
    :goto_4
    return v4
.end method

.method public stopInventory()Z
    .locals 2

    .line 464
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseStop;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseStop;-><init>()V

    .line 465
    iget-object v1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {v1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 466
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseStop;->getRtCode()B

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public unlockGBTag(Ljava/lang/String;IIILjava/lang/String;III)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public unlockMen(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 3

    .line 593
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;-><init>()V

    const-wide/16 v1, 0x1

    .line 594
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->setAntennaEnable(Ljava/lang/Long;)V

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p7, :cond_1

    :cond_0
    move p7, v2

    goto :goto_0

    :cond_1
    if-ne p7, v1, :cond_0

    const/4 p7, 0x2

    .line 596
    :goto_0
    invoke-virtual {v0, p7}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->setMode(I)V

    .line 597
    invoke-virtual {v0, p6}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->setArea(I)V

    if-eqz p2, :cond_2

    .line 599
    new-instance p6, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-direct {p6, p2, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, p6}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 601
    :cond_2
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->setHexPassword(Ljava/lang/String;)V

    .line 602
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 603
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->getRtCode()B

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "-->"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->getRtMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "unLock"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseLockEpc;->getRtCode()B

    move-result p1

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    return v1
.end method

.method public updateFirmware(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public updateFirmwareRm(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public writeDataToEpc(Ljava/lang/String;IILjava/lang/String;)Z
    .locals 3

    .line 609
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;-><init>()V

    const-wide/16 v1, 0x1

    .line 610
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setAntennaEnable(Ljava/lang/Long;)V

    const/4 v1, 0x1

    .line 611
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setArea(I)V

    .line 612
    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setStart(I)V

    .line 613
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setHexPassword(Ljava/lang/String;)V

    if-ne p2, v1, :cond_0

    .line 614
    invoke-direct {p0, p3}, Lgx/rfidlib/GXLib;->getPc(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 615
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 p3, p3, 0x4

    const/16 p1, 0x30

    invoke-direct {p0, p4, p3, p1}, Lgx/rfidlib/GXLib;->padLeft(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setHexWriteData(Ljava/lang/String;)V

    .line 616
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 617
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtCode()B

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "-->"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "writeEpc"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtCode()B

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public writeGBTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public writeTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
    .locals 3

    .line 623
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;-><init>()V

    const-wide/16 v1, 0x1

    .line 624
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setAntennaEnable(Ljava/lang/Long;)V

    .line 625
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setHexPassword(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 627
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-direct {p1, p2, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 629
    :cond_0
    invoke-virtual {v0, p6}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setArea(I)V

    .line 630
    invoke-virtual {v0, p7}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setStart(I)V

    const/16 p1, 0x30

    const/4 p2, 0x1

    if-ne p6, p2, :cond_1

    if-ne p7, p2, :cond_1

    .line 632
    invoke-direct {p0, p8}, Lgx/rfidlib/GXLib;->getPc(I)Ljava/lang/String;

    move-result-object p3

    .line 633
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 p8, p8, 0x4

    invoke-direct {p0, p9, p8, p1}, Lgx/rfidlib/GXLib;->padLeft(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setHexWriteData(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    mul-int/lit8 p8, p8, 0x4

    .line 635
    invoke-direct {p0, p9, p8, p1}, Lgx/rfidlib/GXLib;->padLeft(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->setHexWriteData(Ljava/lang/String;)V

    .line 637
    :goto_0
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 638
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtCode()B

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "-->"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtMsg()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "writeTag"

    invoke-static {p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteEpc;->getRtCode()B

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    :goto_1
    return p2
.end method

.method public writeTag6B(ILjava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 1031
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWrite6b;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWrite6b;-><init>()V

    const-wide/16 v1, 0x1

    .line 1032
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWrite6b;->setAntennaEnable(Ljava/lang/Long;)V

    .line 1033
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1034
    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWrite6b;->setHexMatchTid(Ljava/lang/String;)V

    .line 1036
    :cond_0
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWrite6b;->setStart(I)V

    .line 1037
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    return p2

    .line 1039
    :cond_1
    invoke-virtual {v0, p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWrite6b;->setHexWriteData(Ljava/lang/String;)V

    .line 1040
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1041
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWrite6b;->getRtCode()B

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "-->"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWrite6b;->getRtMsg()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "writeTag6B"

    invoke-static {p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1042
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWrite6b;->getRtCode()B

    move-result p1

    if-nez p1, :cond_2

    const/4 p2, 0x1

    :cond_2
    return p2
.end method

.method public writeTagGB(Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;)Z
    .locals 4

    .line 1182
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGb;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGb;-><init>()V

    const-wide/16 v1, 0x1

    .line 1183
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGb;->setAntennaEnable(Ljava/lang/Long;)V

    const/4 v1, 0x3

    if-eqz p3, :cond_1

    if-eqz p4, :cond_1

    .line 1184
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1185
    new-instance v2, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    if-ge p2, v1, :cond_0

    mul-int/lit8 v3, p2, 0x10

    goto :goto_0

    :cond_0
    add-int/lit8 v3, p2, 0x30

    sub-int/2addr v3, v1

    :goto_0
    invoke-direct {v2, v3, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGb;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 1186
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_2

    .line 1187
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGb;->setHexPassword(Ljava/lang/String;)V

    .line 1189
    :cond_2
    invoke-virtual {v0, p7}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGb;->setStart(I)V

    .line 1190
    invoke-virtual {v0, p8}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGb;->setHexWriteData(Ljava/lang/String;)V

    const/4 p1, 0x0

    if-nez p6, :cond_3

    return p1

    :cond_3
    if-ge p6, v1, :cond_4

    mul-int/lit8 p2, p2, 0x10

    goto :goto_1

    :cond_4
    add-int/lit8 p2, p2, 0x30

    sub-int/2addr p2, v1

    .line 1193
    :goto_1
    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGb;->setArea(I)V

    .line 1194
    iget-object p2, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p2, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1195
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGb;->getRtCode()B

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "-->"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGb;->getRtMsg()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "writeTagGB"

    invoke-static {p3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1196
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGb;->getRtCode()B

    move-result p2

    if-nez p2, :cond_5

    const/4 p1, 0x1

    :cond_5
    return p1
.end method

.method public writeTagGJB(Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;)Z
    .locals 3

    .line 1103
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGJb;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGJb;-><init>()V

    const-wide/16 v1, 0x1

    .line 1104
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGJb;->setAntennaEnable(Ljava/lang/Long;)V

    const/4 v1, 0x0

    if-nez p6, :cond_0

    return v1

    .line 1108
    :cond_0
    invoke-virtual {v0, p6}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGJb;->setArea(I)V

    .line 1109
    invoke-virtual {v0, p7}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGJb;->setStart(I)V

    .line 1110
    invoke-virtual {v0, p8}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGJb;->setHexWriteData(Ljava/lang/String;)V

    if-eqz p3, :cond_1

    if-eqz p4, :cond_1

    .line 1111
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p6

    if-nez p6, :cond_1

    .line 1112
    new-instance p6, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;

    invoke-direct {p6, p2, p3, p4, p5}, Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;-><init>(IIILjava/lang/String;)V

    invoke-virtual {v0, p6}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGJb;->setFilter(Lcom/idata/gg/reader/api/protocol/gx/ParamEpcFilter;)V

    .line 1113
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 1114
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGJb;->setHexPassword(Ljava/lang/String;)V

    .line 1115
    :cond_2
    iget-object p1, p0, Lgx/rfidlib/GXLib;->client:Lcom/idata/gg/reader/api/dal/GClient;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1116
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGJb;->getRtCode()B

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "-->"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGJb;->getRtMsg()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "writeTagGJB"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1117
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseWriteGJb;->getRtCode()B

    move-result p1

    if-nez p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method
