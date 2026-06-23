.class Lcom/idata/peripheral/ble/BluetoothCentralManager$6$5;
.super Ljava/lang/Object;
.source "BluetoothCentralManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothCentralManager$6;->disconnected(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/HciStatus;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$6;

.field final synthetic val$peripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

.field final synthetic val$status:Lcom/idata/peripheral/ble/HciStatus;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothCentralManager$6;Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/HciStatus;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6$5;->this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$6;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6$5;->val$peripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iput-object p3, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6$5;->val$status:Lcom/idata/peripheral/ble/HciStatus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 285
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6$5;->this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$6;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$300(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6$5;->val$peripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6$5;->val$status:Lcom/idata/peripheral/ble/HciStatus;

    invoke-virtual {v0, v1, v2}, Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;->onDisconnectedPeripheral(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/HciStatus;)V

    return-void
.end method
