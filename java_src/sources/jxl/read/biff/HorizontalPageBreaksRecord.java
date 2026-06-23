package jxl.read.biff;

import jxl.biff.IntegerHelper;
import jxl.biff.RecordData;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
class HorizontalPageBreaksRecord extends RecordData {
    public static Biff7 biff7 = new Biff7();
    private final Logger logger;
    private int[] rowBreaks;

    /* JADX INFO: Access modifiers changed from: private */
    static class Biff7 {
        private Biff7() {
        }
    }

    public HorizontalPageBreaksRecord(Record record) {
        super(record);
        this.logger = Logger.getLogger(HorizontalPageBreaksRecord.class);
        byte[] data = record.getData();
        int i = IntegerHelper.getInt(data[0], data[1]);
        this.rowBreaks = new int[i];
        int i2 = 2;
        for (int i3 = 0; i3 < i; i3++) {
            this.rowBreaks[i3] = IntegerHelper.getInt(data[i2], data[i2 + 1]);
            i2 += 6;
        }
    }

    public HorizontalPageBreaksRecord(Record record, Biff7 biff72) {
        super(record);
        this.logger = Logger.getLogger(HorizontalPageBreaksRecord.class);
        byte[] data = record.getData();
        int i = IntegerHelper.getInt(data[0], data[1]);
        this.rowBreaks = new int[i];
        int i2 = 2;
        for (int i3 = 0; i3 < i; i3++) {
            this.rowBreaks[i3] = IntegerHelper.getInt(data[i2], data[i2 + 1]);
            i2 += 2;
        }
    }

    public int[] getRowBreaks() {
        return this.rowBreaks;
    }
}
