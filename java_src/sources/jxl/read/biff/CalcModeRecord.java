package jxl.read.biff;

import jxl.biff.IntegerHelper;
import jxl.biff.RecordData;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
class CalcModeRecord extends RecordData {
    private static Logger logger = Logger.getLogger(CalcModeRecord.class);
    private boolean automatic;

    public CalcModeRecord(Record record) {
        super(record);
        byte[] data = record.getData();
        this.automatic = IntegerHelper.getInt(data[0], data[1]) == 1;
    }

    public boolean isAutomatic() {
        return this.automatic;
    }
}
