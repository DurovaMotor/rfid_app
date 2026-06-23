package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.DateTimeUtils;
import com.idata.gg.reader.api.utils.HexUtils;
import java.nio.charset.StandardCharsets;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes.dex */
public class LogBaseTLInfo extends Message {
    private int antId;
    private byte[] bEpc;
    private int childAntId;
    private DateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    private String epc;
    private Long frequencyPoint;
    private int phase;
    private String readerSerialNumber;
    private int rssi;
    private int rssidBm;
    private String strUtc;
    private int tagType;
    private String tid;

    public int getTagType() {
        return this.tagType;
    }

    public void setTagType(int i) {
        this.tagType = i;
    }

    public String getEpc() {
        return this.epc;
    }

    public void setEpc(String str) {
        this.epc = str;
    }

    public byte[] getbEpc() {
        return this.bEpc;
    }

    public void setbEpc(byte[] bArr) {
        this.bEpc = bArr;
    }

    public int getAntId() {
        return this.antId;
    }

    public void setAntId(int i) {
        this.antId = i;
    }

    public int getRssi() {
        return this.rssi;
    }

    public void setRssi(int i) {
        this.rssi = i;
    }

    public String getStrUtc() {
        return this.strUtc;
    }

    public void setStrUtc(String str) {
        this.strUtc = str;
    }

    public Long getFrequencyPoint() {
        return this.frequencyPoint;
    }

    public void setFrequencyPoint(Long l) {
        this.frequencyPoint = l;
    }

    public int getPhase() {
        return this.phase;
    }

    public void setPhase(int i) {
        this.phase = i;
    }

    public DateFormat getDateFormat() {
        return this.dateFormat;
    }

    public void setDateFormat(DateFormat dateFormat) {
        this.dateFormat = dateFormat;
    }

    public int getRssidBm() {
        return this.rssidBm;
    }

    public void setRssidBm(int i) {
        this.rssidBm = i;
    }

    public int getChildAntId() {
        return this.childAntId;
    }

    public void setChildAntId(int i) {
        this.childAntId = i;
    }

    public String getReaderSerialNumber() {
        return this.readerSerialNumber;
    }

    public void setReaderSerialNumber(String str) {
        this.readerSerialNumber = str;
    }

    public String getTid() {
        return this.tid;
    }

    public void setTid(String str) {
        this.tid = str;
    }

    private String tlByteToAscii(byte[] bArr) {
        BitBuffer bitBufferWrap = BitBuffer.wrap(bArr);
        int length = (bArr.length * 8) / 6;
        if (length != 10) {
            length--;
        }
        byte[] bArr2 = new byte[length];
        int i = 0;
        while (i < bArr.length * 8) {
            if (bitBufferWrap.position() == 60 || bitBufferWrap.position() == 124) {
                bitBufferWrap.getByte(4);
                i += 4;
            } else {
                bArr2[(bitBufferWrap.position() / 6) - 1] = (byte) (bitBufferWrap.getByteUnsigned(6) + 32);
                i += 6;
            }
        }
        return new String(bArr2, StandardCharsets.US_ASCII);
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        super.pack();
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        if (this.cData == null || this.cData.length <= 0) {
            return;
        }
        BitBuffer bitBufferWrap = BitBuffer.wrap(this.cData);
        bitBufferWrap.position(0);
        this.tagType = bitBufferWrap.getIntUnsigned(8);
        byte[] bArr = new byte[bitBufferWrap.getIntUnsigned(16)];
        this.bEpc = bArr;
        byte[] bArr2 = bitBufferWrap.get(bArr);
        this.bEpc = bArr2;
        if (bArr2.length > 0) {
            this.epc = HexUtils.bytes2HexString(bArr2);
            if (this.tagType == 0) {
                this.tid = tlByteToAscii(this.bEpc);
            }
        }
        this.antId = bitBufferWrap.getIntUnsigned(8);
        while (bitBufferWrap.position() / 8 < this.cData.length) {
            int intUnsigned = bitBufferWrap.getIntUnsigned(8);
            if (intUnsigned == 1) {
                this.rssi = bitBufferWrap.getIntUnsigned(8);
            } else if (intUnsigned != 20) {
                switch (intUnsigned) {
                    case 6:
                        this.childAntId = bitBufferWrap.getIntUnsigned(8);
                        break;
                    case 7:
                        this.strUtc = this.dateFormat.format(DateTimeUtils.fromUtcToTimeZone((bitBufferWrap.getLong(32) * 1000) + (bitBufferWrap.getLong(32) / 1000), TimeZone.getDefault()));
                        break;
                    case 8:
                        this.frequencyPoint = Long.valueOf(bitBufferWrap.getLongUnsigned(32));
                        break;
                    case 9:
                        this.phase = bitBufferWrap.getIntUnsigned(8);
                        break;
                }
            } else {
                this.rssidBm = bitBufferWrap.getInt(16);
            }
        }
    }

    public String toString() {
        return "LogBaseTLInfo{tagType=" + this.tagType + ", epc='" + this.epc + "', bEpc=" + Arrays.toString(this.bEpc) + ", tid='" + this.tid + "', antId=" + this.antId + ", rssi=" + this.rssi + ", childAntId=" + this.childAntId + ", strUtc='" + this.strUtc + "', frequencyPoint=" + this.frequencyPoint + ", phase=" + this.phase + ", dateFormat=" + this.dateFormat + ", rssidBm=" + this.rssidBm + ", readerSerialNumber='" + this.readerSerialNumber + "'}";
    }

    public String toHexString() {
        return "HexString{" + HexUtils.bytes2HexString(this.cData) + '}';
    }
}
