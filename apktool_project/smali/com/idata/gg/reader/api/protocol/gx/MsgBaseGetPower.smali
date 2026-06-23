.class public Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;
.super Lcom/idata/gg/reader/api/protocol/gx/Message;
.source "MsgBaseGetPower.java"


# instance fields
.field private dicPower:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mode:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 16
    invoke-direct {p0}, Lcom/idata/gg/reader/api/protocol/gx/Message;-><init>()V

    const v0, 0x7fffffff

    .line 14
    iput v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->mode:I

    .line 18
    :try_start_0
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgType;-><init>()V

    iput-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    .line 19
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    const-string v1, "0010"

    iput-object v1, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->mt_8_11:Ljava/lang/String;

    .line 20
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    const/4 v1, 0x2

    iput-byte v1, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dataLen:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public constructor <init>([B)V
    .locals 5

    .line 28
    invoke-direct {p0}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;-><init>()V

    if-eqz p1, :cond_2

    .line 30
    :try_start_0
    array-length v0, p1

    if-gtz v0, :cond_0

    goto :goto_1

    .line 31
    :cond_0
    invoke-static {p1}, Lcom/idata/gg/reader/api/utils/BitBuffer;->wrap([B)Lcom/idata/gg/reader/api/utils/BitBuffer;

    move-result-object v0

    const/4 v1, 0x0

    .line 32
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/utils/BitBuffer;->position(I)Lcom/idata/gg/reader/api/utils/BitBuffer;

    .line 33
    :goto_0
    array-length v2, p1

    div-int/lit8 v2, v2, 0x2

    if-ge v1, v2, :cond_2

    const/16 v2, 0x8

    .line 34
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/utils/BitBuffer;->getIntUnsigned(I)I

    move-result v3

    .line 35
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/utils/BitBuffer;->getIntUnsigned(I)I

    move-result v2

    .line 36
    iget-object v4, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    if-nez v4, :cond_1

    .line 37
    new-instance v4, Ljava/util/Hashtable;

    invoke-direct {v4}, Ljava/util/Hashtable;-><init>()V

    iput-object v4, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    .line 39
    :cond_1
    iget-object v4, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v3, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public ackPack()V
    .locals 6

    .line 77
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 78
    invoke-static {}, Lcom/idata/gg/reader/api/utils/BitBuffer;->allocateDynamic()Lcom/idata/gg/reader/api/utils/BitBuffer;

    move-result-object v0

    .line 79
    iget-object v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-long v3, v2

    const/16 v5, 0x8

    .line 80
    invoke-virtual {v0, v3, v4, v5}, Lcom/idata/gg/reader/api/utils/BitBuffer;->putLong(JI)Lcom/idata/gg/reader/api/utils/BitBuffer;

    .line 81
    iget-object v3, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v2, v3, v5}, Lcom/idata/gg/reader/api/utils/BitBuffer;->putLong(JI)Lcom/idata/gg/reader/api/utils/BitBuffer;

    goto :goto_0

    .line 83
    :cond_0
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/utils/BitBuffer;->asByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->cData:[B

    .line 84
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->cData:[B

    array-length v0, v0

    iput v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dataLen:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public ackUnpack()V
    .locals 6

    .line 92
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->cData:[B

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->cData:[B

    array-length v0, v0

    if-lez v0, :cond_2

    .line 93
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->cData:[B

    invoke-static {v0}, Lcom/idata/gg/reader/api/utils/BitBuffer;->wrap([B)Lcom/idata/gg/reader/api/utils/BitBuffer;

    move-result-object v0

    const/4 v1, 0x0

    .line 94
    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/utils/BitBuffer;->position(I)Lcom/idata/gg/reader/api/utils/BitBuffer;

    move v2, v1

    .line 95
    :goto_0
    iget-object v3, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->cData:[B

    array-length v3, v3

    div-int/lit8 v3, v3, 0x2

    if-ge v2, v3, :cond_1

    const/16 v3, 0x8

    .line 96
    invoke-virtual {v0, v3}, Lcom/idata/gg/reader/api/utils/BitBuffer;->getIntUnsigned(I)I

    move-result v4

    .line 97
    invoke-virtual {v0, v3}, Lcom/idata/gg/reader/api/utils/BitBuffer;->getIntUnsigned(I)I

    move-result v3

    .line 98
    iget-object v5, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    if-nez v5, :cond_0

    .line 99
    new-instance v5, Ljava/util/Hashtable;

    invoke-direct {v5}, Ljava/util/Hashtable;-><init>()V

    iput-object v5, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    .line 101
    :cond_0
    iget-object v5, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v4, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 103
    :cond_1
    invoke-virtual {p0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->setRtCode(B)V

    :cond_2
    return-void
.end method

.method public getDicPower()Ljava/util/Hashtable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Hashtable<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    return-object v0
.end method

.method public getMode()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->mode:I

    return v0
.end method

.method public pack()V
    .locals 3

    .line 65
    invoke-static {}, Lcom/idata/gg/reader/api/utils/BitBuffer;->allocateDynamic()Lcom/idata/gg/reader/api/utils/BitBuffer;

    move-result-object v0

    .line 66
    iget v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->mode:I

    const v2, 0x7fffffff

    if-eq v2, v1, :cond_0

    const/4 v1, 0x1

    const/16 v2, 0x8

    .line 67
    invoke-virtual {v0, v1, v2}, Lcom/idata/gg/reader/api/utils/BitBuffer;->putInt(II)Lcom/idata/gg/reader/api/utils/BitBuffer;

    .line 68
    iget v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->mode:I

    invoke-virtual {v0, v1, v2}, Lcom/idata/gg/reader/api/utils/BitBuffer;->putInt(II)Lcom/idata/gg/reader/api/utils/BitBuffer;

    .line 70
    :cond_0
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/utils/BitBuffer;->asByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->cData:[B

    .line 71
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->cData:[B

    array-length v0, v0

    iput v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dataLen:I

    return-void
.end method

.method public setDicPower(Ljava/util/Hashtable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Hashtable<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    return-void
.end method

.method public setMode(I)V
    .locals 0

    .line 60
    iput p1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->mode:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MsgBaseGetPower{dicPower="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgBaseGetPower;->dicPower:Ljava/util/Hashtable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
