.class public Lrealid/rfidlib/EmshConstant$Command;
.super Ljava/lang/Object;
.source "EmshConstant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrealid/rfidlib/EmshConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Command"
.end annotation


# static fields
.field public static final CMD_REFRESH_EMSH_STATUS:Ljava/lang/String; = "emsh.REFRESH_BATTERY_STATUS"

.field public static final CMD_REQUEST_ENABLE_EMSH_SVC:Ljava/lang/String; = "emsh.REQUEST_ENABLE_EMSH_SERVICE"

.field public static final CMD_REQUEST_ENABLE_UART2_COMM:Ljava/lang/String; = "emsh.REQUEST_ENABLE_UART2_COMM"

.field public static final CMD_REQUEST_ENABLE_UART3_COMM:Ljava/lang/String; = "emsh.REQUEST_ENABLE_UART3_COMM"

.field public static final CMD_REQUEST_ENABLE_UHF_COMM:Ljava/lang/String; = "emsh.REQUEST_ENABLE_UHF_COMM"

.field public static final CMD_REQUEST_SET_POWER_MODE:Ljava/lang/String; = "emsh.REQUEST_SET_POWER_MODE"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
