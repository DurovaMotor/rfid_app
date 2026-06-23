package jxl.biff.drawing;

/* JADX INFO: loaded from: classes.dex */
class Spgr extends EscherAtom {
    private byte[] data;

    public Spgr(EscherRecordData escherRecordData) {
        super(escherRecordData);
    }

    public Spgr() {
        super(EscherRecordType.SPGR);
        setVersion(1);
        this.data = new byte[16];
    }

    @Override // jxl.biff.drawing.EscherAtom, jxl.biff.drawing.EscherRecord
    byte[] getData() {
        return setHeaderData(this.data);
    }
}
