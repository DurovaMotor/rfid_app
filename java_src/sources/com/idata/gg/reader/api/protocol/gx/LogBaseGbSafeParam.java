package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;

/* JADX INFO: loaded from: classes.dex */
public class LogBaseGbSafeParam extends Message {
    private int antId;
    private ParamEncipheredData encipheredData;
    private String random;
    private String readerSerialNumber;
    private String safeParam;
    private String tagIdentifier;
    private String tidAndRT32;
    private String token2;

    public int getAntId() {
        return this.antId;
    }

    public void setAntId(int i) {
        this.antId = i;
    }

    public String getSafeParam() {
        return this.safeParam;
    }

    public void setSafeParam(String str) {
        this.safeParam = str;
    }

    public String getTagIdentifier() {
        return this.tagIdentifier;
    }

    public void setTagIdentifier(String str) {
        this.tagIdentifier = str;
    }

    public String getRandom() {
        return this.random;
    }

    public void setRandom(String str) {
        this.random = str;
    }

    public String getToken2() {
        return this.token2;
    }

    public void setToken2(String str) {
        this.token2 = str;
    }

    public ParamEncipheredData getEncipheredData() {
        return this.encipheredData;
    }

    public void setEncipheredData(ParamEncipheredData paramEncipheredData) {
        this.encipheredData = paramEncipheredData;
    }

    public String getReaderSerialNumber() {
        return this.readerSerialNumber;
    }

    public void setReaderSerialNumber(String str) {
        this.readerSerialNumber = str;
    }

    public String getTidAndRT32() {
        return this.tidAndRT32;
    }

    public void setTidAndRT32(String str) {
        this.tidAndRT32 = str;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        if (this.cData == null || this.cData.length <= 0) {
            return;
        }
        BitBuffer bitBufferWrap = BitBuffer.wrap(this.cData);
        bitBufferWrap.position(0);
        this.antId = bitBufferWrap.getIntUnsigned(8);
        while (bitBufferWrap.position() / 8 < this.cData.length) {
            switch (bitBufferWrap.getIntUnsigned(8)) {
                case 1:
                    byte[] bArr = new byte[6];
                    bitBufferWrap.get(bArr);
                    this.safeParam = HexUtils.bytes2HexString(bArr);
                    break;
                case 2:
                    byte[] bArr2 = new byte[8];
                    bitBufferWrap.get(bArr2);
                    this.tagIdentifier = HexUtils.bytes2HexString(bArr2);
                    break;
                case 3:
                    byte[] bArr3 = new byte[4];
                    bitBufferWrap.get(bArr3);
                    this.random = HexUtils.bytes2HexString(bArr3);
                    break;
                case 4:
                    byte[] bArr4 = new byte[8];
                    bitBufferWrap.get(bArr4);
                    this.token2 = HexUtils.bytes2HexString(bArr4);
                    break;
                case 5:
                    int intUnsigned = bitBufferWrap.getIntUnsigned(16);
                    byte[] bArr5 = new byte[intUnsigned];
                    if (intUnsigned > 0) {
                        bitBufferWrap.get(bArr5);
                        this.encipheredData = new ParamEncipheredData(bArr5);
                    }
                    break;
                case 6:
                    byte[] bArr6 = new byte[16];
                    bitBufferWrap.get(bArr6);
                    this.tidAndRT32 = HexUtils.bytes2HexString(bArr6);
                    break;
            }
        }
    }

    public String toString() {
        return "LogBaseGbSafeParam{antId=" + this.antId + ", safeParam='" + this.safeParam + "', tagIdentifier='" + this.tagIdentifier + "', random='" + this.random + "', token2='" + this.token2 + "', encipheredData=" + this.encipheredData + ", readerSerialNumber='" + this.readerSerialNumber + "', tidAndRT32='" + this.tidAndRT32 + "'}";
    }
}
