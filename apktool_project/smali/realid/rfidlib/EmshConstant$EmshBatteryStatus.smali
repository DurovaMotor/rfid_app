.class public Lrealid/rfidlib/EmshConstant$EmshBatteryStatus;
.super Ljava/lang/Object;
.source "EmshConstant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrealid/rfidlib/EmshConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EmshBatteryStatus"
.end annotation


# instance fields
.field public BatteryCapacityLevel:I

.field public BatteryCapacityPercent:I

.field public BatteryDischargeCurrent:I

.field public BatteryDischargeVoltage:I

.field public BatteryPowerMode:I

.field public BatteryTemperatureStatus:I

.field public BatteryTerminalVoltage:I

.field public DeviceModelNumber:Ljava/lang/String;

.field public HardwareStatus:I

.field public LatestUpdateUnixTime:J

.field public ProtocolVersion:I

.field public SessionStatus:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
