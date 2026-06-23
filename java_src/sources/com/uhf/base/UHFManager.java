package com.uhf.base;

import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Log;
import com.cyd.serialport.SerialPortControl;
import com.uhf.bean.DeviceInfo;
import gx.rfidlib.GXLib;
import java.io.BufferedWriter;
import java.io.FileWriter;
import java.io.IOException;
import realid.rfidlib.CommonUtil;
import realid.rfidlib.EmshConstant;
import realid.rfidlib.MyLib;
import rm.rfidlib.RMLib;
import slr.rfidlib.SLRLib;

/* JADX INFO: loaded from: classes.dex */
public abstract class UHFManager implements UHFFunction {
    public static final String TAG = "UHFSDK";
    public static Context con;
    private static UHFManager manager;
    private static UHFModuleType type;
    protected DeviceInfo mKeyInfo;
    private final String A25_Device = "A25V200";
    private final String A28_Device = "A28V200";
    private final String A20_Device = "A20V200";
    private final String M102_Device = "M102";
    private final String H102_Device = "H102";
    private final String M107_Device = "M107";
    private final String L107_Device = "L107";
    private final String M116_Device = "M116";
    private final String V4G95_Device = "KBA2KV100";
    private final String X118_Device = "X118";
    private final String M118_Device = "M118";
    public final String X108_Device = "X108";
    private final String VR2_70Device = "70VR2V100";
    private final String NX2_A5V1Device = "KB3A5V100";
    private final String YF_70Device = "YFA7V100";
    public final String A5_Device = "A5VR2V100";
    public final String V4G_95Device = "KBA2KV100";
    private final String V5_95VDevice = "KB172V100";
    private final String W4G_95Device = "95VR2V100";
    private final String M118_S_Device = "iData_T2";
    private final String M118_5_Device = "T2U-5";
    private final String M118_G_Device = "T2G-5";
    private final String M128_Device = "P1-2";
    private final String T2U_3 = "T2U";
    private final String T2X_3 = "T2X";
    private final String T1U = "TU-1";
    private final String T1U_Device = "T1U-1";
    private boolean ifJ06 = false;

    public void isHighUHFBaud(boolean z) {
    }

    public UHFManager() {
        initInfo();
    }

    public static UHFModuleType getType() {
        return type;
    }

    public static synchronized void clearConfigInfo() {
        type = null;
        manager = null;
    }

    public static synchronized UHFManager getUHFImplSigleInstance(UHFModuleType uHFModuleType) {
        try {
            if (uHFModuleType == null) {
                throw new RuntimeException("UHFModuleType can't not be null");
            }
            if (manager == null) {
                synchronized (UHFManager.class) {
                    type = uHFModuleType;
                    Log.e(TAG, " getUHFImplSigleInstance type =  " + uHFModuleType);
                    int i = AnonymousClass1.$SwitchMap$com$uhf$base$UHFModuleType[uHFModuleType.ordinal()];
                    if (i == 1) {
                        manager = new MyLib();
                    } else if (i == 2) {
                        manager = new SLRLib();
                    } else if (i == 3) {
                        manager = new RMLib();
                    } else if (i == 4) {
                        manager = new GXLib();
                    } else {
                        throw new RuntimeException("UnKnown UHFModuleType instance ,please use the correct object");
                    }
                }
            } else if (uHFModuleType != type) {
                throw new RuntimeException("Please use the 'clearConfigInfo' function to clear the current instance first");
            }
        } catch (Throwable th) {
            throw th;
        }
        return manager;
    }

