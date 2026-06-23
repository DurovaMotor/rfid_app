.class public abstract Lcom/idata/peripheral/ble/BluetoothPeripheralManagerCallback;
.super Ljava/lang/Object;
.source "BluetoothPeripheralManagerCallback.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdvertiseFailure(Lcom/idata/peripheral/ble/AdvertiseError;)V
    .locals 0

    return-void
.end method

.method public onAdvertisingStarted(Landroid/bluetooth/le/AdvertiseSettings;)V
    .locals 0

    return-void
.end method

.method public onAdvertisingStopped()V
    .locals 0

    return-void
.end method

.method public onCentralConnected(Lcom/idata/peripheral/ble/BluetoothCentral;)V
    .locals 0

    return-void
.end method

.method public onCentralDisconnected(Lcom/idata/peripheral/ble/BluetoothCentral;)V
    .locals 0

    return-void
.end method

.method public onCharacteristicRead(Lcom/idata/peripheral/ble/BluetoothCentral;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 0

    return-void
.end method

.method public onCharacteristicWrite(Lcom/idata/peripheral/ble/BluetoothCentral;Landroid/bluetooth/BluetoothGattCharacteristic;[B)Lcom/idata/peripheral/ble/GattStatus;
    .locals 0

    .line 73
    sget-object p1, Lcom/idata/peripheral/ble/GattStatus;->SUCCESS:Lcom/idata/peripheral/ble/GattStatus;

    return-object p1
.end method

.method public onDescriptorRead(Lcom/idata/peripheral/ble/BluetoothCentral;Landroid/bluetooth/BluetoothGattDescriptor;)V
    .locals 0

    return-void
.end method

.method public onDescriptorWrite(Lcom/idata/peripheral/ble/BluetoothCentral;Landroid/bluetooth/BluetoothGattDescriptor;[B)Lcom/idata/peripheral/ble/GattStatus;
    .locals 0

    .line 103
    sget-object p1, Lcom/idata/peripheral/ble/GattStatus;->SUCCESS:Lcom/idata/peripheral/ble/GattStatus;

    return-object p1
.end method

.method public onNotificationSent(Lcom/idata/peripheral/ble/BluetoothCentral;[BLandroid/bluetooth/BluetoothGattCharacteristic;Lcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    return-void
.end method

.method public onNotifyingDisabled(Lcom/idata/peripheral/ble/BluetoothCentral;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 0

    return-void
.end method

.method public onNotifyingEnabled(Lcom/idata/peripheral/ble/BluetoothCentral;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 0

    return-void
.end method

.method public onServiceAdded(Lcom/idata/peripheral/ble/GattStatus;Landroid/bluetooth/BluetoothGattService;)V
    .locals 0

    return-void
.end method
