package jxl.write.biff;

import java.io.IOException;
import java.io.OutputStream;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
class MemoryDataOutput implements ExcelDataOutput {
    private static Logger logger = Logger.getLogger(MemoryDataOutput.class);
    private byte[] data;
    private int growSize;
    private int pos = 0;

    @Override // jxl.write.biff.ExcelDataOutput
    public void close() throws IOException {
    }

    public MemoryDataOutput(int i, int i2) {
        this.data = new byte[i];
        this.growSize = i2;
    }

    @Override // jxl.write.biff.ExcelDataOutput
    public void write(byte[] bArr) {
        while (true) {
            int i = this.pos;
            int length = bArr.length + i;
            byte[] bArr2 = this.data;
            if (length > bArr2.length) {
                byte[] bArr3 = new byte[bArr2.length + this.growSize];
                System.arraycopy(bArr2, 0, bArr3, 0, i);
                this.data = bArr3;
            } else {
                System.arraycopy(bArr, 0, bArr2, i, bArr.length);
                this.pos += bArr.length;
                return;
            }
        }
    }

    @Override // jxl.write.biff.ExcelDataOutput
    public int getPosition() {
        return this.pos;
    }

    @Override // jxl.write.biff.ExcelDataOutput
    public void setData(byte[] bArr, int i) {
        System.arraycopy(bArr, 0, this.data, i, bArr.length);
    }

    @Override // jxl.write.biff.ExcelDataOutput
    public void writeData(OutputStream outputStream) throws IOException {
        outputStream.write(this.data, 0, this.pos);
    }
}
