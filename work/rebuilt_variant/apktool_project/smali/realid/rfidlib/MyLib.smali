.class public Lrealid/rfidlib/MyLib;
.super Lcom/uhf/base/UHFManager;
.source "MyLib.java"


# instance fields
.field public final EPC:I

.field public final RESERVED:I

.field public final TID:I

.field public final USR:I

.field private dataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private driver:Lcn/com/example/rfid/driver/Driver;

.field private epcTimeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ifFasTidMode:Ljava/lang/String;

.field private ifRemoveDuplicates:Z

.field private ifSFXBGCustomization:Z

.field private tidTimeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 65
    invoke-direct {p0}, Lcom/uhf/base/UHFManager;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lrealid/rfidlib/MyLib;->RESERVED:I

    const/4 v1, 0x1

    .line 48
    iput v1, p0, Lrealid/rfidlib/MyLib;->EPC:I

    const/4 v1, 0x2

    .line 52
    iput v1, p0, Lrealid/rfidlib/MyLib;->TID:I

    const/4 v1, 0x3

    .line 56
    iput v1, p0, Lrealid/rfidlib/MyLib;->USR:I

    .line 59
    new-instance v1, Lcn/com/example/rfid/driver/RfidDriver;

    invoke-direct {v1}, Lcn/com/example/rfid/driver/RfidDriver;-><init>()V

    iput-object v1, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    .line 307
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lrealid/rfidlib/MyLib;->dataMap:Ljava/util/Map;

    .line 308
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lrealid/rfidlib/MyLib;->epcTimeMap:Ljava/util/Map;

    .line 309
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lrealid/rfidlib/MyLib;->tidTimeMap:Ljava/util/Map;

    .line 310
    iput-boolean v0, p0, Lrealid/rfidlib/MyLib;->ifRemoveDuplicates:Z

    const-string v1, "0"

    .line 311
    iput-object v1, p0, Lrealid/rfidlib/MyLib;->ifFasTidMode:Ljava/lang/String;

    .line 312
    iput-boolean v0, p0, Lrealid/rfidlib/MyLib;->ifSFXBGCustomization:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 61
    invoke-direct {p0}, Lcom/uhf/base/UHFManager;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput v0, p0, Lrealid/rfidlib/MyLib;->RESERVED:I

    const/4 v1, 0x1

    .line 48
    iput v1, p0, Lrealid/rfidlib/MyLib;->EPC:I

    const/4 v1, 0x2

    .line 52
    iput v1, p0, Lrealid/rfidlib/MyLib;->TID:I

    const/4 v1, 0x3

    .line 56
    iput v1, p0, Lrealid/rfidlib/MyLib;->USR:I

    .line 59
    new-instance v1, Lcn/com/example/rfid/driver/RfidDriver;

    invoke-direct {v1}, Lcn/com/example/rfid/driver/RfidDriver;-><init>()V

    iput-object v1, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    .line 307
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lrealid/rfidlib/MyLib;->dataMap:Ljava/util/Map;

    .line 308
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lrealid/rfidlib/MyLib;->epcTimeMap:Ljava/util/Map;

    .line 309
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lrealid/rfidlib/MyLib;->tidTimeMap:Ljava/util/Map;

    .line 310
    iput-boolean v0, p0, Lrealid/rfidlib/MyLib;->ifRemoveDuplicates:Z

    const-string v1, "0"

    .line 311
    iput-object v1, p0, Lrealid/rfidlib/MyLib;->ifFasTidMode:Ljava/lang/String;

    .line 312
    iput-boolean v0, p0, Lrealid/rfidlib/MyLib;->ifSFXBGCustomization:Z

    .line 62
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sput-object p1, Lcom/uhf/base/UHFManager;->con:Landroid/content/Context;

    return-void
.end method

