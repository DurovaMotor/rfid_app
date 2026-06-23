.class Lcom/idata/peripheral/ble/BluetoothCentralManager$7;
.super Ljava/lang/Object;
.source "BluetoothCentralManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothCentralManager;->cancelConnection(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

.field final synthetic val$peripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    .line 738
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$7;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$7;->val$peripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 741
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$7;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$300(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$7;->val$peripheral:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    sget-object v2, Lcom/idata/peripheral/ble/HciStatus;->SUCCESS:Lcom/idata/peripheral/ble/HciStatus;

    invoke-virtual {v0, v1, v2}, Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;->onDisconnectedPeripheral(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/HciStatus;)V

    return-void
.end method
