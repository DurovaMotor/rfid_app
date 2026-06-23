package jxl.read.biff;

import java.net.MalformedURLException;
import java.net.URL;
import jxl.CellReferenceHelper;
import jxl.Hyperlink;
import jxl.Range;
import jxl.Sheet;
import jxl.WorkbookSettings;
import jxl.biff.IntegerHelper;
import jxl.biff.RecordData;
import jxl.biff.SheetRangeImpl;
import jxl.biff.StringHelper;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class HyperlinkRecord extends RecordData implements Hyperlink {
    private static final LinkType fileLink;
    private static Logger logger = Logger.getLogger(HyperlinkRecord.class);
    private static final LinkType unknown;
    private static final LinkType urlLink;
    private static final LinkType workbookLink;
    private java.io.File file;
    private int firstColumn;
    private int firstRow;
    private int lastColumn;
    private int lastRow;
    private LinkType linkType;
    private String location;
    private SheetRangeImpl range;
    private URL url;

    static {
        urlLink = new LinkType();
        fileLink = new LinkType();
        workbookLink = new LinkType();
        unknown = new LinkType();
    }

    private static class LinkType {
        private LinkType() {
        }
    }

    HyperlinkRecord(Record record, Sheet sheet, WorkbookSettings workbookSettings) {
        super(record);
        this.linkType = unknown;
        byte[] data = getRecord().getData();
        this.firstRow = IntegerHelper.getInt(data[0], data[1]);
        this.lastRow = IntegerHelper.getInt(data[2], data[3]);
        this.firstColumn = IntegerHelper.getInt(data[4], data[5]);
        int i = IntegerHelper.getInt(data[6], data[7]);
        this.lastColumn = i;
        this.range = new SheetRangeImpl(sheet, this.firstColumn, this.firstRow, i, this.lastRow);
        int i2 = IntegerHelper.getInt(data[28], data[29], data[30], data[31]);
        int i3 = ((i2 & 20) != 0 ? (IntegerHelper.getInt(data[32], data[33], data[34], data[35]) * 2) + 4 : 0) + 32;
        int i4 = i3 + ((i2 & 128) != 0 ? (IntegerHelper.getInt(data[i3], data[i3 + 1], data[i3 + 2], data[i3 + 3]) * 2) + 4 : 0);
        if ((i2 & 3) == 3) {
            this.linkType = urlLink;
            if (data[i4] == 3) {
                this.linkType = fileLink;
            }
        } else if ((i2 & 1) != 0) {
            this.linkType = fileLink;
            if (data[i4] == -32) {
                this.linkType = urlLink;
            }
        } else if ((i2 & 8) != 0) {
            this.linkType = workbookLink;
        }
        LinkType linkType = this.linkType;
        if (linkType == urlLink) {
            String unicodeString = null;
            int i5 = i4 + 16;
            try {
                try {
                    unicodeString = StringHelper.getUnicodeString(data, (IntegerHelper.getInt(data[i5], data[i5 + 1], data[i5 + 2], data[i5 + 3]) / 2) - 1, i5 + 4);
                    this.url = new URL(unicodeString);
                    return;
                } catch (MalformedURLException unused) {
                    return;
                }
            } catch (MalformedURLException unused2) {
                logger.warn("URL " + unicodeString + " is malformed.  Trying a file");
                try {
                    this.linkType = fileLink;
                    this.file = new java.io.File(unicodeString);
                } catch (Exception unused3) {
                    logger.warn("Cannot set to file.  Setting a default URL");
                    this.linkType = urlLink;
                    this.url = new URL("http://www.andykhan.com/jexcelapi/index.html");
                }
                return;
            } catch (Throwable th) {
                StringBuffer stringBuffer = new StringBuffer();
                StringBuffer stringBuffer2 = new StringBuffer();
                CellReferenceHelper.getCellReference(this.firstColumn, this.firstRow, stringBuffer);
                CellReferenceHelper.getCellReference(this.lastColumn, this.lastRow, stringBuffer2);
                stringBuffer.insert(0, "Exception when parsing URL ");
                stringBuffer.append('\"');
                stringBuffer.append(stringBuffer2.toString());
                stringBuffer.append("\".  Using default.");
                logger.warn(stringBuffer, th);
                this.url = new URL("http://www.andykhan.com/jexcelapi/index.html");
                return;
            }
        }
        if (linkType == fileLink) {
            int i6 = i4 + 16;
            try {
                int i7 = IntegerHelper.getInt(data[i6], data[i6 + 1]);
                String string = StringHelper.getString(data, IntegerHelper.getInt(data[i6 + 2], data[i6 + 3], data[i6 + 4], data[i6 + 5]) - 1, i6 + 6, workbookSettings);
                StringBuffer stringBuffer3 = new StringBuffer();
                for (int i8 = 0; i8 < i7; i8++) {
                    stringBuffer3.append("..\\");
                }
                stringBuffer3.append(string);
                this.file = new java.io.File(stringBuffer3.toString());
                return;
            } catch (Throwable th2) {
                logger.warn("Exception when parsing file " + th2.getClass().getName() + ".");
                this.file = new java.io.File(".");
                return;
            }
        }
        if (linkType == workbookLink) {
            this.location = StringHelper.getUnicodeString(data, IntegerHelper.getInt(data[32], data[33], data[34], data[35]) - 1, 36);
        } else {
            logger.warn("Cannot determine link type");
        }
    }

    @Override // jxl.Hyperlink
    public boolean isFile() {
        return this.linkType == fileLink;
    }

    @Override // jxl.Hyperlink
    public boolean isURL() {
        return this.linkType == urlLink;
    }

    @Override // jxl.Hyperlink
    public boolean isLocation() {
        return this.linkType == workbookLink;
    }

    @Override // jxl.Hyperlink
    public int getRow() {
        return this.firstRow;
    }

    @Override // jxl.Hyperlink
    public int getColumn() {
        return this.firstColumn;
    }

    @Override // jxl.Hyperlink
    public int getLastRow() {
        return this.lastRow;
    }

    @Override // jxl.Hyperlink
    public int getLastColumn() {
        return this.lastColumn;
    }

    @Override // jxl.Hyperlink
    public URL getURL() {
        return this.url;
    }

    @Override // jxl.Hyperlink
    public java.io.File getFile() {
        return this.file;
    }

    @Override // jxl.biff.RecordData
    public Record getRecord() {
        return super.getRecord();
    }

    @Override // jxl.Hyperlink
    public Range getRange() {
        return this.range;
    }

    public String getLocation() {
        return this.location;
    }
}
