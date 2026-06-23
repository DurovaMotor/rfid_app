package realid.rfidlib;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import cn.com.example.rfid.driver.Driver;
import cn.com.example.rfid.driver.RfidDriver;
import com.uhf.base.UHFManager;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class MyLib extends UHFManager {
    public final int RESERVED = 0;
    public final int EPC = 1;
    public final int TID = 2;
    public final int USR = 3;
    private Driver driver = new RfidDriver();
    private Map<String, Integer> dataMap = new HashMap();
    private Map<String, String> epcTimeMap = new HashMap();
    private Map<String, String> tidTimeMap = new HashMap();
    private boolean ifRemoveDuplicates = false;
    private String ifFasTidMode = "0";
    private boolean ifSFXBGCustomization = false;

    @Override // com.uhf.base.UHFFunction
    public boolean checkLockTag6B(int i, String str) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean filterSetGB(int i, String str) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public int getGen2Decode() {
        return 0;
    }

    @Override // com.uhf.base.UHFFunction
    public int getGen2Target() {
        return 0;
    }

    @Override // com.uhf.base.UHFFunction
    public int getGroupReadMode() {
        return 0;
    }

    @Override // com.uhf.base.UHFFunction
    public String getLibVer() {
        return BuildConfig.VERSION_NAME;
    }

    @Override // com.uhf.base.UHFFunction
    public int getLossPower(int i) {
        return 0;
    }

    @Override // com.uhf.base.UHFFunction
    public int[] getPowerCompensationr() {
        return new int[0];
    }

    @Override // com.uhf.base.UHFFunction
    public int getRFIDProtocolStandard() {
        return 0;
    }

    @Override // com.uhf.base.UHFFunction
    public String getUHFModuleType() {
        return null;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean inventoryISO6BAnd6CTag(boolean z, int i, int i2) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean killGBTag(String str, int i, int i2, int i3, String str2) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean killTagGB(String str, int i, int i2, int i3, String str2) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean killTagGJB(String str, int i, int i2, int i3, String str2) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean lockGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean lockTag6B(int i, String str) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean lockTagGB(String str, int i, int i2, int i3, String str2, int i4, int i5) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean lockTagGJB(String str, int i, int i2, int i3, String str2, int i4, int i5) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean powerTransmitted(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public String readGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6) {
        return null;
    }

    @Override // com.uhf.base.UHFFunction
    public String readTag6B(int i, int i2, int i3, String str) {
        return null;
    }

    @Override // com.uhf.base.UHFFunction
    public String readTagGB(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6) {
        return null;
    }

    @Override // com.uhf.base.UHFFunction
    public String readTagGJB(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6) {
        return null;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setBaud(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setCustomParameter(int i, int i2, int i3, int i4, int i5, int i6) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setGen2Decode(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setGen2Target(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setGroupReadMode(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setPowerCompensationr(int i, int i2, int i3, int i4, int i5, int i6) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setQuickModeParams(int i, int i2, int i3, int i4, int i5) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setRFIDProtocolStandard(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setRestartTime(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setWriteMode(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean slrInventoryModeSet(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public int slrInventoryModelGet() {
        return -1;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean unlockGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean updateFirmwareRm(String str, String str2) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean writeGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6, String str3) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean writeTag6B(int i, String str, String str2) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean writeTagGB(String str, int i, int i2, int i3, String str2, int i4, int i5, String str3) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean writeTagGJB(String str, int i, int i2, int i3, String str2, int i4, int i5, String str3) {
        return false;
    }

    public MyLib(Context context) {
        UHFManager.con = context.getApplicationContext();
    }

    public MyLib() {
    }

    @Override // com.uhf.base.UHFManager
    public boolean powerOn() {
        boolean zPowerOn = super.powerOn();
        boolean zOpenSerialPort = openSerialPort(this.mKeyInfo.getSerialPortName(), 115200);
        this.dataMap.clear();
        this.epcTimeMap.clear();
        this.tidTimeMap.clear();
        this.ifFasTidMode = "0";
        this.ifRemoveDuplicates = false;
        Log.d(UHFManager.TAG, "init = " + zOpenSerialPort + " flag = " + zPowerOn + " portName = " + this.mKeyInfo.getSerialPortName());
        return zPowerOn && zOpenSerialPort;
    }

    @Override // com.uhf.base.UHFManager
    public boolean powerOff() {
        this.dataMap.clear();
        this.epcTimeMap.clear();
        this.tidTimeMap.clear();
        return super.powerOff();
    }

    private boolean openSerialPort(String str, int i) {
        return 1000 == this.driver.initRFID(str, i);
    }

    private boolean free() {
        return this.driver.Close_Com() == 0;
    }

    @Override // com.uhf.base.UHFFunction
    public int powerGet() {
        String strGetTxPower = this.driver.GetTxPower();
        if (strGetTxPower == null || TextUtils.isEmpty(strGetTxPower)) {
            Log.d(UHFManager.TAG, "powerGet: null");
            return -1;
        }
        if ("-1000".equals(strGetTxPower) || "-1020".equals(strGetTxPower)) {
            Log.d(UHFManager.TAG, "powerGet: " + strGetTxPower);
            return -1;
        }
        return Integer.valueOf(strGetTxPower.split(":")[1].split(",")[0]).intValue();
    }

    @Override // com.uhf.base.UHFFunction
    public boolean powerSet(int i) {
        return this.driver.SetTxPower(i, i, 1, 1) == 1;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean frequencyModeSet(int i) {
        if (i == 0) {
            i = 1;
        } else if (i == 1) {
            i = 2;
        } else if (i == 2) {
            i = 4;
        } else if (i == 3) {
            i = 8;
        } else if (i == 4) {
            i = 22;
        } else if (i == 5) {
            i = 255;
        }
        return this.driver.SetRegion(i) == 1;
    }

    @Override // com.uhf.base.UHFFunction
    public int frequencyModeGet() {
        String strGetFreqTable = this.driver.GetFreqTable();
        int iIntValue = Integer.valueOf(strGetFreqTable.substring(strGetFreqTable.indexOf("}") + 1)).intValue();
        return iIntValue == 3 ? iIntValue + 1 : frequencyModeGetNotFixedFreq();
    }

    @Override // com.uhf.base.UHFFunction
    public int frequencyModeGetNotFixedFreq() {
        String region = this.driver.getRegion();
        if ("-1000".equals(region) || "-1020".equals(region) || region.length() < 4) {
            return -1;
        }
        int i = Integer.parseInt(region.substring(2, 4), 16);
        if (i == 1) {
            return 0;
        }
        if (i == 2) {
            return 1;
        }
        if (i == 4) {
            return 2;
        }
        if (i != 8) {
            return i != 255 ? -1 : 5;
        }
        return 3;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean startInventoryTag() {
        return 1020 == this.driver.readMore(0);
    }

    @Override // com.uhf.base.UHFFunction
    public boolean stopInventory() {
        this.driver.stopRead();
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public String[] readTagFromBuffer() {
        String strGetBufData = this.driver.GetBufData();
        if (TextUtils.isEmpty(strGetBufData) || strGetBufData.equals("-1000") || strGetBufData.startsWith("Temp:")) {
            return null;
        }
        String[] strArr = new String[5];
        String strSubstring = strGetBufData.substring(4);
        int i = (Integer.parseInt(strGetBufData.substring(0, 2), 16) / 8) * 4;
        if (i > strSubstring.length() - 6) {
            return null;
        }
        strArr[0] = strSubstring.substring(i, strSubstring.length() - 6);
        strArr[1] = strSubstring.substring(0, i);
        Log.d(UHFManager.TAG, "buf.len = " + strGetBufData.length() + " epc = " + strArr[1] + " text =" + strSubstring + "");
        strArr[2] = strSubstring.substring(strSubstring.length() + (-6), strSubstring.length() - 2);
        if (this.ifSFXBGCustomization) {
            if (TextUtils.isEmpty(strArr[0])) {
                String str = this.epcTimeMap.get(strArr[1]);
                if (str == null) {
                    String str2 = new SimpleDateFormat("yyyyMMddHHmmSS").format(new Date());
                    this.epcTimeMap.put(strArr[1], str2);
                    strArr[3] = str2;
                } else {
                    strArr[3] = str;
                }
            } else {
                String str3 = this.tidTimeMap.get(strArr[0]);
                if (str3 == null) {
                    String str4 = new SimpleDateFormat("yyyyMMddHHmmSS").format(new Date());
                    this.tidTimeMap.put(strArr[0], str4);
                    strArr[3] = str4;
                } else {
                    strArr[3] = str3;
                }
            }
            strArr[4] = this.ifFasTidMode;
            if (this.ifRemoveDuplicates && !TextUtils.isEmpty(strArr[0])) {
                if (this.dataMap.get(strArr[0]) != null) {
                    return null;
                }
                this.dataMap.put(strArr[0], 1);
            }
        }
        return strArr;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean filterSet(int i, int i2, int i3, String str, int i4) {
        return 1 == this.driver.Set_Filter_Data(i, i2, i3, str, i4);
    }

    @Override // com.uhf.base.UHFFunction
    public boolean lockMen(String str, int i, int i2, int i3, String str2, int i4, int i5) {
        return this.driver.Lock_Tag_Data(str, i, i2, i3, str2, i4, i5) == 0;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean unlockMen(String str, int i, int i2, int i3, String str2, int i4, int i5) {
        return this.driver.unLock_Tag_Data(str, i, i2, i3, str2, i4, i5) == 0;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean writeDataToEpc(String str, int i, int i2, String str2) {
        return this.driver.Write_Data_Tag(str, 0, 0, 0, "", 1, i, i2, str2) == 0;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean writeTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6, String str3) {
        return this.driver.Write_Data_Tag(str, i, i2, i3, str2, i4, i5, i6, str3) == 0;
    }

    @Override // com.uhf.base.UHFFunction
    public String readTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6) {
        return this.driver.Read_Data_Tag(str, i, i2, i3, str2, i4, i5, i6);
    }

    @Override // com.uhf.base.UHFFunction
    public boolean killTag(String str, int i, int i2, int i3, String str2) {
        return this.driver.Kill_Tag(str, i, i2, i3, str2) == 0;
    }

    @Override // com.uhf.base.UHFFunction
    public String hardwareVerGet() {
        String uM7hwOnce = this.driver.readUM7hwOnce();
        return ("-1000".equals(uM7hwOnce) || "-1020".equals(uM7hwOnce)) ? "" : getDesignatedDecimalData(uM7hwOnce);
    }

    @Override // com.uhf.base.UHFFunction
    public String firmwareVerGet() {
        String uM7fwOnce = this.driver.readUM7fwOnce();
        return ("-1000".equals(uM7fwOnce) || "-1020".equals(uM7fwOnce)) ? "" : getDesignatedDecimalData(uM7fwOnce);
    }

    private String getDesignatedDecimalData(String str) {
        StringBuilder sb;
        String str2;
        StringBuilder sb2 = new StringBuilder();
        int i = 0;
        int i2 = 0;
        while (i < 3) {
            int i3 = i2 + 2;
            int i4 = Integer.parseInt(str.substring(i2, i3), 16);
            if (i < 2) {
                sb = new StringBuilder();
                sb.append(i4);
                str2 = ".";
            } else {
                sb = new StringBuilder();
                sb.append(i4);
                str2 = "";
            }
            sb.append(str2);
            sb2.append(sb.toString());
            i++;
            i2 = i3;
        }
        return sb2.toString();
    }

    @Override // com.uhf.base.UHFFunction
    public boolean updateFirmware(String str, String str2) {
        return this.driver.Down_LoadFw(str, str2) == 1;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean readTagModeSet(int i, int i2, int i3, int i4) {
        return this.driver.Read_Tag_Mode_Set(i, i2, i3, i4);
    }

    @Override // com.uhf.base.UHFFunction
    public int readTagModeGet() {
        return Integer.valueOf(this.driver.Read_Tag_Mode_Get()).intValue();
    }

    @Override // com.uhf.base.UHFFunction
    public boolean sessionModeSet(int i) {
        if (i >= 0 && i <= 3) {
            int[] iArr = new int[10];
            String strGetGen2Para = this.driver.GetGen2Para();
            if (!strGetGen2Para.equals("-1000") && !strGetGen2Para.equals("-1020")) {
                int i2 = 0;
                while (i2 < 8) {
                    int i3 = i2 + 1;
                    iArr[i2] = Integer.parseInt(strGetGen2Para.substring(i2 * 2, i3 * 2), 16);
                    i2 = i3;
                }
                iArr[3] = iArr[3] & 207;
                iArr[3] = iArr[3] + (i << 4);
                int iSetGen2Para = this.driver.SetGen2Para(1, iArr);
                if (-1000 != iSetGen2Para && iSetGen2Para != 0) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public int sessionModeGet() {
        String strGetGen2Para = this.driver.GetGen2Para();
        if (strGetGen2Para.equals("-1000") || strGetGen2Para.equals("-1020")) {
            return -1;
        }
        return Integer.parseInt(strGetGen2Para.substring(6, 7), 16) & 3;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean inventoryModelSet(int i, boolean z) {
        return this.driver.Inventory_Model_Set(i, z);
    }

    @Override // com.uhf.base.UHFFunction
    public int inventoryModelGet() {
        int iInventory_Model_Get = this.driver.Inventory_Model_Get();
        if (iInventory_Model_Get == -1000 || iInventory_Model_Get == -1020) {
            return -1;
        }
        return iInventory_Model_Get;
    }

    public boolean write1KData(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6, String str3) {
        return this.driver.Write_Data_Tag(str, i, i2, i3, str2, i4, i5, i6, str3) == 0;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean inventoryWaitTime_Set(int i, int i2, boolean z) {
        return this.driver.ScanWaitTime_Set(i, i2, z);
    }

    @Override // com.uhf.base.UHFFunction
    public int[] inventoryWaitTime_Get() {
        String strScanWaitTime_Get = this.driver.ScanWaitTime_Get();
        if (strScanWaitTime_Get == null || "-1000".equals(strScanWaitTime_Get) || "-1020".equals(strScanWaitTime_Get)) {
            return null;
        }
        String strSubstring = strScanWaitTime_Get.substring(2);
        return new int[]{(Integer.parseInt(strSubstring.substring(0, 2), 16) * 256) + Integer.parseInt(strSubstring.substring(2, 4), 16), (Integer.parseInt(strSubstring.substring(4, 6), 16) * 256) + Integer.parseInt(strSubstring.substring(6, 8), 16)};
    }

    @Override // com.uhf.base.UHFFunction
    public int frequenceRange_Set(int i, int i2, int[] iArr, int i3) {
        return this.driver.SetFreqTable(i, i2, iArr);
    }

    @Override // com.uhf.base.UHFFunction
    public int[] frequenceRange_Get() {
        String strGetFreqTable = this.driver.GetFreqTable();
        if (TextUtils.isEmpty(strGetFreqTable)) {
            return null;
        }
        int iIndexOf = strGetFreqTable.indexOf("=");
        int iIndexOf2 = strGetFreqTable.indexOf("}");
        String strSubstring = strGetFreqTable.substring(iIndexOf2 + 1);
        if (strGetFreqTable.substring(iIndexOf + 1, iIndexOf2 - 1).equals("0")) {
            return null;
        }
        String[] strArrSplit = strSubstring.split(",");
        int[] iArr = new int[strArrSplit.length];
        for (int i = 0; i < strArrSplit.length; i++) {
            iArr[i] = Integer.valueOf(strArrSplit[i]).intValue();
        }
        return iArr;
    }

    @Override // com.uhf.base.UHFFunction
    public String getModuleTemp() {
        float fGet_Temp = this.driver.Get_Temp();
        if (fGet_Temp == -1000.0f || fGet_Temp == -1020.0f) {
            return null;
        }
        return String.valueOf(fGet_Temp);
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setFasTidMode(int i) {
        this.ifFasTidMode = String.valueOf(i);
        return this.driver.SetFastIDStatus(i) == 1;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setTidRepetition(boolean z) {
        this.ifRemoveDuplicates = z;
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setReadWritePower(int i, int i2) {
        return this.driver.SetTxPower(i, i2, 1, 1) == 1;
    }

    @Override // com.uhf.base.UHFFunction
    public int[] getReadWritePower() {
        int[] iArr = new int[2];
        String strGetTxPower = this.driver.GetTxPower();
        if (strGetTxPower == null || TextUtils.isEmpty(strGetTxPower)) {
            Log.d(UHFManager.TAG, "getReadWritePower: null");
            return null;
        }
        if ("-1000".equals(strGetTxPower) || "-1020".equals(strGetTxPower)) {
            Log.d(UHFManager.TAG, "getReadWritePower: " + strGetTxPower);
            return null;
        }
        if (!strGetTxPower.contains(":") || !strGetTxPower.contains(",")) {
            Log.d(UHFManager.TAG, "getReadWritePower: result data does not match the communication protocol");
            return null;
        }
        String[] strArrSplit = strGetTxPower.split(":")[1].split(",");
        iArr[0] = Integer.parseInt(strArrSplit[0]);
        iArr[1] = Integer.parseInt(strArrSplit[1].substring(0, strArrSplit[1].indexOf("}")));
        return iArr;
    }
}
