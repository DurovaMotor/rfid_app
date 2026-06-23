.class Lcom/idata/peripheral/ble/BluetoothCentralManager$11;
.super Ljava/lang/Object;
.source "BluetoothCentralManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothCentralManager;->startDisconnectionTimer()V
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

    .line 1094
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$11;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1097
    invoke-static {}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$400()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bluetooth turned off but no automatic disconnects happening, so doing it ourselves"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1098
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$11;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$2600(Lcom/idata/peripheral/ble/BluetoothCentralManager;)V

    .line 1099
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothCentralManager$11;->this$0:Lcom/idata/peripheral/ble/BluetoothCentralManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/BluetoothCentralManager;->access$2702(Lcom/idata/peripheral/ble/BluetoothCentralManager;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    return-void
.end method
