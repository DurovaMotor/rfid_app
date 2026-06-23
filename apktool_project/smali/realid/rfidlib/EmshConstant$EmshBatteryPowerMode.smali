.class public Lrealid/rfidlib/EmshConstant$EmshBatteryPowerMode;
.super Ljava/lang/Object;
.source "EmshConstant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrealid/rfidlib/EmshConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EmshBatteryPowerMode"
.end annotation


# static fields
.field public static final EMSH_PWR_MODE_ABN_TEMPERATURE:I = 0x6

.field public static final EMSH_PWR_MODE_BATTERY_ERROR:I = 0x11

.field public static final EMSH_PWR_MODE_BATTERY_LOW:I = 0x7

.field public static final EMSH_PWR_MODE_CHG_FULL:I = 0x5

.field public static final EMSH_PWR_MODE_CHG_GENERAL:I = 0x3

.field public static final EMSH_PWR_MODE_CHG_QUICK:I = 0x4

.field public static final EMSH_PWR_MODE_DSG_PDA:I = 0x1

.field public static final EMSH_PWR_MODE_DSG_UHF:I = 0x2

.field public static final EMSH_PWR_MODE_STANDBY:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
