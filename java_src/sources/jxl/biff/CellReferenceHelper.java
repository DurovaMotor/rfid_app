package jxl.biff;

import androidx.core.internal.view.SupportMenu;
import jxl.biff.formula.ExternalSheet;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public final class CellReferenceHelper {
    private static final char fixedInd = '$';
    private static Logger logger = Logger.getLogger(CellReferenceHelper.class);
    private static final char sheetInd = '!';

    private CellReferenceHelper() {
    }

    public static void getCellReference(int i, int i2, StringBuffer stringBuffer) {
        getColumnReference(i, stringBuffer);
        stringBuffer.append(Integer.toString(i2 + 1));
    }

    public static void getCellReference(int i, boolean z, int i2, boolean z2, StringBuffer stringBuffer) {
        if (z) {
            stringBuffer.append(fixedInd);
        }
        getColumnReference(i, stringBuffer);
        if (z2) {
            stringBuffer.append(fixedInd);
        }
        stringBuffer.append(Integer.toString(i2 + 1));
    }

    public static String getColumnReference(int i) {
        StringBuffer stringBuffer = new StringBuffer();
        getColumnReference(i, stringBuffer);
        return stringBuffer.toString();
    }

    public static void getColumnReference(int i, StringBuffer stringBuffer) {
        int i2 = i % 26;
        StringBuffer stringBuffer2 = new StringBuffer();
        for (int i3 = i / 26; i3 != 0; i3 /= 26) {
            stringBuffer2.append((char) (i2 + 65));
            i2 = (i3 % 26) - 1;
        }
        stringBuffer2.append((char) (i2 + 65));
        for (int length = stringBuffer2.length() - 1; length >= 0; length--) {
            stringBuffer.append(stringBuffer2.charAt(length));
        }
    }

    public static void getCellReference(int i, int i2, int i3, ExternalSheet externalSheet, StringBuffer stringBuffer) {
        stringBuffer.append(StringHelper.replace(externalSheet.getExternalSheetName(i), "'", "''"));
        stringBuffer.append(sheetInd);
        getCellReference(i2, i3, stringBuffer);
    }

    public static void getCellReference(int i, int i2, boolean z, int i3, boolean z2, ExternalSheet externalSheet, StringBuffer stringBuffer) {
        stringBuffer.append(externalSheet.getExternalSheetName(i));
        stringBuffer.append(sheetInd);
        getCellReference(i2, z, i3, z2, stringBuffer);
    }

    public static String getCellReference(int i, int i2, int i3, ExternalSheet externalSheet) {
        StringBuffer stringBuffer = new StringBuffer();
        getCellReference(i, i2, i3, externalSheet, stringBuffer);
        return stringBuffer.toString();
    }

    public static String getCellReference(int i, int i2) {
        StringBuffer stringBuffer = new StringBuffer();
        getCellReference(i, i2, stringBuffer);
        return stringBuffer.toString();
    }

    public static int getColumn(String str) {
        int numberIndex = getNumberIndex(str);
        String upperCase = str.toUpperCase();
        int iLastIndexOf = str.lastIndexOf(33) + 1;
        if (str.charAt(iLastIndexOf) == '$') {
            iLastIndexOf++;
        }
        if (str.charAt(numberIndex - 1) == '$') {
            numberIndex--;
        }
        int iCharAt = 0;
        for (int i = iLastIndexOf; i < numberIndex; i++) {
            if (i != iLastIndexOf) {
                iCharAt = (iCharAt + 1) * 26;
            }
            iCharAt += upperCase.charAt(i) - 'A';
        }
        return iCharAt;
    }

    public static int getRow(String str) {
        try {
            return Integer.parseInt(str.substring(getNumberIndex(str))) - 1;
        } catch (NumberFormatException e) {
            logger.warn(e, e);
            return SupportMenu.USER_MASK;
        }
    }

    private static int getNumberIndex(String str) {
        int iLastIndexOf = str.lastIndexOf(33) + 1;
        boolean z = false;
        while (!z && iLastIndexOf < str.length()) {
            char cCharAt = str.charAt(iLastIndexOf);
            if (cCharAt < '0' || cCharAt > '9') {
                iLastIndexOf++;
            } else {
                z = true;
            }
        }
        return iLastIndexOf;
    }

    public static boolean isColumnRelative(String str) {
        return str.charAt(0) != '$';
    }

    public static boolean isRowRelative(String str) {
        return str.charAt(getNumberIndex(str) - 1) != '$';
    }

    public static String getSheet(String str) {
        int iLastIndexOf = str.lastIndexOf(33);
        return iLastIndexOf == -1 ? "" : str.substring(0, iLastIndexOf);
    }
}
