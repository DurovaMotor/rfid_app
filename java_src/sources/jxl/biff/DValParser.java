package jxl.biff;

import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class DValParser {
    private int numDVRecords;
    private int objectId;
    private boolean promptBoxAtCell;
    private boolean promptBoxVisible;
    private boolean validityDataCached;
    private static Logger logger = Logger.getLogger(DValParser.class);
    private static int PROMPT_BOX_VISIBLE_MASK = 1;
    private static int PROMPT_BOX_AT_CELL_MASK = 2;
    private static int VALIDITY_DATA_CACHED_MASK = 4;

    public DValParser(byte[] bArr) {
        int i = IntegerHelper.getInt(bArr[0], bArr[1]);
        this.promptBoxVisible = (PROMPT_BOX_VISIBLE_MASK & i) != 0;
        this.promptBoxAtCell = (PROMPT_BOX_AT_CELL_MASK & i) != 0;
        this.validityDataCached = (i & VALIDITY_DATA_CACHED_MASK) != 0;
        this.objectId = IntegerHelper.getInt(bArr[10], bArr[11], bArr[12], bArr[13]);
        this.numDVRecords = IntegerHelper.getInt(bArr[14], bArr[15], bArr[16], bArr[17]);
    }

    public DValParser(int i, int i2) {
        this.objectId = i;
        this.numDVRecords = i2;
        this.validityDataCached = true;
    }

    public byte[] getData() {
        byte[] bArr = new byte[18];
        int i = this.promptBoxVisible ? PROMPT_BOX_VISIBLE_MASK | 0 : 0;
        if (this.promptBoxAtCell) {
            i |= PROMPT_BOX_AT_CELL_MASK;
        }
        if (this.validityDataCached) {
            i |= VALIDITY_DATA_CACHED_MASK;
        }
        IntegerHelper.getTwoBytes(i, bArr, 0);
        IntegerHelper.getFourBytes(this.objectId, bArr, 10);
        IntegerHelper.getFourBytes(this.numDVRecords, bArr, 14);
        return bArr;
    }

    public void dvRemoved() {
        this.numDVRecords--;
    }

    public int getNumberOfDVRecords() {
        return this.numDVRecords;
    }

    public int getObjectId() {
        return this.objectId;
    }

    public void dvAdded() {
        this.numDVRecords++;
    }
}
