.class public abstract Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;
.super Ljava/lang/Object;
.source "CommunicationInterface.java"


# static fields
.field protected static final MAX_BUFFER_LEN:I = 0x100000


# instance fields
.field public _isSendHeartbeat:Z

.field protected connType:I

.field protected isRs485:Z

.field protected keepReceived:Z

.field protected lockRingBuffer:Ljava/lang/Object;

.field public onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

.field public onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

.field protected rcvBuff:[B

.field protected volatile ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

.field private rs485Address:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xff

    .line 25
    iput v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->connType:I

    .line 28
    new-instance v0, Lcom/idata/gg/reader/api/utils/RingBuffer;

    const/high16 v1, 0x100000

    invoke-direct {v0, v1}, Lcom/idata/gg/reader/api/utils/RingBuffer;-><init>(I)V

    iput-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    .line 29
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->lockRingBuffer:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->keepReceived:Z

    const/16 v1, 0x400

    new-array v1, v1, [B

    .line 31
    iput-object v1, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->rcvBuff:[B

    .line 32
    iput-boolean v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->isRs485:Z

    .line 33
    iput v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->rs485Address:I

    .line 34
    iput-boolean v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->_isSendHeartbeat:Z

    return-void
.end method

.method static synthetic access$000(Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->rs485Address:I

    return p0
.end method


# virtual methods
.method public abstract close()V
.end method

.method public abstract dispose()V
.end method

.method public getConnectType()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->connType:I

    return v0
.end method

.method public getRs485Address()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->rs485Address:I

    return v0
.end method

.method public hdPowerOff()V
    .locals 0

    return-void
.end method

.method public hdPowerOn()V
    .locals 0

    return-void
.end method

.method public isConnected()Z
    .locals 1

    .line 131
    iget-boolean v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->keepReceived:Z

    return v0
.end method

.method public isRs485()Z
    .locals 1

    .line 38
    iget-boolean v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->isRs485:Z

    return v0
.end method

.method public open()V
    .locals 0

    return-void
.end method

.method public abstract open(Ljava/lang/String;)Z
.end method

.method public abstract open(Ljava/lang/String;I)Z
.end method

.method public abstract open(Ljava/lang/String;II)Z
.end method

.method public abstract open(Ljava/net/Socket;)Z
.end method

.method public abstract receive([B)I
.end method

.method public abstract send(Lcom/idata/gg/reader/api/protocol/gx/Message;)V
.end method

.method public abstract send([B)V
.end method

.method public abstract setBufferSize(I)Z
.end method

.method public setConnectType(I)V
    .locals 0

    .line 54
    iput p1, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->connType:I

    return-void
.end method

.method public setRs485(Z)V
    .locals 0

    .line 42
    iput-boolean p1, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->isRs485:Z

    return-void
.end method

.method public setRs485Address(I)V
    .locals 0

    .line 50
    iput p1, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->rs485Address:I

    return-void
.end method

.method public setUhfPower(Z)V
    .locals 0

    return-void
.end method

.method public startProcess()V
    .locals 1

    .line 136
    new-instance v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;-><init>(Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;)V

    invoke-static {v0}, Lcom/idata/gg/reader/api/utils/ThreadPoolUtils;->run(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected triggerCrcErrorEvent(Ljava/lang/String;)V
    .locals 2

    .line 75
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    if-eqz v0, :cond_0

    .line 76
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 77
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    invoke-interface {v1, p1}, Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;->crcLog(Ljava/lang/String;)V

    .line 78
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_0
    :goto_0
    return-void
.end method

.method protected triggerDisconnected()V
    .locals 2

    .line 87
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

    invoke-interface {v1}, Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;->log()V

    .line 90
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_0
    :goto_0
    return-void
.end method

.method protected triggerMessageEvent(Lcom/idata/gg/reader/api/protocol/gx/Message;)V
    .locals 2

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    invoke-interface {v1, p1}, Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;->received(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 67
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_0
    :goto_0
    return-void
.end method
