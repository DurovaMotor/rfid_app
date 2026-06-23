package jxl.read.biff;

import jxl.biff.RecordData;

/* JADX INFO: loaded from: classes.dex */
public class PLSRecord extends RecordData {
    public PLSRecord(Record record) {
        super(record);
    }

    public byte[] getData() {
        return getRecord().getData();
    }
}
