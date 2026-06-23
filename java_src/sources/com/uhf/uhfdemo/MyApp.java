package com.uhf.uhfdemo;

import android.app.Application;
import android.media.AudioManager;
import android.media.SoundPool;
import com.example.iscandemo.iScanInterface;
import com.tencent.mmkv.MMKV;
import com.uhf.base.UHFManager;
import com.uhf.util.MLog;
import com.uhf.util.MyCrashHandler;

/* JADX INFO: loaded from: classes.dex */
public class MyApp extends Application {
    private static MyApp myApp;
    private iScanInterface miScanInterface;
    private int soundID;
    private SoundPool soundPool;
    private UHFManager uhfMangerImpl;
    public float volume = 1.0f;
    public static byte[] UHF = {1, 2, 3};
    public static boolean ifOpenSound = false;
    public static int currentInvtDataType = -1;
    public static boolean ifSupportR2000Fun = true;
    public static boolean if5100Module = false;
    public static boolean if7100Module = false;
    public static boolean ifRMModule = false;
    public static boolean ifLockTagRead = false;
    public static boolean ifUM510 = false;
    public static boolean ifASCII = false;
    public static boolean ifAutoStopLabel = false;
    public static int stopLabelTime = -1;
    public static int protocolType = 1;
    public static boolean ifFirst = true;
    public static int powerSize = 5;
    public static boolean powerChange = false;
    public static int MaxPower = 33;
    public static boolean saveSet = true;
    public static boolean isShangHaiTaoPinCustom = false;
    public static boolean isZhuYanCustom = false;
    public static boolean isZhuYanCustomReading = false;
    public static boolean isLowPower = false;
    public static boolean isChangeBaud = false;

    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        myApp = this;
        MMKV.initialize(this);
        MLog.ifShown = isApkInDebug();
        SoundPool soundPool = new SoundPool(10, 3, 5);
        this.soundPool = soundPool;
        this.soundID = soundPool.load(this, R.raw.beep, 1);
        MyCrashHandler.getInstance().init(this);
    }

    public static MyApp getMyApp() {
        return myApp;
    }

    public void setUhfMangerImpl(UHFManager uHFManager) {
        this.uhfMangerImpl = uHFManager;
    }

    public UHFManager getUhfMangerImpl() {
        return this.uhfMangerImpl;
    }

    public iScanInterface getiScanInterface() {
        return this.miScanInterface;
    }

    public void playSound() {
        SoundPool soundPool = this.soundPool;
        int i = this.soundID;
        float f = this.volume;
        soundPool.play(i, f, f, 0, 1, 1.0f);
    }

    public void setVolume(float f) {
        if (((AudioManager) getSystemService("audio")).getStreamVolume(1) > 6) {
            this.volume = f;
            this.soundPool.setVolume(this.soundID, f, f);
        }
    }

    private boolean isApkInDebug() {
        try {
            return (getApplicationInfo().flags & 2) != 0;
        } catch (Exception unused) {
            return false;
        }
    }
}
