package jxl.read.biff;

import jxl.WorkbookSettings;
import jxl.biff.IntegerHelper;
import jxl.biff.RecordData;
import jxl.biff.StringHelper;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class ExternalNameRecord extends RecordData {
    private static Logger logger = Logger.getLogger(ExternalNameRecord.class);
    private boolean addInFunction;
    private String name;

    ExternalNameRecord(Record record, WorkbookSettings workbookSettings) {
        super(record);
        byte[] data = getRecord().getData();
        if (IntegerHelper.getInt(data[0], data[1]) == 0) {
            this.addInFunction = true;
        }
        if (this.addInFunction) {
            byte b2 = data[6];
            if (data[7] != 0) {
                this.name = StringHelper.getUnicodeString(data, b2, 8);
            } else {
                this.name = StringHelper.getString(data, b2, 8, workbookSettings);
            }
        }
    }

    public boolean isAddInFunction() {
        return this.addInFunction;
    }

    public String getName() {
        return this.name;
    }
}
