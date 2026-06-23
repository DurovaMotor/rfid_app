.class public Lrealid/rfidlib/EmshConstant$EmshSessionStatus;
.super Ljava/lang/Object;
.source "EmshConstant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrealid/rfidlib/EmshConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "EmshSessionStatus"
.end annotation


# static fields
.field public static final EMSH_STATUS_BATTERY_STATUS:I = 0x10

.field public static final EMSH_STATUS_DEVICE_MODEL_NUMBER:I = 0x4

.field public static final EMSH_STATUS_DSG_STATUS:I = 0x20

.field public static final EMSH_STATUS_HARDWARE_ATTACH:I = 0x1

.field public static final EMSH_STATUS_POWER_STATUS:I = 0x8

.field public static final EMSH_STATUS_PROTOCOL_VERSION:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
