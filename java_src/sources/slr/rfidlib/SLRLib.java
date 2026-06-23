package slr.rfidlib;

import android.content.Context;
import android.os.Handler;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.Log;
import com.uhf.api.cls.ErrInfo;
import com.uhf.api.cls.ReadExceptionListener;
import com.uhf.api.cls.ReadListener;
import com.uhf.api.cls.Reader;
import com.uhf.api.cls.Reader.AntPower;
import com.uhf.api.cls.Reader.AntPowerConf;
import com.uhf.api.cls.Reader.CustomParam_ST;
import com.uhf.api.cls.Reader.Default_Param;
import com.uhf.api.cls.Reader.EmbededData_ST;
import com.uhf.api.cls.Reader.HardwareDetails;
import com.uhf.api.cls.Reader.HoptableData_ST;
import com.uhf.api.cls.Reader.ReaderVersion;
import com.uhf.api.cls.Reader.TAGINFO;
import com.uhf.api.cls.Reader.TagFilter_ST;
import com.uhf.base.UHFManager;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Objects;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;
import realid.rfidlib.CommonUtil;

/* JADX INFO: loaded from: classes.dex */
public class SLRLib extends UHFManager {
    private ArrayList<String> Alstr;
    public final int EPC;
    ReadExceptionListener REL;
    public final int RESERVED;
    ReadListener RL;
    public final int TID;
    public final int USR;
    private boolean ifPost;
    private int inventoryModel;
    private int inventoryModelTemp;
    private boolean isChangeBaud;
    private Lock lockobj;
    private CustomParameter mCustomParameter;
    private int mGroupReadMode;
    public Handler mHandler;
    private int opant;
    private int optime;
    private int option;
    private int readTagMode;
    private int readtimout;
    private Runnable restartRunnable;
    private int restartTime;
    private int rtype;
    private Runnable runnable;
    private int sleep;
    private Reader slreader;
    private ThreadPoolExecutor threadPoolExecutor;

    @Override // com.uhf.base.UHFFunction
    public boolean checkLockTag6B(int i, String str) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean filterSetGB(int i, String str) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public String getLibVer() {
        return "r4.8.10.0";
    }

    @Override // com.uhf.base.UHFFunction
    public int getLossPower(int i) {
        return 0;
    }

    @Override // com.uhf.base.UHFFunction
    public int[] getPowerCompensationr() {
        return null;
    }

