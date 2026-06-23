.class public Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;
.super Lcom/idata/gg/reader/api/protocol/gx/Message;
.source "MsgBaseSetFreqRange.java"


# instance fields
.field private freqRangeIndex:I

.field private powerDownSave:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Lcom/idata/gg/reader/api/protocol/gx/Message;-><init>()V

    const v0, 0x7fffffff

    .line 16
    iput v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->powerDownSave:I

    .line 20
    :try_start_0
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgType;-><init>()V

    iput-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    .line 21
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    const-string v1, "0010"

    iput-object v1, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->mt_8_11:Ljava/lang/String;

    .line 22
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    const/4 v1, 0x3

    iput-byte v1, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    const/4 v0, 0x0

    .line 24
    iput v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->dataLen:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public constructor <init>([B)V
    .locals 1

    .line 30
    invoke-direct {p0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;-><init>()V

    if-eqz p1, :cond_1

    .line 32
    :try_start_0
    array-length v0, p1

    if-gtz v0, :cond_0

    goto :goto_0

    .line 33
    :cond_0
    invoke-static {p1}, Lcom/idata/gg/reader/api/utils/BitBuffer;->wrap([B)Lcom/idata/gg/reader/api/utils/BitBuffer;

    move-result-object p1

    const/4 v0, 0x0

    .line 34
    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/utils/BitBuffer;->position(I)Lcom/idata/gg/reader/api/utils/BitBuffer;

    const/16 v0, 0x8

    .line 35
    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/utils/BitBuffer;->getIntUnsigned(I)I

    move-result p1

    iput p1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->freqRangeIndex:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public ackUnpack()V
    .locals 3

    .line 73
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange$1;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange$1;-><init>(Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;)V

    .line 80
    iget-object v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->cData:[B

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->cData:[B

    array-length v1, v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 81
    iget-object v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->cData:[B

    const/4 v2, 0x0

    aget-byte v1, v1, v2

    invoke-virtual {p0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->setRtCode(B)V

    .line 82
    iget-object v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->cData:[B

    aget-byte v1, v1, v2

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 83
    iget-object v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->cData:[B

    aget-byte v1, v1, v2

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->setRtMsg(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public getFreqRangeIndex()I
    .locals 1

    .line 43
    iget v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->freqRangeIndex:I

    return v0
.end method

.method public getPowerDownSave()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->powerDownSave:I

    return v0
.end method

.method public pack()V
    .locals 4

    .line 60
    invoke-static {}, Lcom/idata/gg/reader/api/utils/BitBuffer;->allocateDynamic()Lcom/idata/gg/reader/api/utils/BitBuffer;

    move-result-object v0

    .line 61
    iget v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->freqRangeIndex:I

    int-to-long v1, v1

    const/16 v3, 0x8

    invoke-virtual {v0, v1, v2, v3}, Lcom/idata/gg/reader/api/utils/BitBuffer;->putLong(JI)Lcom/idata/gg/reader/api/utils/BitBuffer;

    .line 63
    iget v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->powerDownSave:I

    const v2, 0x7fffffff

    if-eq v2, v1, :cond_0

    const/4 v1, 0x1

    .line 64
    invoke-virtual {v0, v1, v3}, Lcom/idata/gg/reader/api/utils/BitBuffer;->putInt(II)Lcom/idata/gg/reader/api/utils/BitBuffer;

    .line 65
    iget v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->powerDownSave:I

    invoke-virtual {v0, v1, v3}, Lcom/idata/gg/reader/api/utils/BitBuffer;->putInt(II)Lcom/idata/gg/reader/api/utils/BitBuffer;

    .line 67
    :cond_0
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/utils/BitBuffer;->asByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->cData:[B

    .line 68
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->cData:[B

    array-length v0, v0

    iput v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->dataLen:I

    return-void
.end method

.method public setFreqRangeIndex(I)V
    .locals 0

    .line 47
    iput p1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->freqRangeIndex:I

    return-void
.end method

.method public setPowerDownSave(I)V
    .locals 0

    .line 55
    iput p1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseSetFreqRange;->powerDownSave:I

    return-void
.end method
