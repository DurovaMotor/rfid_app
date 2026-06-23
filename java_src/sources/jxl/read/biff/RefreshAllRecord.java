package jxl.read.biff;

import jxl.biff.IntegerHelper;
import jxl.biff.RecordData;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
class RefreshAllRecord extends RecordData {
    private static Logger logger = Logger.getLogger(RefreshAllRecord.class);
    private boolean refreshAll;

    public RefreshAllRecord(Record record) {
        super(record);
        byte[] data = record.getData();
        this.refreshAll = IntegerHelper.getInt(data[0], data[1]) == 1;
    }

    public boolean getRefreshAll() {
        return this.refreshAll;
    }
}
