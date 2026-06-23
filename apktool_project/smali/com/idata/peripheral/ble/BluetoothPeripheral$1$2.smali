.class Lcom/idata/peripheral/ble/BluetoothPeripheral$1$2;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->onDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

.field final synthetic val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

.field final synthetic val$parentCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheral$1;Landroid/bluetooth/BluetoothGattCharacteristic;Lcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    .line 236
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$2;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$2;->val$parentCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    iput-object p3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$2;->val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 239
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$2;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$2;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iget-object v1, v1, Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$2;->val$parentCharacteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$2;->val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

    invoke-virtual {v0, v1, v2, v3}, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;->onNotificationStateUpdate(Lcom/idata/peripheral/ble/BluetoothPeripheral;Landroid/bluetooth/BluetoothGattCharacteristic;Lcom/idata/peripheral/ble/GattStatus;)V

    return-void
.end method
