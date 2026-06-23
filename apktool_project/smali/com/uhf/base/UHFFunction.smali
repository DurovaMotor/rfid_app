.class public interface abstract Lcom/uhf/base/UHFFunction;
.super Ljava/lang/Object;
.source "UHFFunction.java"


# static fields
.field public static final EPC:I = 0x1

.field public static final RESERVED:I = 0x0

.field public static final TID:I = 0x2

.field public static final USR:I = 0x3


# virtual methods
.method public abstract checkLockTag6B(ILjava/lang/String;)Z
.end method

.method public abstract filterSet(IIILjava/lang/String;I)Z
.end method

.method public abstract filterSetGB(ILjava/lang/String;)Z
.end method

.method public abstract firmwareVerGet()Ljava/lang/String;
.end method

.method public abstract frequenceRange_Get()[I
.end method

.method public abstract frequenceRange_Set(II[II)I
.end method

.method public abstract frequencyModeGet()I
.end method

.method public abstract frequencyModeGetNotFixedFreq()I
.end method

.method public abstract frequencyModeSet(I)Z
.end method

.method public abstract getGen2Decode()I
.end method

.method public abstract getGen2Target()I
.end method

.method public abstract getGroupReadMode()I
.end method

.method public abstract getLibVer()Ljava/lang/String;
.end method

.method public abstract getLossPower(I)I
.end method

.method public abstract getModuleTemp()Ljava/lang/String;
.end method

.method public abstract getPowerCompensationr()[I
.end method

.method public abstract getRFIDProtocolStandard()I
.end method

.method public abstract getReadWritePower()[I
.end method

.method public abstract getUHFModuleType()Ljava/lang/String;
.end method

.method public abstract hardwareVerGet()Ljava/lang/String;
.end method

.method public abstract inventoryISO6BAnd6CTag(ZII)Z
.end method

.method public abstract inventoryModelGet()I
.end method

.method public abstract inventoryModelSet(IZ)Z
.end method

.method public abstract inventoryWaitTime_Get()[I
.end method

.method public abstract inventoryWaitTime_Set(IIZ)Z
.end method

.method public abstract killGBTag(Ljava/lang/String;IIILjava/lang/String;)Z
.end method

.method public abstract killTag(Ljava/lang/String;IIILjava/lang/String;)Z
.end method

.method public abstract killTagGB(Ljava/lang/String;IIILjava/lang/String;)Z
.end method

.method public abstract killTagGJB(Ljava/lang/String;IIILjava/lang/String;)Z
.end method

.method public abstract lockGBTag(Ljava/lang/String;IIILjava/lang/String;III)Z
.end method

.method public abstract lockMen(Ljava/lang/String;IIILjava/lang/String;II)Z
.end method

.method public abstract lockTag6B(ILjava/lang/String;)Z
.end method

.method public abstract lockTagGB(Ljava/lang/String;IIILjava/lang/String;II)Z
.end method

.method public abstract lockTagGJB(Ljava/lang/String;IIILjava/lang/String;II)Z
.end method

.method public abstract powerGet()I
.end method

.method public abstract powerSet(I)Z
.end method

.method public abstract powerTransmitted(I)Z
.end method

.method public abstract readGBTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
.end method

.method public abstract readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
.end method

.method public abstract readTag6B(IIILjava/lang/String;)Ljava/lang/String;
.end method

.method public abstract readTagFromBuffer()[Ljava/lang/String;
.end method

.method public abstract readTagGB(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
.end method

.method public abstract readTagGJB(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;
.end method

.method public abstract readTagModeGet()I
.end method

.method public abstract readTagModeSet(IIII)Z
.end method

.method public abstract sessionModeGet()I
.end method

.method public abstract sessionModeSet(I)Z
.end method

.method public abstract setBaud(I)Z
.end method

.method public abstract setCustomParameter(IIIIII)Z
.end method

.method public abstract setFasTidMode(I)Z
.end method

.method public abstract setGen2Decode(I)Z
.end method

.method public abstract setGen2Target(I)Z
.end method

.method public abstract setGroupReadMode(I)Z
.end method

.method public abstract setPowerCompensationr(IIIIII)Z
.end method

.method public abstract setQuickModeParams(IIIII)Z
.end method

.method public abstract setRFIDProtocolStandard(I)Z
.end method

.method public abstract setReadWritePower(II)Z
.end method

.method public abstract setRestartTime(I)Z
.end method

.method public abstract setTidRepetition(Z)Z
.end method

.method public abstract setWriteMode(I)Z
.end method

.method public abstract slrInventoryModeSet(I)Z
.end method

.method public abstract slrInventoryModelGet()I
.end method

.method public abstract startInventoryTag()Z
.end method

.method public abstract stopInventory()Z
.end method

.method public abstract unlockGBTag(Ljava/lang/String;IIILjava/lang/String;III)Z
.end method

.method public abstract unlockMen(Ljava/lang/String;IIILjava/lang/String;II)Z
.end method

.method public abstract updateFirmware(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract updateFirmwareRm(Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract writeDataToEpc(Ljava/lang/String;IILjava/lang/String;)Z
.end method

.method public abstract writeGBTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
.end method

.method public abstract writeTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z
.end method

.method public abstract writeTag6B(ILjava/lang/String;Ljava/lang/String;)Z
.end method

.method public abstract writeTagGB(Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;)Z
.end method

.method public abstract writeTagGJB(Ljava/lang/String;IIILjava/lang/String;IILjava/lang/String;)Z
.end method
