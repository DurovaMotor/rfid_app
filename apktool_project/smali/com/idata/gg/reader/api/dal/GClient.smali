.class public Lcom/idata/gg/reader/api/dal/GClient;
.super Ljava/lang/Object;
.source "GClient.java"


# static fields
.field private static final MSG_TIME_OUT:I = 0xbb8


# instance fields
.field public cacheDataOver:Lcom/idata/gg/reader/api/dal/HandlerCacheDataOver;

.field private ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

.field public debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

.field private dicMre:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;",
            ">;"
        }
    .end annotation
.end field

.field private initParam:Ljava/lang/String;

.field private isPrint:Z

.field private name:Ljava/lang/String;

.field public onAccessLog:Lcom/idata/gg/reader/api/dal/HandlerTagAccessLog;

.field public onAllGpiState:Lcom/idata/gg/reader/api/dal/HandlerAllGpiState;

.field public onAntIdLog:Lcom/idata/gg/reader/api/dal/communication/HandlerAntIdLog;

.field public onDisconnected:Lcom/idata/gg/reader/api/dal/HandlerTcpDisconnected;

.field public onGpiOver:Lcom/idata/gg/reader/api/dal/HandlerGpiOver;

.field public onGpiStart:Lcom/idata/gg/reader/api/dal/HandlerGpiStart;

.field public onHeartbeatLog:Lcom/idata/gg/reader/api/dal/HandlerHeartbeatLog;

.field public onTag6DLog:Lcom/idata/gg/reader/api/dal/HandlerTag6DLog;

.field public onTag6DOver:Lcom/idata/gg/reader/api/dal/HandlerTag6DOver;

.field public onTag6bLog:Lcom/idata/gg/reader/api/dal/HandlerTag6bLog;

.field public onTag6bOver:Lcom/idata/gg/reader/api/dal/HandlerTag6bOver;

.field public onTagEpcLog:Lcom/idata/gg/reader/api/dal/HandlerTagEpcLog;

.field public onTagEpcOver:Lcom/idata/gg/reader/api/dal/HandlerTagEpcOver;

.field public onTagGJbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGJbLog;

.field public onTagGJbOver:Lcom/idata/gg/reader/api/dal/HandlerTagGJbOver;

.field public onTagGJbRn11Log:Lcom/idata/gg/reader/api/dal/HandlerTagGJbRn11Log;

.field public onTagGbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGbLog;

.field public onTagGbOver:Lcom/idata/gg/reader/api/dal/HandlerTagGbOver;

.field public onTagGbSafeParam:Lcom/idata/gg/reader/api/dal/HandlerTagGbSafeParam;

.field public onTagTLOver:Lcom/idata/gg/reader/api/dal/HandlerTagTLOver;

.field public onTagTLog:Lcom/idata/gg/reader/api/dal/HandlerTagTLLog;

.field private serialNumber:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    const/4 v0, 0x1

    .line 83
    iput-boolean v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->isPrint:Z

    return-void
.end method

