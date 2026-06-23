package com.uhf.util;

import android.text.TextUtils;
import android.util.Log;
import com.idata.gg.reader.api.protocol.gx.EnumG;

/* JADX INFO: loaded from: classes.dex */
public class DataConversionUtils {
    public static String GetCompanyPrefix(String str) {
        return "";
    }

    private static int GetCompanyPrefixLength(int i, int i2) {
        if (i2 == 1) {
            switch (i) {
                case 0:
                    return 40;
                case 1:
                    return 37;
                case 2:
                    return 34;
                case 3:
                    return 30;
                case 4:
                    return 27;
                case 5:
                    return 24;
                case 6:
                    return 20;
            }
        }
        if (i2 != 2) {
            return 0;
        }
        switch (i) {
            case 0:
                return 12;
            case 1:
                return 11;
            case 2:
                return 10;
            case 3:
                return 9;
            case 4:
                return 8;
            case 5:
                return 7;
            case 6:
                return 6;
            default:
                return 0;
        }
    }

    private static String HexToBin(String str) {
        String str2;
        StringBuilder sb = new StringBuilder();
        int length = str.length() % 4;
        if (length != 0) {
            if (length == 1) {
                str = "000" + str;
            } else if (length == 2) {
                str = "00" + str;
            } else if (length != 3) {
                str = "";
            } else {
                str = "0" + str;
            }
        }
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        for (int i = 0; i < str.length(); i++) {
            char cCharAt = str.charAt(i);
            switch (cCharAt) {
                case '0':
                    str2 = EnumG.MSG_TYPE_BIT_ERROR;
                    break;
                case '1':
                    str2 = EnumG.MSG_TYPE_BIT_APP;
                    break;
                case '2':
                    str2 = EnumG.MSG_TYPE_BIT_BASE;
                    break;
                case '3':
                    str2 = EnumG.MSG_TYPE_BIT_LOG;
                    break;
                case '4':
                    str2 = EnumG.MSG_TYPE_BIT_UPDATE;
                    break;
                case '5':
                    str2 = EnumG.MSG_TYPE_BIT_TEST;
                    break;
                case '6':
                    str2 = "0110";
                    break;
                case '7':
                    str2 = "0111";
                    break;
                case '8':
                    str2 = "1000";
                    break;
                case '9':
                    str2 = "1001";
                    break;
                default:
                    switch (cCharAt) {
                        case 'A':
                            str2 = "1010";
                            break;
                        case 'B':
                            str2 = "1011";
                            break;
                        case 'C':
                            str2 = "1100";
                            break;
                        case 'D':
                            str2 = "1101";
                            break;
                        case 'E':
                            str2 = "1110";
                            break;
                        case 'F':
                            str2 = "1111";
                            break;
                        default:
                            return null;
                    }
                    break;
            }
            sb.append(str2);
        }
        return sb.toString();
    }

    private static int BinaryToDecimal(String str) {
        return Integer.parseInt(str, 2);
    }

    public static int CalculateCheckDigit(String str) {
        int i = 3;
        int i2 = 0;
        for (int length = str.length(); length > 0; length--) {
            i2 += Integer.parseInt(str.substring(length - 1, length)) * i;
            i = 4 - i;
        }
        return (1000 - i2) % 10;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static String Decode(String str) {
        if (str.length() == 0) {
            return null;
        }
        String strHexToBin = HexToBin(str);
        if (TextUtils.isEmpty(strHexToBin)) {
            return null;
        }
        Log.e("TAG", "Decode: " + strHexToBin);
        String strSubstring = strHexToBin.substring(0, strHexToBin.substring(0, 2).equals("00") ? 8 : 2);
        byte b2 = -1;
        int iHashCode = strSubstring.hashCode();
        if (iHashCode != 1567) {
            switch (iHashCode) {
                case -1144387552:
                    if (strSubstring.equals("00110000")) {
                        b2 = 0;
                    }
                    break;
                case -1144387551:
                    if (strSubstring.equals("00110001")) {
                        b2 = 2;
                    }
                    break;
            }
        } else if (strSubstring.equals("10")) {
            b2 = 1;
        }
        if (b2 != 0) {
            if (b2 != 1) {
                return null;
            }
            String strGetCompanyPrefix = GetCompanyPrefix(String.valueOf(BinaryToDecimal(strHexToBin.substring(5, 19))));
            int length = 13 - strGetCompanyPrefix.length();
            String strPadRight = padRight(String.valueOf(BinaryToDecimal(strHexToBin.substring(19, 39))), length, '0');
            String str2 = strPadRight.substring(0, 1) + strGetCompanyPrefix + strPadRight.substring(1, length);
            return str2 + String.valueOf(CalculateCheckDigit(str2));
        }
        int iBinaryToDecimal = BinaryToDecimal(strHexToBin.substring(11, 14));
        int iGetCompanyPrefixLength = GetCompanyPrefixLength(iBinaryToDecimal, 1);
        int iGetCompanyPrefixLength2 = GetCompanyPrefixLength(iBinaryToDecimal, 2);
        int i = 44 - iGetCompanyPrefixLength;
        int i2 = 13 - iGetCompanyPrefixLength2;
        int i3 = iGetCompanyPrefixLength + 14;
        String strPadRight2 = padRight(String.valueOf(BinaryToDecimal(strHexToBin.substring(14, i3))), iGetCompanyPrefixLength2, '0');
        String strPadRight3 = padRight(String.valueOf(BinaryToDecimal(strHexToBin.substring(i3, i + i3))), i2, '0');
        String str3 = strPadRight3.substring(0, 1) + strPadRight2 + strPadRight3.substring(1, strPadRight3.length());
        return str3 + String.valueOf(CalculateCheckDigit(str3));
    }

    public static String padLeft(String str, int i, char c) {
        if (i - str.length() <= 0) {
            return str;
        }
        char[] cArr = new char[i];
        System.arraycopy(str.toCharArray(), 0, cArr, 0, str.length());
        for (int length = str.length(); length < i; length++) {
            cArr[length] = c;
        }
        return new String(cArr);
    }

    public static String padRight(String str, int i, char c) {
        int length = i - str.length();
        if (length <= 0) {
            return str;
        }
        char[] cArr = new char[i];
        System.arraycopy(str.toCharArray(), 0, cArr, length, str.length());
        for (int i2 = 0; i2 < length; i2++) {
            cArr[i2] = c;
        }
        return new String(cArr);
    }
}
