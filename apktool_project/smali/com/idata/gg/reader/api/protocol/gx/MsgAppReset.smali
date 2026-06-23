.class public Lcom/idata/gg/reader/api/protocol/gx/MsgAppReset;
.super Lcom/idata/gg/reader/api/protocol/gx/Message;
.source "MsgAppReset.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 10
    invoke-direct {p0}, Lcom/idata/gg/reader/api/protocol/gx/Message;-><init>()V

    .line 12
    :try_start_0
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgType;-><init>()V

    iput-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgAppReset;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    .line 13
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgAppReset;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    const-string v1, "0001"

    iput-object v1, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->mt_8_11:Ljava/lang/String;

    .line 14
    iget-object v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgAppReset;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    const/16 v1, 0xf

    iput-byte v1, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lcom/idata/gg/reader/api/protocol/gx/MsgAppReset;->dataLen:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppReset;-><init>()V

    return-void
.end method


# virtual methods
.method public ackUnpack()V
    .locals 0

    .line 32
    invoke-super {p0}, Lcom/idata/gg/reader/api/protocol/gx/Message;->ackUnpack()V

    return-void
.end method

.method public pack()V
    .locals 0

    .line 27
    invoke-super {p0}, Lcom/idata/gg/reader/api/protocol/gx/Message;->pack()V

    return-void
.end method
