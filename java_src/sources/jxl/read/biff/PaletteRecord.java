package jxl.read.biff;

import jxl.biff.RecordData;

/* JADX INFO: loaded from: classes.dex */
public class PaletteRecord extends RecordData {
    PaletteRecord(Record record) {
        super(record);
    }

    public byte[] getData() {
        return getRecord().getData();
    }
}
