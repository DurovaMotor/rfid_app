.class Lcom/idata/peripheral/ble/BluetoothCentralManager$5$1;
.super Ljava/lang/Object;
.source "BluetoothCentralManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothCentralManager$5;->onScanFailed(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$5;

.field final synthetic val$scanFailure:Lcom/idata/peripheral/ble/ScanFailure;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothCentralManager$5;Lcom/idata/peripheral/ble/ScanFailure;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$5$1;->this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$5;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$5$1;->val$scanFailure:Lcom/idata/peripheral/ble/ScanFailure;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 204
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$5$1;->this$1:Lcom/idata/peripheral/ble/BluetoothCentralManager$5;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothCentralManager$5;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$300(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$5$1;->val$scanFailure:Lcom/idata/peripheral/ble/ScanFailure;

    invoke-virtual {v0, v1}, Lcom/idata/peripheral/ble/BluetoothCentralManagerCallback;->onScanFailed(Lcom/idata/peripheral/ble/ScanFailure;)V

    return-void
.end method
