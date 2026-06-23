.class Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$2;
.super Ljava/lang/Object;
.source "BluetoothPeripheralManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;->handleDeviceDisconnected(Landroid/bluetooth/BluetoothDevice;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;

.field final synthetic val$bluetoothCentral:Lcom/idata/peripheral/ble/BluetoothCentral;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;Lcom/idata/peripheral/ble/BluetoothCentral;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$2;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$2;->val$bluetoothCentral:Lcom/idata/peripheral/ble/BluetoothCentral;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$2;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheralManager;->access$300(Lcom/idata/peripheral/ble/BluetoothPeripheralManager;)Lcom/idata/peripheral/ble/BluetoothPeripheralManagerCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$1$2;->val$bluetoothCentral:Lcom/idata/peripheral/ble/BluetoothCentral;

    invoke-virtual {v0, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheralManagerCallback;->onCentralDisconnected(Lcom/idata/peripheral/ble/BluetoothCentral;)V

    return-void
.end method
