package jxl.read.biff;

import jxl.WorkbookSettings;
import jxl.biff.IntegerHelper;
import jxl.biff.RecordData;
import jxl.biff.StringHelper;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class HeaderRecord extends RecordData {
    private String header;
    private static Logger logger = Logger.getLogger(HeaderRecord.class);
    public static Biff7 biff7 = new Biff7();

    /* JADX INFO: Access modifiers changed from: private */
    static class Biff7 {
        private Biff7() {
        }
    }

    HeaderRecord(Record record, WorkbookSettings workbookSettings) {
        super(record);
        byte[] data = getRecord().getData();
        if (data.length == 0) {
            return;
        }
        int i = IntegerHelper.getInt(data[0], data[1]);
        if (data[2] == 1) {
            this.header = StringHelper.getUnicodeString(data, i, 3);
        } else {
            this.header = StringHelper.getString(data, i, 3, workbookSettings);
        }
    }

    HeaderRecord(Record record, WorkbookSettings workbookSettings, Biff7 biff72) {
        super(record);
        byte[] data = getRecord().getData();
        if (data.length == 0) {
            return;
        }
        this.header = StringHelper.getString(data, data[0], 1, workbookSettings);
    }

    String getHeader() {
        return this.header;
    }
}