.method static synthetic access$000(Lcom/idata/gg/reader/api/dal/GClient;Lcom/idata/gg/reader/api/protocol/gx/Message;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/idata/gg/reader/api/dal/GClient;->processMessage(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    return-void
.end method

.method private processMessage(Lcom/idata/gg/reader/api/protocol/gx/Message;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    .line 1370
    :cond_0
    :try_start_0
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-object v0, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->mt_12:Ljava/lang/String;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1372
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->toInt()I

    move-result v0

    .line 1373
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 1374
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;

    if-eqz v0, :cond_18

    .line 1382
    iput-object p1, v0, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;->data:Lcom/idata/gg/reader/api/protocol/gx/Message;

    .line 1383
    iget-object p1, v0, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;->evt:Lcom/idata/gg/reader/api/utils/ManualResetEvent;

    invoke-virtual {p1}, Lcom/idata/gg/reader/api/utils/ManualResetEvent;->set()V

    goto/16 :goto_0

    .line 1389
    :cond_1
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-object v0, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->mt_8_11:Ljava/lang/String;

    const-string v1, "0010"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eqz v0, :cond_11

    .line 1391
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v0, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-nez v0, :cond_2

    .line 1392
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;-><init>()V

    .line 1393
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;->ackUnpack([B)V

    .line 1394
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagEpcLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;)V

    goto/16 :goto_0

    :cond_2
    const/16 v0, 0x20

    .line 1395
    iget-object v4, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v4, v4, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v4, :cond_3

    .line 1396
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;-><init>()V

    .line 1397
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->ackUnpack([B)V

    .line 1398
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTag6bLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;)V

    goto/16 :goto_0

    :cond_3
    const/16 v0, 0x30

    .line 1399
    iget-object v4, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v4, v4, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v4, :cond_4

    .line 1400
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;-><init>()V

    .line 1401
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;->ackUnpack([B)V

    .line 1402
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagGbLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;)V

    goto/16 :goto_0

    :cond_4
    const/16 v0, 0x40

    .line 1403
    iget-object v4, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v4, v4, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v4, :cond_5

    .line 1404
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbInfo;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbInfo;-><init>()V

    .line 1405
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbInfo;->ackUnpack([B)V

    .line 1406
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagGJbLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbInfo;)V

    goto/16 :goto_0

    .line 1407
    :cond_5
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v0, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v2, v0, :cond_6

    .line 1408
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcOver;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcOver;-><init>()V

    .line 1409
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcOver;->ackUnpack([B)V

    .line 1410
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagEpcOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcOver;)V

    goto/16 :goto_0

    :cond_6
    const/16 v0, 0x21

    .line 1411
    iget-object v2, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v2, v2, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v2, :cond_7

    .line 1412
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bOver;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bOver;-><init>()V

    .line 1413
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bOver;->ackUnpack([B)V

    .line 1414
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTag6bOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBase6bOver;)V

    goto/16 :goto_0

    :cond_7
    const/16 v0, 0x31

    .line 1415
    iget-object v2, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v2, v2, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v2, :cond_8

    .line 1416
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbOver;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbOver;-><init>()V

    .line 1417
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbOver;->ackUnpack([B)V

    .line 1418
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagGbOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbOver;)V

    goto/16 :goto_0

    :cond_8
    const/16 v0, 0x41

    .line 1419
    iget-object v2, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v2, v2, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v2, :cond_9

    .line 1420
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbOver;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbOver;-><init>()V

    .line 1421
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbOver;->ackUnpack([B)V

    .line 1422
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagGJbOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbOver;)V

    goto/16 :goto_0

    :cond_9
    const/16 v0, 0x32

    .line 1423
    iget-object v2, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v2, v2, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v2, :cond_a

    .line 1424
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbSafeParam;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbSafeParam;-><init>()V

    .line 1425
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbSafeParam;->ackUnpack([B)V

    .line 1426
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagGbSafeParamEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbSafeParam;)V

    goto/16 :goto_0

    :cond_a
    const/16 v0, 0x43

    .line 1427
    iget-object v2, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v2, v2, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v2, :cond_b

    .line 1428
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {p0, p1}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagGJbRn11LogEvent([B)V

    goto/16 :goto_0

    :cond_b
    const/16 v0, 0x50

    .line 1429
    iget-object v2, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v2, v2, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v2, :cond_c

    .line 1430
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLInfo;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLInfo;-><init>()V

    .line 1431
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLInfo;->ackUnpack([B)V

    .line 1432
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagTLLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLInfo;)V

    goto/16 :goto_0

    :cond_c
    const/16 v0, 0x51

    .line 1433
    iget-object v2, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v2, v2, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v2, :cond_d

    .line 1434
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLOver;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLOver;-><init>()V

    .line 1435
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLOver;->ackUnpack([B)V

    .line 1436
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagTLOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLOver;)V

    goto/16 :goto_0

    :cond_d
    const/16 v0, 0x55

    .line 1437
    iget-object v2, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v2, v2, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v2, :cond_e

    .line 1438
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBase6DInfo;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6DInfo;-><init>()V

    .line 1439
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6DInfo;->ackUnpack([B)V

    .line 1440
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTag6DLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBase6DInfo;)V

    goto/16 :goto_0

    :cond_e
    const/16 v0, 0x56

    .line 1441
    iget-object v2, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v2, v2, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v2, :cond_f

    .line 1442
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBase6DOver;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6DOver;-><init>()V

    .line 1443
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6DOver;->ackUnpack([B)V

    .line 1444
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTag6DOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBase6DOver;)V

    goto/16 :goto_0

    .line 1445
    :cond_f
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v0, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v3, v0, :cond_10

    .line 1448
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    aget-byte p1, p1, v1

    invoke-virtual {p0, p1}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagAntIdEvent(I)V

    goto/16 :goto_0

    :cond_10
    const/16 v0, -0x80

    .line 1449
    iget-object v1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v1, v1, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v1, :cond_18

    .line 1450
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogBaseAccessInfo;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseAccessInfo;-><init>()V

    .line 1451
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseAccessInfo;->ackUnpack([B)V

    .line 1452
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerTagAccessLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseAccessInfo;)V

    goto/16 :goto_0

    .line 1454
    :cond_11
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-object v0, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->mt_8_11:Ljava/lang/String;

    const-string v4, "0001"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    const/16 v0, 0x12

    .line 1456
    iget-object v1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v1, v1, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v1, :cond_13

    .line 1457
    iget-boolean v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->isPrint:Z

    if-eqz v0, :cond_12

    const-string v0, "[heartbeat]"

    .line 1458
    invoke-static {v0}, Lcom/idata/gg/reader/api/utils/GLog;->d(Ljava/lang/String;)V

    .line 1460
    :cond_12
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgAppHeartbeat;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppHeartbeat;-><init>()V

    .line 1461
    iget-object v1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iput-object v1, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgAppHeartbeat;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    .line 1462
    iget-object v1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppHeartbeat;->ackUnpack([B)V

    .line 1463
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendUnsynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1464
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onHeartbeatLog:Lcom/idata/gg/reader/api/dal/HandlerHeartbeatLog;

    if-eqz v0, :cond_13

    .line 1465
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onHeartbeatLog:Lcom/idata/gg/reader/api/dal/HandlerHeartbeatLog;

    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/idata/gg/reader/api/dal/HandlerHeartbeatLog;->log(Ljava/lang/String;)V

    .line 1468
    :cond_13
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v0, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-nez v0, :cond_14

    .line 1470
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiStart;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiStart;-><init>()V

    .line 1471
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiStart;->ackUnpack([B)V

    .line 1472
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerGpiStart(Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiStart;)V

    goto :goto_0

    .line 1473
    :cond_14
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v0, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v2, v0, :cond_15

    .line 1475
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiOver;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiOver;-><init>()V

    .line 1476
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiOver;->ackUnpack([B)V

    .line 1477
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerGpiOver(Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiOver;)V

    goto :goto_0

    .line 1478
    :cond_15
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v0, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v3, v0, :cond_16

    .line 1480
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/LogAppAllGpiState;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/LogAppAllGpiState;-><init>()V

    .line 1481
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/LogAppAllGpiState;->ackUnpack([B)V

    .line 1482
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerAllGpiState(Lcom/idata/gg/reader/api/protocol/gx/LogAppAllGpiState;)V

    goto :goto_0

    :cond_16
    const/16 v0, 0x1b

    .line 1483
    iget-object v1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte v1, v1, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v0, v1, :cond_18

    .line 1485
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetCacheTagData;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetCacheTagData;-><init>()V

    .line 1486
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetCacheTagData;->ackUnpack([B)V

    .line 1487
    invoke-virtual {p0, v0}, Lcom/idata/gg/reader/api/dal/GClient;->triggerCacheDataOver(Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetCacheTagData;)V

    goto :goto_0

    .line 1489
    :cond_17
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-object v0, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->mt_8_11:Ljava/lang/String;

    const-string v2, "0101"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1490
    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    iget-byte p1, p1, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->msgId:B

    if-ne v3, p1, :cond_18

    .line 1491
    new-instance p1, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;

    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p1}, Lcom/idata/gg/reader/api/dal/GClient;->sendUnsynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_18
    :goto_0
    return-void
.end method


# virtual methods
.method public close()Z
    .locals 2

    .line 1220
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    if-eqz v0, :cond_0

    .line 1221
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->close()V

    .line 1222
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 1223
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

    .line 1224
    iput-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public createAndroidRs485(Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 5

    const-string p3, ":"

    const/4 v0, 0x0

    .line 944
    :try_start_0
    invoke-virtual {p2, p3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 945
    array-length v2, v1

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    goto :goto_0

    .line 949
    :cond_0
    new-instance v2, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialClient;

    invoke-direct {v2}, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialClient;-><init>()V

    iput-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 950
    new-instance v3, Lcom/idata/gg/reader/api/dal/GClient$20;

    invoke-direct {v3, p0}, Lcom/idata/gg/reader/api/dal/GClient$20;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v3, v2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 963
    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v4, v1, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p3, 0x1

    aget-object v4, v1, p3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 965
    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 966
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, p3}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 967
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, p3}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setRs485(Z)V

    .line 968
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setRs485Address(I)V

    .line 969
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;

    invoke-direct {p2, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p2}, Lcom/idata/gg/reader/api/dal/GClient;->sendUnsynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 970
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p3

    :catch_0
    :cond_1
    :goto_0
    return v0
.end method

.method public createAndroidSerial(Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 2

    const/4 p3, 0x0

    .line 915
    :try_start_0
    new-instance v0, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialClient;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialClient;-><init>()V

    iput-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 916
    new-instance v1, Lcom/idata/gg/reader/api/dal/GClient$19;

    invoke-direct {v1, p0}, Lcom/idata/gg/reader/api/dal/GClient$19;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 929
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 931
    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 932
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, p3}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 933
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;

    invoke-direct {p2, p1, p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p2}, Lcom/idata/gg/reader/api/dal/GClient;->sendUnsynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 934
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return p3
.end method

.method public createAndroidUsbHid(Ljava/lang/String;Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;)Z
    .locals 1

    .line 1192
    :try_start_0
    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 1193
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;

    .line 1194
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$31;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$31;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 1207
    invoke-virtual {p2}, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->getUsbName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 1208
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 1209
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public createAndroidUsbRs485(Ljava/lang/String;Lcom/idata/android/usbserial/client/AndroidUsbSerialClient;I)Z
    .locals 1

    .line 1043
    :try_start_0
    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 1044
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;

    .line 1045
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$24;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$24;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 1058
    invoke-virtual {p2}, Lcom/idata/android/usbserial/client/AndroidUsbSerialClient;->getUsbName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 1059
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setRs485(Z)V

    .line 1060
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, p3}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setRs485Address(I)V

    .line 1061
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 1062
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public createAndroidUsbSerial(Ljava/lang/String;Lcom/idata/android/usbserial/client/AndroidUsbSerialClient;)Z
    .locals 1

    .line 1015
    :try_start_0
    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 1016
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;

    .line 1017
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$23;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$23;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 1030
    invoke-virtual {p2}, Lcom/idata/android/usbserial/client/AndroidUsbSerialClient;->getUsbName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 1031
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 1032
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public createBleBluetooth(Ljava/lang/String;Ljava/lang/String;ILcom/idata/gg/reader/api/dal/communication/BleBluetoothClient;)Z
    .locals 2

    const/4 v0, 0x0

    .line 1135
    :try_start_0
    iput-object p4, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 1136
    new-instance v1, Lcom/idata/gg/reader/api/dal/GClient$28;

    invoke-direct {v1, p0}, Lcom/idata/gg/reader/api/dal/GClient$28;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v1, p4, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 1149
    iget-object p4, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    new-instance v1, Lcom/idata/gg/reader/api/dal/GClient$29;

    invoke-direct {v1, p0}, Lcom/idata/gg/reader/api/dal/GClient$29;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v1, p4, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

    .line 1155
    iget-object p4, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p4, p2, p3}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;I)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 1157
    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 1159
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;

    invoke-direct {p2, p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p2}, Lcom/idata/gg/reader/api/dal/GClient;->sendUnsynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1160
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return v0
.end method

.method public createBleDevice(Ljava/lang/String;Lcom/idata/peripheral/ble/BleDevice;)V
    .locals 1

    .line 1169
    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 1170
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;

    .line 1171
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$30;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$30;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 1184
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    .line 1185
    invoke-virtual {p2}, Lcom/idata/peripheral/ble/BleDevice;->getmPeripheral()Lcom/idata/peripheral/ble/BluetoothPeripheral;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1186
    invoke-virtual {p2}, Lcom/idata/peripheral/ble/BleDevice;->getmPeripheral()Lcom/idata/peripheral/ble/BluetoothPeripheral;

    move-result-object p1

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public createBluetooth(Ljava/lang/String;Ljava/lang/String;IILcom/idata/gg/reader/api/dal/communication/BluetoothClient;)Z
    .locals 1

    const/4 p3, 0x0

    .line 1071
    :try_start_0
    iput-object p5, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 1072
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$25;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$25;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p5, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 1085
    iget-object p5, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$26;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$26;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p5, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

    .line 1091
    iget-object p5, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p5, p2, p4}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;I)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 1093
    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 1095
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;

    invoke-direct {p2, p1, p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p2}, Lcom/idata/gg/reader/api/dal/GClient;->sendUnsynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1096
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return p3
.end method

.method public createCwSerial(Ljava/lang/String;Ljava/lang/String;ILcom/idata/gg/reader/api/dal/communication/CWSerialClient;)Z
    .locals 1

    const/4 p3, 0x0

    .line 1106
    :try_start_0
    iput-object p4, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 1107
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$27;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$27;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p4, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 1120
    iget-object p4, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p4, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 1122
    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 1123
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, p3}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 1124
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;

    invoke-direct {p2, p1, p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p2}, Lcom/idata/gg/reader/api/dal/GClient;->sendUnsynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1125
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return p3
.end method

.method public createTcp(Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 2

    const/4 p3, 0x0

    .line 980
    :try_start_0
    new-instance v0, Lcom/idata/gg/reader/api/dal/communication/TcpClient;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/dal/communication/TcpClient;-><init>()V

    iput-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 981
    new-instance v1, Lcom/idata/gg/reader/api/dal/GClient$21;

    invoke-direct {v1, p0}, Lcom/idata/gg/reader/api/dal/GClient$21;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 994
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    new-instance v1, Lcom/idata/gg/reader/api/dal/GClient$22;

    invoke-direct {v1, p0}, Lcom/idata/gg/reader/api/dal/GClient$22;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

    .line 1000
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {v0, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1002
    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 1003
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 1004
    new-instance p2, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;

    invoke-direct {p2, p1, p3}, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p2}, Lcom/idata/gg/reader/api/dal/GClient;->sendUnsynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1005
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return p3
.end method

.method public getConnectType()I
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    if-nez v0, :cond_0

    const/16 v0, 0xff

    return v0

    .line 118
    :cond_0
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->getConnectType()I

    move-result v0

    return v0
.end method

.method public getInitParam()Ljava/lang/String;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getSerialNumber()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    return-object v0
.end method

.method public hdPowerOff()V
    .locals 2

    .line 679
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    if-eqz v0, :cond_0

    .line 680
    instance-of v1, v0, Lcom/idata/gg/reader/api/dal/communication/AndroidPdaSerialClient;

    if-eqz v1, :cond_0

    .line 681
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->hdPowerOff()V

    :cond_0
    return-void
.end method

.method public hdPowerOn()V
    .locals 2

    .line 671
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    if-eqz v0, :cond_0

    .line 672
    instance-of v1, v0, Lcom/idata/gg/reader/api/dal/communication/AndroidPdaSerialClient;

    if-eqz v1, :cond_0

    .line 673
    invoke-virtual {v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->hdPowerOn()V

    :cond_0
    return-void
.end method

.method public open(Ljava/lang/String;Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;I)Z
    .locals 1

    const/4 p3, 0x0

    if-nez p2, :cond_0

    return p3

    .line 424
    :cond_0
    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 425
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$1;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$1;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 438
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$2;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$2;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

    .line 444
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->isConnected()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 445
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 446
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    const/4 p1, 0x1

    return p1

    :cond_1
    return p3
.end method

.method public openAndroidRs485(Ljava/lang/String;I)Z
    .locals 5

    const-string p2, ":"

    const/4 v0, 0x0

    .line 611
    :try_start_0
    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 612
    array-length v2, v1

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    goto :goto_0

    .line 616
    :cond_0
    new-instance v2, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialClient;

    invoke-direct {v2}, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialClient;-><init>()V

    iput-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 617
    new-instance v3, Lcom/idata/gg/reader/api/dal/GClient$6;

    invoke-direct {v3, p0}, Lcom/idata/gg/reader/api/dal/GClient$6;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v3, v2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 630
    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v4, v1, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p2, 0x1

    aget-object v4, v1, p2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 632
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 633
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 634
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setRs485(Z)V

    .line 635
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setRs485Address(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p2

    :catch_0
    :cond_1
    :goto_0
    return v0
.end method

.method public openAndroidSerial(Ljava/lang/String;I)Z
    .locals 2

    const/4 p2, 0x0

    .line 522
    :try_start_0
    new-instance v0, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialClient;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialClient;-><init>()V

    iput-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 523
    new-instance v1, Lcom/idata/gg/reader/api/dal/GClient$3;

    invoke-direct {v1, p0}, Lcom/idata/gg/reader/api/dal/GClient$3;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 536
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 538
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 539
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return p2
.end method

.method public openAndroidUsbHid(Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;)Z
    .locals 1

    .line 889
    :try_start_0
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 890
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$18;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$18;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p1, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 903
    invoke-virtual {p1}, Lcom/idata/gg/reader/api/dal/communication/AndroidUsbHidClient;->getUsbName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 904
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 905
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public openAndroidUsbRs485(Lcom/idata/android/usbserial/client/AndroidUsbSerialClient;I)Z
    .locals 1

    .line 748
    :try_start_0
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 749
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$11;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$11;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p1, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 762
    invoke-virtual {p1}, Lcom/idata/android/usbserial/client/AndroidUsbSerialClient;->getUsbName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 763
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setRs485(Z)V

    .line 764
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setRs485Address(I)V

    .line 765
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 766
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const-string p2, ""

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public openAndroidUsbSerial(Lcom/idata/android/usbserial/client/AndroidUsbSerialClient;)Z
    .locals 1

    .line 722
    :try_start_0
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 723
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$10;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$10;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p1, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 736
    invoke-virtual {p1}, Lcom/idata/android/usbserial/client/AndroidUsbSerialClient;->getUsbName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 737
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 738
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public openBleBluetooth(Ljava/lang/String;ILcom/idata/gg/reader/api/dal/communication/BleBluetoothClient;)Z
    .locals 1

    .line 835
    :try_start_0
    iput-object p3, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 836
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$15;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$15;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p3, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 849
    iget-object p3, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$16;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$16;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p3, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

    .line 855
    iget-object p3, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p3, p1, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 857
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public openBleDevice(Lcom/idata/peripheral/ble/BleDevice;)V
    .locals 1

    .line 867
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 868
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$17;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$17;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p1, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 881
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open()V

    .line 882
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BleDevice;->getmPeripheral()Lcom/idata/peripheral/ble/BluetoothPeripheral;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 883
    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BleDevice;->getmPeripheral()Lcom/idata/peripheral/ble/BluetoothPeripheral;

    move-result-object p1

    invoke-virtual {p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public openBluetooth(Ljava/lang/String;IILcom/idata/gg/reader/api/dal/communication/BluetoothClient;)Z
    .locals 0

    .line 775
    :try_start_0
    iput-object p4, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 776
    new-instance p2, Lcom/idata/gg/reader/api/dal/GClient$12;

    invoke-direct {p2, p0}, Lcom/idata/gg/reader/api/dal/GClient$12;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object p2, p4, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 789
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    new-instance p4, Lcom/idata/gg/reader/api/dal/GClient$13;

    invoke-direct {p4, p0}, Lcom/idata/gg/reader/api/dal/GClient$13;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object p4, p2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

    .line 795
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, p1, p3}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 797
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public openCusAndroidRs485(Ljava/lang/String;II)Z
    .locals 5

    const-string v0, ":"

    const/4 v1, 0x0

    .line 577
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 578
    array-length v3, v2

    const/4 v4, 0x3

    if-eq v3, v4, :cond_0

    goto :goto_0

    .line 581
    :cond_0
    new-instance v3, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialCusClient;

    invoke-direct {v3, p2, p3}, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialCusClient;-><init>(II)V

    iput-object v3, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 583
    new-instance p2, Lcom/idata/gg/reader/api/dal/GClient$5;

    invoke-direct {p2, p0}, Lcom/idata/gg/reader/api/dal/GClient$5;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object p2, v3, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 596
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v3, v2, v1

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    aget-object v3, v2, v0

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 598
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 599
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V

    .line 600
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setRs485(Z)V

    .line 601
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 p2, 0x2

    aget-object p2, v2, p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setRs485Address(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    :cond_1
    :goto_0
    return v1
.end method

.method public openCusAndroidSerial(Ljava/lang/String;II)Z
    .locals 2

    const/4 v0, 0x0

    .line 549
    :try_start_0
    new-instance v1, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialCusClient;

    invoke-direct {v1, p2, p3}, Lcom/idata/gg/reader/api/dal/communication/AndroidSerialCusClient;-><init>(II)V

    iput-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 551
    new-instance p2, Lcom/idata/gg/reader/api/dal/GClient$4;

    invoke-direct {p2, p0}, Lcom/idata/gg/reader/api/dal/GClient$4;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object p2, v1, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 564
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 566
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 567
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return v0
.end method

.method public openCwSerial(Ljava/lang/String;ILcom/idata/gg/reader/api/dal/communication/CWSerialClient;)Z
    .locals 1

    const/4 p2, 0x0

    .line 808
    :try_start_0
    iput-object p3, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 809
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$14;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$14;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p3, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 822
    iget-object p3, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p3, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 824
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 825
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return p2
.end method

.method public openHdSerial(Ljava/lang/String;I)Z
    .locals 2

    const/4 p2, 0x0

    .line 645
    :try_start_0
    new-instance v0, Lcom/idata/gg/reader/api/dal/communication/AndroidPdaSerialClient;

    invoke-direct {v0}, Lcom/idata/gg/reader/api/dal/communication/AndroidPdaSerialClient;-><init>()V

    iput-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 646
    new-instance v1, Lcom/idata/gg/reader/api/dal/GClient$7;

    invoke-direct {v1, p0}, Lcom/idata/gg/reader/api/dal/GClient$7;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v1, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 659
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 661
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 662
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    return p2
.end method

.method public openTcp(Ljava/lang/String;I)Z
    .locals 1

    .line 689
    :try_start_0
    new-instance p2, Lcom/idata/gg/reader/api/dal/communication/TcpClient;

    invoke-direct {p2}, Lcom/idata/gg/reader/api/dal/communication/TcpClient;-><init>()V

    iput-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    .line 690
    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$8;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$8;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onMessageReceived:Lcom/idata/gg/reader/api/dal/communication/HandlerMessageReceived;

    .line 703
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    new-instance v0, Lcom/idata/gg/reader/api/dal/GClient$9;

    invoke-direct {v0, p0}, Lcom/idata/gg/reader/api/dal/GClient$9;-><init>(Lcom/idata/gg/reader/api/dal/GClient;)V

    iput-object v0, p2, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->onDisconnected:Lcom/idata/gg/reader/api/dal/communication/HandlerDisconnected;

    .line 709
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {p2, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->open(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 711
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    .line 712
    iget-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->setConnectType(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V
    .locals 1

    const/16 v0, 0xbb8

    .line 1282
    invoke-virtual {p0, p1, v0}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;I)V

    return-void
.end method

.method public sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;I)V
    .locals 6

    .line 1235
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 1241
    :cond_1
    invoke-virtual {p0}, Lcom/idata/gg/reader/api/dal/GClient;->getConnectType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 1242
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    const-string v1, "1"

    iput-object v1, v0, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->mt_13:Ljava/lang/String;

    .line 1244
    :cond_2
    iget-object v0, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgType:Lcom/idata/gg/reader/api/protocol/gx/MsgType;

    invoke-virtual {v0}, Lcom/idata/gg/reader/api/protocol/gx/MsgType;->toInt()I

    move-result v0

    .line 1245
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    if-nez v1, :cond_3

    .line 1246
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    .line 1248
    :cond_3
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_4

    .line 1249
    new-instance v1, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;-><init>(Z)V

    .line 1250
    iput-object v2, v1, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;->data:Lcom/idata/gg/reader/api/protocol/gx/Message;

    .line 1251
    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1253
    :cond_4
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;

    iput-object v2, v1, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;->data:Lcom/idata/gg/reader/api/protocol/gx/Message;

    .line 1254
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;

    iget-object v1, v1, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;->evt:Lcom/idata/gg/reader/api/utils/ManualResetEvent;

    invoke-virtual {v1}, Lcom/idata/gg/reader/api/utils/ManualResetEvent;->reset()V

    .line 1257
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    invoke-virtual {v1, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->send(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1258
    iget-boolean v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->isPrint:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "]"

    const-string v3, "]-["

    if-eqz v1, :cond_5

    .line 1259
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v1, :cond_5

    .line 1260
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "send-["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgData:[B

    invoke-static {v5}, Lcom/idata/gg/reader/api/utils/HexUtils;->bytes2HexString([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->sendDebugLog(Ljava/lang/String;)V

    .line 1264
    :cond_5
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;

    iget-object v1, v1, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;->evt:Lcom/idata/gg/reader/api/utils/ManualResetEvent;

    int-to-long v4, p2

    invoke-virtual {v1, v4, v5}, Lcom/idata/gg/reader/api/utils/ManualResetEvent;->waitOne(J)Z

    .line 1265
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;

    iget-object p2, p2, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;->data:Lcom/idata/gg/reader/api/protocol/gx/Message;

    if-eqz p2, :cond_6

    .line 1266
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;

    iget-object p2, p2, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;->data:Lcom/idata/gg/reader/api/protocol/gx/Message;

    iget-object p2, p2, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgData:[B

    iput-object p2, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgData:[B

    .line 1267
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->dicMre:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;

    iget-object p2, p2, Lcom/idata/gg/reader/api/dal/ClientManualResetEvent;->data:Lcom/idata/gg/reader/api/protocol/gx/Message;

    iget-object p2, p2, Lcom/idata/gg/reader/api/protocol/gx/Message;->cData:[B

    invoke-virtual {p1, p2}, Lcom/idata/gg/reader/api/protocol/gx/Message;->ackUnpack([B)V

    .line 1268
    iget-boolean p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->isPrint:Z

    if-eqz p2, :cond_6

    .line 1269
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz p2, :cond_6

    .line 1270
    iget-object p2, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "receive-["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgData:[B

    invoke-static {p1}, Lcom/idata/gg/reader/api/utils/HexUtils;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->receiveDebugLog(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_6
    return-void
.end method

.method public sendSynMsgRetry(Lcom/idata/gg/reader/api/protocol/gx/Message;II)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_1

    .line 1288
    invoke-virtual {p0, p1, p2}, Lcom/idata/gg/reader/api/dal/GClient;->sendSynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;I)V

    .line 1289
    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/Message;->getRtCode()B

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public sendUnsynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V
    .locals 3

    .line 1297
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 1303
    :cond_1
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->send(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    .line 1305
    iget-boolean v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->isPrint:Z

    if-eqz v0, :cond_2

    .line 1306
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v0, :cond_2

    .line 1307
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "send-["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]-["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/idata/gg/reader/api/protocol/gx/Message;->msgData:[B

    invoke-static {p1}, Lcom/idata/gg/reader/api/utils/HexUtils;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->sendDebugLog(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public sendUnsynMsg([B)V
    .locals 3

    .line 1342
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 1348
    :cond_1
    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->send([B)V

    .line 1350
    iget-boolean v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->isPrint:Z

    if-eqz v0, :cond_2

    .line 1351
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v0, :cond_2

    .line 1352
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "send-[custom]-["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/idata/gg/reader/api/utils/HexUtils;->bytes2HexString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->sendDebugLog(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public sendUnsynMsgRetry(Lcom/idata/gg/reader/api/protocol/gx/Message;I)V
    .locals 1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 1360
    invoke-virtual {p0, p1}, Lcom/idata/gg/reader/api/dal/GClient;->sendUnsynMsg(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setInitParam(Ljava/lang/String;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->initParam:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    return-void
.end method

.method public setPrint(Z)V
    .locals 0

    .line 129
    iput-boolean p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->isPrint:Z

    return-void
.end method

.method public setSendHeartBeat(Z)V
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->ci:Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;

    if-eqz v0, :cond_0

    .line 124
    iput-boolean p1, v0, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;->_isSendHeartbeat:Z

    :cond_0
    return-void
.end method

.method public setSerialNumber(Ljava/lang/String;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    return-void
.end method

.method protected triggerAllGpiState(Lcom/idata/gg/reader/api/protocol/gx/LogAppAllGpiState;)V
    .locals 3

    .line 387
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onAllGpiState:Lcom/idata/gg/reader/api/dal/HandlerAllGpiState;

    if-eqz v0, :cond_1

    .line 388
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onAllGpiState:Lcom/idata/gg/reader/api/dal/HandlerAllGpiState;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 389
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 390
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogAppAllGpiState;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 391
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onAllGpiState:Lcom/idata/gg/reader/api/dal/HandlerAllGpiState;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerAllGpiState;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogAppAllGpiState;)V

    .line 392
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
    :cond_1
    :goto_0
    return-void
.end method

.method protected triggerCacheDataOver(Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetCacheTagData;)V
    .locals 3

    .line 400
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->cacheDataOver:Lcom/idata/gg/reader/api/dal/HandlerCacheDataOver;

    if-eqz v0, :cond_0

    .line 401
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->cacheDataOver:Lcom/idata/gg/reader/api/dal/HandlerCacheDataOver;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 402
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->cacheDataOver:Lcom/idata/gg/reader/api/dal/HandlerCacheDataOver;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerCacheDataOver;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/MsgAppGetCacheTagData;)V

    .line 403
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
    .locals 3

    .line 411
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onDisconnected:Lcom/idata/gg/reader/api/dal/HandlerTcpDisconnected;

    if-eqz v0, :cond_0

    .line 412
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onDisconnected:Lcom/idata/gg/reader/api/dal/HandlerTcpDisconnected;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 413
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onDisconnected:Lcom/idata/gg/reader/api/dal/HandlerTcpDisconnected;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/idata/gg/reader/api/dal/HandlerTcpDisconnected;->log(Ljava/lang/String;)V

    .line 414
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

.method protected triggerGpiOver(Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiOver;)V
    .locals 4

    .line 371
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onGpiOver:Lcom/idata/gg/reader/api/dal/HandlerGpiOver;

    if-eqz v0, :cond_2

    .line 372
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onGpiOver:Lcom/idata/gg/reader/api/dal/HandlerGpiOver;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 373
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 374
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiOver;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 375
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onGpiOver:Lcom/idata/gg/reader/api/dal/HandlerGpiOver;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerGpiOver;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiOver;)V

    .line 376
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v1, :cond_1

    .line 377
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "over Gpi-[port="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiOver;->getGpiPort()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",level="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiOver;->getGpiPortLevel()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->receiveDebugLog(Ljava/lang/String;)V

    .line 379
    :cond_1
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
    :cond_2
    :goto_0
    return-void
.end method

.method protected triggerGpiStart(Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiStart;)V
    .locals 4

    .line 355
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onGpiStart:Lcom/idata/gg/reader/api/dal/HandlerGpiStart;

    if-eqz v0, :cond_2

    .line 356
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onGpiStart:Lcom/idata/gg/reader/api/dal/HandlerGpiStart;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 357
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 358
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiStart;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 359
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onGpiStart:Lcom/idata/gg/reader/api/dal/HandlerGpiStart;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerGpiStart;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiStart;)V

    .line 360
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v1, :cond_1

    .line 361
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "start Gpi-[port="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiStart;->getGpiPort()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",level="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/LogAppGpiStart;->getGpiPortLevel()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->receiveDebugLog(Ljava/lang/String;)V

    .line 363
    :cond_1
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
    :cond_2
    :goto_0
    return-void
.end method

.method protected triggerTag6DLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBase6DInfo;)V
    .locals 3

    .line 250
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6DLog:Lcom/idata/gg/reader/api/dal/HandlerTag6DLog;

    if-eqz v0, :cond_1

    .line 251
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6DLog:Lcom/idata/gg/reader/api/dal/HandlerTag6DLog;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 252
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 253
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6DInfo;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 254
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6DLog:Lcom/idata/gg/reader/api/dal/HandlerTag6DLog;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTag6DLog;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBase6DInfo;)V

    .line 255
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
    :cond_1
    :goto_0
    return-void
.end method

.method protected triggerTag6DOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBase6DOver;)V
    .locals 4

    .line 263
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6DOver:Lcom/idata/gg/reader/api/dal/HandlerTag6DOver;

    if-eqz v0, :cond_2

    .line 264
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6DOver:Lcom/idata/gg/reader/api/dal/HandlerTag6DOver;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 265
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 266
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6DOver;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 267
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6DOver:Lcom/idata/gg/reader/api/dal/HandlerTag6DOver;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTag6DOver;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBase6DOver;)V

    .line 268
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v1, :cond_1

    .line 269
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "6D-["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6DOver;->getRtMsg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->receiveDebugLog(Ljava/lang/String;)V

    .line 271
    :cond_1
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
    :cond_2
    :goto_0
    return-void
.end method

.method protected triggerTag6bLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;)V
    .locals 3

    .line 163
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bLog:Lcom/idata/gg/reader/api/dal/HandlerTag6bLog;

    if-eqz v0, :cond_1

    .line 164
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bLog:Lcom/idata/gg/reader/api/dal/HandlerTag6bLog;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 165
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 166
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 167
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bLog:Lcom/idata/gg/reader/api/dal/HandlerTag6bLog;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTag6bLog;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBase6bInfo;)V

    .line 168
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
    :cond_1
    :goto_0
    return-void
.end method

.method protected triggerTag6bOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBase6bOver;)V
    .locals 4

    .line 176
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bOver:Lcom/idata/gg/reader/api/dal/HandlerTag6bOver;

    if-eqz v0, :cond_2

    .line 177
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bOver:Lcom/idata/gg/reader/api/dal/HandlerTag6bOver;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 178
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 179
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bOver;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 180
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTag6bOver:Lcom/idata/gg/reader/api/dal/HandlerTag6bOver;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTag6bOver;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBase6bOver;)V

    .line 181
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v1, :cond_1

    .line 182
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "6b-["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBase6bOver;->getRtMsg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->receiveDebugLog(Ljava/lang/String;)V

    .line 184
    :cond_1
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
    :cond_2
    :goto_0
    return-void
.end method

.method protected triggerTagAccessLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseAccessInfo;)V
    .locals 3

    .line 341
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onAccessLog:Lcom/idata/gg/reader/api/dal/HandlerTagAccessLog;

    if-eqz v0, :cond_0

    .line 342
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onAccessLog:Lcom/idata/gg/reader/api/dal/HandlerTagAccessLog;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 343
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onAccessLog:Lcom/idata/gg/reader/api/dal/HandlerTagAccessLog;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTagAccessLog;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseAccessInfo;)V

    .line 347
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

.method protected triggerTagAntIdEvent(I)V
    .locals 3

    .line 279
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onAntIdLog:Lcom/idata/gg/reader/api/dal/communication/HandlerAntIdLog;

    if-eqz v0, :cond_0

    .line 280
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onAntIdLog:Lcom/idata/gg/reader/api/dal/communication/HandlerAntIdLog;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 281
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onAntIdLog:Lcom/idata/gg/reader/api/dal/communication/HandlerAntIdLog;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/communication/HandlerAntIdLog;->log(Ljava/lang/String;I)V

    .line 282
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

.method protected triggerTagEpcLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;)V
    .locals 3

    .line 134
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagEpcLog:Lcom/idata/gg/reader/api/dal/HandlerTagEpcLog;

    if-eqz v0, :cond_1

    .line 135
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagEpcLog:Lcom/idata/gg/reader/api/dal/HandlerTagEpcLog;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 136
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 137
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 138
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagEpcLog:Lcom/idata/gg/reader/api/dal/HandlerTagEpcLog;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTagEpcLog;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcInfo;)V

    .line 139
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
    :cond_1
    :goto_0
    return-void
.end method

.method protected triggerTagEpcOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcOver;)V
    .locals 4

    .line 147
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagEpcOver:Lcom/idata/gg/reader/api/dal/HandlerTagEpcOver;

    if-eqz v0, :cond_2

    .line 148
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagEpcOver:Lcom/idata/gg/reader/api/dal/HandlerTagEpcOver;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 150
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcOver;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 151
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagEpcOver:Lcom/idata/gg/reader/api/dal/HandlerTagEpcOver;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTagEpcOver;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcOver;)V

    .line 152
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v1, :cond_1

    .line 153
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "6c-["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseEpcOver;->getRtMsg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->receiveDebugLog(Ljava/lang/String;)V

    .line 155
    :cond_1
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
    :cond_2
    :goto_0
    return-void
.end method

.method protected triggerTagGJbLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbInfo;)V
    .locals 3

    .line 290
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGJbLog;

    if-eqz v0, :cond_1

    .line 291
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGJbLog;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 292
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 293
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbInfo;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 294
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGJbLog;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTagGJbLog;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbInfo;)V

    .line 295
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
    :cond_1
    :goto_0
    return-void
.end method

.method protected triggerTagGJbOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbOver;)V
    .locals 4

    .line 303
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbOver:Lcom/idata/gg/reader/api/dal/HandlerTagGJbOver;

    if-eqz v0, :cond_2

    .line 304
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbOver:Lcom/idata/gg/reader/api/dal/HandlerTagGJbOver;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 305
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 306
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbOver;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 307
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbOver:Lcom/idata/gg/reader/api/dal/HandlerTagGJbOver;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTagGJbOver;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbOver;)V

    .line 308
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v1, :cond_1

    .line 309
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GJb-["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGJbOver;->getRtMsg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->receiveDebugLog(Ljava/lang/String;)V

    .line 311
    :cond_1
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
    :cond_2
    :goto_0
    return-void
.end method

.method protected triggerTagGJbRn11LogEvent([B)V
    .locals 3

    .line 319
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbRn11Log:Lcom/idata/gg/reader/api/dal/HandlerTagGJbRn11Log;

    if-eqz v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbRn11Log:Lcom/idata/gg/reader/api/dal/HandlerTagGJbRn11Log;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 321
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGJbRn11Log:Lcom/idata/gg/reader/api/dal/HandlerTagGJbRn11Log;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTagGJbRn11Log;->log(Ljava/lang/String;[B)V

    .line 322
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

.method protected triggerTagGbLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;)V
    .locals 3

    .line 192
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGbLog;

    if-eqz v0, :cond_1

    .line 193
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGbLog;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 194
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 195
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 196
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbLog:Lcom/idata/gg/reader/api/dal/HandlerTagGbLog;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTagGbLog;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbInfo;)V

    .line 197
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
    :cond_1
    :goto_0
    return-void
.end method

.method protected triggerTagGbOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbOver;)V
    .locals 4

    .line 205
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbOver:Lcom/idata/gg/reader/api/dal/HandlerTagGbOver;

    if-eqz v0, :cond_2

    .line 206
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbOver:Lcom/idata/gg/reader/api/dal/HandlerTagGbOver;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 207
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 208
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbOver;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 209
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbOver:Lcom/idata/gg/reader/api/dal/HandlerTagGbOver;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTagGbOver;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbOver;)V

    .line 210
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v1, :cond_1

    .line 211
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Gb-["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbOver;->getRtMsg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->receiveDebugLog(Ljava/lang/String;)V

    .line 213
    :cond_1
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
    :cond_2
    :goto_0
    return-void
.end method

.method protected triggerTagGbSafeParamEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbSafeParam;)V
    .locals 3

    .line 330
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbSafeParam:Lcom/idata/gg/reader/api/dal/HandlerTagGbSafeParam;

    if-eqz v0, :cond_0

    .line 331
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbSafeParam:Lcom/idata/gg/reader/api/dal/HandlerTagGbSafeParam;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 332
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagGbSafeParam:Lcom/idata/gg/reader/api/dal/HandlerTagGbSafeParam;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTagGbSafeParam;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseGbSafeParam;)V

    .line 333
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

.method protected triggerTagTLLogEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLInfo;)V
    .locals 3

    .line 221
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagTLog:Lcom/idata/gg/reader/api/dal/HandlerTagTLLog;

    if-eqz v0, :cond_1

    .line 222
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagTLog:Lcom/idata/gg/reader/api/dal/HandlerTagTLLog;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 223
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 224
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLInfo;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 225
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagTLog:Lcom/idata/gg/reader/api/dal/HandlerTagTLLog;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTagTLLog;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLInfo;)V

    .line 226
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
    :cond_1
    :goto_0
    return-void
