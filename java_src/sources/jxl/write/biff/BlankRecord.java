package jxl.write.biff;

import jxl.Cell;
import jxl.CellType;
import jxl.biff.Type;
import jxl.common.Logger;
import jxl.format.CellFormat;

/* JADX INFO: loaded from: classes.dex */
public abstract class BlankRecord extends CellValue {
    private static Logger logger = Logger.getLogger(BlankRecord.class);

    @Override // jxl.Cell
    public String getContents() {
        return "";
    }

    protected BlankRecord(int i, int i2) {
        super(Type.BLANK, i, i2);
    }

    protected BlankRecord(int i, int i2, CellFormat cellFormat) {
        super(Type.BLANK, i, i2, cellFormat);
    }

    protected BlankRecord(Cell cell) {
        super(Type.BLANK, cell);
    }

    protected BlankRecord(int i, int i2, BlankRecord blankRecord) {
        super(Type.BLANK, i, i2, blankRecord);
    }

    @Override // jxl.Cell
    public CellType getType() {
        return CellType.EMPTY;
    }
}
