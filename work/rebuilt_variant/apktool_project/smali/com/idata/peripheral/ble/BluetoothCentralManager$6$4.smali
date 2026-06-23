.class Lcom/idata/peripheral/ble/BluetoothCentralManager$6$4;
.super Ljava/lang/Object;
.source "BluetoothCentralManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothCentralManager$6;->disconnecting(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$6;

.field final synthetic val$peripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothCentralManager$6;Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    .line 266
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6$4;->this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$6;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6$4;->val$peripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 269
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6$4;->this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$6;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$300(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$6$4;->val$peripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-virtual {v0, v1}, Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;->onDisconnectingPeripheral(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    return-void
.end method
