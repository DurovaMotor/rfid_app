.class Lcom/idata/peripheral/ble/BluetoothPeripheral$1$4;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->onDescriptorRead(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

.field final synthetic val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

.field final synthetic val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

.field final synthetic val$value:[B


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheral$1;[BLandroid/bluetooth/BluetoothGattDescriptor;Lcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    .line 262
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$4;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$4;->val$value:[B

    iput-object p3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$4;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    iput-object p4, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$4;->val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 265
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$4;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$4;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iget-object v1, v1, Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$4;->val$value:[B

    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$4;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    iget-object v4, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$4;->val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;->onDescriptorRead(Lcom/idata/peripheral/ble/BluetoothPeripheral;[BLandroid/bluetooth/BluetoothGattDescriptor;Lcom/idata/peripheral/ble/GattStatus;)V

    return-void
.end method
