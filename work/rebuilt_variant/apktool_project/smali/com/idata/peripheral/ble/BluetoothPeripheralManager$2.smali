.class Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;
.super Landroid/bluetooth/le/AdvertiseCallback;
.source "BluetoothPeripheralManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheralManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/peripheral/ble/BluetoothPeripheralManager;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheralManager;)V
    .locals 0

    .line 398
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheralManager;

    invoke-direct {p0}, Landroid/bluetooth/le/AdvertiseCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStartFailure(I)V
    .locals 3

    .line 412
    invoke-static {p1}, Lcom/idata/peripheral/ble/AdvertiseError;->fromValue(I)Lcom/idata/peripheral/ble/AdvertiseError;

    move-result-object p1

    .line 413
    invoke-static {}, Lcom/idata/peripheral/ble/BluetoothPeripheralManager;->access$200()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "advertising failed with error \'%s\'"

    invoke-static {v0, v2, v1}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 414
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheralManager;->access$400(Lcom/idata/peripheral/ble/BluetoothPeripheralManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2$2;

    invoke-direct {v1, p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2$2;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;Lcom/idata/peripheral/ble/AdvertiseError;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStartSuccess(Landroid/bluetooth/le/AdvertiseSettings;)V
    .locals 2

    .line 401
    invoke-static {}, Lcom/idata/peripheral/ble/BluetoothPeripheralManager;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "advertising started"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheralManager;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheralManager;->access$400(Lcom/idata/peripheral/ble/BluetoothPeripheralManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2$1;

    invoke-direct {v1, p0, p1}, Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2$1;-><init>(Lcom/idata/peripheral/ble/BluetoothPeripheralManager$2;Landroid/bluetooth/le/AdvertiseSettings;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
