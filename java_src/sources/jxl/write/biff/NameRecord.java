package jxl.write.biff;

import jxl.biff.BuiltInName;
import jxl.biff.IntegerHelper;
import jxl.biff.StringHelper;
import jxl.biff.Type;
import jxl.biff.WritableRecordData;
import jxl.common.Logger;
import jxl.read.biff.NameRecord;

/* JADX INFO: loaded from: classes.dex */
class NameRecord extends WritableRecordData {
    private static final int areaReference = 59;
    private static final int cellReference = 58;
    private static final int subExpression = 41;
    private static final int union = 16;
    private BuiltInName builtInName;
    private byte[] data;
    private int index;
    private boolean modified;
    private String name;
    private NameRange[] ranges;
    private int sheetRef;
    private static Logger logger = Logger.getLogger(NameRecord.class);
    private static final NameRange EMPTY_RANGE = new NameRange(0, 0, 0, 0, 0);

    static class NameRange {
        private int columnFirst;
        private int columnLast;
        private int externalSheet;
        private int rowFirst;
        private int rowLast;

        NameRange(NameRecord.NameRange nameRange) {
            this.columnFirst = nameRange.getFirstColumn();
            this.rowFirst = nameRange.getFirstRow();
            this.columnLast = nameRange.getLastColumn();
            this.rowLast = nameRange.getLastRow();
            this.externalSheet = nameRange.getExternalSheet();
        }

        NameRange(int i, int i2, int i3, int i4, int i5) {
            this.columnFirst = i4;
            this.rowFirst = i2;
            this.columnLast = i5;
            this.rowLast = i3;
            this.externalSheet = i;
        }

        int getFirstColumn() {
            return this.columnFirst;
        }

        int getFirstRow() {
            return this.rowFirst;
        }

        int getLastColumn() {
            return this.columnLast;
        }

        int getLastRow() {
            return this.rowLast;
        }

        int getExternalSheet() {
            return this.externalSheet;
        }

        void incrementFirstRow() {
            this.rowFirst++;
        }

        void incrementLastRow() {
            this.rowLast++;
        }

        void decrementFirstRow() {
            this.rowFirst--;
        }

        void decrementLastRow() {
            this.rowLast--;
        }

        void incrementFirstColumn() {
            this.columnFirst++;
        }

        void incrementLastColumn() {
            this.columnLast++;
        }

        void decrementFirstColumn() {
            this.columnFirst--;
        }

        void decrementLastColumn() {
            this.columnLast--;
        }

        byte[] getData() {
            byte[] bArr = new byte[10];
            IntegerHelper.getTwoBytes(this.externalSheet, bArr, 0);
            IntegerHelper.getTwoBytes(this.rowFirst, bArr, 2);
            IntegerHelper.getTwoBytes(this.rowLast, bArr, 4);
            IntegerHelper.getTwoBytes(this.columnFirst & 255, bArr, 6);
            IntegerHelper.getTwoBytes(this.columnLast & 255, bArr, 8);
            return bArr;
        }
    }

    public NameRecord(jxl.read.biff.NameRecord nameRecord, int i) {
        super(Type.NAME);
        int i2 = 0;
        this.sheetRef = 0;
        this.data = nameRecord.getData();
        this.name = nameRecord.getName();
        this.sheetRef = nameRecord.getSheetRef();
        this.index = i;
        this.modified = false;
        NameRecord.NameRange[] ranges = nameRecord.getRanges();
        this.ranges = new NameRange[ranges.length];
        while (true) {
            NameRange[] nameRangeArr = this.ranges;
            if (i2 >= nameRangeArr.length) {
                return;
            }
            nameRangeArr[i2] = new NameRange(ranges[i2]);
            i2++;
        }
    }

    NameRecord(String str, int i, int i2, int i3, int i4, int i5, int i6, boolean z) {
        super(Type.NAME);
        this.sheetRef = 0;
        this.name = str;
        this.index = i;
        this.sheetRef = z ? 0 : i + 1;
        this.ranges = new NameRange[]{new NameRange(i2, i3, i4, i5, i6)};
        this.modified = true;
    }

