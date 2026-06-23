package com.uhf.event;

import android.os.SystemClock;
import com.uhf.uhfdemo.MyApp;
import com.uhf.util.MLog;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class GetRFIDThread extends Thread {
    private BackResult ba;
    private boolean flag;
    private boolean ifPostMsg;
    private boolean lockPostTag;
    private long sTime;
    private boolean searchTag;

    private GetRFIDThread() {
        this.ifPostMsg = false;
        this.flag = true;
        this.lockPostTag = false;
    }

    public static GetRFIDThread getInstance() {
        return MySingleton.instance;
    }

    static class MySingleton {
        static final GetRFIDThread instance = new GetRFIDThread();

        MySingleton() {
        }
    }

    public void setBackResult(BackResult backResult) {
        this.ba = backResult;
    }

    public boolean isIfPostMsg() {
        return this.ifPostMsg;
    }

    public void destoryThread() {
        this.flag = false;
    }

    public void setIfPostMsg(boolean z) {
        if (z) {
            this.sTime = SystemClock.elapsedRealtime();
        }
        this.ifPostMsg = z;
    }

    public void setSearchTag(boolean z) {
        this.searchTag = z;
    }

    public void setLockPostTag(boolean z) {
        this.lockPostTag = z;
    }

    public boolean getLockPostTag() {
        return this.lockPostTag;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public void run() {
        long j = 0;
        long j2 = 0;
        long j3 = 0;
        while (this.flag) {
            if (this.ifPostMsg) {
                if (j == 0) {
                    long j4 = this.sTime;
                    if (j4 != 0) {
                        j = j4;
                    }
                }
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                if (jElapsedRealtime - j >= 1000 && j != 0) {
                    this.ba.postInventoryRate(j2);
                    j2 = 0;
                    j = jElapsedRealtime;
                }
                String[] tagFromBuffer = MyApp.getMyApp().getUhfMangerImpl().readTagFromBuffer();
                if (tagFromBuffer != null) {
                    MLog.e("epcFottest = " + Arrays.toString(tagFromBuffer));
                    if (MyApp.powerSize != 0) {
                        if (MyApp.isZhuYanCustom) {
                            if (MyApp.isZhuYanCustomReading) {
                                if (tagFromBuffer[1].startsWith("582004")) {
                                    j2++;
                                    this.ba.postResult(tagFromBuffer);
                                }
                            } else {
                                j2++;
                                this.ba.postResult(tagFromBuffer);
                            }
                        } else {
                            j2++;
                            this.ba.postResult(tagFromBuffer);
                        }
                        j3 = 0;
                    }
                } else if (this.searchTag) {
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    if (jCurrentTimeMillis - j3 > 2000 && j3 != 0) {
                        this.ba.postResult(null);
                    }
                    if (j3 == 0) {
                        j3 = jCurrentTimeMillis;
                    }
                }
            } else if (this.lockPostTag) {
                String[] tagFromBuffer2 = MyApp.getMyApp().getUhfMangerImpl().readTagFromBuffer();
                MLog.e("epcFottest = " + tagFromBuffer2);
                if (tagFromBuffer2 != null) {
                    this.ba.postResult(tagFromBuffer2);
                }
            } else if (j2 != 0) {
                this.sTime = 0L;
                j = 0;
                j2 = 0;
            }
        }
    }
}
