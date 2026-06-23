package jxl.read.biff;

import java.io.IOException;
import java.io.InputStream;
import java.io.InterruptedIOException;
import jxl.WorkbookSettings;
import jxl.biff.BaseCompoundFile;
import jxl.biff.IntegerHelper;
import jxl.biff.Type;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class File {
    private static Logger logger = Logger.getLogger(File.class);
    private int arrayGrowSize;
    private CompoundFile compoundFile;
    private byte[] data;
    private int filePos;
    private int initialFileSize;
    private int oldPos;
    private WorkbookSettings workbookSettings;

    public void close() {
    }

    public File(InputStream inputStream, WorkbookSettings workbookSettings) throws BiffException, IOException {
        this.workbookSettings = workbookSettings;
        this.initialFileSize = workbookSettings.getInitialFileSize();
        this.arrayGrowSize = this.workbookSettings.getArrayGrowSize();
        byte[] bArr = new byte[this.initialFileSize];
        int i = inputStream.read(bArr);
        if (Thread.currentThread().isInterrupted()) {
            throw new InterruptedIOException();
        }
        int i2 = i;
        while (i != -1) {
            if (i2 >= bArr.length) {
                byte[] bArr2 = new byte[bArr.length + this.arrayGrowSize];
                System.arraycopy(bArr, 0, bArr2, 0, bArr.length);
                bArr = bArr2;
            }
            i = inputStream.read(bArr, i2, bArr.length - i2);
            i2 += i;
            if (Thread.currentThread().isInterrupted()) {
                throw new InterruptedIOException();
            }
        }
        if (i2 + 1 == 0) {
            throw new BiffException(BiffException.excelFileNotFound);
        }
        CompoundFile compoundFile = new CompoundFile(bArr, workbookSettings);
        try {
            this.data = compoundFile.getStream("workbook");
        } catch (BiffException unused) {
            this.data = compoundFile.getStream("book");
        }
        if (!this.workbookSettings.getPropertySetsDisabled() && compoundFile.getNumberOfPropertySets() > BaseCompoundFile.STANDARD_PROPERTY_SETS.length) {
            this.compoundFile = compoundFile;
        }
        if (this.workbookSettings.getGCDisabled()) {
            return;
        }
        System.gc();
    }

    public File(byte[] bArr) {
        this.data = bArr;
    }

    Record next() {
        return new Record(this.data, this.filePos, this);
    }

    Record peek() {
        int i = this.filePos;
        Record record = new Record(this.data, this.filePos, this);
        this.filePos = i;
        return record;
    }

    public void skip(int i) {
        this.filePos += i;
    }

    public byte[] read(int i, int i2) {
        byte[] bArr = new byte[i2];
        try {
            System.arraycopy(this.data, i, bArr, 0, i2);
            return bArr;
        } catch (ArrayIndexOutOfBoundsException e) {
            logger.error("Array index out of bounds at position " + i + " record length " + i2);
            throw e;
        }
    }

    public int getPos() {
        return this.filePos;
    }

    public void setPos(int i) {
        this.oldPos = this.filePos;
        this.filePos = i;
    }

    public void restorePos() {
        this.filePos = this.oldPos;
    }

    private void moveToFirstBof() {
        boolean z = false;
        while (!z) {
            byte[] bArr = this.data;
            int i = this.filePos;
            if (IntegerHelper.getInt(bArr[i], bArr[i + 1]) == Type.BOF.value) {
                z = true;
            } else {
                skip(128);
            }
        }
    }

    public void clear() {
        this.data = null;
    }

    public boolean hasNext() {
        return this.filePos < this.data.length + (-4);
    }

    CompoundFile getCompoundFile() {
        return this.compoundFile;
    }
}