    NameRecord(BuiltInName builtInName, int i, int i2, int i3, int i4, int i5, int i6, boolean z) {
        super(Type.NAME);
        this.sheetRef = 0;
        this.builtInName = builtInName;
        this.index = i;
        this.sheetRef = z ? 0 : i + 1;
        this.ranges = new NameRange[]{new NameRange(i2, i3, i4, i5, i6)};
    }

    NameRecord(BuiltInName builtInName, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9, int i10, boolean z) {
        super(Type.NAME);
        this.sheetRef = 0;
        this.builtInName = builtInName;
        this.index = i;
        this.sheetRef = z ? 0 : i + 1;
        NameRange[] nameRangeArr = new NameRange[2];
        this.ranges = nameRangeArr;
        nameRangeArr[0] = new NameRange(i2, i3, i4, i5, i6);
        this.ranges[1] = new NameRange(i2, i7, i8, i9, i10);
    }

    @Override // jxl.biff.WritableRecordData
    public byte[] getData() {
        byte[] bArr = this.data;
        if (bArr != null && !this.modified) {
            return bArr;
        }
        NameRange[] nameRangeArr = this.ranges;
        int length = nameRangeArr.length > 1 ? (nameRangeArr.length * 11) + 4 : 11;
        this.data = new byte[length + 15 + (this.builtInName != null ? 1 : this.name.length())];
        IntegerHelper.getTwoBytes(this.builtInName != null ? 32 : 0, this.data, 0);
        byte[] bArr2 = this.data;
        bArr2[2] = 0;
        if (this.builtInName != null) {
            bArr2[3] = 1;
        } else {
            bArr2[3] = (byte) this.name.length();
        }
        IntegerHelper.getTwoBytes(length, this.data, 4);
        IntegerHelper.getTwoBytes(this.sheetRef, this.data, 6);
        IntegerHelper.getTwoBytes(this.sheetRef, this.data, 8);
        BuiltInName builtInName = this.builtInName;
        if (builtInName != null) {
            this.data[15] = (byte) builtInName.getValue();
        } else {
            StringHelper.getBytes(this.name, this.data, 15);
        }
        int length2 = this.builtInName != null ? 16 : this.name.length() + 15;
        NameRange[] nameRangeArr2 = this.ranges;
        if (nameRangeArr2.length > 1) {
            byte[] bArr3 = this.data;
            int i = length2 + 1;
            bArr3[length2] = 41;
            IntegerHelper.getTwoBytes(length - 3, bArr3, i);
            int length3 = i + 2;
            int i2 = 0;
            while (true) {
                NameRange[] nameRangeArr3 = this.ranges;
                if (i2 >= nameRangeArr3.length) {
                    break;
                }
                int i3 = length3 + 1;
                this.data[length3] = 59;
                byte[] data = nameRangeArr3[i2].getData();
                System.arraycopy(data, 0, this.data, i3, data.length);
                length3 = i3 + data.length;
                i2++;
            }
            this.data[length3] = 16;
        } else {
            this.data[length2] = 59;
            byte[] data2 = nameRangeArr2[0].getData();
            System.arraycopy(data2, 0, this.data, length2 + 1, data2.length);
        }
        return this.data;
    }

    public String getName() {
        return this.name;
    }

    public int getIndex() {
        return this.index;
    }

    public int getSheetRef() {
        return this.sheetRef;
    }

    public void setSheetRef(int i) {
        this.sheetRef = i;
        IntegerHelper.getTwoBytes(i, this.data, 8);
    }

    public NameRange[] getRanges() {
        return this.ranges;
    }

    void rowInserted(int i, int i2) {
        int i3 = 0;
        while (true) {
            NameRange[] nameRangeArr = this.ranges;
            if (i3 >= nameRangeArr.length) {
                return;
            }
            if (i == nameRangeArr[i3].getExternalSheet()) {
                if (i2 <= this.ranges[i3].getFirstRow()) {
                    this.ranges[i3].incrementFirstRow();
                    this.modified = true;
                }
                if (i2 <= this.ranges[i3].getLastRow()) {
                    this.ranges[i3].incrementLastRow();
                    this.modified = true;
                }
            }
            i3++;
        }
    }

