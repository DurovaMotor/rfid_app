.class public Lcom/idata/peripheral/ble/BleDevice;
.super Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;
.source "BleDevice.java"


# instance fields
.field private central:Lcom/idata/peripheral/ble/BluetoothCentralManager;

.field private initParam:Ljava/lang/String;

.field private mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

.field private notifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

.field private readCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field private scanResult:Landroid/bluetooth/le/ScanResult;

.field private serviceCallback:Lcom/idata/peripheral/ble/BleServiceCallback;

.field private serviceUuid:Ljava/lang/String;

.field private writeCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;


# direct methods
.method public constructor <init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 1

    .line 89
    invoke-direct {p0}, Lcom/idata/gg/reader/api/dal/communication/CommunicationInterface;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->serviceUuid:Ljava/lang/String;

    .line 35
    new-instance v0, Lcom/idata/peripheral/ble/BleDevice$1;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BleDevice$1;-><init>(Lcom/idata/peripheral/ble/BleDevice;)V

    iput-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    .line 90
    iput-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->central:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    .line 91
    iput-object p2, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    return-void
.end method

.method static synthetic access$000(Lcom/idata/peripheral/ble/BleDevice;)Ljava/lang/String;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/idata/peripheral/ble/BleDevice;->serviceUuid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/idata/peripheral/ble/BleDevice;)Lcom/idata/peripheral/ble/BleServiceCallback;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/idata/peripheral/ble/BleDevice;->serviceCallback:Lcom/idata/peripheral/ble/BleServiceCallback;

    return-object p0
.end method

.method static synthetic access$200(Lcom/idata/peripheral/ble/BleDevice;)Ljava/lang/Object;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/idata/peripheral/ble/BleDevice;->lockRingBuffer:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$300(Lcom/idata/peripheral/ble/BleDevice;)Lcom/idata/gg/reader/api/utils/RingBuffer;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/idata/peripheral/ble/BleDevice;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    return-object p0
.end method

.method static synthetic access$400(Lcom/idata/peripheral/ble/BleDevice;)Ljava/lang/Object;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/idata/peripheral/ble/BleDevice;->lockRingBuffer:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$500(Lcom/idata/peripheral/ble/BleDevice;)Lcom/idata/gg/reader/api/utils/RingBuffer;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/idata/peripheral/ble/BleDevice;->ringBuffer:Lcom/idata/gg/reader/api/utils/RingBuffer;

    return-object p0
.end method

.method static synthetic access$600(Lcom/idata/peripheral/ble/BleDevice;)Ljava/lang/Object;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/idata/peripheral/ble/BleDevice;->lockRingBuffer:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$700(Lcom/idata/peripheral/ble/BleDevice;)Z
    .locals 0

    .line 22
    iget-boolean p0, p0, Lcom/idata/peripheral/ble/BleDevice;->keepReceived:Z

    return p0
.end method

.method static synthetic access$800(Lcom/idata/peripheral/ble/BleDevice;)Lcom/idata/peripheral/ble/BluetoothPeripheral;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    return-object p0
.end method

.method static synthetic access$900(Lcom/idata/peripheral/ble/BleDevice;)Landroid/bluetooth/BluetoothGattCharacteristic;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/idata/peripheral/ble/BleDevice;->readCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-object p0
.end method


