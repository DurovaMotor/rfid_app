package jxl.write.biff;

import jxl.biff.FormatRecord;

/* JADX INFO: loaded from: classes.dex */
public class DateFormatRecord extends FormatRecord {
    protected DateFormatRecord(String str) {
        setFormatString(replace(replace(str, "a", "AM/PM"), "S", "0"));
    }
}