    boolean rowRemoved(int i, int i2) {
        NameRange[] nameRangeArr;
        int i3 = 0;
        while (true) {
            NameRange[] nameRangeArr2 = this.ranges;
            if (i3 >= nameRangeArr2.length) {
                break;
            }
            if (i == nameRangeArr2[i3].getExternalSheet()) {
                if (i2 == this.ranges[i3].getFirstRow() && i2 == this.ranges[i3].getLastRow()) {
                    this.ranges[i3] = EMPTY_RANGE;
                }
                if (i2 < this.ranges[i3].getFirstRow() && i2 > 0) {
                    this.ranges[i3].decrementFirstRow();
                    this.modified = true;
                }
                if (i2 <= this.ranges[i3].getLastRow()) {
                    this.ranges[i3].decrementLastRow();
                    this.modified = true;
                }
            }
            i3++;
        }
        int i4 = 0;
        int i5 = 0;
        while (true) {
            nameRangeArr = this.ranges;
            if (i4 >= nameRangeArr.length) {
                break;
            }
            if (nameRangeArr[i4] == EMPTY_RANGE) {
                i5++;
            }
            i4++;
        }
        if (i5 == nameRangeArr.length) {
            return true;
        }
        NameRange[] nameRangeArr3 = new NameRange[nameRangeArr.length - i5];
        int i6 = 0;
        while (true) {
            NameRange[] nameRangeArr4 = this.ranges;
            if (i6 < nameRangeArr4.length) {
                if (nameRangeArr4[i6] != EMPTY_RANGE) {
                    nameRangeArr3[i6] = nameRangeArr4[i6];
                }
                i6++;
            } else {
                this.ranges = nameRangeArr3;
                return false;
            }
        }
    }

    boolean columnRemoved(int i, int i2) {
        NameRange[] nameRangeArr;
        int i3 = 0;
        while (true) {
            NameRange[] nameRangeArr2 = this.ranges;
            if (i3 >= nameRangeArr2.length) {
                break;
            }
            if (i == nameRangeArr2[i3].getExternalSheet()) {
                if (i2 == this.ranges[i3].getFirstColumn() && i2 == this.ranges[i3].getLastColumn()) {
                    this.ranges[i3] = EMPTY_RANGE;
                }
                if (i2 < this.ranges[i3].getFirstColumn() && i2 > 0) {
                    this.ranges[i3].decrementFirstColumn();
                    this.modified = true;
                }
                if (i2 <= this.ranges[i3].getLastColumn()) {
                    this.ranges[i3].decrementLastColumn();
                    this.modified = true;
                }
            }
            i3++;
        }
        int i4 = 0;
        int i5 = 0;
        while (true) {
            nameRangeArr = this.ranges;
            if (i4 >= nameRangeArr.length) {
                break;
            }
            if (nameRangeArr[i4] == EMPTY_RANGE) {
                i5++;
            }
            i4++;
        }
        if (i5 == nameRangeArr.length) {
            return true;
        }
        NameRange[] nameRangeArr3 = new NameRange[nameRangeArr.length - i5];
        int i6 = 0;
        while (true) {
            NameRange[] nameRangeArr4 = this.ranges;
            if (i6 < nameRangeArr4.length) {
                if (nameRangeArr4[i6] != EMPTY_RANGE) {
                    nameRangeArr3[i6] = nameRangeArr4[i6];
                }
                i6++;
            } else {
                this.ranges = nameRangeArr3;
                return false;
            }
        }
    }

    void columnInserted(int i, int i2) {
        int i3 = 0;
        while (true) {
            NameRange[] nameRangeArr = this.ranges;
            if (i3 >= nameRangeArr.length) {
                return;
            }
            if (i == nameRangeArr[i3].getExternalSheet()) {
                if (i2 <= this.ranges[i3].getFirstColumn()) {
                    this.ranges[i3].incrementFirstColumn();
                    this.modified = true;
                }
                if (i2 <= this.ranges[i3].getLastColumn()) {
                    this.ranges[i3].incrementLastColumn();
                    this.modified = true;
                }
            }
            i3++;
        }
    }
}
