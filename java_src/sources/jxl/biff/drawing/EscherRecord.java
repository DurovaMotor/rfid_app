package jxl.biff.drawing;

import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
abstract class EscherRecord {
    protected static final int HEADER_LENGTH = 8;
    private static Logger logger = Logger.getLogger(EscherRecord.class);
    private EscherRecordData data;

    abstract byte[] getData();

    protected EscherRecord(EscherRecordData escherRecordData) {
        this.data = escherRecordData;
    }

    protected EscherRecord(EscherRecordType escherRecordType) {
        this.data = new EscherRecordData(escherRecordType);
    }

    protected void setContainer(boolean z) {
        this.data.setContainer(z);
    }

    public int getLength() {
        return this.data.getLength() + 8;
    }

    protected final EscherStream getEscherStream() {
        return this.data.getEscherStream();
    }

    protected final int getPos() {
        return this.data.getPos();
    }

    protected final int getInstance() {
        return this.data.getInstance();
    }

    protected final void setInstance(int i) {
        this.data.setInstance(i);
    }

    protected final void setVersion(int i) {
        this.data.setVersion(i);
    }

    public EscherRecordType getType() {
        return this.data.getType();
    }

    final byte[] setHeaderData(byte[] bArr) {
        return this.data.setHeaderData(bArr);
    }

    byte[] getBytes() {
        return this.data.getBytes();
    }

    protected int getStreamLength() {
        return this.data.getStreamLength();
    }

    protected EscherRecordData getEscherData() {
        return this.data;
    }
}
