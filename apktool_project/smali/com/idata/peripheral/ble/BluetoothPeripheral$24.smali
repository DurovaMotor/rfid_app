.class Lcom/idata/peripheral/ble/BluetoothPeripheral$24;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheral;->readPhy()Z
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

    .line 1615
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$24;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1619
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$24;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$2900(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1620
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    .line 1621
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$24;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$1800(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothGatt;->readPhy()V

    .line 1622
    invoke-static {}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    const-string v1, "reading Phy"

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1625
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$24;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$1200(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    :cond_1
    :goto_0
    return-void
.end method
