.class Lcom/idata/peripheral/ble/BluetoothPeripheral$23;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheral;->setPreferredPhy(Lcom/idata/peripheral/ble/PhyType;Lcom/idata/peripheral/ble/PhyType;Lcom/idata/peripheral/ble/PhyOptions;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

.field final synthetic val$phyOptions:Lcom/idata/peripheral/ble/PhyOptions;

.field final synthetic val$rxPhy:Lcom/idata/peripheral/ble/PhyType;

.field final synthetic val$txPhy:Lcom/idata/peripheral/ble/PhyType;


# direct methods
.method constructor <init>(Lcom/idata/peripheral/ble/BluetoothPeripheral;Lcom/idata/peripheral/ble/PhyType;Lcom/idata/peripheral/ble/PhyType;Lcom/idata/peripheral/ble/PhyOptions;)V
    .locals 0

    .line 1583
    iput-object p1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    iput-object p2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->val$txPhy:Lcom/idata/peripheral/ble/PhyType;

    iput-object p3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->val$rxPhy:Lcom/idata/peripheral/ble/PhyType;

    iput-object p4, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->val$phyOptions:Lcom/idata/peripheral/ble/PhyOptions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1587
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$2900(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1588
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    .line 1589
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$1402(Lcom/idata/peripheral/ble/BluetoothPeripheral;I)I

    .line 1590
    invoke-static {}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$400()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->val$txPhy:Lcom/idata/peripheral/ble/PhyType;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->val$rxPhy:Lcom/idata/peripheral/ble/PhyType;

    aput-object v4, v2, v3

    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->val$phyOptions:Lcom/idata/peripheral/ble/PhyOptions;

    aput-object v3, v2, v1

    const-string v1, "setting preferred Phy: tx = %s, rx = %s, options = %s"

    invoke-static {v0, v1, v2}, Lcom/idata/peripheral/ble/Logger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1591
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$1800(Lcom/idata/peripheral/ble/BluetoothPeripheral;)Landroid/bluetooth/BluetoothGatt;

    move-result-object v0

    iget-object v1, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->val$txPhy:Lcom/idata/peripheral/ble/PhyType;

    iget v1, v1, Lcom/idata/peripheral/ble/PhyType;->mask:I

    iget-object v2, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->val$rxPhy:Lcom/idata/peripheral/ble/PhyType;

    iget v2, v2, Lcom/idata/peripheral/ble/PhyType;->mask:I

    iget-object v3, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->val$phyOptions:Lcom/idata/peripheral/ble/PhyOptions;

    iget v3, v3, Lcom/idata/peripheral/ble/PhyOptions;->value:I

    invoke-virtual {v0, v1, v2, v3}, Landroid/bluetooth/BluetoothGatt;->setPreferredPhy(III)V

    goto :goto_0

    .line 1594
    :cond_0
    iget-object v0, p0, Lcom/idata/peripheral/ble/BluetoothPeripheral$23;->this$0:Lcom/idata/peripheral/ble/BluetoothPeripheral;

    invoke-static {v0}, Lcom/idata/peripheral/ble/BluetoothPeripheral;->access$1200(Lcom/idata/peripheral/ble/BluetoothPeripheral;)V

    :cond_1
    :goto_0
    return-void
.end method