# virtual methods
.method public close()V
    .locals 2

    const/4 v0, 0x0

    .line 253
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BleDevice;->keepReceived:Z

    const/4 v0, 0x0

    .line 255
    iput-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->writeCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 256
    iput-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->notifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 257
    iput-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->readCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 258
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    if-eqz v0, :cond_0

    .line 259
    invoke-virtual {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->cancelConnection()V

    .line 261
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->lockRingBuffer:Ljava/lang/Object;

    monitor-enter v0

    .line 262
    :try_start_0
    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->lockRingBuffer:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 263
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public dispose()V
    .locals 0

    return-void
.end method

.method public findCharacteristic(Landroid/bluetooth/BluetoothGattService;)V
    .locals 3

    .line 131
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGattService;->getCharacteristics()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 136
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v1

    invoke-static {v1}, Lcom/idata/peripheral/ble/CharacteristicProperty;->isREAD(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 137
    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->readCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-nez v1, :cond_1

    .line 138
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "READ"

    invoke-static {v1, v2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    iput-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->readCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 143
    :cond_1
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v1

    invoke-static {v1}, Lcom/idata/peripheral/ble/CharacteristicProperty;->isWRITE(I)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v1

    invoke-static {v1}, Lcom/idata/peripheral/ble/CharacteristicProperty;->isWRITE_NO_RESPONSE(I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 144
    :cond_2
    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->writeCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-nez v1, :cond_3

    .line 145
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WRITE"

    invoke-static {v1, v2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    iput-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->writeCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 150
    :cond_3
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v1

    invoke-static {v1}, Lcom/idata/peripheral/ble/CharacteristicProperty;->isNOTIFY(I)Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getProperties()I

    move-result v1

    invoke-static {v1}, Lcom/idata/peripheral/ble/CharacteristicProperty;->isINDICATE(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 151
    :cond_4
    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->notifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-nez v1, :cond_0

    .line 152
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGattCharacteristic;->getUuid()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NOTIFY,INDICATE"

    invoke-static {v1, v2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    iput-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->notifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    goto :goto_0

    .line 159
    :cond_5
    iget-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->initParam:Ljava/lang/String;

    if-eqz p1, :cond_6

    .line 160
    new-instance v0, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/idata/gg/reader/api/protocol/gx/MsgTestWorkModeInit;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/idata/peripheral/ble/BleDevice;->send(Lcom/idata/gg/reader/api/protocol/gx/Message;)V

    :cond_6
    return-void
.end method

.method public getCentral()Lcom/idata/peripheral/ble/BluetoothCentralManager;
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->central:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    return-object v0
.end method

.method public getNotifyCharacteristic()Landroid/bluetooth/BluetoothGattCharacteristic;
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->notifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-object v0
.end method

.method public getReadCharacteristic()Landroid/bluetooth/BluetoothGattCharacteristic;
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->readCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-object v0
.end method

.method public getScanResult()Landroid/bluetooth/le/ScanResult;
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->scanResult:Landroid/bluetooth/le/ScanResult;

    return-object v0
.end method

.method public getServiceCallback()Lcom/idata/peripheral/ble/BleServiceCallback;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->serviceCallback:Lcom/idata/peripheral/ble/BleServiceCallback;

    return-object v0
.end method

.method public getServiceUuid()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->serviceUuid:Ljava/lang/String;

    return-object v0
.end method

.method public getWriteCharacteristic()Landroid/bluetooth/BluetoothGattCharacteristic;
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->writeCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-object v0
.end method

.method public getmPeripheral()Lcom/idata/peripheral/ble/BluetoothPeripheral;
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    return-object v0
.end method

.method public isNotifying()Z
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->notifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v1, :cond_0

    .line 111
    invoke-virtual {v0, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->isNotifying(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public open()V
    .locals 3

    .line 248
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->central:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v2, p0, Lcom/idata/peripheral/ble/BleDevice;->peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    invoke-virtual {v0, v1, v2}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectPeripheral(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V

    return-void
.end method

.method public open(Ljava/lang/String;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 240
    iput-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->initParam:Ljava/lang/String;

    .line 242
    :cond_0
    iget-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->central:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    invoke-virtual {p1, v0, v1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->connectPeripheral(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;)V

    const/4 p1, 0x0

    return p1
.end method

.method public open(Ljava/lang/String;I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public open(Ljava/lang/String;II)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public open(Ljava/net/Socket;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public receive([B)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public send(Lcom/idata/gg/reader/api/protocol/gx/Message;)V
    .locals 1

    .line 298
    :try_start_0
    invoke-virtual {p1}, Lcom/idata/gg/reader/api/protocol/gx/Message;->pack()V

    .line 299
    iget-boolean v0, p0, Lcom/idata/peripheral/ble/BleDevice;->isRs485:Z

    invoke-virtual {p1, v0}, Lcom/idata/gg/reader/api/protocol/gx/Message;->toBytes(Z)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/idata/peripheral/ble/BleDevice;->send([B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 301
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public send([B)V
    .locals 8

    .line 269
    const-class v0, Lcom/idata/peripheral/ble/BleDevice;

    monitor-enter v0

    .line 271
    :try_start_0
    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->writeCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    if-eqz v1, :cond_2

    .line 272
    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-virtual {v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->getCurrentMtu()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    .line 273
    array-length v2, p1

    div-int/2addr v2, v1

    .line 274
    array-length v3, p1

    rem-int/2addr v3, v1

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 280
    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v2, p0, Lcom/idata/peripheral/ble/BleDevice;->writeCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    sget-object v3, Lcom/idata/peripheral/ble/WriteType;->WITHOUT_RESPONSE:Lcom/idata/peripheral/ble/WriteType;

    invoke-virtual {v1, v2, p1, v3}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/idata/peripheral/ble/WriteType;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 281
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    mul-int v4, v3, v1

    add-int v5, v1, v4

    .line 284
    :try_start_2
    invoke-static {p1, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v4

    .line 286
    iget-object v5, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v6, p0, Lcom/idata/peripheral/ble/BleDevice;->writeCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    sget-object v7, Lcom/idata/peripheral/ble/WriteType;->WITHOUT_RESPONSE:Lcom/idata/peripheral/ble/WriteType;

    invoke-virtual {v5, v6, v4, v7}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;[BLcom/idata/peripheral/ble/WriteType;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 290
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 292
    :cond_2
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public setBufferSize(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setCentral(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->central:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    return-void
.end method

.method public setDataDispose()V
    .locals 1

    .line 124
    iget-boolean v0, p0, Lcom/idata/peripheral/ble/BleDevice;->keepReceived:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 125
    iput-boolean v0, p0, Lcom/idata/peripheral/ble/BleDevice;->keepReceived:Z

    .line 126
    invoke-virtual {p0}, Lcom/idata/peripheral/ble/BleDevice;->startProcess()V

    :cond_0
    return-void
.end method

.method public setMtu(I)Z
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {v0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->requestMtu(I)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setNotify(Z)Z
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BleDevice;->notifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    if-eqz v1, :cond_0

    .line 118
    invoke-virtual {v0, v1, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->setNotify(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setNotifyCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->notifyCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-void
.end method

.method public setReadCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->readCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-void
.end method

.method public setScanResult(Landroid/bluetooth/le/ScanResult;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->scanResult:Landroid/bluetooth/le/ScanResult;

    return-void
.end method

.method public setServiceCallback(Lcom/idata/peripheral/ble/BleServiceCallback;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->serviceCallback:Lcom/idata/peripheral/ble/BleServiceCallback;

    return-void
.end method

.method public setServiceUuid(Ljava/lang/String;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->serviceUuid:Ljava/lang/String;

    return-void
.end method

.method public setWriteCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->writeCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    return-void
.end method

.method public setmPeripheral(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/idata/peripheral/ble/BleDevice;->mPeripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    return-void
.end method

.method public startReceive()V
    .locals 1

    .line 321
    new-instance v0, Lcom/idata/peripheral/ble/BleDevice$2;

    invoke-direct {v0, p0}, Lcom/idata/peripheral/ble/BleDevice$2;-><init>(Lcom/idata/peripheral/ble/BleDevice;)V

    invoke-static {v0}, Lcom/idata/gg/reader/api/utils/ThreadPoolUtils;->run(Ljava/lang/Runnable;)V

    return-void
.end method
