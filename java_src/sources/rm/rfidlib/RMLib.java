package rm.rfidlib;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.PowerManager;
import android.os.SystemClock;
import android.rmapi.RmMoudleApi;
import android.rmapi.listener.CallbackListener;
import android.rmapi.listener.RFID_Callbacklistener;
import android.rmapi.listener.Read_Callbacklistener;
import android.util.Log;
import com.uhf.base.UHFFunction;
import com.uhf.base.UHFManager;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: loaded from: classes.dex */
public class RMLib extends UHFManager implements UHFFunction {
    private ArrayList<String> Alstr;
    private String[] Buffer;
    private int CmdType;
    public final int EPC;
    private int GetfrequencyMode;
    private boolean Lock;
    public final int RESERVED;
    private String ReadBuf;
    private boolean SetfrequencyMode;
    public final int TID;
    private int Type;
    public final int USR;
    CallbackListener callbackListener;
    private int electricQuantityFlag;
    private boolean filter;
    private String firmwareVer;
    private int[] getFrequenceRange;
    private int[] getInventoryWaitTime;
    private int getPower;
    private int[] getPowercompensationr;
    private int getProtocolType;
    private String getTemp;
    private String hardwareVer;
    private boolean ifUpgrade;
    private int inventoryModel;
    private boolean kill;
    Lock lockobj;
    private int lossPower;
    public PowerCapacityBroadcastReceiver powerCapacity;
    private int protocolType;
    Read_Callbacklistener read_callbacklistener;
    RFID_Callbacklistener rfid_callbacklistener;
    private RmMoudleApi serialHelper;
    private int setFrequenceRange;
    private boolean setInventoryModel;
    private boolean setInventoryWaitTime;
    private boolean setPower;
    private boolean setPowercompensationr;
    private boolean setProtocolType;
    PowerManager.WakeLock wakeLock;
    private boolean write;
    private int writeType;

    @Override // com.uhf.base.UHFFunction
    public boolean checkLockTag6B(int i, String str) {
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
        return null;
    }

