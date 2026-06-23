package jxl.biff.formula;

import jxl.biff.DoubleHelper;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
class DoubleValue extends NumberValue implements ParsedThing {
    private static Logger logger = Logger.getLogger(DoubleValue.class);
    private double value;

    @Override // jxl.biff.formula.ParseItem
    void handleImportedCellReferences() {
    }

    public DoubleValue() {
    }

    DoubleValue(double d) {
        this.value = d;
    }

    public DoubleValue(String str) {
        try {
            this.value = Double.parseDouble(str);
        } catch (NumberFormatException e) {
            logger.warn(e, e);
            this.value = 0.0d;
        }
    }

    @Override // jxl.biff.formula.ParsedThing
    public int read(byte[] bArr, int i) {
        this.value = DoubleHelper.getIEEEDouble(bArr, i);
        return 8;
    }

    @Override // jxl.biff.formula.ParseItem
    byte[] getBytes() {
        byte[] bArr = new byte[9];
        bArr[0] = Token.DOUBLE.getCode();
        DoubleHelper.getIEEEBytes(this.value, bArr, 1);
        return bArr;
    }

    @Override // jxl.biff.formula.NumberValue
    public double getValue() {
        return this.value;
    }
}
