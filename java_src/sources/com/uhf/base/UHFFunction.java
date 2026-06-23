package com.uhf.base;

/* JADX INFO: loaded from: classes.dex */
public interface UHFFunction {
    public static final int EPC = 1;
    public static final int RESERVED = 0;
    public static final int TID = 2;
    public static final int USR = 3;

    boolean checkLockTag6B(int i, String str);

    boolean filterSet(int i, int i2, int i3, String str, int i4);

    boolean filterSetGB(int i, String str);

    String firmwareVerGet();

    int[] frequenceRange_Get();

    int frequenceRange_Set(int i, int i2, int[] iArr, int i3);

    int frequencyModeGet();

    int frequencyModeGetNotFixedFreq();

    boolean frequencyModeSet(int i);

    int getGen2Decode();

    int getGen2Target();

    int getGroupReadMode();

    String getLibVer();

    int getLossPower(int i);

    String getModuleTemp();

    int[] getPowerCompensationr();

    int getRFIDProtocolStandard();

    int[] getReadWritePower();

    String getUHFModuleType();

    String hardwareVerGet();

    boolean inventoryISO6BAnd6CTag(boolean z, int i, int i2);

    int inventoryModelGet();

    boolean inventoryModelSet(int i, boolean z);

    int[] inventoryWaitTime_Get();

    boolean inventoryWaitTime_Set(int i, int i2, boolean z);

    boolean killGBTag(String str, int i, int i2, int i3, String str2);

    boolean killTag(String str, int i, int i2, int i3, String str2);

    boolean killTagGB(String str, int i, int i2, int i3, String str2);

    boolean killTagGJB(String str, int i, int i2, int i3, String str2);

    boolean lockGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6);

    boolean lockMen(String str, int i, int i2, int i3, String str2, int i4, int i5);

    boolean lockTag6B(int i, String str);

    boolean lockTagGB(String str, int i, int i2, int i3, String str2, int i4, int i5);

    boolean lockTagGJB(String str, int i, int i2, int i3, String str2, int i4, int i5);

    int powerGet();

    boolean powerSet(int i);

    boolean powerTransmitted(int i);

    String readGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6);

    String readTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6);

    String readTag6B(int i, int i2, int i3, String str);

    String[] readTagFromBuffer();

    String readTagGB(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6);

    String readTagGJB(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6);

    int readTagModeGet();

    boolean readTagModeSet(int i, int i2, int i3, int i4);

    int sessionModeGet();

    boolean sessionModeSet(int i);

    boolean setBaud(int i);

    boolean setCustomParameter(int i, int i2, int i3, int i4, int i5, int i6);

    boolean setFasTidMode(int i);

    boolean setGen2Decode(int i);

    boolean setGen2Target(int i);

    boolean setGroupReadMode(int i);

    boolean setPowerCompensationr(int i, int i2, int i3, int i4, int i5, int i6);

    boolean setQuickModeParams(int i, int i2, int i3, int i4, int i5);

    boolean setRFIDProtocolStandard(int i);

    boolean setReadWritePower(int i, int i2);

    boolean setRestartTime(int i);

    boolean setTidRepetition(boolean z);

    boolean setWriteMode(int i);

    boolean slrInventoryModeSet(int i);

    int slrInventoryModelGet();

    boolean startInventoryTag();

    boolean stopInventory();

    boolean unlockGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6);

    boolean unlockMen(String str, int i, int i2, int i3, String str2, int i4, int i5);

    boolean updateFirmware(String str, String str2);

    boolean updateFirmwareRm(String str, String str2);

    boolean writeDataToEpc(String str, int i, int i2, String str2);

    boolean writeGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6, String str3);

    boolean writeTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6, String str3);

    boolean writeTag6B(int i, String str, String str2);

    boolean writeTagGB(String str, int i, int i2, int i3, String str2, int i4, int i5, String str3);

    boolean writeTagGJB(String str, int i, int i2, int i3, String str2, int i4, int i5, String str3);
}
