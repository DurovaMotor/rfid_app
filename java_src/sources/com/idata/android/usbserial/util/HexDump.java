package com.idata.android.usbserial.util;

import java.security.InvalidParameterException;

/* JADX INFO: loaded from: classes.dex */
public class HexDump {
    private static final char[] HEX_DIGITS = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};

    public static byte[] toByteArray(byte b2) {
        return new byte[]{b2};
    }

    public static byte[] toByteArray(int i) {
        return new byte[]{(byte) ((i >> 24) & 255), (byte) ((i >> 16) & 255), (byte) ((i >> 8) & 255), (byte) (i & 255)};
    }

    public static byte[] toByteArray(short s) {
        return new byte[]{(byte) ((s >> 8) & 255), (byte) (s & 255)};
    }

    public static String dumpHexString(byte[] bArr) {
        return dumpHexString(bArr, 0, bArr.length);
    }

    public static String dumpHexString(byte[] bArr, int i, int i2) {
        StringBuilder sb = new StringBuilder();
        byte[] bArr2 = new byte[8];
        int i3 = i;
        int i4 = 0;
        while (i3 < i + i2) {
            if (i4 == 8) {
                for (int i5 = 0; i5 < 8; i5++) {
                    if (bArr2[i5] > 32 && bArr2[i5] < 126) {
                        sb.append(new String(bArr2, i5, 1));
                    } else {
                        sb.append(".");
                    }
                }
                sb.append("\n");
                i4 = 0;
            }
            byte b2 = bArr[i3];
            sb.append(HEX_DIGITS[(b2 >>> 4) & 15]);
            sb.append(HEX_DIGITS[b2 & 15]);
            sb.append(" ");
            bArr2[i4] = b2;
            i3++;
            i4++;
        }
        for (int i6 = 0; i6 < 8 - i4; i6++) {
            sb.append("   ");
        }
        for (int i7 = 0; i7 < i4; i7++) {
            if (bArr2[i7] > 32 && bArr2[i7] < 126) {
                sb.append(new String(bArr2, i7, 1));
            } else {
                sb.append(".");
            }
        }
        return sb.toString();
    }

    public static String toHexString(byte b2) {
        return toHexString(toByteArray(b2));
    }

    public static String toHexString(byte[] bArr) {
        return toHexString(bArr, 0, bArr.length);
    }

    public static String toHexString(byte[] bArr, int i, int i2) {
        int i3 = 0;
        char[] cArr = new char[i2 > 0 ? (i2 * 3) - 1 : 0];
        for (int i4 = i; i4 < i + i2; i4++) {
            if (i4 > i) {
                cArr[i3] = ' ';
                i3++;
            }
            byte b2 = bArr[i4];
            int i5 = i3 + 1;
            char[] cArr2 = HEX_DIGITS;
            cArr[i3] = cArr2[(b2 >>> 4) & 15];
            i3 = i5 + 1;
            cArr[i5] = cArr2[b2 & 15];
        }
        return new String(cArr);
    }

    public static String toHexString(int i) {
        return toHexString(toByteArray(i));
    }

    public static String toHexString(short s) {
        return toHexString(toByteArray(s));
    }

    private static int toByte(char c) {
        if (c >= '0' && c <= '9') {
            return c - '0';
        }
        char c2 = 'A';
        if (c < 'A' || c > 'F') {
            c2 = 'a';
            if (c < 'a' || c > 'f') {
                throw new InvalidParameterException("Invalid hex char '" + c + "'");
            }
        }
        return (c - c2) + 10;
    }

    public static byte[] hexStringToByteArray(String str) {
        int length = str.length();
        byte[] bArr = new byte[(length + 1) / 3];
        for (int i = 0; i < length; i += 3) {
            bArr[i / 3] = (byte) ((toByte(str.charAt(i)) << 4) | toByte(str.charAt(i + 1)));
        }
        return bArr;
    }
}
