.class Lcom/idata/peripheral/ble/BluetoothPeripheral$18;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheral;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;[B)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

.field final synthetic val$bytesToWrite:[B

.field final synthetic val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;[BLandroid/bluetooth/BluetoothGattDescriptor;)V
    .locals 0

    .line 1330
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->val$bytesToWrite:[B

    iput-object p3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1334
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$2900(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1335
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->val$bytesToWrite:[B

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$902(Lcom/idata/peripheral/ble/BluetoothPeripheral;[B)[B

    .line 1336
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->val$bytesToWrite:[B

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    .line 1337
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$1800(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 1338
    invoke-static {}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->val$bytesToWrite:[B

    invoke-static {v4}, Lcom/idata/peripheral/ble/BluetoothBytesParser;->bytes2String([B)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object v1

    aput-object v1, v3, v2

    const-string v1, "writing <%s> to descriptor <%s>"

    invoke-static {v0, v1, v3}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1339
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$2708(Lcom/idata/peripheral/ble/BluetoothPeripheral;)I

    goto :goto_0

    .line 1341
    :cond_0
    invoke-static {}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->val$descriptor:Landroid/bluetooth/BluetoothGattDescriptor;

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothGattDescriptor;->getUuid()Ljava/util/UUID;

    move-result-object v3

    aput-object v3, v2, v1

    const-string v1, "writeDescriptor failed for descriptor: %s"

    invoke-static {v0, v1, v2}, Lcom/idata/peripheral/ble/Logger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1342
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$1200(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    goto :goto_0

    .line 1345
    :cond_1
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$18;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$1200(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    :goto_0
    return-void
.end method
