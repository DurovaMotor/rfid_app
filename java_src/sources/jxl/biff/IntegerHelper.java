package jxl.biff;

import androidx.core.internal.view.SupportMenu;
import androidx.core.view.MotionEventCompat;
import com.uhf.api.cls.R2000Command;

/* JADX INFO: loaded from: classes.dex */
public final class IntegerHelper {
    public static int getInt(byte b2, byte b3) {
        return (b2 & R2000Command.headerCode) | ((b3 & R2000Command.headerCode) << 8);
    }

    public static short getShort(byte b2, byte b3) {
        return (short) (((short) (b2 & R2000Command.headerCode)) | (((short) (b3 & R2000Command.headerCode)) << 8));
    }

    public static byte[] getTwoBytes(int i) {
        return new byte[]{(byte) (i & 255), (byte) ((i & MotionEventCompat.ACTION_POINTER_INDEX_MASK) >> 8)};
    }

    private IntegerHelper() {
    }

    public static int getInt(byte b2, byte b3, byte b4, byte b5) {
        return getInt(b2, b3) | (getInt(b4, b5) << 16);
    }

    public static byte[] getFourBytes(int i) {
        byte[] bArr = new byte[4];
        int i2 = 65535 & i;
        int i3 = (i & SupportMenu.CATEGORY_MASK) >> 16;
        getTwoBytes(i2, bArr, 0);
        getTwoBytes(i3, bArr, 2);
        return bArr;
    }

    public static void getTwoBytes(int i, byte[] bArr, int i2) {
        bArr[i2] = (byte) (i & 255);
        bArr[i2 + 1] = (byte) ((i & MotionEventCompat.ACTION_POINTER_INDEX_MASK) >> 8);
    }

    public static void getFourBytes(int i, byte[] bArr, int i2) {
        byte[] fourBytes = getFourBytes(i);
        bArr[i2] = fourBytes[0];
        bArr[i2 + 1] = fourBytes[1];
        bArr[i2 + 2] = fourBytes[2];
        bArr[i2 + 3] = fourBytes[3];
    }
}