.end method

.method protected triggerTagTLOverEvent(Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLOver;)V
    .locals 4

    .line 234
    :try_start_0
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagTLOver:Lcom/idata/gg/reader/api/dal/HandlerTagTLOver;

    if-eqz v0, :cond_2

    .line 235
    iget-object v0, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagTLOver:Lcom/idata/gg/reader/api/dal/HandlerTagTLOver;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 236
    :try_start_1
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 237
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->serialNumber:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLOver;->setReaderSerialNumber(Ljava/lang/String;)V

    .line 238
    :cond_0
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->onTagTLOver:Lcom/idata/gg/reader/api/dal/HandlerTagTLOver;

    iget-object v2, p0, Lcom/idata/gg/reader/api/dal/GClient;->name:Ljava/lang/String;

    invoke-interface {v1, v2, p1}, Lcom/idata/gg/reader/api/dal/HandlerTagTLOver;->log(Ljava/lang/String;Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLOver;)V

    .line 239
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    if-eqz v1, :cond_1

    .line 240
    iget-object v1, p0, Lcom/idata/gg/reader/api/dal/GClient;->debugLog:Lcom/idata/gg/reader/api/dal/HandlerDebugLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TL-["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/LogBaseTLOver;->getRtMsg()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/idata/gg/reader/api/dal/HandlerDebugLog;->receiveDebugLog(Ljava/lang/String;)V

    .line 242
    :cond_1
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
    :cond_2
    :goto_0
    return-void
.end method
