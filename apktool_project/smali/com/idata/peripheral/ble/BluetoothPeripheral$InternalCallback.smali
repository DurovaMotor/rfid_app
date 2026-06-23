.class interface abstract Lcom/idata/peripheral/ble/BluetoothPeripheral$InternalCallback;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheral;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "InternalCallback"
.end annotation


# virtual methods
.method public abstract connectFailed(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/HciStatus;)V
.end method

.method public abstract connected(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
.end method

.method public abstract connecting(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
.end method

.method public abstract disconnected(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/HciStatus;)V
.end method

.method public abstract disconnecting(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
.end method

.method public abstract getPincode(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Ljava/lang/String;
.end method
