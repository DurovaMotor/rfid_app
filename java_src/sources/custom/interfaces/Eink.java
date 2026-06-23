package custom.interfaces;

import android.os.SystemClock;
import android.util.Log;
import com.uhf.base.UHFManager;
import com.uhf.base.UHFModuleType;

/* JADX INFO: loaded from: classes.dex */
public class Eink {
    public UHFManager uhfManager = UHFManager.getUHFImplSigleInstance(UHFModuleType.SLR_MODULE);

    public boolean powerOn() {
        return this.uhfManager.powerOn();
    }

    public boolean powerOff() {
        return this.uhfManager.powerOff();
    }

    public boolean powerSet(int i) {
        return this.uhfManager.powerSet(i);
    }

    public int powerGet() {
        return this.uhfManager.powerGet();
    }

    public boolean setWriteMode(int i) {
        return this.uhfManager.setWriteMode(i);
    }

    public boolean writeTag(int i, String str) {
        int length = str.length() / 4;
        int i2 = i + 620756992;
        boolean zWriteTag = this.uhfManager.writeTag("00000000", 0, 0, 0, "00000000", 3, i2, length, str);
        Log.e("TAG", "writeTag: " + zWriteTag);
        if (!zWriteTag) {
            int i3 = 0;
            while (i3 < 10) {
                SystemClock.sleep(200L);
                if (zWriteTag) {
                    break;
                }
                int i4 = i3;
                zWriteTag = this.uhfManager.writeTag("00000000", 0, 0, 0, "00000000", 3, i2, length, str);
                Log.e("TAG", "writeTag: " + zWriteTag);
                if (i4 >= 9 && !zWriteTag) {
                    return false;
                }
                i3 = i4 + 1;
            }
        }
        return zWriteTag;
    }

    public String readTag(int i, int i2) {
        return this.uhfManager.readTag("00000000", 0, 0, 0, "00000000", 3, i + 620756992, i2);
    }

    public void startInventoryTag() {
        this.uhfManager.slrInventoryModeSet(4);
        this.uhfManager.startInventoryTag();
    }

    public String[] readTagFromBuffer() {
        return this.uhfManager.readTagFromBuffer();
    }

    public boolean stopInventory() {
        return this.uhfManager.stopInventory();
    }
}
