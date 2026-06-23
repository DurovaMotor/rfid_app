package b;

import android.util.Log;
import androidx.core.view.MotionEventCompat;
import com.idata.gg.reader.api.protocol.gx.EnumG;
import com.uhf.api.cls.R2000Command;

/* JADX INFO: loaded from: classes.dex */
public class a {
    public static String a(Byte b2) {
        return String.format("%02x", b2).toUpperCase();
    }

    public static String a(byte[] bArr) {
        StringBuilder sb = new StringBuilder("");
        for (byte b2 : bArr) {
            String hexString = Integer.toHexString(b2 & R2000Command.headerCode);
            if (hexString.length() == 1) {
                hexString = "0" + hexString;
            }
            sb.append(hexString);
            sb.append(" ");
        }
        return sb.toString().toUpperCase().trim();
    }

    public static String b(String str) {
        if (str == null) {
            return null;
        }
        return str.replaceAll(" ", "");
    }

    public static Integer b(Byte b2) {
        return Integer.valueOf(b2.byteValue() & R2000Command.headerCode);
    }

    public static int a(byte[] bArr, int i) {
        int i2;
        int i3;
        int i4;
        if (i == 1) {
            return bArr[0] & R2000Command.headerCode;
        }
        if (i != 2) {
            if (i == 3) {
                i2 = (bArr[2] & R2000Command.headerCode) | ((bArr[1] << 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK);
                i4 = bArr[0] << 16;
            } else {
                if (i != 4) {
                    return 0;
                }
                i2 = (bArr[3] & R2000Command.headerCode) | (65280 & (bArr[2] << 8)) | ((bArr[1] << 16) & 16711680);
                i4 = bArr[0] << 24;
            }
            i3 = i4 & 16711680;
        } else {
            i2 = bArr[1] & R2000Command.headerCode;
            i3 = (bArr[0] << 8) & MotionEventCompat.ACTION_POINTER_INDEX_MASK;
        }
        return i2 | i3;
    }

    public static byte[] b(byte[] bArr) {
        Log.e("TAG", "selectbyte: " + a(bArr));
        int length = bArr.length;
        boolean z = true;
        int i = 0;
        int i2 = 1;
        while (z) {
            int i3 = length - i2;
            if (bArr[i3] == 0) {
                i2++;
            } else {
                i = i3 + 1;
                z = false;
            }
        }
        byte[] bArr2 = new byte[i];
        System.arraycopy(bArr, 0, bArr2, 0, i);
        Log.e("TAG", "selectbyte: " + a(bArr2));
        return bArr2;
    }

    public static byte[] a(String str) {
        String strReplace = str.replace(" ", "").replace("#", "");
        int length = strReplace.length() / 2;
        byte[] bArr = new byte[length];
        for (int i = 0; i < length; i++) {
            int i2 = i * 2;
            try {
                bArr[i] = (byte) (Integer.parseInt(strReplace.substring(i2, i2 + 2), 16) & 255);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return bArr;
    }

    public static String a(int i, int i2) {
        String hexString = Integer.toHexString(i);
        if (i2 == 1) {
            if (hexString.length() != 1) {
                return hexString;
            }
            return "0" + hexString;
        }
        if (i2 == 2) {
            if (hexString.length() == 1) {
                return "000" + hexString;
            }
            if (hexString.length() == 2) {
                return "00" + hexString;
            }
            if (hexString.length() != 3) {
                return hexString;
            }
            return "0" + hexString;
        }
        if (i2 == 3) {
            if (hexString.length() == 1) {
                return "00000" + hexString;
            }
            if (hexString.length() == 2) {
                return EnumG.MSG_TYPE_BIT_ERROR + hexString;
            }
            if (hexString.length() == 3) {
                return "000" + hexString;
            }
            if (hexString.length() == 4) {
                return "00" + hexString;
            }
            if (hexString.length() != 5) {
                return hexString;
            }
            return "0" + hexString;
        }
        if (i2 != 4) {
            return hexString;
        }
        if (hexString.length() == 1) {
            return "0000000" + hexString;
        }
        if (hexString.length() == 2) {
            return "000000" + hexString;
        }
        if (hexString.length() == 3) {
            return "00000" + hexString;
        }
        if (hexString.length() == 4) {
            return EnumG.MSG_TYPE_BIT_ERROR + hexString;
        }
        if (hexString.length() == 5) {
            return "000" + hexString;
        }
        if (hexString.length() == 6) {
            return "00" + hexString;
        }
        if (hexString.length() != 7) {
            return hexString;
        }
        return "0" + hexString;
    }
}
