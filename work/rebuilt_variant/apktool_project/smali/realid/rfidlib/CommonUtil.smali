.class public Lrealid/rfidlib/CommonUtil;
.super Ljava/lang/Object;
.source "CommonUtil.java"


# static fields
.field private static final ACTION_KEYBD_REMAP:Ljava/lang/String; = "android.intent.extend.KEYBD_REMAP"

.field public static final CURRENT_UHF_MODULE:Ljava/lang/String; = "uhfModule"

.field public static final IDATA_UHF:Ljava/lang/String; = "/dev/idata_uhf"

.field public static final IDATA_UHF_BOOST:Ljava/lang/String; = "/sys/bus/platform/drivers/uhf_dev/uhf_gpio7"

.field public static final IDATA_UHF_M128:Ljava/lang/String; = "/sys/devices/virtual/misc/uhf_gpio/uhf_gpio"

.field public static final IDATA_UHF_NEW:Ljava/lang/String; = "/dev/uhf_dev"

.field public static final IDATA_UHF_T1U:Ljava/lang/String; = "proc/driver/uhf_power_enable"

.field private static final INTENT_EXTRA_COMMAND:Ljava/lang/String; = "cmd"

.field private static final INTENT_EXTRA_PARAM_1:Ljava/lang/String; = "arg1"

.field private static final INTENT_EXTRA_PARAM_2:Ljava/lang/String; = "arg2"

.field public static final SACNDEV:Ljava/lang/String; = "/dev/scandev"

.field public static final TTYMT0:Ljava/lang/String; = "/dev/ttyMT0"

.field public static final TTYMT2:Ljava/lang/String; = "/dev/ttyMT2"

.field public static final TTYS0:Ljava/lang/String; = "/dev/ttyS0"

.field public static final TTYS1:Ljava/lang/String; = "/dev/ttyS1"

.field public static final TTYSPRD0:Ljava/lang/String; = "/dev/ttySPRD0"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static changKeyCodeMapping(Landroid/content/Context;Z)V
    .locals 1

    .line 77
    invoke-static {p0, p1}, Lrealid/rfidlib/CommonUtil;->kpd_enableKeybd(Landroid/content/Context;Z)V

    if-eqz p1, :cond_0

    const/16 p1, 0x104

    const/16 v0, 0x1d9

    .line 80
    invoke-static {p0, p1, v0}, Lrealid/rfidlib/CommonUtil;->kpd_rebindKeybd(Landroid/content/Context;II)V

    const/16 p1, 0x3e

    const/16 v0, 0x42

    .line 81
    invoke-static {p0, p1, v0}, Lrealid/rfidlib/CommonUtil;->kpd_rebindKeybd(Landroid/content/Context;II)V

    :cond_0
    return-void
.end method

.method public static getSystemProp(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    :try_start_0
    const-string v0, "android.os.SystemProperties"

    .line 108
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    .line 109
    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    .line 110
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 112
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_1

    .line 114
    :cond_0
    check-cast p0, Ljava/lang/String;

    :goto_1
    return-object p0
.end method

.method public static kpd_enableKeybd(Landroid/content/Context;Z)V
    .locals 3

    .line 55
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.extend.KEYBD_REMAP"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "cmd"

    const-string v2, "enable"

    .line 56
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "arg1"

    .line 57
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 58
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public static kpd_rebindKeybd(Landroid/content/Context;II)V
    .locals 3

    .line 62
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.extend.KEYBD_REMAP"

    .line 63
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "cmd"

    const-string v2, "remap"

    .line 64
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "arg1"

    .line 66
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "arg2"

    .line 67
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 68
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public static replaceBlank(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-eqz p0, :cond_0

    const-string v1, "\\s*|\t|\r|\n"

    .line 47
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 48
    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 49
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public static switchIScan(Landroid/content/Context;Z)V
    .locals 3

    .line 93
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.BARCODESCAN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "com.android.auto.iscan"

    .line 94
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 95
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 96
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
