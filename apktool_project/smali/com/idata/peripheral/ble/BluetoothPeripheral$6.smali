.class Lcom/idata/peripheral/ble/BluetoothPeripheral$6;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheral;->handleBondStateChange(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V
    .locals 0

    .line 584
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$6;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 587
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$6;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iget-object v0, v0, Lcom/idata/peripheral/ble/BluetoothPeripheral;->peripheralCallback:Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$6;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-virtual {v0, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheralCallback;->onBondingSucceeded(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    return-void
.end method
