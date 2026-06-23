.class Lcom/idata/peripheral/ble/BluetoothPeripheral$17;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheral;->readDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

.field final synthetic val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;Landroid/bluetooth/BluetoothGattDescriptor;)V
    .locals 0

    .line 1282
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1286
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$2900(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1287
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$1800(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothGatt;->readDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 1288
    invoke-static {}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object v3

    aput-object v3, v2, v1

    const-string v1, "reading descriptor <%s>"

    invoke-static {v0, v1, v2}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1289
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$2708(Lcom/idata/peripheral/ble/BluetoothPeripheral;)I

    goto :goto_0

    .line 1291
    :cond_0
    invoke-static {}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object v3

    aput-object v3, v2, v1

    const-string v1, "readDescriptor failed for characteristic: %s"

    invoke-static {v0, v1, v2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1292
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$1200(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    goto :goto_0

    .line 1295
    :cond_1
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$17;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$1200(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    :goto_0
    return-void
.end method
