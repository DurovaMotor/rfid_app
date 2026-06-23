.class public abstract Lcom/uhf/base/UHFManager;
.super Ljava/lang/Object;
.source "UHFManager.java"

# interfaces
.implements Lcom/uhf/base/UHFFunction;


# static fields
.field public static final TAG:Ljava/lang/String; = "UHFSDK"

.field public static con:Landroid/content/Context;

.field private static manager:Lcom/uhf/base/UHFManager;

.field private static type:Lcom/uhf/base/UHFModuleType;


# instance fields
.field private final A20_Device:Ljava/lang/String;

.field private final A25_Device:Ljava/lang/String;

.field private final A28_Device:Ljava/lang/String;

.field public final A5_Device:Ljava/lang/String;

.field private final H102_Device:Ljava/lang/String;

.field private final L107_Device:Ljava/lang/String;

.field private final M102_Device:Ljava/lang/String;

.field private final M107_Device:Ljava/lang/String;

.field private final M116_Device:Ljava/lang/String;

.field private final M118_5_Device:Ljava/lang/String;

.field private final M118_Device:Ljava/lang/String;

.field private final M118_G_Device:Ljava/lang/String;

.field private final M118_S_Device:Ljava/lang/String;

.field private final M128_Device:Ljava/lang/String;

.field private final NX2_A5V1Device:Ljava/lang/String;

.field private final T1U:Ljava/lang/String;

.field private final T1U_Device:Ljava/lang/String;

.field private final T2U_3:Ljava/lang/String;

.field private final T2X_3:Ljava/lang/String;

.field private final V4G95_Device:Ljava/lang/String;

.field public final V4G_95Device:Ljava/lang/String;

.field private final V5_95VDevice:Ljava/lang/String;

.field private final VR2_70Device:Ljava/lang/String;

.field private final W4G_95Device:Ljava/lang/String;

.field public final X108_Device:Ljava/lang/String;

.field private final X118_Device:Ljava/lang/String;

.field private final YF_70Device:Ljava/lang/String;

.field private ifJ06:Z

.field protected mKeyInfo:Lcom/uhf/bean/DeviceInfo;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "A25V200"

    .line 35
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->A25_Device:Ljava/lang/String;

    const-string v0, "A28V200"

    .line 36
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->A28_Device:Ljava/lang/String;

    const-string v0, "A20V200"

    .line 37
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->A20_Device:Ljava/lang/String;

    const-string v0, "M102"

    .line 40
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->M102_Device:Ljava/lang/String;

    const-string v0, "H102"

    .line 41
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->H102_Device:Ljava/lang/String;

    const-string v0, "M107"

    .line 42
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->M107_Device:Ljava/lang/String;

    const-string v0, "L107"

    .line 43
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->L107_Device:Ljava/lang/String;

    const-string v0, "M116"

    .line 44
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->M116_Device:Ljava/lang/String;

    const-string v0, "KBA2KV100"

    .line 45
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->V4G95_Device:Ljava/lang/String;

    const-string v1, "X118"

    .line 46
    iput-object v1, p0, Lcom/uhf/base/UHFManager;->X118_Device:Ljava/lang/String;

    const-string v1, "M118"

    .line 47
    iput-object v1, p0, Lcom/uhf/base/UHFManager;->M118_Device:Ljava/lang/String;

    const-string v1, "X108"

    .line 49
    iput-object v1, p0, Lcom/uhf/base/UHFManager;->X108_Device:Ljava/lang/String;

    const-string v1, "70VR2V100"

    .line 50
    iput-object v1, p0, Lcom/uhf/base/UHFManager;->VR2_70Device:Ljava/lang/String;

    const-string v1, "KB3A5V100"

    .line 51
    iput-object v1, p0, Lcom/uhf/base/UHFManager;->NX2_A5V1Device:Ljava/lang/String;

    const-string v1, "YFA7V100"

    .line 52
    iput-object v1, p0, Lcom/uhf/base/UHFManager;->YF_70Device:Ljava/lang/String;

    const-string v1, "A5VR2V100"

    .line 53
    iput-object v1, p0, Lcom/uhf/base/UHFManager;->A5_Device:Ljava/lang/String;

    .line 54
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->V4G_95Device:Ljava/lang/String;

    const-string v0, "KB172V100"

    .line 55
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->V5_95VDevice:Ljava/lang/String;

    const-string v0, "95VR2V100"

    .line 56
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->W4G_95Device:Ljava/lang/String;

    const-string v0, "iData_T2"

    .line 57
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->M118_S_Device:Ljava/lang/String;

    const-string v0, "T2U-5"

    .line 58
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->M118_5_Device:Ljava/lang/String;

    const-string v0, "T2G-5"

    .line 59
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->M118_G_Device:Ljava/lang/String;

    const-string v0, "P1-2"

    .line 60
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->M128_Device:Ljava/lang/String;

    const-string v0, "T2U"

    .line 61
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->T2U_3:Ljava/lang/String;

    const-string v0, "T2X"

    .line 62
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->T2X_3:Ljava/lang/String;

    const-string v0, "TU-1"

    .line 63
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->T1U:Ljava/lang/String;

    const-string v0, "T1U-1"

    .line 64
    iput-object v0, p0, Lcom/uhf/base/UHFManager;->T1U_Device:Ljava/lang/String;

    const/4 v0, 0x0

    .line 66
    iput-boolean v0, p0, Lcom/uhf/base/UHFManager;->ifJ06:Z

    .line 168
    invoke-virtual {p0}, Lcom/uhf/base/UHFManager;->initInfo()V

    return-void