.method private free()Z
    .locals 1

    .line 119
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->Close_Com()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private getDesignatedDecimalData(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 602
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v1, v3, :cond_1

    add-int/lit8 v3, v2, 0x2

    .line 605
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x10

    invoke-static {v2, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v4, 0x2

    if-ge v1, v4, :cond_0

    .line 606
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "."

    goto :goto_1

    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    :goto_1
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 607
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    move v2, v3

    goto :goto_0

    .line 610
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private openSerialPort(Ljava/lang/String;I)Z
    .locals 1

    .line 108
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0, p1, p2}, Lcn/com/example/rfid/driver/Driver;->initRFID(Ljava/lang/String;I)I

    move-result p1

    const/16 p2, 0x3e8

    if-ne p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public checkLockTag6B(ILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public filterSet(IIILjava/lang/String;I)Z
    .locals 6

    .line 398
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcn/com/example/rfid/driver/Driver;->Set_Filter_Data(IIILjava/lang/String;I)I

    move-result p1

    const/4 p2, 0x1

    if-ne p2, p1, :cond_0

    return p2

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public filterSetGB(ILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public firmwareVerGet()Ljava/lang/String;
    .locals 2

    .line 593
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->readUM7fwOnce()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-1000"

    .line 594
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "-1020"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 596
    :cond_0
    invoke-direct {p0, v0}, Lrealid/rfidlib/MyLib;->getDesignatedDecimalData(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const-string v0, ""

    return-object v0
.end method

.method public frequenceRange_Get()[I
    .locals 5

    .line 794
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->GetFreqTable()Ljava/lang/String;

    move-result-object v0

    .line 795
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return-object v2

    :cond_0
    const-string v1, "="

    .line 797
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const-string v3, "}"

    .line 798
    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v4, v3, 0x1

    .line 799
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v3, v3, -0x1

    .line 800
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0"

    .line 801
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v2

    :cond_1
    const-string v0, ","

    .line 804
    invoke-virtual {v4, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 805
    array-length v1, v0

    new-array v1, v1, [I

    const/4 v2, 0x0

    .line 806
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_2

    .line 807
    aget-object v3, v0, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public frequenceRange_Set(II[II)I
    .locals 0

    .line 785
    iget-object p4, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {p4, p1, p2, p3}, Lcn/com/example/rfid/driver/Driver;->SetFreqTable(II[I)I

    move-result p1

    return p1
.end method

.method public frequencyModeGet()I
    .locals 2

    .line 212
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->GetFreqTable()Ljava/lang/String;

    move-result-object v0

    const-string v1, "}"

    .line 213
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 214
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 215
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 216
    :cond_0
    invoke-virtual {p0}, Lrealid/rfidlib/MyLib;->frequencyModeGetNotFixedFreq()I

    move-result v0

    :goto_0
    return v0
.end method

.method public frequencyModeGetNotFixedFreq()I
    .locals 5

    .line 225
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->getRegion()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-1000"

    .line 226
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, -0x1

    if-nez v1, :cond_7

    const-string v1, "-1020"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 229
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x4

    if-ge v1, v3, :cond_1

    return v2

    :cond_1
    const/4 v1, 0x2

    .line 233
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x10

    .line 235
    invoke-static {v0, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v4, 0x1

    if-eq v0, v4, :cond_6

    if-eq v0, v1, :cond_5

    if-eq v0, v3, :cond_4

    const/16 v1, 0x8

    if-eq v0, v1, :cond_3

    const/16 v1, 0xff

    if-eq v0, v1, :cond_2

    return v2

    :cond_2
    const/4 v0, 0x5

    return v0

    :cond_3
    const/4 v0, 0x3

    return v0

    :cond_4
    return v1

    :cond_5
    return v4

    :cond_6
    const/4 v0, 0x0

    return v0

    :cond_7
    :goto_0
    return v2
.end method

.method public frequencyModeSet(I)Z
    .locals 3

    const/4 v0, 0x4

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz p1, :cond_5

    if-eq p1, v2, :cond_4

    if-eq p1, v1, :cond_3

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 p1, 0xff

    goto :goto_0

    :cond_1
    const/16 p1, 0x16

    goto :goto_0

    :cond_2
    const/16 p1, 0x8

    goto :goto_0

    :cond_3
    move p1, v0

    goto :goto_0

    :cond_4
    move p1, v1

    goto :goto_0

    :cond_5
    move p1, v2

    .line 198
    :goto_0
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0, p1}, Lcn/com/example/rfid/driver/Driver;->SetRegion(I)I

    move-result p1

    if-ne p1, v2, :cond_6

    goto :goto_1

    :cond_6
    const/4 v2, 0x0

    :goto_1
    return v2
.end method

.method public getGen2Decode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGen2Target()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGroupReadMode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getLibVer()Ljava/lang/String;
    .locals 1

    const-string v0, "1.4.05"

    return-object v0
.end method

.method public getLossPower(I)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getModuleTemp()Ljava/lang/String;
    .locals 2

    .line 829
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->Get_Temp()F

    move-result v0

    const/high16 v1, -0x3b860000    # -1000.0f

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_1

    const/high16 v1, -0x3b810000    # -1020.0f

    cmpl-float v1, v0, v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 833
    :cond_0
    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPowerCompensationr()[I
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    return-object v0
.end method

.method public getRFIDProtocolStandard()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getReadWritePower()[I
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 900
    iget-object v1, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v1}, Lcn/com/example/rfid/driver/Driver;->GetTxPower()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "UHFSDK"

    if-eqz v1, :cond_5

    .line 901
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_2

    :cond_0
    const-string v4, "-1000"

    .line 905
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "-1020"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    const-string v4, ":"

    .line 909
    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v5, ","

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    .line 913
    :cond_2
    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 914
    aget-object v1, v1, v2

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    .line 915
    aget-object v4, v1, v3

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    aput v4, v0, v3

    .line 916
    aget-object v4, v1, v2

    aget-object v1, v1, v2

    const-string v5, "}"

    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v4, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aput v1, v0, v2

    return-object v0

    :cond_3
    :goto_0
    const-string v0, "getReadWritePower: result data does not match the communication protocol"

    .line 910
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 906
    :cond_4
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getReadWritePower: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    :cond_5
    :goto_2
    const-string v0, "getReadWritePower: null"

    .line 902
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2
.end method

.method public getUHFModuleType()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public hardwareVerGet()Ljava/lang/String;
    .locals 2

    .line 581
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->readUM7hwOnce()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-1000"

    .line 582
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "-1020"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 584
    :cond_0
    invoke-direct {p0, v0}, Lrealid/rfidlib/MyLib;->getDesignatedDecimalData(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const-string v0, ""

    return-object v0
.end method

.method public inventoryISO6BAnd6CTag(ZII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public inventoryModelGet()I
    .locals 2

    .line 717
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->Inventory_Model_Get()I

    move-result v0

    const/16 v1, -0x3e8

    if-eq v0, v1, :cond_1

    const/16 v1, -0x3fc

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    return v0

    :cond_1
    :goto_0
    const/4 v0, -0x1

    return v0
.end method

.method public inventoryModelSet(IZ)Z
    .locals 1

    .line 707
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0, p1, p2}, Lcn/com/example/rfid/driver/Driver;->Inventory_Model_Set(IZ)Z

    move-result p1

    return p1
.end method

.method public inventoryWaitTime_Get()[I
    .locals 8

    .line 765
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->ScanWaitTime_Get()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "-1000"

    .line 766
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "-1020"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    .line 769
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    .line 770
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    mul-int/lit16 v3, v3, 0x100

    const/4 v5, 0x4

    invoke-virtual {v0, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v6

    add-int/2addr v3, v6

    const/4 v6, 0x6

    .line 771
    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    mul-int/lit16 v5, v5, 0x100

    const/16 v7, 0x8

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    add-int/2addr v5, v0

    new-array v0, v1, [I

    aput v3, v0, v2

    const/4 v1, 0x1

    aput v5, v0, v1

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public inventoryWaitTime_Set(IIZ)Z
    .locals 1

    .line 756
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0, p1, p2, p3}, Lcn/com/example/rfid/driver/Driver;->ScanWaitTime_Set(IIZ)Z

    move-result p1

    return p1
.end method

.method public killGBTag(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public killTag(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 6

    .line 568
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcn/com/example/rfid/driver/Driver;->Kill_Tag(Ljava/lang/String;IIILjava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public killTagGB(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public killTagGJB(Ljava/lang/String;IIILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public lockGBTag(Ljava/lang/String;IIILjava/lang/String;III)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public lockMen(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 8

    .line 433
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcn/com/example/rfid/driver/Driver;->Lock_Tag_Data(Ljava/lang/String;IIILjava/lang/String;II)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public lockTag6B(ILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public lockTagGB(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public lockTagGJB(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public powerGet()I
    .locals 5

    .line 130
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->GetTxPower()Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    const-string v2, "UHFSDK"

    if-eqz v0, :cond_3

    .line 131
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    const-string v3, "-1000"

    .line 135
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "-1020"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, ":"

    .line 139
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 140
    aget-object v0, v0, v1

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 141
    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 136
    :cond_2
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "powerGet: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_3
    :goto_1
    const-string v0, "powerGet: null"

    .line 132
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public powerOff()Z
    .locals 1

    .line 94
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->dataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 95
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->epcTimeMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 96
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->tidTimeMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 97
    invoke-super {p0}, Lcom/uhf/base/UHFManager;->powerOff()Z

    move-result v0

    return v0
.end method

.method public powerOn()Z
    .locals 5

    .line 75
    invoke-super {p0}, Lcom/uhf/base/UHFManager;->powerOn()Z

    move-result v0

    .line 76
    iget-object v1, p0, Lrealid/rfidlib/MyLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v1}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object v1

    const v2, 0x1c200

    invoke-direct {p0, v1, v2}, Lrealid/rfidlib/MyLib;->openSerialPort(Ljava/lang/String;I)Z

    move-result v1

    .line 77
    iget-object v2, p0, Lrealid/rfidlib/MyLib;->dataMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 78
    iget-object v2, p0, Lrealid/rfidlib/MyLib;->epcTimeMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 79
    iget-object v2, p0, Lrealid/rfidlib/MyLib;->tidTimeMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    const-string v2, "0"

    .line 80
    iput-object v2, p0, Lrealid/rfidlib/MyLib;->ifFasTidMode:Ljava/lang/String;

    const/4 v2, 0x0

    .line 81
    iput-boolean v2, p0, Lrealid/rfidlib/MyLib;->ifRemoveDuplicates:Z

    .line 82
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "init = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " flag = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " portName = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lrealid/rfidlib/MyLib;->mKeyInfo:Lcom/uhf/bean/DeviceInfo;

    invoke-virtual {v4}, Lcom/uhf/bean/DeviceInfo;->getSerialPortName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "UHFSDK"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method public powerSet(I)Z
    .locals 2

    .line 155
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p1, v1, v1}, Lcn/com/example/rfid/driver/Driver;->SetTxPower(IIII)I

    move-result p1

    if-ne p1, v1, :cond_0

    return v1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public powerTransmitted(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public readGBTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 10

    move-object v0, p0

    .line 551
    iget-object v1, v0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-virtual/range {v1 .. v9}, Lcn/com/example/rfid/driver/Driver;->Read_Data_Tag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public readTag6B(IIILjava/lang/String;)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public readTagFromBuffer()[Ljava/lang/String;
    .locals 10

    .line 315
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->GetBufData()Ljava/lang/String;

    move-result-object v0

    .line 317
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_8

    const-string v1, "-1000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v1, "Temp:"

    .line 319
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v2

    :cond_1
    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const/4 v3, 0x4

    .line 322
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    .line 323
    invoke-virtual {v0, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x10

    .line 325
    invoke-static {v7, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v7

    div-int/lit8 v7, v7, 0x8

    mul-int/2addr v7, v3

    .line 326
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x6

    if-le v7, v8, :cond_2

    return-object v2

    .line 329
    :cond_2
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x6

    invoke-virtual {v4, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v1, v6

    .line 330
    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    aput-object v7, v1, v8

    .line 333
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "buf.len = "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " epc = "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v1, v8

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " text ="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ""

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v7, "UHFSDK"

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v5

    invoke-virtual {v4, v0, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v5

    .line 342
    iget-boolean v0, p0, Lrealid/rfidlib/MyLib;->ifSFXBGCustomization:Z

    if-eqz v0, :cond_7

    .line 343
    aget-object v0, v1, v6

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v4, "yyyyMMddHHmmSS"

    const/4 v5, 0x3

    if-eqz v0, :cond_4

    .line 344
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->epcTimeMap:Ljava/util/Map;

    aget-object v7, v1, v8

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_3

    .line 346
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 347
    new-instance v7, Ljava/text/SimpleDateFormat;

    invoke-direct {v7, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 348
    invoke-virtual {v7, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 349
    iget-object v4, p0, Lrealid/rfidlib/MyLib;->epcTimeMap:Ljava/util/Map;

    aget-object v7, v1, v8

    invoke-interface {v4, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aput-object v0, v1, v5

    goto :goto_0

    :cond_3
    aput-object v0, v1, v5

    goto :goto_0

    .line 355
    :cond_4
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->tidTimeMap:Ljava/util/Map;

    aget-object v7, v1, v6

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_5

    .line 357
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 358
    new-instance v7, Ljava/text/SimpleDateFormat;

    invoke-direct {v7, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 359
    invoke-virtual {v7, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 360
    iget-object v4, p0, Lrealid/rfidlib/MyLib;->tidTimeMap:Ljava/util/Map;

    aget-object v7, v1, v6

    invoke-interface {v4, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    aput-object v0, v1, v5

    goto :goto_0

    :cond_5
    aput-object v0, v1, v5

    .line 367
    :goto_0
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->ifFasTidMode:Ljava/lang/String;

    aput-object v0, v1, v3

    .line 369
    iget-boolean v0, p0, Lrealid/rfidlib/MyLib;->ifRemoveDuplicates:Z

    if-eqz v0, :cond_7

    .line 370
    aget-object v0, v1, v6

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 371
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->dataMap:Ljava/util/Map;

    aget-object v3, v1, v6

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_6

    return-object v2

    .line 376
    :cond_6
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->dataMap:Ljava/util/Map;

    aget-object v2, v1, v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    return-object v1

    :cond_8
    :goto_1
    return-object v2
.end method

.method public readTagGB(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public readTagGJB(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public readTagModeGet()I
    .locals 1

    .line 645
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->Read_Tag_Mode_Get()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public readTagModeSet(IIII)Z
    .locals 1

    .line 635
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcn/com/example/rfid/driver/Driver;->Read_Tag_Mode_Set(IIII)Z

    move-result p1

    return p1
.end method

.method public sessionModeGet()I
    .locals 3

    .line 687
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->GetGen2Para()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-1000"

    .line 688
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "-1020"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x6

    const/4 v2, 0x7

    .line 692
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    return v0

    :cond_1
    :goto_0
    const/4 v0, -0x1

    return v0
.end method

.method public sessionModeSet(I)Z
    .locals 8

    const/4 v0, 0x0

    if-ltz p1, :cond_4

    const/4 v1, 0x3

    if-le p1, v1, :cond_0

    goto :goto_1

    :cond_0
    const/16 v2, 0xa

    new-array v2, v2, [I

    .line 662
    iget-object v3, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v3}, Lcn/com/example/rfid/driver/Driver;->GetGen2Para()Ljava/lang/String;

    move-result-object v3

    const-string v4, "-1000"

    .line 663
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "-1020"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move v4, v0

    :goto_0
    const/16 v5, 0x8

    if-ge v4, v5, :cond_2

    mul-int/lit8 v5, v4, 0x2

    add-int/lit8 v6, v4, 0x1

    mul-int/lit8 v7, v6, 0x2

    .line 669
    invoke-virtual {v3, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/16 v7, 0x10

    invoke-static {v5, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    aput v5, v2, v4

    move v4, v6

    goto :goto_0

    .line 671
    :cond_2
    aget v3, v2, v1

    and-int/lit16 v3, v3, 0xcf

    aput v3, v2, v1

    .line 672
    aget v3, v2, v1

    shl-int/lit8 p1, p1, 0x4

    add-int/2addr v3, p1

    aput v3, v2, v1

    .line 674
    iget-object p1, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v2}, Lcn/com/example/rfid/driver/Driver;->SetGen2Para(I[I)I

    move-result p1

    const/16 v2, -0x3e8

    if-eq v2, p1, :cond_4

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    return v1

    :cond_4
    :goto_1
    return v0
.end method

.method public setBaud(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setCustomParameter(IIIIII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setFasTidMode(I)Z
    .locals 1

    .line 863
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lrealid/rfidlib/MyLib;->ifFasTidMode:Ljava/lang/String;

    .line 864
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0, p1}, Lcn/com/example/rfid/driver/Driver;->SetFastIDStatus(I)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setGen2Decode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setGen2Target(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setGroupReadMode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setPowerCompensationr(IIIIII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setQuickModeParams(IIIII)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setRFIDProtocolStandard(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setReadWritePower(II)Z
    .locals 2

    .line 890
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1, v1}, Lcn/com/example/rfid/driver/Driver;->SetTxPower(IIII)I

    move-result p1

    if-ne p1, v1, :cond_0

    return v1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setRestartTime(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setTidRepetition(Z)Z
    .locals 0

    .line 874
    iput-boolean p1, p0, Lrealid/rfidlib/MyLib;->ifRemoveDuplicates:Z

    const/4 p1, 0x1

    return p1
.end method

.method public setWriteMode(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public slrInventoryModeSet(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public slrInventoryModelGet()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public startInventoryTag()Z
    .locals 3

    .line 263
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcn/com/example/rfid/driver/Driver;->readMore(I)I

    move-result v0

    const/16 v2, 0x3fc

    if-ne v2, v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1
.end method

.method public stopInventory()Z
    .locals 1

    .line 276
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0}, Lcn/com/example/rfid/driver/Driver;->stopRead()V

    const/4 v0, 0x1

    return v0
.end method

.method public unlockGBTag(Ljava/lang/String;IIILjava/lang/String;III)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public unlockMen(Ljava/lang/String;IIILjava/lang/String;II)Z
    .locals 8

    .line 457
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcn/com/example/rfid/driver/Driver;->unLock_Tag_Data(Ljava/lang/String;IIILjava/lang/String;II)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public updateFirmware(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 621
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    invoke-virtual {v0, p1, p2}, Lcn/com/example/rfid/driver/Driver;->Down_LoadFw(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return p2
.end method

.method public updateFirmwareRm(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public write1KData(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
    .locals 11

    move-object v0, p0

    .line 740
    iget-object v1, v0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    invoke-virtual/range {v1 .. v10}, Lcn/com/example/rfid/driver/Driver;->Write_Data_Tag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    return v1

    :cond_0
    const/4 v1, 0x1

    return v1
.end method

.method public writeDataToEpc(Ljava/lang/String;IILjava/lang/String;)Z
    .locals 10

    .line 490
    iget-object v0, p0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, ""

    const/4 v6, 0x1

    move-object v1, p1

    move v7, p2

    move v8, p3

    move-object v9, p4

    invoke-virtual/range {v0 .. v9}, Lcn/com/example/rfid/driver/Driver;->Write_Data_Tag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public writeGBTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public writeTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
    .locals 11

    move-object v0, p0

    .line 529
    iget-object v1, v0, Lrealid/rfidlib/MyLib;->driver:Lcn/com/example/rfid/driver/Driver;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    invoke-virtual/range {v1 .. v10}, Lcn/com/example/rfid/driver/Driver;->Write_Data_Tag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    return v1

    :cond_0
    const/4 v1, 0x1

    return v1
.end method

.method public writeTag6B(ILjava/lang/String;Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public writeTagGB(Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public writeTagGJB(Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
