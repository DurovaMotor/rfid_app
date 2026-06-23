package jxl.write.biff;

import java.io.IOException;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
class FileDataOutput implements ExcelDataOutput {
    private static Logger logger = Logger.getLogger(FileDataOutput.class);
    private RandomAccessFile data;
    private java.io.File temporaryFile;

    public FileDataOutput(java.io.File file) throws IOException {
        java.io.File fileCreateTempFile = java.io.File.createTempFile("jxl", ".tmp", file);
        this.temporaryFile = fileCreateTempFile;
        fileCreateTempFile.deleteOnExit();
        this.data = new RandomAccessFile(this.temporaryFile, "rw");
    }

    @Override // jxl.write.biff.ExcelDataOutput
    public void write(byte[] bArr) throws IOException {
        this.data.write(bArr);
    }

    @Override // jxl.write.biff.ExcelDataOutput
    public int getPosition() throws IOException {
        return (int) this.data.getFilePointer();
    }

    @Override // jxl.write.biff.ExcelDataOutput
    public void setData(byte[] bArr, int i) throws IOException {
        long filePointer = this.data.getFilePointer();
        this.data.seek(i);
        this.data.write(bArr);
        this.data.seek(filePointer);
    }

    @Override // jxl.write.biff.ExcelDataOutput
    public void writeData(OutputStream outputStream) throws IOException {
        byte[] bArr = new byte[1024];
        this.data.seek(0L);
        while (true) {
            int i = this.data.read(bArr);
            if (i == -1) {
                return;
            } else {
                outputStream.write(bArr, 0, i);
            }
        }
    }

    @Override // jxl.write.biff.ExcelDataOutput
    public void close() throws IOException {
        this.data.close();
        this.temporaryFile.delete();
    }
}
