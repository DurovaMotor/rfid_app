.class Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;
.super Ljava/lang/Object;
.source "CommunicationInterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->startProcess()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;


# direct methods
.method constructor <init>(Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 139
    :goto_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-boolean v0, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->keepReceived:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    .line 141
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v1, v1, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->lockRingBuffer:Ljava/lang/Object;

    monitor-enter v1

    .line 144
    :try_start_0
    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v2, v2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    invoke-virtual {v2}, Lcom/idata/gg/reader/api/utils/RingBuffer;->getDataCount()I

    move-result v2

    const/4 v3, 0x7

    if-ge v2, v3, :cond_0

    .line 145
    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v2, v2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->lockRingBuffer:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V

    .line 147
    :cond_0
    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v2, v2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Lcom/idata/gg/reader/api/utils/RingBuffer;->Index(I)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    const/16 v5, 0x5a

    const/4 v6, 0x1

    if-eq v2, v5, :cond_1

    .line 148
    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v2, v2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    invoke-virtual {v2, v6}, Lcom/idata/gg/reader/api/utils/RingBuffer;->Clear(I)V

    goto :goto_1

    .line 150
    :cond_1
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v0, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    invoke-virtual {v0, v6}, Lcom/idata/gg/reader/api/utils/RingBuffer;->Index(I)B

    move-result v0

    if-eqz v0, :cond_2

    .line 151
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v0, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    invoke-virtual {v0, v6}, Lcom/idata/gg/reader/api/utils/RingBuffer;->Clear(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 154
    :cond_2
    :try_start_2
    invoke-static {}, Lcom/idata/gg/reader/api/utils/BitBuffer;->allocateDynamic()Lcom/idata/gg/reader/api/utils/BitBuffer;

    move-result-object v0

    .line 156
    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-boolean v2, v2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->isRs485:Z

    if-eqz v2, :cond_3

    const/16 v3, 0x8

    .line 159
    :cond_3
    new-array v2, v3, [B

    .line 160
    iget-object v5, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v5, v5, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    invoke-virtual {v5, v2, v4, v3}, Lcom/idata/gg/reader/api/utils/RingBuffer;->ReadBuffer([BII)V

    .line 161
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/utils/BitBuffer;->put([B)Lcom/idata/gg/reader/api/utils/BitBuffer;

    mul-int/lit8 v2, v3, 0x8

    const/16 v5, 0x10

    sub-int/2addr v2, v5

    .line 162
    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/utils/BitBuffer;->position(I)Lcom/idata/gg/reader/api/utils/BitBuffer;

    .line 163
    invoke-virtual {v0, v5}, Lcom/idata/gg/reader/api/utils/BitBuffer;->getIntUnsigned(I)I

    move-result v0

    if-ltz v0, :cond_8

    const/16 v2, 0x400

    if-le v0, v2, :cond_4

    goto/16 :goto_2

    :cond_4
    add-int/2addr v0, v3

    add-int/lit8 v0, v0, 0x2

    .line 169
    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v2, v2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    invoke-virtual {v2}, Lcom/idata/gg/reader/api/utils/RingBuffer;->getDataCount()I

    move-result v2

    if-ge v2, v0, :cond_5

    .line 170
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v0, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->lockRingBuffer:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 171
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_0

    .line 173
    :cond_5
    :try_start_4
    new-array v2, v0, [B

    .line 174
    iget-object v3, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v3, v3, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    invoke-virtual {v3, v2, v4, v0}, Lcom/idata/gg/reader/api/utils/RingBuffer;->ReadBuffer([BII)V

    .line 175
    iget-object v3, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v3, v3, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    invoke-virtual {v3, v0}, Lcom/idata/gg/reader/api/utils/RingBuffer;->Clear(I)V

    move-object v0, v2

    :goto_1
    if-eqz v0, :cond_9

    .line 180
    new-instance v2, Lcom/idata/gg/reader/api/protocol/gx/Message;

    invoke-direct {v2, v0}, Lcom/idata/gg/reader/api/protocol/gx/Message;-><init>([B)V

    .line 181
    invoke-virtual {v2}, Lcom/idata/gg/reader/api/protocol/gx/Message;->checkCrc()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 182
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-boolean v0, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->isRs485:Z

    if-eqz v0, :cond_6

    iget v0, v2, Lcom/idata/gg/reader/api/protocol/gx/Message;->rs485Address:I

    iget-object v3, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-static {v3}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->access$000(Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;)I

    move-result v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eq v0, v3, :cond_6

    .line 183
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_0

    .line 186
    :cond_6
    :try_start_6
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {v0, v2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->triggerMessageEvent(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    goto :goto_3

    .line 191
    :cond_7
    iget-object v0, v2, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgData:[B

    invoke-static {v0}, Lcom/idata/gg/reader/api/utils/HexUtils;->bytes2HexString([B)Ljava/lang/String;

    move-result-object v0

    const-string v2, "crc error"

    .line 192
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[crc error]-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->triggerCrcErrorEvent(Ljava/lang/String;)V

    goto :goto_3

    .line 165
    :cond_8
    :goto_2
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface$1;->this$0:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iget-object v0, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    invoke-virtual {v0, v6}, Lcom/idata/gg/reader/api/utils/RingBuffer;->Clear(I)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 166
    :try_start_7
    monitor-exit v1

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto :goto_4

    .line 201
    :catch_0
    :cond_9
    :goto_3
    monitor-exit v1

    goto/16 :goto_0

    :goto_4
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    throw v0

    :cond_a
    return-void
.end method