    @Override // com.uhf.base.UHFFunction
    public int getRFIDProtocolStandard() {
        return 0;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean inventoryISO6BAnd6CTag(boolean z, int i, int i2) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public int inventoryModelGet() {
        return -1;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean inventoryModelSet(int i, boolean z) {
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
    public boolean setFasTidMode(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setPowerCompensationr(int i, int i2, int i3, int i4, int i5, int i6) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setRFIDProtocolStandard(int i) {
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setTidRepetition(boolean z) {
        return false;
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

    public SLRLib(Context context) {
        this.RESERVED = 0;
        this.EPC = 1;
        this.TID = 2;
        this.USR = 3;
        this.slreader = new Reader();
        this.rtype = 1;
        this.opant = 1;
        this.optime = 1000;
        this.readTagMode = 0;
        this.inventoryModel = 2;
        this.readtimout = 200;
        this.sleep = 0;
        this.Alstr = new ArrayList<>();
        this.lockobj = new ReentrantLock();
        this.option = 0;
        this.isChangeBaud = false;
        this.mGroupReadMode = 0;
        this.mCustomParameter = new CustomParameter();
        this.restartTime = 180;
        this.mHandler = new Handler();
        this.inventoryModelTemp = -1;
        this.ifPost = false;
        this.REL = new ReadExceptionListener() { // from class: slr.rfidlib.SLRLib.6
            @Override // com.uhf.api.cls.ReadExceptionListener
            public void tagReadException(Reader reader, Reader.READER_ERR reader_err) {
                if (reader_err != Reader.READER_ERR.MT_OK_ERR) {
                    ErrInfo errInfo = new ErrInfo();
                    reader.GetLastDetailError(errInfo);
                    System.out.println("last errcode:" + Integer.toHexString(errInfo.derrcode) + "  errstr:" + errInfo.errstr);
                }
            }
        };
        this.RL = new ReadListener() { // from class: slr.rfidlib.SLRLib.7
            @Override // com.uhf.api.cls.ReadListener
            public void tagRead(Reader reader, Reader.TAGINFO[] taginfoArr) {
                if (SLRLib.this.readTagMode == 0) {
                    SLRLib.this.lockobj.lock();
                    for (int i = 0; i < taginfoArr.length; i++) {
                        String str = ("," + Reader.bytes_Hexstr(taginfoArr[i].EpcId) + ",") + String.valueOf(taginfoArr[i].RSSI);
                        if (SLRLib.this.Alstr.size() > 5000) {
                            SLRLib.this.Alstr.remove(0);
                        }
                        SLRLib.this.Alstr.add(str);
                        Log.d(UHFManager.TAG, "tagRead: " + str);
                    }
                    SLRLib.this.lockobj.unlock();
                    return;
                }
                if (SLRLib.this.readTagMode == 1 || SLRLib.this.readTagMode == 2) {
                    SLRLib.this.lockobj.lock();
                    for (int i2 = 0; i2 < taginfoArr.length; i2++) {
                        if (taginfoArr[i2].EmbededDatalen > 0) {
                            char[] cArr = new char[taginfoArr[i2].EmbededDatalen * 2];
                            SLRLib.this.slreader.Hex2Str(taginfoArr[i2].EmbededData, taginfoArr[i2].EmbededDatalen, cArr);
                            String str2 = ((String.valueOf(cArr) + ",") + Reader.bytes_Hexstr(taginfoArr[i2].EpcId) + ",") + String.valueOf(taginfoArr[i2].RSSI);
                            if (SLRLib.this.Alstr.size() > 5000) {
                                SLRLib.this.Alstr.remove(0);
                            }
                            SLRLib.this.Alstr.add(str2);
                            Log.d(UHFManager.TAG, "tagRead: " + str2);
                        }
                    }
                    SLRLib.this.lockobj.unlock();
                }
            }
        };
        UHFManager.con = context.getApplicationContext();
        this.threadPoolExecutor = new ThreadPoolExecutor(3, 5, 10L, TimeUnit.SECONDS, new ArrayBlockingQueue(65536));
    }

    public SLRLib() {
        this.RESERVED = 0;
        this.EPC = 1;
        this.TID = 2;
        this.USR = 3;
        this.slreader = new Reader();
        this.rtype = 1;
        this.opant = 1;
        this.optime = 1000;
        this.readTagMode = 0;
        this.inventoryModel = 2;
        this.readtimout = 200;
        this.sleep = 0;
        this.Alstr = new ArrayList<>();
        this.lockobj = new ReentrantLock();
        this.option = 0;
        this.isChangeBaud = false;
        this.mGroupReadMode = 0;
        this.mCustomParameter = new CustomParameter();
        this.restartTime = 180;
        this.mHandler = new Handler();
        this.inventoryModelTemp = -1;
        this.ifPost = false;
        this.REL = new ReadExceptionListener() { // from class: slr.rfidlib.SLRLib.6
            @Override // com.uhf.api.cls.ReadExceptionListener
            public void tagReadException(Reader reader, Reader.READER_ERR reader_err) {
                if (reader_err != Reader.READER_ERR.MT_OK_ERR) {
                    ErrInfo errInfo = new ErrInfo();
                    reader.GetLastDetailError(errInfo);
                    System.out.println("last errcode:" + Integer.toHexString(errInfo.derrcode) + "  errstr:" + errInfo.errstr);
                }
            }
        };
        this.RL = new ReadListener() { // from class: slr.rfidlib.SLRLib.7
            @Override // com.uhf.api.cls.ReadListener
            public void tagRead(Reader reader, Reader.TAGINFO[] taginfoArr) {
                if (SLRLib.this.readTagMode == 0) {
                    SLRLib.this.lockobj.lock();
                    for (int i = 0; i < taginfoArr.length; i++) {
                        String str = ("," + Reader.bytes_Hexstr(taginfoArr[i].EpcId) + ",") + String.valueOf(taginfoArr[i].RSSI);
                        if (SLRLib.this.Alstr.size() > 5000) {
                            SLRLib.this.Alstr.remove(0);
                        }
                        SLRLib.this.Alstr.add(str);
                        Log.d(UHFManager.TAG, "tagRead: " + str);
                    }
                    SLRLib.this.lockobj.unlock();
                    return;
                }
                if (SLRLib.this.readTagMode == 1 || SLRLib.this.readTagMode == 2) {
                    SLRLib.this.lockobj.lock();
                    for (int i2 = 0; i2 < taginfoArr.length; i2++) {
                        if (taginfoArr[i2].EmbededDatalen > 0) {
                            char[] cArr = new char[taginfoArr[i2].EmbededDatalen * 2];
                            SLRLib.this.slreader.Hex2Str(taginfoArr[i2].EmbededData, taginfoArr[i2].EmbededDatalen, cArr);
                            String str2 = ((String.valueOf(cArr) + ",") + Reader.bytes_Hexstr(taginfoArr[i2].EpcId) + ",") + String.valueOf(taginfoArr[i2].RSSI);
                            if (SLRLib.this.Alstr.size() > 5000) {
                                SLRLib.this.Alstr.remove(0);
                            }
                            SLRLib.this.Alstr.add(str2);
                            Log.d(UHFManager.TAG, "tagRead: " + str2);
                        }
                    }
                    SLRLib.this.lockobj.unlock();
                }
            }
        };
        this.threadPoolExecutor = new ThreadPoolExecutor(3, 5, 10L, TimeUnit.SECONDS, new ArrayBlockingQueue(65536));
    }

    @Override // com.uhf.base.UHFManager
    public void isHighUHFBaud(boolean z) {
        this.isChangeBaud = z;
    }

    @Override // com.uhf.base.UHFManager
    public boolean powerOn() {
        Reader.READER_ERR reader_errInitReader_Notype;
        boolean zPowerOn = super.powerOn();
        SystemClock.sleep(800L);
        if (this.isChangeBaud) {
            reader_errInitReader_Notype = this.slreader.InitReader_Notype(this.mKeyInfo.getSerialPortName() + ":921600", this.rtype);
        } else {
            reader_errInitReader_Notype = this.slreader.InitReader_Notype(this.mKeyInfo.getSerialPortName() + ":115200", this.rtype);
        }
        if (reader_errInitReader_Notype == Reader.READER_ERR.MT_OK_ERR) {
            this.slreader.addReadListener(this.RL);
            this.slreader.addReadExceptionListener(this.REL);
        }
        boolean z = reader_errInitReader_Notype == Reader.READER_ERR.MT_OK_ERR;
        if (!z) {
            Reader reader = this.slreader;
            if (reader != null) {
                reader.CloseReader();
            }
            SystemClock.sleep(1000L);
            if (this.isChangeBaud) {
                reader_errInitReader_Notype = this.slreader.InitReader_Notype(this.mKeyInfo.getSerialPortName() + ":921600", this.rtype);
            } else {
                reader_errInitReader_Notype = this.slreader.InitReader_Notype(this.mKeyInfo.getSerialPortName() + ":115200", this.rtype);
            }
            if (reader_errInitReader_Notype == Reader.READER_ERR.MT_OK_ERR) {
                this.slreader.addReadListener(this.RL);
                this.slreader.addReadExceptionListener(this.REL);
            }
            z = reader_errInitReader_Notype == Reader.READER_ERR.MT_OK_ERR;
        }
        Log.d(UHFManager.TAG, "er = " + reader_errInitReader_Notype + "  init = " + z + " flag = " + zPowerOn + " portName = " + this.mKeyInfo.getSerialPortName());
        if (z && ("T2X".equals(CommonUtil.getSystemProp("ro.product.model")) || this.mKeyInfo.getDeviceCode().equals("T2X") || Settings.System.getInt(con.getContentResolver(), "idata_uhf_service_state", -1) == 2)) {
            powerSet(28);
        }
        if (this.isChangeBaud) {
            Log.d(UHFManager.TAG, "setGen2Decode = " + setGen2Decode(14));
        }
        return zPowerOn && z;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setBaud(int i) {
        Reader reader = this.slreader;
        Objects.requireNonNull(reader);
        Reader.Default_Param default_Param = reader.new Default_Param();
        default_Param.isdefault = false;
        default_Param.key = Reader.Mtr_Param.MTR_PARAM_SAVEINMODULE_BAUD;
        default_Param.val = Integer.valueOf(i + "");
        if (this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_SAVEINMODULE, default_Param) == Reader.READER_ERR.MT_OK_ERR) {
            Log.d(UHFManager.TAG, "setBaud: MT_OK_ERR");
            return true;
        }
        Log.d(UHFManager.TAG, "setBaud: error");
        return false;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setGen2Decode(int i) {
        Log.d(UHFManager.TAG, "setGen2Decode: mode = " + i);
        int[] iArr = {i};
        Reader.READER_ERR reader_errParamSet = Reader.READER_ERR.MT_OK_ERR;
        if (i <= 3) {
            reader_errParamSet = this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_POTL_GEN2_TAGENCODING, iArr);
        } else if (i > 3 && i <= 9) {
            iArr[0] = (iArr[0] + 16) - 4;
            reader_errParamSet = this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_POTL_GEN2_TAGENCODING, iArr);
        } else if (i > 9) {
            if (iArr[0] == 10) {
                iArr[0] = 101;
            } else if (iArr[0] == 11) {
                iArr[0] = 103;
            } else if (iArr[0] == 12) {
                iArr[0] = 105;
            } else if (iArr[0] == 13) {
                iArr[0] = 107;
            } else if (iArr[0] == 14) {
                iArr[0] = 111;
            } else if (iArr[0] == 15) {
                iArr[0] = 112;
            } else if (iArr[0] == 16) {
                iArr[0] = 113;
            } else if (iArr[0] == 17) {
                iArr[0] = 115;
            } else if (iArr[0] == 18) {
                iArr[0] = 203;
            } else if (iArr[0] == 19) {
                iArr[0] = 45;
            } else if (iArr[0] == 20) {
                iArr[0] = 220;
            }
            reader_errParamSet = this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_POTL_GEN2_TAGENCODING, iArr);
        }
        Log.d(UHFManager.TAG, "setGen2Decode: er =" + reader_errParamSet);
        return reader_errParamSet == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public int getGen2Decode() {
        int[] iArr = {-1};
        Reader.READER_ERR reader_errParamGet = this.slreader.ParamGet(Reader.Mtr_Param.MTR_PARAM_POTL_GEN2_TAGENCODING, iArr);
        if (reader_errParamGet == Reader.READER_ERR.MT_OK_ERR) {
            if (iArr[0] <= 3) {
                return iArr[0];
            }
            if (iArr[0] > 100) {
                if (iArr[0] == 101) {
                    return 10;
                }
                if (iArr[0] == 103) {
                    return 11;
                }
                if (iArr[0] == 105) {
                    return 12;
                }
                if (iArr[0] == 107) {
                    return 13;
                }
                if (iArr[0] == 111) {
                    return 14;
                }
                if (iArr[0] == 112) {
                    return 15;
                }
                if (iArr[0] == 113) {
                    return 16;
                }
                if (iArr[0] == 115) {
                    return 17;
                }
                if (iArr[0] == 203) {
                    return 18;
                }
                if (iArr[0] == 220) {
                    return 20;
                }
            } else {
                if (iArr[0] == 45) {
                    return 19;
                }
                return (iArr[0] + 4) - 16;
            }
        }
        Log.d(UHFManager.TAG, "getGen2Decode: " + iArr[0]);
        Log.d(UHFManager.TAG, "getGen2Decode: er =" + reader_errParamGet);
        return -1;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setGen2Target(int i) {
        Log.d(UHFManager.TAG, "setGen2Target: " + i);
        Reader.READER_ERR reader_errParamSet = this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_POTL_GEN2_TARGET, new int[]{i});
        Log.d(UHFManager.TAG, "setGen2Target: er =" + reader_errParamSet);
        return reader_errParamSet == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public int getGen2Target() {
        int[] iArr = {-1};
        Reader.READER_ERR reader_errParamGet = this.slreader.ParamGet(Reader.Mtr_Param.MTR_PARAM_POTL_GEN2_TARGET, iArr);
        if (reader_errParamGet == Reader.READER_ERR.MT_OK_ERR) {
            return iArr[0];
        }
        Log.d(UHFManager.TAG, "getGen2Target: " + iArr[0]);
        Log.d(UHFManager.TAG, "getGen2Target: er =" + reader_errParamGet);
        return -1;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setGroupReadMode(int i) {
        if (i == 0) {
            boolean gen2Decode = setGen2Decode(14);
            sessionModeSet(0);
            setGen2Target(2);
            this.mGroupReadMode = i;
            return gen2Decode;
        }
        if (i == 1) {
            boolean gen2Decode2 = setGen2Decode(13);
            sessionModeSet(1);
            setGen2Target(0);
            this.mGroupReadMode = i;
            return gen2Decode2;
        }
        if (i != 2) {
            if (i != 3) {
                return false;
            }
            this.mGroupReadMode = i;
            return true;
        }
        boolean gen2Decode3 = setGen2Decode(16);
        sessionModeSet(2);
        setGen2Target(0);
        this.mGroupReadMode = i;
        return gen2Decode3;
    }

    @Override // com.uhf.base.UHFFunction
    public int getGroupReadMode() {
        return this.mGroupReadMode;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setCustomParameter(int i, int i2, int i3, int i4, int i5, int i6) {
        this.mCustomParameter.setLowTagNum(i);
        this.mCustomParameter.setLowMode(i2);
        this.mCustomParameter.setMiddleTagNum(i3);
        this.mCustomParameter.setMiddleMode(i4);
        this.mCustomParameter.setHighMode(i6);
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setRestartTime(int i) {
        this.restartTime = i;
        return true;
    }

    private void controlGroupReadMode(long j) {
        if (this.mGroupReadMode == 3) {
            int[] iArr = {this.opant};
            if (j < this.mCustomParameter.getLowTagNum()) {
                if (this.mCustomParameter.getStatus() != 0) {
                    this.mCustomParameter.setStatus(0);
                    Reader reader = this.slreader;
                    Objects.requireNonNull(reader);
                    Reader.CustomParam_ST customParam_ST = reader.new CustomParam_ST();
                    customParam_ST.ParamName = "Reader/Ex10fastmode";
                    byte[] bArr = new byte[22];
                    bArr[0] = 0;
                    bArr[1] = 20;
                    for (int i = 0; i < 20; i++) {
                        bArr[i + 2] = 0;
                    }
                    customParam_ST.ParamVal = bArr;
                    this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_CUSTOM, customParam_ST);
                    this.slreader.AsyncStopReading();
                    setGen2Decode(this.mCustomParameter.getLowMode());
                    Reader reader2 = this.slreader;
                    Objects.requireNonNull(reader2);
                    Reader.CustomParam_ST customParam_ST2 = reader2.new CustomParam_ST();
                    customParam_ST2.ParamName = "Reader/Ex10fastmode";
                    byte[] bArr2 = new byte[22];
                    bArr2[0] = 1;
                    bArr2[1] = 20;
                    for (int i2 = 0; i2 < 20; i2++) {
                        bArr2[i2 + 2] = 0;
                    }
                    customParam_ST2.ParamVal = bArr2;
                    this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_CUSTOM, customParam_ST2);
                    this.option = 33280;
                    int i3 = 33280 | 16;
                    this.option = i3;
                    this.slreader.AsyncStartReading(iArr, 1, i3);
                    return;
                }
                return;
            }
            if (j <= this.mCustomParameter.getMiddleTagNum() && j > this.mCustomParameter.getLowTagNum()) {
                if (this.mCustomParameter.getStatus() != 1) {
                    this.mCustomParameter.setStatus(1);
                    Reader reader3 = this.slreader;
                    Objects.requireNonNull(reader3);
                    Reader.CustomParam_ST customParam_ST3 = reader3.new CustomParam_ST();
                    customParam_ST3.ParamName = "Reader/Ex10fastmode";
                    byte[] bArr3 = new byte[22];
                    bArr3[0] = 0;
                    bArr3[1] = 20;
                    for (int i4 = 0; i4 < 20; i4++) {
                        bArr3[i4 + 2] = 0;
                    }
                    customParam_ST3.ParamVal = bArr3;
                    this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_CUSTOM, customParam_ST3);
                    this.slreader.AsyncStopReading();
                    setGen2Decode(this.mCustomParameter.getLowMode());
                    Reader reader4 = this.slreader;
                    Objects.requireNonNull(reader4);
                    Reader.CustomParam_ST customParam_ST4 = reader4.new CustomParam_ST();
                    customParam_ST4.ParamName = "Reader/Ex10fastmode";
                    byte[] bArr4 = new byte[22];
                    bArr4[0] = 1;
                    bArr4[1] = 20;
                    for (int i5 = 0; i5 < 20; i5++) {
                        bArr4[i5 + 2] = 0;
                    }
                    customParam_ST4.ParamVal = bArr4;
                    this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_CUSTOM, customParam_ST4);
                    this.option = 33280;
                    int i6 = 33280 | 16;
                    this.option = i6;
                    this.slreader.AsyncStartReading(iArr, 1, i6);
                    return;
                }
                return;
            }
            if (this.mCustomParameter.getStatus() != 2) {
                this.mCustomParameter.setStatus(2);
                Reader reader5 = this.slreader;
                Objects.requireNonNull(reader5);
                Reader.CustomParam_ST customParam_ST5 = reader5.new CustomParam_ST();
                customParam_ST5.ParamName = "Reader/Ex10fastmode";
                byte[] bArr5 = new byte[22];
                bArr5[0] = 0;
                bArr5[1] = 20;
                for (int i7 = 0; i7 < 20; i7++) {
                    bArr5[i7 + 2] = 0;
                }
                customParam_ST5.ParamVal = bArr5;
                this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_CUSTOM, customParam_ST5);
                this.slreader.AsyncStopReading();
                setGen2Decode(this.mCustomParameter.getLowMode());
                Reader reader6 = this.slreader;
                Objects.requireNonNull(reader6);
                Reader.CustomParam_ST customParam_ST6 = reader6.new CustomParam_ST();
                customParam_ST6.ParamName = "Reader/Ex10fastmode";
                byte[] bArr6 = new byte[22];
                bArr6[0] = 1;
                bArr6[1] = 20;
                for (int i8 = 0; i8 < 20; i8++) {
                    bArr6[i8 + 2] = 0;
                }
                customParam_ST6.ParamVal = bArr6;
                this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_CUSTOM, customParam_ST6);
                this.option = 33280;
                int i9 = 33280 | 16;
                this.option = i9;
                this.slreader.AsyncStartReading(iArr, 1, i9);
            }
        }
    }

    private void restart() {
        if (this.restartRunnable == null) {
            this.restartRunnable = new Runnable() { // from class: slr.rfidlib.SLRLib.1
                @Override // java.lang.Runnable
                public void run() {
                    SLRLib.this.stopInventory();
                    SLRLib.this.startInventoryTag();
                    SLRLib.this.mHandler.postDelayed(SLRLib.this.restartRunnable, SLRLib.this.restartTime * 1000);
                }
            };
        }
        this.mHandler.postDelayed(this.restartRunnable, this.restartTime * 1000);
    }

    private void cancelRestart() {
        Runnable runnable;
        Handler handler = this.mHandler;
        if (handler == null || (runnable = this.restartRunnable) == null) {
            return;
        }
        handler.removeCallbacks(runnable);
    }

    @Override // com.uhf.base.UHFManager
    public boolean powerOff() {
        Reader reader = this.slreader;
        if (reader != null) {
            reader.CloseReader();
        }
        super.powerOff();
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public int powerGet() {
        Reader reader = this.slreader;
        Objects.requireNonNull(reader);
        Reader.AntPowerConf antPowerConf = reader.new AntPowerConf();
        Reader.READER_ERR reader_errParamGet = this.slreader.ParamGet(Reader.Mtr_Param.MTR_PARAM_RF_ANTPOWER, antPowerConf);
        Log.d(UHFManager.TAG, "powerGet: " + reader_errParamGet);
        if (reader_errParamGet == Reader.READER_ERR.MT_OK_ERR) {
            return antPowerConf.Powers[0].readPower / 100;
        }
        return 0;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean powerSet(int i) {
        if (i < 5) {
            i = 5;
        }
        if (i > 33) {
            return false;
        }
        if (("T2X".equals(CommonUtil.getSystemProp("ro.product.model")) || this.mKeyInfo.getDeviceCode().equals("T2X") || Settings.System.getInt(con.getContentResolver(), "idata_uhf_service_state", -1) == 2) && i > 30) {
            i = 30;
        }
        Reader reader = this.slreader;
        Objects.requireNonNull(reader);
        Reader.AntPowerConf antPowerConf = reader.new AntPowerConf();
        antPowerConf.antcnt = this.rtype;
        int[] iArr = new int[antPowerConf.antcnt];
        int[] iArr2 = new int[antPowerConf.antcnt];
        int i2 = 0;
        while (i2 < antPowerConf.antcnt) {
            Reader reader2 = this.slreader;
            Objects.requireNonNull(reader2);
            Reader.AntPower antPower = reader2.new AntPower();
            int i3 = i2 + 1;
            antPower.antid = i3;
            short s = (short) (i * 100);
            antPower.readPower = s;
            iArr[i2] = antPower.readPower;
            antPower.writePower = s;
            iArr2[i2] = antPower.writePower;
            antPowerConf.Powers[i2] = antPower;
            i2 = i3;
        }
        Reader.READER_ERR reader_errParamSet = this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_RF_ANTPOWER, antPowerConf);
        Log.d(UHFManager.TAG, "powerSet: " + reader_errParamSet + " power = " + i);
        return reader_errParamSet == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean frequencyModeSet(int i) {
        Reader.Region_Conf region_Conf;
        if (i == 0) {
            region_Conf = Reader.Region_Conf.RG_PRC2;
        } else if (i == 1) {
            region_Conf = Reader.Region_Conf.RG_PRC;
        } else if (i == 2) {
            region_Conf = Reader.Region_Conf.RG_EU3;
        } else {
            if (i != 3) {
                return false;
            }
            region_Conf = Reader.Region_Conf.RG_NA;
        }
        return this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_FREQUENCY_REGION, region_Conf) == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public int frequencyModeGet() {
        int i = 1;
        Reader.Region_Conf[] region_ConfArr = new Reader.Region_Conf[1];
        if (this.slreader.ParamGet(Reader.Mtr_Param.MTR_PARAM_FREQUENCY_REGION, region_ConfArr) != Reader.READER_ERR.MT_OK_ERR) {
            return -1;
        }
        int i2 = AnonymousClass8.$SwitchMap$com$uhf$api$cls$Reader$Region_Conf[region_ConfArr[0].ordinal()];
        if (i2 != 1) {
            i = 2;
            if (i2 != 2) {
                i = 3;
                if (i2 != 3) {
                    return 0;
                }
            }
        }
        return i;
    }

    /* JADX INFO: renamed from: slr.rfidlib.SLRLib$8, reason: invalid class name */
    static /* synthetic */ class AnonymousClass8 {
        static final /* synthetic */ int[] $SwitchMap$com$uhf$api$cls$Reader$Region_Conf;

        static {
            int[] iArr = new int[Reader.Region_Conf.values().length];
            $SwitchMap$com$uhf$api$cls$Reader$Region_Conf = iArr;
            try {
                iArr[Reader.Region_Conf.RG_PRC.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$uhf$api$cls$Reader$Region_Conf[Reader.Region_Conf.RG_EU3.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$uhf$api$cls$Reader$Region_Conf[Reader.Region_Conf.RG_NA.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$uhf$api$cls$Reader$Region_Conf[Reader.Region_Conf.RG_PRC2.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    @Override // com.uhf.base.UHFFunction
    public int frequencyModeGetNotFixedFreq() {
        return frequencyModeGet();
    }

    /* JADX WARN: Removed duplicated region for block: B:80:0x01bb  */
    @Override // com.uhf.base.UHFFunction
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean startInventoryTag() {
        /*
            Method dump skipped, instruction units count: 737
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: slr.rfidlib.SLRLib.startInventoryTag():boolean");
    }

    private void ControlT2XPowerConsumption() {
        if (("T2X".equals(CommonUtil.getSystemProp("ro.product.model")) || this.mKeyInfo.getDeviceCode().equals("T2X") || Settings.System.getInt(con.getContentResolver(), "idata_uhf_service_state", -1) == 2) && this.inventoryModel != 4) {
            Log.d(UHFManager.TAG, "ControlT2XPowerConsumption:");
            String moduleTemp = getModuleTemp();
            if (moduleTemp == null) {
                return;
            }
            Log.d(UHFManager.TAG, "ControlT2XPowerConsumption: temp=" + moduleTemp);
            int i = Integer.parseInt(moduleTemp) > 50 ? 120000 : 300000;
            Runnable runnable = new Runnable() { // from class: slr.rfidlib.SLRLib.5
                @Override // java.lang.Runnable
                public void run() {
                    Log.d(UHFManager.TAG, "run: switching mode now mode ->" + SLRLib.this.inventoryModel);
                    SLRLib.this.stopInventory();
                    SLRLib sLRLib = SLRLib.this;
                    sLRLib.inventoryModelTemp = sLRLib.inventoryModel;
                    SLRLib.this.inventoryModel = 4;
                    SLRLib.this.startInventoryTag();
                    SLRLib.this.runnable = null;
                }
            };
            this.runnable = runnable;
            this.mHandler.postDelayed(runnable, i);
        }
    }

    private void cancelControlT2XPowerConsumption() {
        if ("T2X".equals(CommonUtil.getSystemProp("ro.product.model")) || this.mKeyInfo.getDeviceCode().equals("T2X") || Settings.System.getInt(con.getContentResolver(), "idata_uhf_service_state", -1) == 2) {
            if (this.mHandler != null && this.runnable != null) {
                Log.d(UHFManager.TAG, "cancelControlT2XPowerConsumption: ");
                this.mHandler.removeCallbacks(this.runnable);
                this.runnable = null;
            }
            int i = this.inventoryModelTemp;
            if (i > 0) {
                this.inventoryModel = i;
                this.inventoryModelTemp = -1;
            }
        }
    }

    @Override // com.uhf.base.UHFFunction
    public boolean stopInventory() {
        Reader.READER_ERR reader_errStopReading = Reader.READER_ERR.MT_OK_ERR;
        int i = this.inventoryModel;
        if (i == 0 || i == 1 || i == 4) {
            reader_errStopReading = this.slreader.StopReading();
            this.ifPost = false;
        } else if (i == 2 || i == 5) {
            reader_errStopReading = this.slreader.AsyncStopReading_IT();
        } else if (i == 3 || i == 6) {
            Reader reader = this.slreader;
            Objects.requireNonNull(reader);
            Reader.CustomParam_ST customParam_ST = reader.new CustomParam_ST();
            customParam_ST.ParamName = "Reader/Ex10fastmode";
            byte[] bArr = new byte[22];
            bArr[0] = 0;
            bArr[1] = 20;
            for (int i2 = 0; i2 < 20; i2++) {
                bArr[i2 + 2] = 0;
            }
            customParam_ST.ParamVal = bArr;
            this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_CUSTOM, customParam_ST);
            reader_errStopReading = this.slreader.AsyncStopReading();
            this.ifPost = false;
        }
        cancelControlT2XPowerConsumption();
        return reader_errStopReading == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public String[] readTagFromBuffer() {
        int i = this.inventoryModel;
        String[] strArr = null;
        if (i >= 3 && i != 5 && i != 6) {
            if (i != 7) {
                if (i != 4 && i != 3) {
                    return null;
                }
                this.lockobj.lock();
                if (this.Alstr.size() > 0) {
                    String[] strArr2 = new String[this.Alstr.size() * 3];
                    String[] strArrSplit = this.Alstr.get(0).split(",");
                    strArr2[0] = strArrSplit[0];
                    strArr2[1] = strArrSplit[1];
                    strArr2[2] = strArrSplit[2];
                    this.Alstr.remove(0);
                    strArr = strArr2;
                }
                this.lockobj.unlock();
                return strArr;
            }
            int[] iArr = {0};
            this.slreader.AsyncGetTagCount(iArr);
            if (iArr[0] <= 0) {
                return null;
            }
            Log.d(UHFManager.TAG, "readTagFromBuffer: " + iArr[0]);
            Reader reader = this.slreader;
            Objects.requireNonNull(reader);
            Reader.TAGINFO taginfo = reader.new TAGINFO();
            if (this.slreader.AsyncGetNextTag(taginfo) != Reader.READER_ERR.MT_OK_ERR) {
                return null;
            }
            String[] strArr3 = {Reader.bytes_Hexstr(taginfo.EmbededData), Reader.bytes_Hexstr(taginfo.EpcId), String.valueOf(taginfo.RSSI)};
            if (strArr3[1].length() == 256) {
                strArr3[1] = strArr3[1].substring(0, 24);
            }
            return strArr3;
        }
        int i2 = this.readTagMode;
        if (i2 == 0) {
            this.lockobj.lock();
            if (this.Alstr.size() > 0) {
                strArr = new String[this.Alstr.size() * 3];
                int i3 = 0;
                int i4 = 0;
                while (i3 < this.Alstr.size()) {
                    String[] strArrSplit2 = this.Alstr.get(0).split(",");
                    int i5 = i4 + 1;
                    strArr[i4] = strArrSplit2[0];
                    int i6 = i5 + 1;
                    strArr[i5] = strArrSplit2[1];
                    strArr[i6] = strArrSplit2[2];
                    i3++;
                    i4 = i6 + 1;
                }
                this.Alstr.clear();
            }
            this.lockobj.unlock();
            return strArr;
        }
        if (i2 != 1 && i2 != 2) {
            return null;
        }
        this.lockobj.lock();
        if (this.Alstr.size() > 0) {
            strArr = new String[this.Alstr.size() * 3];
            int i7 = 0;
            int i8 = 0;
            while (i7 < this.Alstr.size()) {
                String[] strArrSplit3 = this.Alstr.get(0).split(",");
                int i9 = i8 + 1;
                strArr[i8] = strArrSplit3[0];
                int i10 = i9 + 1;
                strArr[i9] = strArrSplit3[1];
                strArr[i10] = strArrSplit3[2];
                i7++;
                i8 = i10 + 1;
            }
            this.Alstr.clear();
        }
        this.lockobj.unlock();
        return strArr;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setQuickModeParams(int i, int i2, int i3, int i4, int i5) {
        try {
            this.slreader.Set_IT_Params(Reader.IT_MODE.IT_MODE_E7CT, new Object[]{Integer.valueOf(i), Integer.valueOf(i2), Integer.valueOf(i3), Integer.valueOf(i4), Integer.valueOf(i5)});
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setReadWritePower(int i, int i2) {
        if (i < 5) {
            i = 5;
        }
        if (i > 33) {
            return false;
        }
        if (i2 < 5) {
            i2 = 5;
        }
        if (i2 > 33) {
            return false;
        }
        Reader reader = this.slreader;
        Objects.requireNonNull(reader);
        Reader.AntPowerConf antPowerConf = reader.new AntPowerConf();
        antPowerConf.antcnt = this.rtype;
        int[] iArr = new int[antPowerConf.antcnt];
        int[] iArr2 = new int[antPowerConf.antcnt];
        int i3 = 0;
        while (i3 < antPowerConf.antcnt) {
            Reader reader2 = this.slreader;
            Objects.requireNonNull(reader2);
            Reader.AntPower antPower = reader2.new AntPower();
            int i4 = i3 + 1;
            antPower.antid = i4;
            antPower.readPower = (short) (i * 100);
            iArr[i3] = antPower.readPower;
            antPower.writePower = (short) (i2 * 100);
            iArr2[i3] = antPower.writePower;
            antPowerConf.Powers[i3] = antPower;
            i3 = i4;
        }
        return this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_RF_ANTPOWER, antPowerConf) == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public int[] getReadWritePower() {
        int[] iArr = new int[2];
        Reader reader = this.slreader;
        Objects.requireNonNull(reader);
        Reader.AntPowerConf antPowerConf = reader.new AntPowerConf();
        if (this.slreader.ParamGet(Reader.Mtr_Param.MTR_PARAM_RF_ANTPOWER, antPowerConf) != Reader.READER_ERR.MT_OK_ERR) {
            return null;
        }
        iArr[0] = antPowerConf.Powers[0].readPower / 100;
        iArr[1] = antPowerConf.Powers[0].writePower / 100;
        return iArr;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean filterSet(int i, int i2, int i3, String str, int i4) {
        if (i3 != 0 && str != null && !str.isEmpty()) {
            if (str.trim().length() * 4 != i3) {
                return false;
            }
            Reader reader = this.slreader;
            Objects.requireNonNull(reader);
            Reader.TagFilter_ST tagFilter_ST = reader.new TagFilter_ST();
            tagFilter_ST.bank = i;
            tagFilter_ST.startaddr = i2;
            tagFilter_ST.isInvert = 0;
            int length = str.length();
            if (length == 1 || length % 2 == 1) {
                length++;
            }
            tagFilter_ST.fdata = new byte[length / 2];
            this.slreader.Str2Hex(str, length, tagFilter_ST.fdata);
            tagFilter_ST.flen = i3;
            return this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_TAG_FILTER, tagFilter_ST) == Reader.READER_ERR.MT_OK_ERR;
        }
        this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_TAG_FILTER, null);
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean lockMen(String str, int i, int i2, int i3, String str2, int i4, int i5) {
        Reader.Lock_Type lock_Type;
        if (!filterSet(i, i2, i3, str2, 1)) {
            return false;
        }
        Reader.Lock_Obj lock_Obj = null;
        if (i4 == 1) {
            lock_Obj = Reader.Lock_Obj.LOCK_OBJECT_ACCESS_PASSWD;
            lock_Type = Reader.Lock_Type.ACCESS_PASSWD_LOCK;
        } else if (i4 == 0) {
            lock_Obj = Reader.Lock_Obj.LOCK_OBJECT_KILL_PASSWORD;
            lock_Type = Reader.Lock_Type.KILL_PASSWORD_LOCK;
        } else if (i4 == 2) {
            lock_Obj = Reader.Lock_Obj.LOCK_OBJECT_BANK1;
            lock_Type = Reader.Lock_Type.BANK1_LOCK;
        } else if (i4 == 3) {
            lock_Obj = Reader.Lock_Obj.LOCK_OBJECT_BANK2;
            lock_Type = Reader.Lock_Type.BANK2_LOCK;
        } else if (i4 == 4) {
            lock_Obj = Reader.Lock_Obj.LOCK_OBJECT_BANK3;
            lock_Type = Reader.Lock_Type.BANK3_LOCK;
        } else {
            lock_Type = null;
        }
        byte[] bArr = new byte[4];
        if (!str.equals("")) {
            this.slreader.Str2Hex(str, str.length(), bArr);
        }
        Reader.READER_ERR reader_errLockTag = this.slreader.LockTag(this.opant, (byte) lock_Obj.value(), (short) lock_Type.value(), bArr, (short) this.optime);
        filterSet(i, i2, 0, "", 1);
        return reader_errLockTag == Reader.READER_ERR.MT_OK_ERR;
    }

    /* JADX WARN: Removed duplicated region for block: B:22:0x004b  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0082  */
    /* JADX WARN: Removed duplicated region for block: B:27:? A[RETURN, SYNTHETIC] */
    @Override // com.uhf.base.UHFFunction
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean unlockMen(java.lang.String r14, int r15, int r16, int r17, java.lang.String r18, int r19, int r20) {
        /*
            r13 = this;
            r6 = r13
            r7 = r14
            r8 = r19
            r5 = 1
            r0 = r13
            r1 = r15
            r2 = r16
            r3 = r17
            r4 = r18
            boolean r0 = r0.filterSet(r1, r2, r3, r4, r5)
            r9 = 0
            if (r0 != 0) goto L15
            return r9
        L15:
            r0 = 4
            r10 = 1
            r1 = 0
            if (r8 != r10) goto L21
            com.uhf.api.cls.Reader$Lock_Obj r1 = com.uhf.api.cls.Reader.Lock_Obj.LOCK_OBJECT_ACCESS_PASSWD
            com.uhf.api.cls.Reader$Lock_Type r2 = com.uhf.api.cls.Reader.Lock_Type.ACCESS_PASSWD_UNLOCK
        L1e:
            r8 = r1
            r11 = r2
            goto L41
        L21:
            if (r8 != 0) goto L28
            com.uhf.api.cls.Reader$Lock_Obj r1 = com.uhf.api.cls.Reader.Lock_Obj.LOCK_OBJECT_KILL_PASSWORD
            com.uhf.api.cls.Reader$Lock_Type r2 = com.uhf.api.cls.Reader.Lock_Type.KILL_PASSWORD_UNLOCK
            goto L1e
        L28:
            r2 = 2
            if (r8 != r2) goto L30
            com.uhf.api.cls.Reader$Lock_Obj r1 = com.uhf.api.cls.Reader.Lock_Obj.LOCK_OBJECT_BANK1
            com.uhf.api.cls.Reader$Lock_Type r2 = com.uhf.api.cls.Reader.Lock_Type.BANK1_UNLOCK
            goto L1e
        L30:
            r2 = 3
            if (r8 != r2) goto L38
            com.uhf.api.cls.Reader$Lock_Obj r1 = com.uhf.api.cls.Reader.Lock_Obj.LOCK_OBJECT_BANK2
            com.uhf.api.cls.Reader$Lock_Type r2 = com.uhf.api.cls.Reader.Lock_Type.BANK2_UNLOCK
            goto L1e
        L38:
            if (r8 != r0) goto L3f
            com.uhf.api.cls.Reader$Lock_Obj r1 = com.uhf.api.cls.Reader.Lock_Obj.LOCK_OBJECT_BANK3
            com.uhf.api.cls.Reader$Lock_Type r2 = com.uhf.api.cls.Reader.Lock_Type.BANK3_UNLOCK
            goto L1e
        L3f:
            r8 = r1
            r11 = r8
        L41:
            byte[] r12 = new byte[r0]
            java.lang.String r0 = ""
            boolean r0 = r14.equals(r0)
            if (r0 != 0) goto L54
            com.uhf.api.cls.Reader r0 = r6.slreader
            int r1 = r14.length()
            r0.Str2Hex(r14, r1, r12)
        L54:
            r3 = 0
            r5 = 1
            java.lang.String r4 = ""
            r0 = r13
            r1 = r15
            r2 = r16
            r0.filterSet(r1, r2, r3, r4, r5)
            com.uhf.api.cls.Reader r0 = r6.slreader
            int r1 = r6.opant
            int r2 = r8.value()
            byte r2 = (byte) r2
            int r3 = r11.value()
            short r3 = (short) r3
            int r4 = r6.optime
            short r4 = (short) r4
            r14 = r0
            r15 = r1
            r16 = r2
            r17 = r3
            r18 = r12
            r19 = r4
            com.uhf.api.cls.Reader$READER_ERR r0 = r14.LockTag(r15, r16, r17, r18, r19)
            com.uhf.api.cls.Reader$READER_ERR r1 = com.uhf.api.cls.Reader.READER_ERR.MT_OK_ERR
            if (r0 != r1) goto L83
            r9 = r10
        L83:
            return r9
        */
        throw new UnsupportedOperationException("Method not decompiled: slr.rfidlib.SLRLib.unlockMen(java.lang.String, int, int, int, java.lang.String, int, int):boolean");
    }

    @Override // com.uhf.base.UHFFunction
    public boolean writeDataToEpc(String str, int i, int i2, String str2) {
        byte[] bArr = new byte[4];
        if (!str.equals("")) {
            this.slreader.Str2Hex(str, str.length(), bArr);
        }
        if (str2.length() % 2 != 0) {
            return false;
        }
        int length = str2.length() / 2;
        byte[] bArr2 = new byte[length];
        this.slreader.Str2Hex(str2, str2.length(), bArr2);
        return this.slreader.WriteTagEpcEx(this.opant, bArr2, length, bArr, (short) this.optime) == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean writeTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6, String str3) {
        if (!filterSet(i, i2, i3, str2, 1)) {
            return false;
        }
        byte[] bArr = new byte[4];
        if (!str.equals("")) {
            this.slreader.Str2Hex(str, str.length(), bArr);
        }
        if (str3.length() % 2 != 0) {
            return false;
        }
        int length = str3.length() / 2;
        byte[] bArr2 = new byte[length];
        this.slreader.Str2Hex(str3, str3.length(), bArr2);
        Reader.READER_ERR reader_errWriteTagData = this.slreader.WriteTagData(this.opant, (char) i4, i5, bArr2, length, bArr, (short) this.optime);
        Log.d(UHFManager.TAG, "writeTag: " + reader_errWriteTagData);
        filterSet(i, i2, 0, "", 1);
        return reader_errWriteTagData == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public String readTag(String str, int i, int i2, int i3, String str2, int i4, int i5, int i6) {
        Reader.READER_ERR reader_errGetTagData;
        if (!filterSet(i, i2, i3, str2, 1)) {
            return null;
        }
        byte[] bArr = new byte[4];
        if (!str.equals("")) {
            this.slreader.Str2Hex(str, str.length(), bArr);
        }
        int i7 = i6 * 2;
        byte[] bArr2 = new byte[i7];
        Reader.READER_ERR reader_err = Reader.READER_ERR.MT_OK_ERR;
        int i8 = 1;
        do {
            reader_errGetTagData = this.slreader.GetTagData(this.opant, (char) i4, i5, i6, bArr2, bArr, (short) this.optime);
            i8--;
            if (i8 < 0) {
                break;
            }
        } while (reader_errGetTagData != Reader.READER_ERR.MT_OK_ERR);
        Log.d(UHFManager.TAG, "readTag: " + reader_errGetTagData);
        filterSet(i, i2, 0, "", 1);
        if (reader_errGetTagData != Reader.READER_ERR.MT_OK_ERR) {
            return null;
        }
        char[] cArr = new char[i7 * 2];
        this.slreader.Hex2Str(bArr2, i7, cArr);
        return String.valueOf(cArr);
    }

    @Override // com.uhf.base.UHFFunction
    public boolean killTag(String str, int i, int i2, int i3, String str2) {
        if (!filterSet(i, i2, i3, str2, 1)) {
            return false;
        }
        byte[] bArr = new byte[4];
        if (!str.equals("")) {
            this.slreader.Str2Hex(str, str.length(), bArr);
        }
        Reader.READER_ERR reader_errKillTag = this.slreader.KillTag(this.opant, bArr, (short) this.optime);
        filterSet(i, i2, 0, "", 1);
        return reader_errKillTag == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public String hardwareVerGet() {
        Reader reader = this.slreader;
        Objects.requireNonNull(reader);
        Reader.ReaderVersion readerVersion = reader.new ReaderVersion();
        return this.slreader.ParamGet(Reader.Mtr_Param.MTR_PARAM_READER_VERSION, readerVersion) == Reader.READER_ERR.MT_OK_ERR ? readerVersion.hardwareVer : "";
    }

    @Override // com.uhf.base.UHFFunction
    public String firmwareVerGet() {
        Reader reader = this.slreader;
        Objects.requireNonNull(reader);
        Reader.ReaderVersion readerVersion = reader.new ReaderVersion();
        return this.slreader.ParamGet(Reader.Mtr_Param.MTR_PARAM_READER_VERSION, readerVersion) == Reader.READER_ERR.MT_OK_ERR ? readerVersion.softwareVer : "";
    }

    @Override // com.uhf.base.UHFFunction
    public boolean updateFirmware(String str, String str2) {
        Reader.READER_ERR reader_err = Reader.READER_ERR.MT_OK_ERR;
        Reader reader = this.slreader;
        if (reader != null) {
            reader.CloseReader();
        }
        return Reader.FirmwareLoadFromSerialPort(this.mKeyInfo.getSerialPortName(), str) == Reader.READER_ERR.MT_OK_ERR && this.slreader.InitReader_Notype(this.mKeyInfo.getSerialPortName(), this.rtype) == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean readTagModeSet(int i, int i2, int i3, int i4) {
        if (i < 0 || i > 3) {
            return false;
        }
        this.readTagMode = i;
        Reader reader = this.slreader;
        Objects.requireNonNull(reader);
        Reader.EmbededData_ST embededData_ST = reader.new EmbededData_ST();
        if (i == 1) {
            embededData_ST.accesspwd = null;
            embededData_ST.bank = 2;
            embededData_ST.startaddr = 0;
            embededData_ST.bytecnt = 12;
        } else if (i == 2) {
            embededData_ST.accesspwd = null;
            embededData_ST.bank = 3;
            embededData_ST.startaddr = i2;
            if (i3 > 32) {
                i3 = 32;
            }
            if (i3 == 0) {
                i3 = 6;
            }
            embededData_ST.bytecnt = i3 * 2;
        } else {
            embededData_ST = null;
        }
        this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_TAG_EMBEDEDDATA, embededData_ST);
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public int readTagModeGet() {
        return this.readTagMode;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$ArrayArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:593)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // com.uhf.base.UHFFunction
    public boolean sessionModeSet(int i) {
        return i >= 0 && i < 4 && this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_POTL_GEN2_SESSION, new int[]{i}) == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public int sessionModeGet() {
        int[] iArr = {-1};
        if (this.slreader.ParamGet(Reader.Mtr_Param.MTR_PARAM_POTL_GEN2_SESSION, iArr) != Reader.READER_ERR.MT_OK_ERR) {
            return -1;
        }
        return iArr[0];
    }

    @Override // com.uhf.base.UHFFunction
    public boolean slrInventoryModeSet(int i) {
        if (i < 0 || i > 6) {
            return false;
        }
        this.inventoryModel = i;
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public int slrInventoryModelGet() {
        return this.inventoryModel;
    }

    @Override // com.uhf.base.UHFFunction
    public String getModuleTemp() {
        int[] iArr = {0};
        if (this.slreader.ParamGet(Reader.Mtr_Param.MTR_PARAM_RF_TEMPERATURE, iArr) == Reader.READER_ERR.MT_OK_ERR) {
            return String.valueOf(iArr[0]);
        }
        return null;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean setWriteMode(int i) {
        return this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_POTL_GEN2_WRITEMODE, new int[]{i}) == Reader.READER_ERR.MT_OK_ERR;
    }

    @Override // com.uhf.base.UHFFunction
    public boolean inventoryWaitTime_Set(int i, int i2, boolean z) {
        this.readtimout = i;
        this.sleep = i2;
        return true;
    }

    @Override // com.uhf.base.UHFFunction
    public int[] inventoryWaitTime_Get() {
        return new int[]{this.readtimout, this.sleep};
    }

    @Override // com.uhf.base.UHFFunction
    public int frequenceRange_Set(int i, int i2, int[] iArr, int i3) {
        Reader reader = this.slreader;
        Objects.requireNonNull(reader);
        Reader.HoptableData_ST hoptableData_ST = reader.new HoptableData_ST();
        hoptableData_ST.lenhtb = i2;
        hoptableData_ST.htb = iArr;
        return this.slreader.ParamSet(Reader.Mtr_Param.MTR_PARAM_FREQUENCY_HOPTABLE, hoptableData_ST) == Reader.READER_ERR.MT_OK_ERR ? 1 : 0;
    }

    @Override // com.uhf.base.UHFFunction
    public int[] frequenceRange_Get() {
        Reader reader = this.slreader;
        Objects.requireNonNull(reader);
        Reader.HoptableData_ST hoptableData_ST = reader.new HoptableData_ST();
        if (this.slreader.ParamGet(Reader.Mtr_Param.MTR_PARAM_FREQUENCY_HOPTABLE, hoptableData_ST) != Reader.READER_ERR.MT_OK_ERR) {
            return null;
        }
        int[] iArr = hoptableData_ST.htb;
        HashSet hashSet = new HashSet();
        int i = 0;
        for (int i2 : iArr) {
            if (i2 != 0) {
                hashSet.add(Integer.valueOf(i2));
            }
        }
        int[] iArr2 = new int[hashSet.size()];
        Iterator it = hashSet.iterator();
        while (it.hasNext()) {
            iArr2[i] = ((Integer) it.next()).intValue();
            i++;
        }
        return iArr2;
    }

    @Override // com.uhf.base.UHFFunction
    public String getUHFModuleType() {
        Reader reader = this.slreader;
        Objects.requireNonNull(reader);
        Reader.HardwareDetails hardwareDetails = reader.new HardwareDetails();
        if (this.slreader.GetHardwareDetails(hardwareDetails) != Reader.READER_ERR.MT_OK_ERR || hardwareDetails.module == null || hardwareDetails.module.name() == null) {
            return null;
        }
        return hardwareDetails.module.name();
    }
}