    /* JADX INFO: renamed from: com.uhf.base.UHFManager$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$uhf$base$UHFModuleType;

        static {
            int[] iArr = new int[UHFModuleType.values().length];
            $SwitchMap$com$uhf$base$UHFModuleType = iArr;
            try {
                iArr[UHFModuleType.UM_MODULE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$uhf$base$UHFModuleType[UHFModuleType.SLR_MODULE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$uhf$base$UHFModuleType[UHFModuleType.RM_MODULE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$uhf$base$UHFModuleType[UHFModuleType.GX_MODULE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    public static synchronized UHFManager getUHFImplSigleInstance(UHFModuleType uHFModuleType, Context context) {
        try {
            if (uHFModuleType == null) {
                throw new RuntimeException("UHFModuleType can't not be null");
            }
            if (manager == null) {
                synchronized (UHFManager.class) {
                    type = uHFModuleType;
                    int i = AnonymousClass1.$SwitchMap$com$uhf$base$UHFModuleType[uHFModuleType.ordinal()];
                    if (i == 1) {
                        manager = new MyLib(context);
                    } else if (i == 2) {
                        manager = new SLRLib(context);
                    } else if (i == 3) {
                        manager = new RMLib(context);
                    } else if (i == 4) {
                        manager = new GXLib(context);
                    } else {
                        throw new RuntimeException("UnKnown UHFModuleType instance ,please use the correct object");
                    }
                }
            } else if (uHFModuleType != type) {
                throw new RuntimeException("Please use the 'clearConfigInfo' function to clear the current instance first");
            }
        } catch (Throwable th) {
            throw th;
        }
        return manager;
    }

    protected void initInfo() {
        DeviceInfo deviceInfo = DeviceInfo.getInstance();
        this.mKeyInfo = deviceInfo;
        if (TextUtils.isEmpty(deviceInfo.getDeviceCode())) {
            if (Build.VERSION.SDK_INT < 28) {
                this.mKeyInfo.setDeviceCode(CommonUtil.getSystemProp("persist.idata.device.code"));
            } else {
                String systemProp = CommonUtil.getSystemProp("ro.idata.product.hardware");
                if (TextUtils.isEmpty(systemProp)) {
                    systemProp = "TU-1";
                }
                this.mKeyInfo.setDeviceCode(systemProp);
            }
        }
        try {
            initKeyInfo(this.mKeyInfo.getDeviceCode());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public boolean ifJ06() {
        return this.ifJ06;
    }

    public DeviceInfo getDeviceInfo() {
        return this.mKeyInfo;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    protected void initKeyInfo(String str) throws Exception {
        if (TextUtils.isEmpty(str)) {
            throw new Exception("DeviceCode is null ");
        }
        Log.e(TAG, "deviceCode = " + str);
        byte b2 = -1;
        switch (str.hashCode()) {
            case -963404709:
                if (str.equals("A20V200")) {
                    b2 = 4;
                }
                break;
            case -958787104:
                if (str.equals("A25V200")) {
                    b2 = 2;
                }
                break;
            case -956016541:
                if (str.equals("A28V200")) {
                    b2 = 3;
                }
                break;
            case -653739723:
                if (str.equals("95VR2V100")) {
                    b2 = 0;
                }
                break;
            case 82359:
                if (str.equals("T2U")) {
                    b2 = 17;
                }
                break;
            case 82362:
                if (str.equals("T2X")) {
                    b2 = 18;
                }
                break;
            case 2193579:
                if (str.equals("H102")) {
                    b2 = 20;
                }
                break;
            case 2312748:
                if (str.equals("L107")) {
                    b2 = 6;
                }
                break;
            case 2342534:
                if (str.equals("M102")) {
                    b2 = 19;
                }
                break;
            case 2342539:
                if (str.equals("M107")) {
                    b2 = 5;
                }
                break;
            case 2342569:
                if (str.equals("M116")) {
                    b2 = 8;
                }
                break;
            case 2342571:
                if (str.equals("M118")) {
                    b2 = 10;
                }
                break;
            case 2431814:
                if (str.equals("P1-2")) {
                    b2 = 14;
                }
                break;
            case 2585573:
                if (str.equals("TU-1")) {
                    b2 = 15;
                }
                break;
            case 2670241:
                if (str.equals("X108")) {
                    b2 = 7;
                }
                break;
            case 2670272:
                if (str.equals("X118")) {
                    b2 = 9;
                }
                break;
            case 2763262:
                if (str.equals("KBA2KV100")) {
                    b2 = 1;
                }
                break;
            case 79118652:
                if (str.equals("T1U-1")) {
                    b2 = 16;
                }
                break;
            case 79134993:
                if (str.equals("T2G-5")) {
                    b2 = 13;
                }
                break;
            case 79148447:
                if (str.equals("T2U-5")) {
                    b2 = 12;
                }
                break;
            case 1419339370:
                if (str.equals("iData_T2")) {
                    b2 = 11;
                }
                break;
        }
        String str2 = CommonUtil.TTYMT2;
        switch (b2) {
            case 0:
                this.mKeyInfo.setPowerOnCMD(new byte[]{19, 7});
                this.mKeyInfo.setPowerOffCMD(new byte[]{20});
                this.mKeyInfo.setPowerManagerName(CommonUtil.SACNDEV);
                this.mKeyInfo.setSerialPortName(CommonUtil.TTYMT2);
                return;
            case 1:
                this.mKeyInfo.setPowerOnCMD(new byte[]{3, 21});
                this.mKeyInfo.setPowerOffCMD(new byte[]{4, 22});
                this.mKeyInfo.setPowerManagerName(CommonUtil.SACNDEV);
                this.mKeyInfo.setSerialPortName(CommonUtil.TTYMT2);
                return;
            case 2:
            case 3:
            case 4:
                this.ifJ06 = true;
                this.mKeyInfo.setPowerOnCMD(new byte[]{34, 36});
                this.mKeyInfo.setPowerOffCMD(new byte[]{37, 35});
                this.mKeyInfo.setPowerManagerName(CommonUtil.SACNDEV);
                this.mKeyInfo.setSerialPortName(CommonUtil.TTYMT0);
                return;
            case 5:
            case 6:
            case 7:
            case 8:
                this.mKeyInfo.setPowerOnCMD(new byte[]{5});
                this.mKeyInfo.setPowerOffCMD(new byte[]{6});
                this.mKeyInfo.setPowerManagerName(CommonUtil.IDATA_UHF);
                this.mKeyInfo.setSerialPortName(str.equals("M116") ? "/dev/ttyS1" : "/dev/ttyS0");
                return;
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
                this.mKeyInfo.setPowerOnCMD(new byte[]{1});
                this.mKeyInfo.setPowerOffCMD(new byte[]{0});
                this.mKeyInfo.setPowerManagerName(CommonUtil.IDATA_UHF_NEW);
                this.mKeyInfo.setSerialPortName("/dev/ttyS1");
                return;
            case 14:
                this.mKeyInfo.setPowerOnCMD(new byte[]{1});
                this.mKeyInfo.setPowerOffCMD(new byte[]{0});
                this.mKeyInfo.setPowerManagerName(CommonUtil.IDATA_UHF_M128);
                this.mKeyInfo.setSerialPortName("/dev/ttyS0");
                this.mKeyInfo.setIsM128Device(true);
                return;
            case 15:
            case 16:
                this.mKeyInfo.setPowerManagerName(CommonUtil.IDATA_UHF_T1U);
                this.mKeyInfo.setSerialPortName("/dev/ttyS1");
                this.mKeyInfo.setIsT1UDevice(true);
                return;
            case 17:
            case 18:
                this.mKeyInfo.setPowerOnCMD(new byte[]{1});
                this.mKeyInfo.setPowerOffCMD(new byte[]{0});
                this.mKeyInfo.setPowerManagerName(CommonUtil.IDATA_UHF_NEW);
                this.mKeyInfo.setSerialPortName(CommonUtil.TTYSPRD0);
                return;
            default:
                this.mKeyInfo.setIfHaveTrigger(true);
                DeviceInfo deviceInfo = this.mKeyInfo;
                if (str.equals("M102") || str.equals("H102")) {
                    str2 = "/dev/ttyS1";
                }
                deviceInfo.setSerialPortName(str2);
                return;
        }
    }

    public void changeConfig(boolean z) {
        String deviceCode = this.mKeyInfo.getDeviceCode();
        if (TextUtils.isEmpty(deviceCode) || !deviceCode.equals("M102")) {
            return;
        }
        String strReplaceBlank = CommonUtil.replaceBlank(CommonUtil.getSystemProp("persist.idata.camtype"));
        if (TextUtils.isEmpty(strReplaceBlank)) {
            strReplaceBlank = CommonUtil.replaceBlank(CommonUtil.getSystemProp("ro.idata.camtype"));
        }
        boolean z2 = true;
        if (!TextUtils.isEmpty(strReplaceBlank) && Integer.parseInt(strReplaceBlank) >= 1 && Integer.parseInt(strReplaceBlank) <= 9) {
            z2 = false;
        }
        Log.e(TAG, " UHFManager changeConfig   camType = " + strReplaceBlank);
        Log.e(TAG, " UHFManager changeConfig   isHardwareDecode = " + z2);
        CommonUtil.switchIScan(con, z ^ true);
        String systemProp = CommonUtil.getSystemProp("persist.idata.device.code");
        Log.e(TAG, " UHFManager changeConfig   name = " + systemProp);
        if (systemProp.equals("50S-V01-R01")) {
            CommonUtil.changKeyCodeMapping(con, z);
        }
    }

    public boolean powerOn() {
        boolean zIsIfHaveTrigger = this.mKeyInfo.isIfHaveTrigger();
        if (TextUtils.isEmpty(this.mKeyInfo.getDeviceCode())) {
            return false;
        }
        if (zIsIfHaveTrigger) {
            Log.d(TAG, "powerOn: sendEMSHBroadcast true");
            enableUartComm_UHF(true);
            setPowerState_UHF(true);
        } else {
            if (this.mKeyInfo.isM128Device()) {
                setDriveNodeValue(this.mKeyInfo.getPowerManagerName(), "1");
                return true;
            }
            if (this.mKeyInfo.isT1UDevice()) {
                setDriveNodeValue(this.mKeyInfo.getPowerManagerName(), "1");
                setDriveNodeValue("proc/driver/uhf_uart_enable", "1");
                return true;
            }
            byte[] powerOnCMD = this.mKeyInfo.getPowerOnCMD();
            int length = powerOnCMD.length;
            int i = 0;
            while (i < length) {
                byte b2 = powerOnCMD[i];
                boolean zIoControl = SerialPortControl.ioControl(this.mKeyInfo.getPowerManagerName(), b2);
                Log.e(TAG, "powerOn: ioVla = " + ((int) b2) + " flag = " + zIoControl);
                if (!zIoControl) {
                    return false;
                }
                i++;
                zIsIfHaveTrigger = zIoControl;
            }
        }
        return zIsIfHaveTrigger;
    }

    public boolean powerOff() {
        if (TextUtils.isEmpty(this.mKeyInfo.getDeviceCode())) {
            return false;
        }
        if (this.mKeyInfo.isIfHaveTrigger()) {
            Log.d(TAG, "powerOff: sendEMSHBroadcast false");
            enableUartComm_UHF(false);
            setPowerState_UHF(false);
        } else {
            if (this.mKeyInfo.isM128Device()) {
                setDriveNodeValue(this.mKeyInfo.getPowerManagerName(), "0");
                return true;
            }
            if (this.mKeyInfo.isT1UDevice()) {
                setDriveNodeValue(this.mKeyInfo.getPowerManagerName(), "0");
                setDriveNodeValue("proc/driver/uhf_uart_enable", "0");
                return true;
            }
            for (byte b2 : this.mKeyInfo.getPowerOffCMD()) {
                if (!SerialPortControl.ioControl(this.mKeyInfo.getPowerManagerName(), b2)) {
                    return false;
                }
            }
            SystemClock.sleep(100L);
        }
        return true;
    }

    protected void enableUartComm_UHF(boolean z) {
        Intent intent = new Intent(EmshConstant.Action.INTENT_EMSH_REQUEST);
        intent.putExtra(EmshConstant.IntentExtra.EXTRA_COMMAND, EmshConstant.Command.CMD_REQUEST_ENABLE_UHF_COMM);
        intent.putExtra(EmshConstant.IntentExtra.EXTRA_PARAM_1, z ? 1 : 0);
        con.sendBroadcast(intent);
    }

    protected void setPowerState_UHF(boolean z) {
        Intent intent = new Intent(EmshConstant.Action.INTENT_EMSH_REQUEST);
        intent.putExtra(EmshConstant.IntentExtra.EXTRA_COMMAND, EmshConstant.Command.CMD_REQUEST_SET_POWER_MODE);
        intent.putExtra(EmshConstant.IntentExtra.EXTRA_PARAM_1, z ? 2 : 0);
        con.sendBroadcast(intent);
    }

    public boolean openFan() {
        if (!this.mKeyInfo.getDeviceCode().equals("M118") && !this.mKeyInfo.getDeviceCode().equals("X118") && !this.mKeyInfo.getDeviceCode().equals("iData_T2") && !this.mKeyInfo.getDeviceCode().equals("T2U-5")) {
            return false;
        }
        byte[] bArr = {6};
        for (int i = 0; i < 1; i++) {
            byte b2 = bArr[i];
            boolean zIoControl = SerialPortControl.ioControl(this.mKeyInfo.getPowerManagerName(), b2);
            Log.e(TAG, "openFan: ioVla = " + ((int) b2) + " flag = " + zIoControl);
            if (!zIoControl) {
                return false;
            }
        }
        return true;
    }

    public boolean closeFan() {
        if (!this.mKeyInfo.getDeviceCode().equals("M118") && !this.mKeyInfo.getDeviceCode().equals("X118") && !this.mKeyInfo.getDeviceCode().equals("iData_T2") && !this.mKeyInfo.getDeviceCode().equals("T2U-5")) {
            return false;
        }
        byte[] bArr = {5};
        for (int i = 0; i < 1; i++) {
            byte b2 = bArr[i];
            boolean zIoControl = SerialPortControl.ioControl(this.mKeyInfo.getPowerManagerName(), b2);
            Log.e(TAG, "closeFan: ioVla = " + ((int) b2) + " flag = " + zIoControl);
            if (!zIoControl) {
                return false;
            }
        }
        return true;
    }

    public boolean setBoost(int i) {
        boolean zWriteFile = SerialPortControl.writeFile(CommonUtil.IDATA_UHF_BOOST, i);
        Log.e(TAG, "setBoost: " + zWriteFile);
        return zWriteFile;
    }

    private void setDriveNodeValue(String str, String str2) {
        try {
            BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(str));
            bufferedWriter.write(str2);
            bufferedWriter.close();
        } catch (IOException e) {
            Log.e(TAG, "write drive node error. ", e);
        }
    }
}
