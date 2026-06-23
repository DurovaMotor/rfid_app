.class Lcom/idata/peripheral/ble/BluetoothPeripheral$1$5;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->onReadRemoteRssi(Landroid/bluetooth/BluetoothGatt;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

.field final synthetic val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

.field final synthetic val$rssi:I


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheral$1;ILcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    .line 343
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$5;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iput p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$5;->val$rssi:I

    iput-object p3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$5;->val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 346
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$5;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$5;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iget-object v1, v1, Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$5;->val$rssi:I

    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$5;->val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

    invoke-virtual {v0, v1, v2, v3}, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;->onReadRemoteRssi(Lcom/idata/peripheral/ble/BluetoothPeripheral;ILcom/idata/peripheral/ble/GattStatus;)V

    return-void
.end method
