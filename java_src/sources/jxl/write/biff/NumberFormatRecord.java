package jxl.write.biff;

import jxl.biff.FormatRecord;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class NumberFormatRecord extends FormatRecord {
    private static Logger logger = Logger.getLogger(NumberFormatRecord.class);

    /* JADX INFO: Access modifiers changed from: protected */
    public static class NonValidatingFormat {
    }

    protected NumberFormatRecord(String str) {
        setFormatString(trimInvalidChars(replace(str, "E0", "E+0")));
    }

    protected NumberFormatRecord(String str, NonValidatingFormat nonValidatingFormat) {
        setFormatString(replace(str, "E0", "E+0"));
    }

    private String trimInvalidChars(String str) {
        int iIndexOf = str.indexOf(35);
        int iIndexOf2 = str.indexOf(48);
        if (iIndexOf == -1 && iIndexOf2 == -1) {
            return "#.###";
        }
        if (iIndexOf != 0 && iIndexOf2 != 0 && iIndexOf != 1 && iIndexOf2 != 1) {
            if (iIndexOf == -1) {
                iIndexOf = Integer.MAX_VALUE;
            }
            if (iIndexOf2 == -1) {
                iIndexOf2 = Integer.MAX_VALUE;
            }
            int iMin = Math.min(iIndexOf, iIndexOf2);
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append(str.charAt(0));
            stringBuffer.append(str.substring(iMin));
            str = stringBuffer.toString();
        }
        int iLastIndexOf = str.lastIndexOf(35);
        int iLastIndexOf2 = str.lastIndexOf(48);
        if (iLastIndexOf == str.length() || iLastIndexOf2 == str.length()) {
            return str;
        }
        int iMax = Math.max(iLastIndexOf, iLastIndexOf2);
        while (true) {
            iMax++;
            if (str.length() <= iMax || (str.charAt(iMax) != ')' && str.charAt(iMax) != '%')) {
                break;
            }
        }
        return str.substring(0, iMax);
    }
}
