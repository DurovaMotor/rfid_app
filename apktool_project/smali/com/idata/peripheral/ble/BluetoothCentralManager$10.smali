.class Lcom/idata/peripheral/ble/BluetoothCentralManager$10;
.super Ljava/lang/Object;
.source "BluetoothCentralManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothCentralManager;->startPairingPopupHack()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V
    .locals 0

    .line 1057
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$10;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1060
    invoke-static {}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$400()Ljava/lang/String;

    move-result-object v0

    const-string v1, "popup hack completed"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1061
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$10;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$2500(Lcom/idata/peripheral/ble/BluetoothCentralManager;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    return-void
.end method
