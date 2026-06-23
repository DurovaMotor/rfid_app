package jxl.write.biff;

import jxl.biff.Type;
import jxl.biff.WritableRecordData;

/* JADX INFO: loaded from: classes.dex */
class EOFRecord extends WritableRecordData {
    @Override // jxl.biff.WritableRecordData
    public byte[] getData() {
        return new byte[0];
    }

    public EOFRecord() {
        super(Type.EOF);
    }
}
