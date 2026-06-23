package jxl.write.biff;

import java.text.DateFormat;
import java.util.Calendar;
import java.util.Date;
import jxl.CellType;
import jxl.DateCell;
import jxl.biff.DoubleHelper;
import jxl.biff.Type;
import jxl.common.Logger;
import jxl.format.CellFormat;
import jxl.write.DateFormats;
import jxl.write.WritableCellFormat;

/* JADX INFO: loaded from: classes.dex */
public abstract class DateRecord extends CellValue {
    private static final long msInADay = 86400000;
    private static final int nonLeapDay = 61;
    private static final int utcOffsetDays = 25569;
    private Date date;
    private boolean time;
    private double value;
    private static Logger logger = Logger.getLogger(DateRecord.class);
    static final WritableCellFormat defaultDateFormat = new WritableCellFormat(DateFormats.DEFAULT);

    /* JADX INFO: Access modifiers changed from: protected */
    public static final class GMTDate {
    }

    public DateFormat getDateFormat() {
        return null;
    }

    protected DateRecord(int i, int i2, Date date) {
        this(i, i2, date, (CellFormat) defaultDateFormat, false);
    }

    protected DateRecord(int i, int i2, Date date, GMTDate gMTDate) {
        this(i, i2, date, (CellFormat) defaultDateFormat, false);
    }

    protected DateRecord(int i, int i2, Date date, CellFormat cellFormat) {
        super(Type.NUMBER, i, i2, cellFormat);
        this.date = date;
        calculateValue(true);
    }

    protected DateRecord(int i, int i2, Date date, CellFormat cellFormat, GMTDate gMTDate) {
        super(Type.NUMBER, i, i2, cellFormat);
        this.date = date;
        calculateValue(false);
    }

    protected DateRecord(int i, int i2, Date date, CellFormat cellFormat, boolean z) {
        super(Type.NUMBER, i, i2, cellFormat);
        this.date = date;
        this.time = z;
        calculateValue(false);
    }

    protected DateRecord(DateCell dateCell) {
        super(Type.NUMBER, dateCell);
        this.date = dateCell.getDate();
        this.time = dateCell.isTime();
        calculateValue(false);
    }

    protected DateRecord(int i, int i2, DateRecord dateRecord) {
        super(Type.NUMBER, i, i2, dateRecord);
        this.value = dateRecord.value;
        this.time = dateRecord.time;
        this.date = dateRecord.date;
    }

    private void calculateValue(boolean z) {
        long j;
        long j2 = 0;
        if (z) {
            Calendar calendar = Calendar.getInstance();
            calendar.setTime(this.date);
            j2 = calendar.get(15);
            j = calendar.get(16);
        } else {
            j = 0;
        }
        double time = (((this.date.getTime() + j2) + j) / 8.64E7d) + 25569.0d;
        this.value = time;
        if (!this.time && time < 61.0d) {
            this.value = time - 1.0d;
        }
        if (this.time) {
            double d = this.value;
            this.value = d - ((double) ((int) d));
        }
    }

    @Override // jxl.Cell
    public CellType getType() {
        return CellType.DATE;
    }

    @Override // jxl.write.biff.CellValue, jxl.biff.WritableRecordData
    public byte[] getData() {
        byte[] data = super.getData();
        byte[] bArr = new byte[data.length + 8];
        System.arraycopy(data, 0, bArr, 0, data.length);
        DoubleHelper.getIEEEBytes(this.value, bArr, data.length);
        return bArr;
    }

    @Override // jxl.Cell
    public String getContents() {
        return this.date.toString();
    }

    protected void setDate(Date date) {
        this.date = date;
        calculateValue(true);
    }

    protected void setDate(Date date, GMTDate gMTDate) {
        this.date = date;
        calculateValue(false);
    }

    public Date getDate() {
        return this.date;
    }

    public boolean isTime() {
        return this.time;
    }
}