.end method

.method public static declared-synchronized clearConfigInfo()V
    .locals 2

    const-class v0, Lcom/uhf/base/UHFManager;

    monitor-enter v0

    const/4 v1, 0x0

    .line 91
    :try_start_0
    sput-object v1, Lcom/uhf/base/UHFManager;->type:Lcom/uhf/base/UHFModuleType;

    .line 92
    sput-object v1, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getType()Lcom/uhf/base/UHFModuleType;
    .locals 1

    .line 84
    sget-object v0, Lcom/uhf/base/UHFManager;->type:Lcom/uhf/base/UHFModuleType;

    return-object v0
.end method

.method public static declared-synchronized getUHFImplSigleInstance(Lcom/uhf/base/UHFModuleType;)Lcom/uhf/base/UHFManager;
    .locals 4

    const-class v0, Lcom/uhf/base/UHFManager;

    monitor-enter v0

    if-eqz p0, :cond_6

    .line 105
    :try_start_0
    sget-object v1, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;

    if-nez v1, :cond_4

    .line 106
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 107
    :try_start_1
    sput-object p0, Lcom/uhf/base/UHFManager;->type:Lcom/uhf/base/UHFModuleType;

    const-string v1, "UHFSDK"

    .line 108
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " getUHFImplSigleInstance type =  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    sget-object v1, Lcom/uhf/base/UHFManager$1;->$SwitchMap$com$uhf$base$UHFModuleType:[I

    invoke-virtual {p0}, Lcom/uhf/base/UHFModuleType;->ordinal()I

    move-result p0

    aget p0, v1, p0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_3

    const/4 v1, 0x2

    if-eq p0, v1, :cond_2

    const/4 v1, 0x3

    if-eq p0, v1, :cond_1

    const/4 v1, 0x4

    if-ne p0, v1, :cond_0

    .line 120
    new-instance p0, Lgx/rfidlib/GXLib;

    invoke-direct {p0}, Lgx/rfidlib/GXLib;-><init>()V

    sput-object p0, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;

    goto :goto_0

    .line 123
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v1, "UnKnown UHFModuleType instance ,please use the correct object"

    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 117
    :cond_1
    new-instance p0, Lrm/rfidlib/RMLib;

    invoke-direct {p0}, Lrm/rfidlib/RMLib;-><init>()V

    sput-object p0, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;

    goto :goto_0

    .line 114
    :cond_2
    new-instance p0, Lslr/rfidlib/SLRLib;

    invoke-direct {p0}, Lslr/rfidlib/SLRLib;-><init>()V

    sput-object p0, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;

    goto :goto_0

    .line 111
    :cond_3
    new-instance p0, Lrealid/rfidlib/MyLib;

    invoke-direct {p0}, Lrealid/rfidlib/MyLib;-><init>()V

    sput-object p0, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;

    .line 125
    :goto_0
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0

    .line 126
    :cond_4
    sget-object v1, Lcom/uhf/base/UHFManager;->type:Lcom/uhf/base/UHFModuleType;

    if-ne p0, v1, :cond_5

    .line 129
    :goto_1
    sget-object p0, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-object p0

    .line 127
    :cond_5
    :try_start_3
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v1, "Please use the \'clearConfigInfo\' function to clear the current instance first"

    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_1
    move-exception p0

    goto :goto_2

    .line 104
    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v1, "UHFModuleType can\'t not be null"

    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_2
    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getUHFImplSigleInstance(Lcom/uhf/base/UHFModuleType;Landroid/content/Context;)Lcom/uhf/base/UHFManager;
    .locals 2

    const-class v0, Lcom/uhf/base/UHFManager;

    monitor-enter v0

    if-eqz p0, :cond_6

    .line 141
    :try_start_0
    sget-object v1, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;

    if-nez v1, :cond_4

    .line 142
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 143
    :try_start_1
    sput-object p0, Lcom/uhf/base/UHFManager;->type:Lcom/uhf/base/UHFModuleType;

    .line 144
    sget-object v1, Lcom/uhf/base/UHFManager$1;->$SwitchMap$com$uhf$base$UHFModuleType:[I

    invoke-virtual {p0}, Lcom/uhf/base/UHFModuleType;->ordinal()I

    move-result p0

    aget p0, v1, p0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_3

    const/4 v1, 0x2

    if-eq p0, v1, :cond_2

    const/4 v1, 0x3

    if-eq p0, v1, :cond_1

    const/4 v1, 0x4

    if-ne p0, v1, :cond_0

    .line 155
    new-instance p0, Lgx/rfidlib/GXLib;

    invoke-direct {p0, p1}, Lgx/rfidlib/GXLib;-><init>(Landroid/content/Context;)V

    sput-object p0, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;

    goto :goto_0

    .line 158
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "UnKnown UHFModuleType instance ,please use the correct object"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 152
    :cond_1
    new-instance p0, Lrm/rfidlib/RMLib;

    invoke-direct {p0, p1}, Lrm/rfidlib/RMLib;-><init>(Landroid/content/Context;)V

    sput-object p0, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;

    goto :goto_0

    .line 149
    :cond_2
    new-instance p0, Lslr/rfidlib/SLRLib;

    invoke-direct {p0, p1}, Lslr/rfidlib/SLRLib;-><init>(Landroid/content/Context;)V

    sput-object p0, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;

    goto :goto_0

    .line 146
    :cond_3
    new-instance p0, Lrealid/rfidlib/MyLib;

    invoke-direct {p0, p1}, Lrealid/rfidlib/MyLib;-><init>(Landroid/content/Context;)V

    sput-object p0, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;

    .line 160
    :goto_0
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0

    .line 161
    :cond_4
    sget-object p1, Lcom/uhf/base/UHFManager;->type:Lcom/uhf/base/UHFModuleType;

    if-ne p0, p1, :cond_5

    .line 164
    :goto_1
    sget-object p0, Lcom/uhf/base/UHFManager;->manager:Lcom/uhf/base/UHFManager;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-object p0

    .line 162
    :cond_5
    :try_start_3
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Please use the \'clearConfigInfo\' function to clear the current instance first"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_1
    move-exception p0

    goto :goto_2

    .line 140
    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "UHFModuleType can\'t not be null"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_2
    monitor-exit v0

    throw p0
.end method

.method private setDriveNodeValue(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 433
    :try_start_0
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {v1, p1}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 434
    invoke-virtual {v0, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 435
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p2, "UHFSDK"

    const-string v0, "write drive node error. "

    .line 437
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public changeConfig(Z)V
    .locals 4

    .line 291
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    .line 292
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "M102"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "persist.idata.camtype"

    .line 293
    invoke-static {v0}, Lrealid/rfidlib/CommonUtil;->getSystemProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lrealid/rfidlib/CommonUtil;->replaceBlank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 294
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "ro.idata.camtype"

    .line 295
    invoke-static {v0}, Lrealid/rfidlib/CommonUtil;->getSystemProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lrealid/rfidlib/CommonUtil;->replaceBlank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 297
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-lt v1, v2, :cond_2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/16 v3, 0x9

    if-le v1, v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 298
    :cond_2
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " UHFManager changeConfig   camType = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UHFSDK"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " UHFManager changeConfig   isHardwareDecode = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    sget-object v0, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    xor-int/lit8 v2, p1, 0x1

    invoke-static {v0, v2}, Lrealid/rfidlib/CommonUtil;->switchIScan(Landroid/content/Context;Z)V

    const-string v0, "persist.idata.device.code"

    .line 307
    invoke-static {v0}, Lrealid/rfidlib/CommonUtil;->getSystemProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 308
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " UHFManager changeConfig   name = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "50S-V01-R01"

    .line 309
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 311
    sget-object v0, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    invoke-static {v0, p1}, Lrealid/rfidlib/CommonUtil;->changKeyCodeMapping(Landroid/content/Context;Z)V

    :cond_3
    return-void
.end method

.method public closeFan()Z
    .locals 8

    .line 414
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    const-string v1, "M118"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    const-string v2, "X118"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    const-string v2, "iData_T2"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    const-string v2, "T2U-5"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    new-array v2, v0, [B

    const/4 v3, 0x5

    aput-byte v3, v2, v1

    move v3, v1

    :goto_0
    if-ge v3, v0, :cond_2

    .line 416
    aget-byte v4, v2, v3

    .line 417
    iget-object v5, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v5}, Lcom/uhf/bean/DeviceInfo;->getPowerManagerName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/cyd/serialport/SerialPortControl;->ioControl(Ljava/lang/String;I)Z

    move-result v5

    .line 418
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "closeFan: ioVla = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " flag = "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "UHFSDK"

    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v5, :cond_1

    return v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method protected enableUartComm_UHF(Z)V
    .locals 3

    .line 388
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.extra.EMSH_REQUEST"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "cmd"

    const-string v2, "emsh.REQUEST_ENABLE_UHF_COMM"

    .line 389
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "arg1"

    .line 390
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 391
    sget-object p1, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public getDeviceInfo()Lcom/uhf/bean/DeviceInfo;
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    return-object v0
.end method

.method public ifJ06()Z
    .locals 1

    .line 196
    iget-boolean v0, p0, Lcom/uhf/base/UHFManager;->ifJ06:Z

    return v0
.end method

.method protected initInfo()V
    .locals 2

    .line 172
    invoke-static {}, Lcom/uhf/bean/DeviceInfo;->getInstance()Lcom/uhf/bean/DeviceInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    .line 173
    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 174
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_0

    .line 175
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    const-string v1, "persist.idata.device.code"

    invoke-static {v1}, Lrealid/rfidlib/CommonUtil;->getSystemProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/uhf/bean/DeviceInfo;->setDeviceCode(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v0, "ro.idata.product.hardware"

    .line 177
    invoke-static {v0}, Lrealid/rfidlib/CommonUtil;->getSystemProp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 178
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "TU-1"

    .line 180
    :cond_1
    iget-object v1, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v0}, Lcom/uhf/bean/DeviceInfo;->setDeviceCode(Ljava/lang/String;)V

    .line 184
    :cond_2
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/uhf/base/UHFManager;->initKeyInfo(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 186
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method protected initKeyInfo(Ljava/lang/String;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 210
    invoke-static/range {p1 .. p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 212
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "deviceCode = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UHFSDK"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, -0x1

    .line 213
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x6

    const/4 v5, 0x5

    const-string v7, "M116"

    const-string v8, "M102"

    const-string v9, "H102"

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x1

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v3, "iData_T2"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0xb

    goto/16 :goto_0

    :sswitch_1
    const-string v3, "T2U-5"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0xc

    goto/16 :goto_0

    :sswitch_2
    const-string v3, "T2G-5"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0xd

    goto/16 :goto_0

    :sswitch_3
    const-string v3, "T1U-1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0x10

    goto/16 :goto_0

    :sswitch_4
    const-string v3, "KBA2KV100"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v2, v12

    goto/16 :goto_0

    :sswitch_5
    const-string v3, "X118"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0x9

    goto/16 :goto_0

    :sswitch_6
    const-string v3, "X108"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v2, 0x7

    goto/16 :goto_0

    :sswitch_7
    const-string v3, "TU-1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0xf

    goto/16 :goto_0

    :sswitch_8
    const-string v3, "P1-2"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0xe

    goto/16 :goto_0

    :sswitch_9
    const-string v3, "M118"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0xa

    goto/16 :goto_0

    :sswitch_a
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0x8

    goto/16 :goto_0

    :sswitch_b
    const-string v3, "M107"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v2, v5

    goto :goto_0

    :sswitch_c
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0x13

    goto :goto_0

    :sswitch_d
    const-string v3, "L107"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v2, v4

    goto :goto_0

    :sswitch_e
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0x14

    goto :goto_0

    :sswitch_f
    const-string v3, "T2X"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0x12

    goto :goto_0

    :sswitch_10
    const-string v3, "T2U"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v2, 0x11

    goto :goto_0

    :sswitch_11
    const-string v3, "95VR2V100"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v2, v11

    goto :goto_0

    :sswitch_12
    const-string v3, "A28V200"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v2, 0x3

    goto :goto_0

    :sswitch_13
    const-string v3, "A25V200"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v2, v10

    goto :goto_0

    :sswitch_14
    const-string v3, "A20V200"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v2, 0x4

    :cond_0
    :goto_0
    const-string v3, "/dev/ttyS0"

    const-string v13, "/dev/uhf_dev"

    const-string v14, "/dev/ttyMT2"

    const-string v15, "/dev/scandev"

    const-string v6, "/dev/ttyS1"

    packed-switch v2, :pswitch_data_0

    .line 282
    iget-object v2, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v2, v12}, Lcom/uhf/bean/DeviceInfo;->setIfHaveTrigger(Z)V

    .line 283
    iget-object v2, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_1

    .line 274
    :pswitch_0
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v12, [B

    aput-byte v12, v2, v11

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOnCMD([B)V

    .line 275
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v12, [B

    aput-byte v11, v2, v11

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOffCMD([B)V

    .line 276
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v13}, Lcom/uhf/bean/DeviceInfo;->setPowerManagerName(Ljava/lang/String;)V

    .line 277
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    const-string v2, "/dev/ttySPRD0"

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setSerialPortName(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 264
    :pswitch_1
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    const-string v2, "proc/driver/uhf_power_enable"

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerManagerName(Ljava/lang/String;)V

    .line 265
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v6}, Lcom/uhf/bean/DeviceInfo;->setSerialPortName(Ljava/lang/String;)V

    .line 266
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v12}, Lcom/uhf/bean/DeviceInfo;->setIsT1UDevice(Z)V

    goto/16 :goto_2

    .line 256
    :pswitch_2
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v12, [B

    aput-byte v12, v2, v11

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOnCMD([B)V

    .line 257
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v12, [B

    aput-byte v11, v2, v11

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOffCMD([B)V

    .line 258
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    const-string v2, "/sys/devices/virtual/misc/uhf_gpio/uhf_gpio"

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerManagerName(Ljava/lang/String;)V

    .line 259
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v3}, Lcom/uhf/bean/DeviceInfo;->setSerialPortName(Ljava/lang/String;)V

    .line 260
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v12}, Lcom/uhf/bean/DeviceInfo;->setIsM128Device(Z)V

    goto/16 :goto_2

    .line 250
    :pswitch_3
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v12, [B

    aput-byte v12, v2, v11

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOnCMD([B)V

    .line 251
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v12, [B

    aput-byte v11, v2, v11

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOffCMD([B)V

    .line 252
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v13}, Lcom/uhf/bean/DeviceInfo;->setPowerManagerName(Ljava/lang/String;)V

    .line 253
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v6}, Lcom/uhf/bean/DeviceInfo;->setSerialPortName(Ljava/lang/String;)V

    goto/16 :goto_2

    .line 240
    :pswitch_4
    iget-object v2, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v8, v12, [B

    aput-byte v5, v8, v11

    invoke-virtual {v2, v8}, Lcom/uhf/bean/DeviceInfo;->setPowerOnCMD([B)V

    .line 241
    iget-object v2, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v5, v12, [B

    aput-byte v4, v5, v11

    invoke-virtual {v2, v5}, Lcom/uhf/bean/DeviceInfo;->setPowerOffCMD([B)V

    .line 242
    iget-object v2, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    const-string v4, "/dev/idata_uhf"

    invoke-virtual {v2, v4}, Lcom/uhf/bean/DeviceInfo;->setPowerManagerName(Ljava/lang/String;)V

    .line 243
    iget-object v2, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v3, v6

    :cond_1
    invoke-virtual {v2, v3}, Lcom/uhf/bean/DeviceInfo;->setSerialPortName(Ljava/lang/String;)V

    goto :goto_2

    .line 229
    :pswitch_5
    iput-boolean v12, v0, Lcom/uhf/base/UHFManager;->ifJ06:Z

    .line 230
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v10, [B

    fill-array-data v2, :array_0

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOnCMD([B)V

    .line 231
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v10, [B

    fill-array-data v2, :array_1

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOffCMD([B)V

    .line 232
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v15}, Lcom/uhf/bean/DeviceInfo;->setPowerManagerName(Ljava/lang/String;)V

    .line 233
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    const-string v2, "/dev/ttyMT0"

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setSerialPortName(Ljava/lang/String;)V

    goto :goto_2

    .line 221
    :pswitch_6
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v10, [B

    fill-array-data v2, :array_2

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOnCMD([B)V

    .line 222
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v10, [B

    fill-array-data v2, :array_3

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOffCMD([B)V

    .line 223
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v15}, Lcom/uhf/bean/DeviceInfo;->setPowerManagerName(Ljava/lang/String;)V

    .line 224
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v14}, Lcom/uhf/bean/DeviceInfo;->setSerialPortName(Ljava/lang/String;)V

    goto :goto_2

    .line 215
    :pswitch_7
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v10, [B

    fill-array-data v2, :array_4

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOnCMD([B)V

    .line 216
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    new-array v2, v12, [B

    const/16 v3, 0x14

    aput-byte v3, v2, v11

    invoke-virtual {v1, v2}, Lcom/uhf/bean/DeviceInfo;->setPowerOffCMD([B)V

    .line 217
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v15}, Lcom/uhf/bean/DeviceInfo;->setPowerManagerName(Ljava/lang/String;)V

    .line 218
    iget-object v1, v0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1, v14}, Lcom/uhf/bean/DeviceInfo;->setSerialPortName(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    :goto_1
    move-object v14, v6

    .line 283
    :cond_3
    invoke-virtual {v2, v14}, Lcom/uhf/bean/DeviceInfo;->setSerialPortName(Ljava/lang/String;)V

    :goto_2
    return-void

    .line 211
    :cond_4
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "DeviceCode is null "

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x396c63a5 -> :sswitch_14
        -0x3925ee20 -> :sswitch_13
        -0x38fba79d -> :sswitch_12
        -0x26f746cb -> :sswitch_11
        0x141b7 -> :sswitch_10
        0x141ba -> :sswitch_f
        0x2178ab -> :sswitch_e
        0x234a2c -> :sswitch_d
        0x23be86 -> :sswitch_c
        0x23be8b -> :sswitch_b
        0x23bea9 -> :sswitch_a
        0x23beab -> :sswitch_9
        0x251b46 -> :sswitch_8
        0x2773e5 -> :sswitch_7
        0x28bea1 -> :sswitch_6
        0x28bec0 -> :sswitch_5
        0x2a29fe -> :sswitch_4
        0x4b7413c -> :sswitch_3
        0x4b78111 -> :sswitch_2
        0x4b7b59f -> :sswitch_1
        0x5499666a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 1
        0x22t
        0x24t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x25t
        0x23t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x3t
        0x15t
    .end array-data

    nop

    :array_3
    .array-data 1
        0x4t
        0x16t
    .end array-data

    nop

    :array_4
    .array-data 1
        0x13t
        0x7t
    .end array-data
.end method

.method public isHighUHFBaud(Z)V
    .locals 0

    return-void
.end method

.method public openFan()Z
    .locals 8

    .line 402
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    const-string v1, "M118"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    const-string v2, "X118"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    const-string v2, "iData_T2"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    const-string v2, "T2U-5"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    new-array v2, v0, [B

    const/4 v3, 0x6

    aput-byte v3, v2, v1

    move v3, v1

    :goto_0
    if-ge v3, v0, :cond_2

    .line 404
    aget-byte v4, v2, v3

    .line 405
    iget-object v5, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v5}, Lcom/uhf/bean/DeviceInfo;->getPowerManagerName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/cyd/serialport/SerialPortControl;->ioControl(Ljava/lang/String;I)Z

    move-result v5

    .line 406
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "openFan: ioVla = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " flag = "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "UHFSDK"

    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v5, :cond_1

    return v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public powerOff()Z
    .locals 7

    .line 359
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 361
    :cond_0
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->isIfHaveTrigger()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    const-string v0, "UHFSDK"

    const-string v3, "powerOff: sendEMSHBroadcast false"

    .line 362
    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    invoke-virtual {p0, v1}, Lcom/uhf/base/UHFManager;->enableUartComm_UHF(Z)V

    .line 364
    invoke-virtual {p0, v1}, Lcom/uhf/base/UHFManager;->setPowerState_UHF(Z)V

    goto :goto_1

    .line 366
    :cond_1
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->isM128Device()Z

    move-result v0

    const-string v3, "0"

    if-eqz v0, :cond_2

    .line 367
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getPowerManagerName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v3}, Lcom/uhf/base/UHFManager;->setDriveNodeValue(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    .line 369
    :cond_2
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->isT1UDevice()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 370
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getPowerManagerName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v3}, Lcom/uhf/base/UHFManager;->setDriveNodeValue(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "proc/driver/uhf_uart_enable"

    .line 371
    invoke-direct {p0, v0, v3}, Lcom/uhf/base/UHFManager;->setDriveNodeValue(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    .line 374
    :cond_3
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getPowerOffCMD()[B

    move-result-object v0

    array-length v3, v0

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_5

    aget-byte v5, v0, v4

    .line 375
    iget-object v6, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v6}, Lcom/uhf/bean/DeviceInfo;->getPowerManagerName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Lcom/cyd/serialport/SerialPortControl;->ioControl(Ljava/lang/String;I)Z

    move-result v5

    if-nez v5, :cond_4

    return v1

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    const-wide/16 v0, 0x64

    .line 379
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    :goto_1
    return v2
.end method

.method public powerOn()Z
    .locals 9

    .line 324
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->isIfHaveTrigger()Z

    move-result v0

    .line 325
    iget-object v1, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1}, Lcom/uhf/bean/DeviceInfo;->getDeviceCode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    :cond_0
    const-string v1, "UHFSDK"

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    const-string v2, "powerOn: sendEMSHBroadcast true"

    .line 328
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    invoke-virtual {p0, v3}, Lcom/uhf/base/UHFManager;->enableUartComm_UHF(Z)V

    .line 330
    invoke-virtual {p0, v3}, Lcom/uhf/base/UHFManager;->setPowerState_UHF(Z)V

    goto :goto_1

    .line 332
    :cond_1
    iget-object v4, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v4}, Lcom/uhf/bean/DeviceInfo;->isM128Device()Z

    move-result v4

    const-string v5, "1"

    if-eqz v4, :cond_2

    .line 333
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getPowerManagerName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v5}, Lcom/uhf/base/UHFManager;->setDriveNodeValue(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    .line 335
    :cond_2
    iget-object v4, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v4}, Lcom/uhf/bean/DeviceInfo;->isT1UDevice()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 336
    iget-object v0, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v0}, Lcom/uhf/bean/DeviceInfo;->getPowerManagerName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v5}, Lcom/uhf/base/UHFManager;->setDriveNodeValue(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "proc/driver/uhf_uart_enable"

    .line 337
    invoke-direct {p0, v0, v5}, Lcom/uhf/base/UHFManager;->setDriveNodeValue(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    .line 341
    :cond_3
    iget-object v3, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v3}, Lcom/uhf/bean/DeviceInfo;->getPowerOnCMD()[B

    move-result-object v3

    array-length v4, v3

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_5

    aget-byte v0, v3, v5

    .line 342
    iget-object v6, p0, Lcom/uhf/base/UHFManager;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v6}, Lcom/uhf/bean/DeviceInfo;->getPowerManagerName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lcom/cyd/serialport/SerialPortControl;->ioControl(Ljava/lang/String;I)Z

    move-result v6

    .line 343
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "powerOn: ioVla = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " flag = "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v6, :cond_4

    return v2

    :cond_4
    add-int/lit8 v5, v5, 0x1

    move v0, v6

    goto :goto_0

    :cond_5
    :goto_1
    return v0
.end method

.method public setBoost(I)Z
    .locals 2

    const-string v0, "/sys/bus/platform/drivers/uhf_dev/uhf_gpio7"

    .line 426
    invoke-static {v0, p1}, Lcom/cyd/serialport/SerialPortControl;->writeFile(Ljava/lang/String;I)Z

    move-result p1

    .line 427
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setBoost: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UHFSDK"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p1
.end method

.method protected setPowerState_UHF(Z)V
    .locals 3

    .line 395
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.extra.EMSH_REQUEST"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "cmd"

    const-string v2, "emsh.REQUEST_SET_POWER_MODE"

    .line 396
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string v1, "arg1"

    .line 397
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 398
    sget-object p1, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
