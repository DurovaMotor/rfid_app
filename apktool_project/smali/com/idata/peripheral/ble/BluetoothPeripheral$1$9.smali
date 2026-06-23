.class Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->onConnectionUpdated(Landroid/bluetooth/BluetoothGatt;IIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

.field final synthetic val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

.field final synthetic val$interval:I

.field final synthetic val$latency:I

.field final synthetic val$timeout:I


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheral$1;IIILcom/idata/peripheral/ble/GattStatus;)V
    .locals 0

    .line 427
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iput p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;->val$interval:I

    iput p3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;->val$latency:I

    iput p4, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;->val$timeout:I

    iput-object p5, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;->val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 430
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v1, v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;->this$1:Lcom/idata/peripheral/ble/BluetoothPeripheral$1;

    iget-object v2, v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;->val$interval:I

    iget v4, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;->val$latency:I

    iget v5, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;->val$timeout:I

    iget-object v6, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$1$9;->val$gattStatus:Lcom/idata/peripheral/ble/GattStatus;

    invoke-virtual/range {v1 .. v6}, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;->onConnectionUpdated(Lcom/idata/peripheral/ble/BluetoothPeripheral;IIILcom/idata/peripheral/ble/GattStatus;)V

    return-void
.end method
