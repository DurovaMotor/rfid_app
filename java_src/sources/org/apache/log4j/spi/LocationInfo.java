package org.apache.log4j.spi;

import java.io.PrintWriter;
import java.io.Serializable;
import java.io.StringWriter;
import org.apache.log4j.Layout;
import org.apache.log4j.helpers.LogLog;

/* JADX INFO: loaded from: classes.dex */
public class LocationInfo implements Serializable {
    public static final String NA = "?";
    static boolean inVisualAge = false;
    static final long serialVersionUID = -1325822038990805636L;
    transient String className;
    transient String fileName;
    public String fullInfo;
    transient String lineNumber;
    transient String methodName;
    private static StringWriter sw = new StringWriter();
    private static PrintWriter pw = new PrintWriter(sw);

    static {
        inVisualAge = false;
        try {
            Class.forName("com.ibm.uvm.tools.DebugSupport");
            inVisualAge = true;
            LogLog.debug("Detected IBM VisualAge environment.");
        } catch (Throwable unused) {
        }
    }

    public LocationInfo(Throwable th, String str) {
        String string;
        int iIndexOf;
        int i;
        int iIndexOf2;
        if (th == null) {
            return;
        }
        synchronized (sw) {
            th.printStackTrace(pw);
            string = sw.toString();
            sw.getBuffer().setLength(0);
        }
        int iLastIndexOf = string.lastIndexOf(str);
        if (iLastIndexOf == -1 || (iIndexOf = string.indexOf(Layout.LINE_SEP, iLastIndexOf)) == -1 || (iIndexOf2 = string.indexOf(Layout.LINE_SEP, (i = iIndexOf + Layout.LINE_SEP_LEN))) == -1) {
            return;
        }
        if (!inVisualAge) {
            int iLastIndexOf2 = string.lastIndexOf("at ", iIndexOf2);
            if (iLastIndexOf2 == -1) {
                return;
            } else {
                i = iLastIndexOf2 + 3;
            }
        }
        this.fullInfo = string.substring(i, iIndexOf2);
    }

    public String getClassName() {
        String str = this.fullInfo;
        if (str == null) {
            return NA;
        }
        if (this.className == null) {
            int iLastIndexOf = str.lastIndexOf(40);
            if (iLastIndexOf == -1) {
                this.className = NA;
            } else {
                int iLastIndexOf2 = this.fullInfo.lastIndexOf(46, iLastIndexOf);
                int iLastIndexOf3 = inVisualAge ? this.fullInfo.lastIndexOf(32, iLastIndexOf2) + 1 : 0;
                if (iLastIndexOf2 == -1) {
                    this.className = NA;
                } else {
                    this.className = this.fullInfo.substring(iLastIndexOf3, iLastIndexOf2);
                }
            }
        }
        return this.className;
    }

    public String getFileName() {
        String str = this.fullInfo;
        if (str == null) {
            return NA;
        }
        if (this.fileName == null) {
            int iLastIndexOf = str.lastIndexOf(58);
            if (iLastIndexOf == -1) {
                this.fileName = NA;
            } else {
                this.fileName = this.fullInfo.substring(this.fullInfo.lastIndexOf(40, iLastIndexOf - 1) + 1, iLastIndexOf);
            }
        }
        return this.fileName;
    }

    public String getLineNumber() {
        String str = this.fullInfo;
        if (str == null) {
            return NA;
        }
        if (this.lineNumber == null) {
            int iLastIndexOf = str.lastIndexOf(41);
            int iLastIndexOf2 = this.fullInfo.lastIndexOf(58, iLastIndexOf - 1);
            if (iLastIndexOf2 == -1) {
                this.lineNumber = NA;
            } else {
                this.lineNumber = this.fullInfo.substring(iLastIndexOf2 + 1, iLastIndexOf);
            }
        }
        return this.lineNumber;
    }

    public String getMethodName() {
        String str = this.fullInfo;
        if (str == null) {
            return NA;
        }
        if (this.methodName == null) {
            int iLastIndexOf = str.lastIndexOf(40);
            int iLastIndexOf2 = this.fullInfo.lastIndexOf(46, iLastIndexOf);
            if (iLastIndexOf2 == -1) {
                this.methodName = NA;
            } else {
                this.methodName = this.fullInfo.substring(iLastIndexOf2 + 1, iLastIndexOf);
            }
        }
        return this.methodName;
    }
}
