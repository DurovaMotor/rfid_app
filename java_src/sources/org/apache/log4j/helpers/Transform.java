package org.apache.log4j.helpers;

/* JADX INFO: loaded from: classes.dex */
public class Transform {
    private static final String CDATA_EMBEDED_END = "]]>]]&gt;<![CDATA[";
    private static final String CDATA_END = "]]>";
    private static final int CDATA_END_LEN = 3;
    private static final String CDATA_PSEUDO_END = "]]&gt;";
    private static final String CDATA_START = "<![CDATA[";

    public static String escapeTags(String str) {
        if (str == null || str.length() == 0) {
            return str;
        }
        StringBuffer stringBuffer = new StringBuffer(str.length() + 6);
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char cCharAt = str.charAt(i);
            if (cCharAt == '<') {
                stringBuffer.append("&lt;");
            } else if (cCharAt == '>') {
                stringBuffer.append("&gt;");
            } else {
                stringBuffer.append(cCharAt);
            }
        }
        return stringBuffer.toString();
    }

    public static void appendEscapingCDATA(StringBuffer stringBuffer, String str) {
        if (str == null) {
            stringBuffer.append("");
            return;
        }
        int iIndexOf = str.indexOf(CDATA_END);
        if (iIndexOf < 0) {
            stringBuffer.append(str);
            return;
        }
        int i = 0;
        while (iIndexOf > -1) {
            stringBuffer.append(str.substring(i, iIndexOf));
            stringBuffer.append(CDATA_EMBEDED_END);
            i = CDATA_END_LEN + iIndexOf;
            if (i >= str.length()) {
                return;
            } else {
                iIndexOf = str.indexOf(CDATA_END, i);
            }
        }
        stringBuffer.append(str.substring(i));
    }
}
