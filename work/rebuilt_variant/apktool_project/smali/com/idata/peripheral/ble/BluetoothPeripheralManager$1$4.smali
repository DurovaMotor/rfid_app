.class Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;
.super Ljava/lang/Object;
.source "BluetoothPeripheralManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;->onCharacteristicReadRequest(Landroid/bluetooth/BluetoothDevice;IILandroid/bluetooth/BluetoothGattCharacteristic;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;

.field final synthetic val$bluetoothCentral:Lcom/idata/peripheral/ble/BluetoothCentral;

.field final synthetic val$characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

.field final synthetic val$device:Landroid/bluetooth/BluetoothDevice;

.field final synthetic val$offset:I

.field final synthetic val$requestId:I


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;ILcom/idata/peripheral/ble/BluetoothCentral;Landroid/bluetooth/BluetoothGattCharacteristic;Landroid/bluetooth/BluetoothDevice;I)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;

    iput p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$offset:I

    iput-object p3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$bluetoothCentral:Lcom/idata/peripheral/ble/BluetoothCentral;

    iput-object p4, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    iput-object p5, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$device:Landroid/bluetooth/BluetoothDevice;

    iput p6, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$requestId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 178
    iget v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$offset:I

    if-nez v0, :cond_0

    .line 179
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheralManager;->access$300(Lcom/idata/peripheral/ble/BluetoothPeripheralManager;)Lcom/idata/peripheral/ble/BluetoothPeripheralManagerCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$bluetoothCentral:Lcom/idata/peripheral/ble/BluetoothCentral;

    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v0, v1, v2}, Lcom/idata/peripheral/ble/BluetoothPeripheralManagerCallback;->onCharacteristicRead(Lcom/idata/peripheral/ble/BluetoothCentral;Landroid/bluetooth/BluetoothGattCharacteristic;)V

    .line 183
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheralManager;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$characteristic:Landroid/bluetooth/BluetoothGattCharacteristic;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object v1

    iget v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$offset:I

    invoke-static {v0, v1, v2}, Lcom/idata/peripheral/ble/BluetoothPeripheralManager;->access$800(Lcom/idata/peripheral/ble/BluetoothPeripheralManager;[BI)[B

    move-result-object v8

    .line 185
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheralManager;->access$100(Lcom/idata/peripheral/ble/BluetoothPeripheralManager;)Landroid/bluetooth/BluetoothGattServer;

    move-result-object v3

    iget-object v4, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$device:Landroid/bluetooth/BluetoothDevice;

    iget v5, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$requestId:I

    const/4 v6, 0x0

    iget v7, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$4;->val$offset:I

    invoke-virtual/range {v3 .. v8}, Landroid/bluetooth/BluetoothGattServer;->sendResponse(Landroid/bluetooth/BluetoothDevice;III[B)Z

    return-void
.end method