    @Override // com.uhf.base.UHFFunction
    public int[] getReadWritePower() {
        return new int[0];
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
    public boolean killTagGB(String str, int i, int i2, int i3, String str2) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean killTagGJB(String str, int i, int i2, int i3, String str2) {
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
    public boolean setFasTidMode(int i) {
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
    public boolean setQuickModeParams(int i, int i2, int i3, int i4, int i5) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setReadWritePower(int i, int i2) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setRestartTime(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setTidRepetition(boolean z) {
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
        return 0;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean unlockGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean updateFirmware(String str, String str2) {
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

    public RMLib(Context context) {
        this.RESERVED = 0;
        this.EPC = 1;
        this.TID = 2;
        this.USR = 3;
        this.serialHelper = new RmMoudleApi();
        this.CmdType = -1;
        this.protocolType = 0;
        this.lockobj = new ReentrantLock();
        this.writeType = -1;
        this.getPower = -1;
        this.setPower = false;
        this.SetfrequencyMode = false;
        this.GetfrequencyMode = -1;
        this.filter = false;
        this.Lock = false;
        this.write = false;
        this.kill = false;
        this.Type = -1;
        this.ifUpgrade = false;
        this.setFrequenceRange = 0;
        this.setInventoryWaitTime = false;
        this.getInventoryWaitTime = new int[2];
        this.setPowercompensationr = false;
        this.inventoryModel = -1;
        this.setInventoryModel = false;
        this.getProtocolType = -1;
        this.setProtocolType = false;
        this.callbackListener = new CallbackListener() { // from class: rm.rfidlib.RMLib.1
            @Override // android.rmapi.listener.CallbackListener
            public void callback(boolean z, String str) {
                switch (RMLib.this.CmdType) {
                    case 0:
                        if (str.contains("功率") && z) {
                            RMLib.this.getPower = Integer.parseInt(str.split(":")[1]);
                            break;
                        }
                        break;
                    case 1:
                        if (str.contains("设置天线")) {
                            RMLib.this.setPower = z;
                        }
                        break;
                    case 2:
                        if (str.contains("设置射频工作频率")) {
                            RMLib.this.SetfrequencyMode = z;
                        }
                        break;
                    case 3:
                        if (str.contains("地域索引") && z) {
                            if (str.contains("CHINA-2")) {
                                RMLib.this.GetfrequencyMode = 1;
                            }
                            if (str.contains("CHINA-1")) {
                                RMLib.this.GetfrequencyMode = 0;
                            }
                            if (str.contains("FCC")) {
                                RMLib.this.GetfrequencyMode = 3;
                            }
                            if (str.contains("ETSI")) {
                                RMLib.this.GetfrequencyMode = 2;
                            }
                            if (str.contains("自定义")) {
                                RMLib.this.GetfrequencyMode = 4;
                            }
                            break;
                        }
                        break;
                    case 4:
                        RMLib.this.filter = z;
                        break;
                    case 5:
                        if (str.contains("锁定解锁")) {
                            RMLib.this.Lock = z;
                            RMLib.this.writeType = 1;
                        }
                        break;
                    case 6:
                        if (str.contains("写入")) {
                            RMLib.this.write = z;
                            RMLib.this.writeType = 1;
                        }
                        break;
                    case 7:
                        if (str.contains("灭活")) {
                            RMLib.this.kill = z;
                            RMLib.this.writeType = 1;
                        }
                        break;
                    case 8:
                        if (!z) {
                            RMLib.this.hardwareVer = null;
                        } else if (!str.contains(",")) {
                            RMLib.this.hardwareVer = null;
                        } else {
                            String[] strArrSplit = str.split(",");
                            if (!strArrSplit[0].contains(":")) {
                                RMLib.this.hardwareVer = null;
                            } else {
                                RMLib.this.hardwareVer = strArrSplit[0].split(":")[1];
                            }
                        }
                        break;
                    case 9:
                        if (!z) {
                            RMLib.this.firmwareVer = null;
                        } else if (!str.contains(",")) {
                            RMLib.this.firmwareVer = null;
                        } else {
                            String[] strArrSplit2 = str.split(",");
                            if (!strArrSplit2[1].contains(":")) {
                                RMLib.this.firmwareVer = null;
                            } else {
                                RMLib.this.firmwareVer = strArrSplit2[1].split(":")[1];
                            }
                        }
                        break;
                    case 10:
                        if (str.contains("升级失败")) {
                            RMLib.this.ifUpgrade = false;
                            RMLib.this.Type = 1;
                        } else if (str.contains("升级成功")) {
                            RMLib.this.ifUpgrade = true;
                            RMLib.this.Type = 1;
                        }
                        break;
                    case 11:
                        if (!z) {
                            RMLib.this.getFrequenceRange = null;
                        } else if (!str.contains(",")) {
                            RMLib.this.getFrequenceRange = null;
                        } else {
                            String[] strArrSplit3 = str.split(",");
                            RMLib.this.getFrequenceRange = new int[strArrSplit3.length];
                            for (int i = 0; i < strArrSplit3.length; i++) {
                                RMLib.this.getFrequenceRange[i] = Integer.parseInt(strArrSplit3[i]);
                            }
                        }
                        break;
                    case 12:
                        if (z) {
                            RMLib.this.setFrequenceRange = 1;
                        } else {
                            RMLib.this.setFrequenceRange = 0;
                        }
                        break;
                    case 13:
                        if (str.contains("占空比")) {
                            RMLib.this.setInventoryWaitTime = z;
                        }
                        break;
                    case 14:
                        Log.d(UHFManager.TAG, "callback: " + str);
                        if (!z) {
                            RMLib.this.getInventoryWaitTime = null;
                        } else if (str.contains(",")) {
                            RMLib.this.getInventoryWaitTime = new int[2];
                            String[] strArrSplit4 = str.split(",");
                            RMLib.this.getInventoryWaitTime[0] = Integer.valueOf(strArrSplit4[0]).intValue();
                            RMLib.this.getInventoryWaitTime[1] = Integer.valueOf(strArrSplit4[1]).intValue();
                        } else {
                            RMLib.this.getInventoryWaitTime = null;
                        }
                        break;
                    case 15:
                        if (!z) {
                            RMLib.this.lossPower = 0;
                        } else {
                            RMLib.this.lossPower = Integer.valueOf(str).intValue();
                        }
                        break;
                    case 16:
                        if (!z) {
                            RMLib.this.getPowercompensationr = null;
                        } else if (str.contains(",")) {
                            RMLib.this.getPowercompensationr = new int[6];
                            String[] strArrSplit5 = str.split(",");
                            Log.d(UHFManager.TAG, "callback: " + Arrays.toString(strArrSplit5));
                            RMLib.this.getPowercompensationr[0] = Integer.valueOf(strArrSplit5[0]).intValue();
                            RMLib.this.getPowercompensationr[1] = Integer.valueOf(strArrSplit5[1]).intValue();
                            RMLib.this.getPowercompensationr[2] = Integer.valueOf(strArrSplit5[2]).intValue();
                            RMLib.this.getPowercompensationr[3] = Integer.valueOf(strArrSplit5[3]).intValue();
                            RMLib.this.getPowercompensationr[4] = Integer.valueOf(strArrSplit5[4]).intValue();
                            RMLib.this.getPowercompensationr[5] = Integer.valueOf(strArrSplit5[5]).intValue();
                        } else {
                            RMLib.this.getPowercompensationr = null;
                        }
                        break;
                    case 17:
                        RMLib.this.setPowercompensationr = z;
                        break;
                    case 18:
                        if (!z) {
                            RMLib.this.getTemp = null;
                        } else if (!str.contains("获取温度:")) {
                            RMLib.this.getTemp = null;
                        } else {
                            RMLib.this.getTemp = str.split(":")[1];
                        }
                        break;
                    case 19:
                        if (!z) {
                            RMLib.this.inventoryModel = -1;
                        } else if (!str.contains("盘点模式:")) {
                            RMLib.this.inventoryModel = -1;
                        } else {
                            RMLib.this.inventoryModel = Integer.parseInt(str.split(":")[1]);
                        }
                        break;
                    case 20:
                        RMLib.this.setInventoryModel = z;
                        break;
                    case 21:
                        if (z) {
                            RMLib.this.getProtocolType = Integer.parseInt(str);
                        }
                        break;
                    case 22:
                        RMLib.this.setProtocolType = z;
                        break;
                    case 23:
                        RMLib.this.setInventoryModel = z;
                        break;
                    case 24:
                        if (z) {
                            RMLib.this.inventoryModel = Integer.parseInt(str.split(",")[2]);
                        }
                        break;
                }
            }
        };
        this.read_callbacklistener = new Read_Callbacklistener() { // from class: rm.rfidlib.RMLib.2
            @Override // android.rmapi.listener.Read_Callbacklistener
            public void read_Callback(Boolean bool, String str) {
                if (bool.booleanValue()) {
                    RMLib.this.ReadBuf = str;
                    RMLib.this.writeType = 1;
                } else {
                    RMLib.this.ReadBuf = null;
                    RMLib.this.writeType = 1;
                }
            }
        };
        this.Alstr = new ArrayList<>();
        this.rfid_callbacklistener = new RFID_Callbacklistener() { // from class: rm.rfidlib.RMLib.3
            @Override // android.rmapi.listener.RFID_Callbacklistener
            public void rfid_Callback(boolean z, String str) {
                if (z && !str.contains("盘点结束")) {
                    RMLib.this.lockobj.lock();
                    RMLib.this.Alstr.add(str);
                    RMLib.this.lockobj.unlock();
                }
            }
        };
        this.electricQuantityFlag = 0;
        UHFManager.con = context.getApplicationContext();
    }

    public RMLib() {
        this.RESERVED = 0;
        this.EPC = 1;
        this.TID = 2;
        this.USR = 3;
        this.serialHelper = new RmMoudleApi();
        this.CmdType = -1;
        this.protocolType = 0;
        this.lockobj = new ReentrantLock();
        this.writeType = -1;
        this.getPower = -1;
        this.setPower = false;
        this.SetfrequencyMode = false;
        this.GetfrequencyMode = -1;
        this.filter = false;
        this.Lock = false;
        this.write = false;
        this.kill = false;
        this.Type = -1;
        this.ifUpgrade = false;
        this.setFrequenceRange = 0;
        this.setInventoryWaitTime = false;
        this.getInventoryWaitTime = new int[2];
        this.setPowercompensationr = false;
        this.inventoryModel = -1;
        this.setInventoryModel = false;
        this.getProtocolType = -1;
        this.setProtocolType = false;
        this.callbackListener = new CallbackListener() { // from class: rm.rfidlib.RMLib.1
            @Override // android.rmapi.listener.CallbackListener
            public void callback(boolean z, String str) {
                switch (RMLib.this.CmdType) {
                    case 0:
                        if (str.contains("功率") && z) {
                            RMLib.this.getPower = Integer.parseInt(str.split(":")[1]);
                            break;
                        }
                        break;
                    case 1:
                        if (str.contains("设置天线")) {
                            RMLib.this.setPower = z;
                        }
                        break;
                    case 2:
                        if (str.contains("设置射频工作频率")) {
                            RMLib.this.SetfrequencyMode = z;
                        }
                        break;
                    case 3:
                        if (str.contains("地域索引") && z) {
                            if (str.contains("CHINA-2")) {
                                RMLib.this.GetfrequencyMode = 1;
                            }
                            if (str.contains("CHINA-1")) {
                                RMLib.this.GetfrequencyMode = 0;
                            }
                            if (str.contains("FCC")) {
                                RMLib.this.GetfrequencyMode = 3;
                            }
                            if (str.contains("ETSI")) {
                                RMLib.this.GetfrequencyMode = 2;
                            }
                            if (str.contains("自定义")) {
                                RMLib.this.GetfrequencyMode = 4;
                            }
                            break;
                        }
                        break;
                    case 4:
                        RMLib.this.filter = z;
                        break;
                    case 5:
                        if (str.contains("锁定解锁")) {
                            RMLib.this.Lock = z;
                            RMLib.this.writeType = 1;
                        }
                        break;
                    case 6:
                        if (str.contains("写入")) {
                            RMLib.this.write = z;
                            RMLib.this.writeType = 1;
                        }
                        break;
                    case 7:
                        if (str.contains("灭活")) {
                            RMLib.this.kill = z;
                            RMLib.this.writeType = 1;
                        }
                        break;
                    case 8:
                        if (!z) {
                            RMLib.this.hardwareVer = null;
                        } else if (!str.contains(",")) {
                            RMLib.this.hardwareVer = null;
                        } else {
                            String[] strArrSplit = str.split(",");
                            if (!strArrSplit[0].contains(":")) {
                                RMLib.this.hardwareVer = null;
                            } else {
                                RMLib.this.hardwareVer = strArrSplit[0].split(":")[1];
                            }
                        }
                        break;
                    case 9:
                        if (!z) {
                            RMLib.this.firmwareVer = null;
                        } else if (!str.contains(",")) {
                            RMLib.this.firmwareVer = null;
                        } else {
                            String[] strArrSplit2 = str.split(",");
                            if (!strArrSplit2[1].contains(":")) {
                                RMLib.this.firmwareVer = null;
                            } else {
                                RMLib.this.firmwareVer = strArrSplit2[1].split(":")[1];
                            }
                        }
                        break;
                    case 10:
                        if (str.contains("升级失败")) {
                            RMLib.this.ifUpgrade = false;
                            RMLib.this.Type = 1;
                        } else if (str.contains("升级成功")) {
                            RMLib.this.ifUpgrade = true;
                            RMLib.this.Type = 1;
                        }
                        break;
                    case 11:
                        if (!z) {
                            RMLib.this.getFrequenceRange = null;
                        } else if (!str.contains(",")) {
                            RMLib.this.getFrequenceRange = null;
                        } else {
                            String[] strArrSplit3 = str.split(",");
                            RMLib.this.getFrequenceRange = new int[strArrSplit3.length];
                            for (int i = 0; i < strArrSplit3.length; i++) {
                                RMLib.this.getFrequenceRange[i] = Integer.parseInt(strArrSplit3[i]);
                            }
                        }
                        break;
                    case 12:
                        if (z) {
                            RMLib.this.setFrequenceRange = 1;
                        } else {
                            RMLib.this.setFrequenceRange = 0;
                        }
                        break;
                    case 13:
                        if (str.contains("占空比")) {
                            RMLib.this.setInventoryWaitTime = z;
                        }
                        break;
                    case 14:
                        Log.d(UHFManager.TAG, "callback: " + str);
                        if (!z) {
                            RMLib.this.getInventoryWaitTime = null;
                        } else if (str.contains(",")) {
                            RMLib.this.getInventoryWaitTime = new int[2];
                            String[] strArrSplit4 = str.split(",");
                            RMLib.this.getInventoryWaitTime[0] = Integer.valueOf(strArrSplit4[0]).intValue();
                            RMLib.this.getInventoryWaitTime[1] = Integer.valueOf(strArrSplit4[1]).intValue();
                        } else {
                            RMLib.this.getInventoryWaitTime = null;
                        }
                        break;
                    case 15:
                        if (!z) {
                            RMLib.this.lossPower = 0;
                        } else {
                            RMLib.this.lossPower = Integer.valueOf(str).intValue();
                        }
                        break;
                    case 16:
                        if (!z) {
                            RMLib.this.getPowercompensationr = null;
                        } else if (str.contains(",")) {
                            RMLib.this.getPowercompensationr = new int[6];
                            String[] strArrSplit5 = str.split(",");
                            Log.d(UHFManager.TAG, "callback: " + Arrays.toString(strArrSplit5));
                            RMLib.this.getPowercompensationr[0] = Integer.valueOf(strArrSplit5[0]).intValue();
                            RMLib.this.getPowercompensationr[1] = Integer.valueOf(strArrSplit5[1]).intValue();
                            RMLib.this.getPowercompensationr[2] = Integer.valueOf(strArrSplit5[2]).intValue();
                            RMLib.this.getPowercompensationr[3] = Integer.valueOf(strArrSplit5[3]).intValue();
                            RMLib.this.getPowercompensationr[4] = Integer.valueOf(strArrSplit5[4]).intValue();
                            RMLib.this.getPowercompensationr[5] = Integer.valueOf(strArrSplit5[5]).intValue();
                        } else {
                            RMLib.this.getPowercompensationr = null;
                        }
                        break;
                    case 17:
                        RMLib.this.setPowercompensationr = z;
                        break;
                    case 18:
                        if (!z) {
                            RMLib.this.getTemp = null;
                        } else if (!str.contains("获取温度:")) {
                            RMLib.this.getTemp = null;
                        } else {
                            RMLib.this.getTemp = str.split(":")[1];
                        }
                        break;
                    case 19:
                        if (!z) {
                            RMLib.this.inventoryModel = -1;
                        } else if (!str.contains("盘点模式:")) {
                            RMLib.this.inventoryModel = -1;
                        } else {
                            RMLib.this.inventoryModel = Integer.parseInt(str.split(":")[1]);
                        }
                        break;
                    case 20:
                        RMLib.this.setInventoryModel = z;
                        break;
                    case 21:
                        if (z) {
                            RMLib.this.getProtocolType = Integer.parseInt(str);
                        }
                        break;
                    case 22:
                        RMLib.this.setProtocolType = z;
                        break;
                    case 23:
                        RMLib.this.setInventoryModel = z;
                        break;
                    case 24:
                        if (z) {
                            RMLib.this.inventoryModel = Integer.parseInt(str.split(",")[2]);
                        }
                        break;
                }
            }
        };
        this.read_callbacklistener = new Read_Callbacklistener() { // from class: rm.rfidlib.RMLib.2
            @Override // android.rmapi.listener.Read_Callbacklistener
            public void read_Callback(Boolean bool, String str) {
                if (bool.booleanValue()) {
                    RMLib.this.ReadBuf = str;
                    RMLib.this.writeType = 1;
                } else {
                    RMLib.this.ReadBuf = null;
                    RMLib.this.writeType = 1;
                }
            }
        };
        this.Alstr = new ArrayList<>();
        this.rfid_callbacklistener = new RFID_Callbacklistener() { // from class: rm.rfidlib.RMLib.3
            @Override // android.rmapi.listener.RFID_Callbacklistener
            public void rfid_Callback(boolean z, String str) {
                if (z && !str.contains("盘点结束")) {
                    RMLib.this.lockobj.lock();
                    RMLib.this.Alstr.add(str);
                    RMLib.this.lockobj.unlock();
                }
            }
        };
        this.electricQuantityFlag = 0;
    }

    @Override // com.uhf.base.UHFManager
    public boolean powerOn() {
        boolean zPowerOn = super.powerOn();
        this.serialHelper.setPort(this.mKeyInfo.getSerialPortName());
        this.serialHelper.setBaudRate(115200);
        this.serialHelper.open();
        return zPowerOn;
    }

    @Override // com.uhf.base.UHFManager
    public boolean powerOff() {
        super.powerOff();
        this.serialHelper.close();
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public int powerGet() {
        this.CmdType = 0;
        this.serialHelper.HSURM_Get_ANT_PWR(this.callbackListener);
        SystemClock.sleep(100L);
        int i = this.getPower;
        this.getPower = -1;
        return i;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean powerSet(int i) {
        this.CmdType = 1;
        this.serialHelper.HSURM_Set_ANT_PWR(i, this.callbackListener);
        SystemClock.sleep(100L);
        boolean z = this.setPower;
        this.setPower = false;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean frequencyModeSet(int i) {
        this.CmdType = 2;
        if (i == 0) {
            this.serialHelper.HSURM_Multi_Set_Fre(5, "840.125", 250, 20, this.callbackListener);
        } else if (i == 1) {
            this.serialHelper.HSURM_Multi_Set_Fre(0, "920.125", 250, 20, this.callbackListener);
        } else if (i == 2) {
            this.serialHelper.HSURM_Multi_Set_Fre(4, "865.700", 600, 4, this.callbackListener);
        } else if (i == 3) {
            this.serialHelper.HSURM_Multi_Set_Fre(1, "902.750", 500, 50, this.callbackListener);
        }
        SystemClock.sleep(100L);
        boolean z = this.SetfrequencyMode;
        this.SetfrequencyMode = false;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public int frequencyModeGet() {
        this.CmdType = 3;
        return frequencyModeGetNotFixedFreq();
    }

    @Override // com.uhf.base.UHFFunction
    public int frequencyModeGetNotFixedFreq() {
        this.CmdType = 3;
        this.serialHelper.HSURM_Multi_Get_Fre(this.callbackListener);
        SystemClock.sleep(100L);
        int i = this.GetfrequencyMode;
        this.GetfrequencyMode = -1;
        return i;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean startInventoryTag() {
        this.lockobj.lock();
        this.Alstr.clear();
        this.lockobj.unlock();
        if (this.protocolType == 0) {
            this.serialHelper.HSURM_INVENTORYISO_CONTINUE(2, 0, this.rfid_callbacklistener);
            return true;
        }
        this.serialHelper.IDATA_INVENTORY_GB(0, 0, this.rfid_callbacklistener);
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean stopInventory() {
        if (this.protocolType == 0) {
            this.serialHelper.HSURM_STOP_INVENTORY();
        } else {
            this.serialHelper.IDATA_STOP_INVENTORY_GB();
        }
        SystemClock.sleep(100L);
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public String[] readTagFromBuffer() {
        if (this.Alstr.size() == 0) {
            return null;
        }
        this.lockobj.lock();
        String[] strArrSplit = this.Alstr.get(0).split(",");
        this.Alstr.remove(0);
        this.lockobj.unlock();
        return strArrSplit;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean filterSet(int i, int i2, int i3, String str, int i4) {
        this.CmdType = 4;
        if (this.protocolType == 0) {
            this.serialHelper.HSURM_SELECTMASK(str, i, this.callbackListener);
        } else {
            this.serialHelper.IDATA_SET_SELECTMASK(str, i, this.callbackListener);
        }
        SystemClock.sleep(100L);
        boolean z = this.filter;
        this.filter = false;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean lockMen(String str, int i, int i2, int i3, String str2, int i4, int i5) {
        if (i == 0) {
            i = 8;
        } else if (i == 1) {
            i = 9;
        } else if (i == 2) {
            i = 10;
        } else if (i == 3) {
            i = 11;
        }
        if (!filterSet(i, 0, 0, str2, 0)) {
            return false;
        }
        SystemClock.sleep(100L);
        this.writeType = -1;
        this.CmdType = 5;
        this.Lock = false;
        this.serialHelper.HSURM_LOCKISO_TAG(str, i4, 2, this.callbackListener);
        while (this.writeType < 0) {
            SystemClock.sleep(2L);
        }
        this.writeType = -1;
        boolean z = this.Lock;
        this.Lock = false;
        filterSet(0, 0, 0, "", 0);
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean unlockMen(String str, int i, int i2, int i3, String str2, int i4, int i5) {
        if (i == 0) {
            i = 8;
        } else if (i == 1) {
            i = 9;
        } else if (i == 2) {
            i = 10;
        } else if (i == 3) {
            i = 11;
        }
        if (!filterSet(i, 0, 0, str2, 0)) {
            return false;
        }
        SystemClock.sleep(50L);
        this.writeType = -1;
        this.CmdType = 5;
        this.Lock = false;
        this.serialHelper.HSURM_LOCKISO_TAG(str, i4, 0, this.callbackListener);
        while (this.writeType < 0) {
            SystemClock.sleep(2L);
        }
        this.writeType = -1;
        boolean z = this.Lock;
        this.Lock = false;
        filterSet(0, 0, 0, "", 0);
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean writeDataToEpc(String str, int i, int i2, String str2) {
        if (!filterSet(0, 0, 0, "0", 0)) {
            return false;
        }
        SystemClock.sleep(50L);
        this.writeType = -1;
        this.write = false;
        this.CmdType = 6;
        this.serialHelper.HSURM_WRITEISO_TAG(str, 1, i, i2, str2, this.callbackListener);
        while (this.writeType < 0) {
            SystemClock.sleep(2L);
        }
        boolean z = this.write;
        this.write = false;
        this.writeType = -1;
        filterSet(0, 0, 0, "", 0);
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean writeTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6, String str3) {
        int i7 = i;
        if (i7 == 0) {
            i7 = 12;
        } else if (i7 == 1) {
            i7 = 13;
        } else if (i7 == 2) {
            i7 = 14;
        } else if (i7 == 3) {
            i7 = 15;
        }
        if (!filterSet(i7, 0, 0, str2, 0)) {
            return false;
        }
        SystemClock.sleep(50L);
        this.writeType = -1;
        this.write = false;
        this.CmdType = 6;
        this.serialHelper.HSURM_WRITEISO_TAG(str, i4, i5, i6, str3, this.callbackListener);
        while (this.writeType < 0) {
            SystemClock.sleep(1L);
        }
        boolean z = this.write;
        Log.d(UHFManager.TAG, "writeTag: " + this.write);
        this.write = false;
        this.writeType = -1;
        filterSet(0, 0, 0, "", 0);
        return z;
    }

    /* JADX WARN: Removed duplicated region for block: B:14:0x0037 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:15:0x0038  */
    @Override // com.uhf.base.UHFFunction
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.String readTag(java.lang.String r7, int r8, int r9, int r10, java.lang.String r11, int r12, int r13, int r14) {
        /*
            r6 = this;
            java.lang.StringBuilder r9 = new java.lang.StringBuilder
            r9.<init>()
            java.lang.String r10 = "readTag: "
            r9.append(r10)
            r9.append(r8)
            java.lang.String r9 = r9.toString()
            java.lang.String r10 = "UHFSDK"
            android.util.Log.d(r10, r9)
            r9 = 3
            r10 = 2
            r0 = 1
            if (r8 == 0) goto L29
            if (r8 == r0) goto L27
            if (r8 == r10) goto L25
            if (r8 == r9) goto L23
        L21:
            r1 = r8
            goto L2b
        L23:
            r1 = r9
            goto L2b
        L25:
            r1 = r10
            goto L2b
        L27:
            r1 = r0
            goto L2b
        L29:
            r8 = 0
            goto L21
        L2b:
            r2 = 0
            r3 = 0
            r5 = 0
            r0 = r6
            r4 = r11
            boolean r8 = r0.filterSet(r1, r2, r3, r4, r5)
            r9 = 0
            if (r8 != 0) goto L38
            return r9
        L38:
            r10 = 50
            android.os.SystemClock.sleep(r10)
            r8 = -1
            r6.writeType = r8
            r6.ReadBuf = r9
            android.rmapi.RmMoudleApi r0 = r6.serialHelper
            android.rmapi.listener.Read_Callbacklistener r5 = r6.read_callbacklistener
            r1 = r7
            r2 = r12
            r3 = r13
            r4 = r14
            r0.HSURM_READ_TAG(r1, r2, r3, r4, r5)
        L4d:
            int r7 = r6.writeType
            if (r7 >= 0) goto L57
            r10 = 2
            android.os.SystemClock.sleep(r10)
            goto L4d
        L57:
            r6.writeType = r8
            java.lang.String r7 = r6.ReadBuf
            r6.ReadBuf = r9
            r1 = 0
            r2 = 0
            r3 = 0
            r5 = 0
            java.lang.String r4 = ""
            r0 = r6
            r0.filterSet(r1, r2, r3, r4, r5)
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: rm.rfidlib.RMLib.readTag(java.lang.String, int, int, int, java.lang.String, int, int, int):java.lang.String");
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x0022 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0023  */
    @Override // com.uhf.base.UHFFunction
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean killTag(java.lang.String r7, int r8, int r9, int r10, java.lang.String r11) {
        /*
            r6 = this;
            r9 = 7
            if (r8 == 0) goto L14
            r10 = 1
            if (r8 == r10) goto L12
            r10 = 2
            if (r8 == r10) goto L10
            r10 = 3
            if (r8 == r10) goto Le
        Lc:
            r1 = r8
            goto L16
        Le:
            r1 = r9
            goto L16
        L10:
            r8 = 6
            goto Lc
        L12:
            r8 = 5
            goto Lc
        L14:
            r8 = 4
            goto Lc
        L16:
            r2 = 0
            r3 = 0
            r5 = 0
            r0 = r6
            r4 = r11
            boolean r8 = r0.filterSet(r1, r2, r3, r4, r5)
            r10 = 0
            if (r8 != 0) goto L23
            return r10
        L23:
            r0 = 100
            android.os.SystemClock.sleep(r0)
            r6.CmdType = r9
            r8 = -1
            r6.writeType = r8
            r6.write = r10
            android.rmapi.RmMoudleApi r9 = r6.serialHelper
            android.rmapi.listener.CallbackListener r11 = r6.callbackListener
            r9.HSURM_KILLISO_TAG(r7, r11)
        L36:
            int r7 = r6.writeType
            if (r7 >= 0) goto L40
            r0 = 2
            android.os.SystemClock.sleep(r0)
            goto L36
        L40:
            r6.writeType = r8
            boolean r7 = r6.kill
            r6.kill = r10
            return r7
        */
        throw new UnsupportedOperationException("Method not decompiled: rm.rfidlib.RMLib.killTag(java.lang.String, int, int, int, java.lang.String):boolean");
    }

    @Override // com.uhf.base.UHFFunction
    public String hardwareVerGet() {
        this.CmdType = 8;
        this.serialHelper.HSURM_GET_INFO(this.callbackListener);
        SystemClock.sleep(100L);
        String str = this.hardwareVer;
        this.hardwareVer = null;
        return str;
    }

    @Override // com.uhf.base.UHFFunction
    public String firmwareVerGet() {
        this.CmdType = 9;
        this.serialHelper.HSURM_GET_INFO(this.callbackListener);
        SystemClock.sleep(100L);
        String str = this.firmwareVer;
        this.firmwareVer = null;
        return str;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean readTagModeSet(int i, int i2, int i3, int i4) {
        this.CmdType = 20;
        this.serialHelper.IDATA_SET_READ_MODE(i, i2, i3, this.callbackListener);
        SystemClock.sleep(200L);
        boolean z = this.setInventoryModel;
        this.setInventoryModel = false;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public int readTagModeGet() {
        this.CmdType = 19;
        this.serialHelper.IDATA_GET_READ_MODE(this.callbackListener);
        SystemClock.sleep(100L);
        int i = this.inventoryModel;
        this.inventoryModel = -1;
        return i;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean sessionModeSet(int i) {
        this.CmdType = 23;
        this.serialHelper.IDATA_SET_QUERY(0, 0, i, 0, this.callbackListener);
        SystemClock.sleep(100L);
        boolean z = this.setInventoryModel;
        this.setInventoryModel = false;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public int sessionModeGet() {
        this.CmdType = 24;
        this.serialHelper.IDATA_GET_QUERY(0, this.callbackListener);
        SystemClock.sleep(200L);
        int i = this.inventoryModel;
        this.inventoryModel = -1;
        return i;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean inventoryModelSet(int i, boolean z) {
        this.CmdType = 20;
        this.serialHelper.IDATA_INVENTORY_MODEL_SET(i, this.callbackListener);
        SystemClock.sleep(100L);
        boolean z2 = this.setInventoryModel;
        this.setInventoryModel = false;
        return z2;
    }

    @Override // com.uhf.base.UHFFunction
    public int inventoryModelGet() {
        this.CmdType = 19;
        this.serialHelper.IDATA_INVENTORY_MODEL_GET(this.callbackListener);
        SystemClock.sleep(200L);
        int i = this.inventoryModel;
        this.inventoryModel = -1;
        return i;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean inventoryWaitTime_Set(int i, int i2, boolean z) {
        this.CmdType = 13;
        if (i > 5000) {
            i = 5000;
        }
        if (i2 > 5000) {
            i2 = 5000;
        }
        this.serialHelper.HSURM_SET_DUTY_CYCLE(i, i2, z, this.callbackListener);
        SystemClock.sleep(100L);
        boolean z2 = this.setInventoryWaitTime;
        this.setInventoryWaitTime = false;
        return z2;
    }

    @Override // com.uhf.base.UHFFunction
    public int[] inventoryWaitTime_Get() {
        this.CmdType = 14;
        this.serialHelper.HSURM_GET_DUTY_CYCLE(this.callbackListener);
        SystemClock.sleep(100L);
        int[] iArr = this.getInventoryWaitTime;
        this.getInventoryWaitTime = null;
        return iArr;
    }

    @Override // com.uhf.base.UHFFunction
    public int frequenceRange_Set(int i, int i2, int[] iArr, int i3) {
        this.CmdType = 12;
        Arrays.sort(iArr);
        if (i3 == 0) {
            i3 = 5;
        } else if (i3 == 1) {
            i3 = 0;
        } else if (i3 == 2) {
            i3 = 4;
        } else if (i3 == 3) {
            i3 = 1;
        }
        Log.d(UHFManager.TAG, "frequenceRange_Set: " + Arrays.toString(iArr));
        this.serialHelper.HSURM_SETFREQUENCY_POINT(iArr, i2, i3, this.callbackListener);
        SystemClock.sleep(100L);
        int i4 = this.setFrequenceRange;
        Log.d(UHFManager.TAG, "frequenceRange_Set: " + i4);
        this.setFrequenceRange = 0;
        return i4;
    }

    @Override // com.uhf.base.UHFFunction
    public int[] frequenceRange_Get() {
        this.CmdType = 11;
        this.serialHelper.HSURM_GETFREQUENCY_POINT(this.callbackListener);
        SystemClock.sleep(200L);
        int[] iArr = this.getFrequenceRange;
        Log.d(UHFManager.TAG, "frequenceRange_Set: " + iArr);
        this.getFrequenceRange = null;
        return iArr;
    }

    @Override // com.uhf.base.UHFFunction
    public int getRFIDProtocolStandard() {
        this.CmdType = 21;
        this.serialHelper.GET_PROTO_MASK(this.callbackListener);
        SystemClock.sleep(100L);
        int i = this.getProtocolType;
        this.getProtocolType = -1;
        return i;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setRFIDProtocolStandard(int i) {
        this.CmdType = 22;
        this.protocolType = i;
        this.serialHelper.SET_PROTO_MASK(i, this.callbackListener);
        SystemClock.sleep(100L);
        boolean z = this.setProtocolType;
        this.setProtocolType = false;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean updateFirmwareRm(String str, String str2) {
        this.CmdType = 10;
        this.serialHelper.HSURM_Down_LoadFw(str2, str, this.callbackListener);
        while (this.Type < 0) {
            SystemClock.sleep(100L);
        }
        this.Type = -1;
        boolean z = this.ifUpgrade;
        this.ifUpgrade = false;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean filterSetGB(int i, String str) {
        this.serialHelper.GET_PROTO_MASK(this.callbackListener);
        SystemClock.sleep(100L);
        this.CmdType = 4;
        this.serialHelper.IDATA_SET_SELECTMASK(str, i, this.callbackListener);
        SystemClock.sleep(100L);
        boolean z = this.filter;
        this.filter = false;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean lockGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6) {
        if (!filterSet(i, 0, 0, str2, 0)) {
            return false;
        }
        SystemClock.sleep(100L);
        this.writeType = -1;
        this.CmdType = 5;
        this.Lock = false;
        this.serialHelper.IDATA_LOCK_GB_TAG(str, i4, i5, i6, this.callbackListener);
        while (this.writeType < 0) {
            SystemClock.sleep(2L);
        }
        this.writeType = -1;
        boolean z = this.Lock;
        this.Lock = false;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public String readGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6) {
        if (!filterSet(i, 0, 0, str2, 0)) {
            return null;
        }
        SystemClock.sleep(100L);
        this.writeType = -1;
        this.ReadBuf = null;
        this.serialHelper.IDATA_READ_GB_TAG(str, i4, i5, i6, this.read_callbacklistener);
        while (this.writeType < 0) {
            SystemClock.sleep(2L);
        }
        this.writeType = -1;
        String str3 = this.ReadBuf;
        this.ReadBuf = null;
        return str3;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean writeGBTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6, String str3) {
        if (!filterSet(i, 0, 0, str2, 0)) {
            return false;
        }
        SystemClock.sleep(100L);
        this.writeType = -1;
        this.write = false;
        this.CmdType = 6;
        this.serialHelper.IDATA_WRITE_GB_TAG(str, i4, i5, i6, str3, this.callbackListener);
        while (this.writeType < 0) {
            SystemClock.sleep(1L);
        }
        boolean z = this.write;
        Log.d(UHFManager.TAG, "writeTag: " + this.write);
        this.write = false;
        this.writeType = -1;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean killGBTag(String str, int i, int i2, int i3, String str2) {
        if (!filterSet(i, 0, 0, str2, 0)) {
            return false;
        }
        SystemClock.sleep(100L);
        this.CmdType = 7;
        this.writeType = -1;
        this.write = false;
        this.serialHelper.IDATA_KILL_GB_TAG(str, this.callbackListener);
        while (this.writeType < 0) {
            SystemClock.sleep(2L);
        }
        this.writeType = -1;
        boolean z = this.kill;
        this.kill = false;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public int getLossPower(int i) {
        this.CmdType = 15;
        this.serialHelper.HSURM_LOSSPOWER_TEST(i, this.callbackListener);
        SystemClock.sleep(200L);
        int i2 = this.lossPower;
        this.lossPower = 0;
        return i2;
    }

    @Override // com.uhf.base.UHFFunction
    public int[] getPowerCompensationr() {
        this.CmdType = 16;
        this.serialHelper.HSURM_POWER_SCALE_GET_TEST(this.callbackListener);
        SystemClock.sleep(200L);
        int[] iArr = this.getPowercompensationr;
        this.getPowercompensationr = null;
        return iArr;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setPowerCompensationr(int i, int i2, int i3, int i4, int i5, int i6) {
        this.CmdType = 17;
        this.serialHelper.HSURM_POWER_SCALE_SET_TEST(i, i2, i3, i4, i5, i6, this.callbackListener);
        SystemClock.sleep(200L);
        boolean z = this.setPowercompensationr;
        this.setPowercompensationr = false;
        return z;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean powerTransmitted(int i) {
        this.serialHelper.IDATA_Quantity_Notification(i);
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public String getModuleTemp() {
        this.CmdType = 18;
        this.serialHelper.HSURM_TEMPERATURE_GET(this.callbackListener);
        SystemClock.sleep(200L);
        String str = this.getTemp;
        this.getTemp = null;
        return str;
    }

    private void registerPowerCapacity() {
        IntentFilter intentFilter = new IntentFilter();
        this.powerCapacity = new PowerCapacityBroadcastReceiver();
        intentFilter.addAction("android.intent.action.BATTERY_CHANGED");
        UHFManager.con.registerReceiver(this.powerCapacity, intentFilter);
    }

    private void unRegisterPowerCapacity() {
        if (this.powerCapacity != null) {
            UHFManager.con.unregisterReceiver(this.powerCapacity);
            this.powerCapacity = null;
        }
    }

    public class PowerCapacityBroadcastReceiver extends BroadcastReceiver {
        public PowerCapacityBroadcastReceiver() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            int intExtra = intent.getIntExtra("level", 0);
            Log.d(UHFManager.TAG, "onReceive: " + intExtra);
            if (intExtra < 25) {
                if (RMLib.this.electricQuantityFlag < 4) {
                    RMLib.this.powerTransmitted(25);
                    RMLib.this.electricQuantityFlag = 4;
                    return;
                }
                return;
            }
            if (intExtra >= 40 || RMLib.this.electricQuantityFlag >= 3) {
                return;
            }
            RMLib.this.powerTransmitted(40);
            RMLib.this.electricQuantityFlag = 3;
        }
    }

    public void acquireWakeLock() {
        if (this.wakeLock == null) {
            PowerManager.WakeLock wakeLockNewWakeLock = ((PowerManager) UHFManager.con.getSystemService("power")).newWakeLock(6, getClass().getCanonicalName());
            this.wakeLock = wakeLockNewWakeLock;
            wakeLockNewWakeLock.acquire();
        }
    }

    public void releaseWakeLock() {
        PowerManager.WakeLock wakeLock = this.wakeLock;
        if (wakeLock == null || !wakeLock.isHeld()) {
            return;
        }
        this.wakeLock.release();
        this.wakeLock = null;
    }
}
