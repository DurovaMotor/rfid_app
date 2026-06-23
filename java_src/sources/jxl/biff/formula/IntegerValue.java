package jxl.biff.formula;

import jxl.biff.IntegerHelper;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
class IntegerValue extends NumberValue implements ParsedThing {
    private static Logger logger = Logger.getLogger(IntegerValue.class);
    private boolean outOfRange;
    private double value;

    @Override // jxl.biff.formula.ParseItem
    void handleImportedCellReferences() {
    }

    public IntegerValue() {
        this.outOfRange = false;
    }

    public IntegerValue(String str) {
        try {
            this.value = Integer.parseInt(str);
        } catch (NumberFormatException e) {
            logger.warn(e, e);
            this.value = 0.0d;
        }
        double d = this.value;
        this.outOfRange = d != ((double) ((short) ((int) d)));
    }

    @Override // jxl.biff.formula.ParsedThing
    public int read(byte[] bArr, int i) {
        this.value = IntegerHelper.getInt(bArr[i], bArr[i + 1]);
        return 2;
    }

    @Override // jxl.biff.formula.ParseItem
    byte[] getBytes() {
        byte[] bArr = {Token.INTEGER.getCode(), 0, 0};
        IntegerHelper.getTwoBytes((int) this.value, bArr, 1);
        return bArr;
    }

    @Override // jxl.biff.formula.NumberValue
    public double getValue() {
        return this.value;
    }

    boolean isOutOfRange() {
        return this.outOfRange;
    }
}
