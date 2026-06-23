.class synthetic Lcom/idata/peripheral/ble/BluetoothPeripheral$26;
.super Ljava/lang/Object;
.source "BluetoothPeripheral.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/idata/peripheral/ble/BluetoothPeripheral;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$idata$peripheral$ble$WriteType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1041
    invoke-static {}, Lcom/idata/peripheral/ble/WriteType;->values()[Lcom/idata/peripheral/ble/WriteType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$26;->$SwitchMap$com$idata$peripheral$ble$WriteType:[I

    :try_start_0
    sget-object v1, Lcom/idata/peripheral/ble/WriteType;->WITH_RESPONSE:Lcom/idata/peripheral/ble/WriteType;

    invoke-virtual {v1}, Lcom/idata/peripheral/ble/WriteType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/idata/peripheral/ble/BluetoothPeripheral$26;->$SwitchMap$com$idata$peripheral$ble$WriteType:[I

    sget-object v1, Lcom/idata/peripheral/ble/WriteType;->SIGNED:Lcom/idata/peripheral/ble/WriteType;

    invoke-virtual {v1}, Lcom/idata/peripheral/ble/WriteType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
