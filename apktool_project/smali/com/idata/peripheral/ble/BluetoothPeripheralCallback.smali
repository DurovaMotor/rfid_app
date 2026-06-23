.class public abstract Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;
.super Ljava/lang/Object;
.source "BluetoothPeripheralCallback.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/idata/peripheral/ble/BluetoothPeripheralCallback$NULL;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBondLost(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    return-void
.end method

.method public onBondingFailed(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    return-void
.end method

.method public onBondingStarted(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    return-void
.end method

.method public onBondingSucceeded(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    return-void
.end method

.method public onCharacteristicUpdate(Lcom/idata/peripheral/ble/BluetoothPeripheral;[BLandroid/bluetooth/BluetoothGattCharacteristic;Lcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    return-void
.end method

.method public onCharacteristicWrite(Lcom/idata/peripheral/ble/BluetoothPeripheral;[BLandroid/bluetooth/BluetoothGattCharacteristic;Lcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    return-void
.end method

.method public onConnectionUpdated(Lcom/idata/peripheral/ble/BluetoothPeripheral;IIILcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    return-void
.end method

.method public onDescriptorRead(Lcom/idata/peripheral/ble/BluetoothPeripheral;[BLandroid/bluetooth/BluetoothGattDescriptor;Lcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    return-void
.end method

.method public onDescriptorWrite(Lcom/idata/peripheral/ble/BluetoothPeripheral;[BLandroid/bluetooth/BluetoothGattDescriptor;Lcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    return-void
.end method

.method public onMtuChanged(Lcom/idata/peripheral/ble/BluetoothPeripheral;ILcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    return-void
.end method

.method public onNotificationStateUpdate(Lcom/idata/peripheral/ble/BluetoothPeripheral;Landroid/bluetooth/BluetoothGattCharacteristic;Lcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    return-void
.end method

.method public onPhyUpdate(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/PhyType;Lcom/idata/peripheral/ble/PhyType;Lcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    return-void
.end method

.method public onReadRemoteRssi(Lcom/idata/peripheral/ble/BluetoothPeripheral;ILcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    return-void
.end method

.method public onServicesDiscovered(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    return-void
.end method
