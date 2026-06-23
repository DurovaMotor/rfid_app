package jxl.biff;

import com.idata.gg.reader.api.protocol.gx.EnumG;

/* JADX INFO: loaded from: classes.dex */
class BuiltInStyle extends WritableRecordData {
    private int styleNumber;
    private int xfIndex;

    public BuiltInStyle(int i, int i2) {
        super(Type.STYLE);
        this.xfIndex = i;
        this.styleNumber = i2;
    }

    @Override // jxl.biff.WritableRecordData
    public byte[] getData() {
        byte[] bArr = new byte[4];
        IntegerHelper.getTwoBytes(this.xfIndex, bArr, 0);
        bArr[1] = (byte) (bArr[1] | EnumG.BaseLogMid_Access);
        bArr[2] = (byte) this.styleNumber;
        bArr[3] = -1;
        return bArr;
    }
}
