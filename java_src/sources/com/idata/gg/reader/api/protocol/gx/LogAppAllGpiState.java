package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;

/* JADX INFO: loaded from: classes.dex */
public class LogAppAllGpiState extends Message {
    private int gpiPortLevel;
    private String readerSerialNumber;

    public LogAppAllGpiState() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_APP;
            this.msgType.msgId = (byte) 2;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public int getGpiPortLevel() {
        return this.gpiPortLevel;
    }

    public void setGpiPortLevel(int i) {
        this.gpiPortLevel = i;
    }

    public String getReaderSerialNumber() {
        return this.readerSerialNumber;
    }

    public void setReaderSerialNumber(String str) {
        this.readerSerialNumber = str;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        super.pack();
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackPack() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        bitBufferAllocateDynamic.putLong(this.gpiPortLevel, 32);
        this.cData = bitBufferAllocateDynamic.asByteArray();
        this.dataLen = this.cData.length;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        if (this.cData == null || this.cData.length <= 0) {
            return;
        }
        BitBuffer bitBufferWrap = BitBuffer.wrap(this.cData);
        bitBufferWrap.position(0);
        this.gpiPortLevel = bitBufferWrap.getIntUnsigned(32);
    }

    public String toBinaryString(int i, int i2) {
        return Integer.toBinaryString(i | (1 << i2)).substring(1);
    }

    public String toBinaryString(int i) {
        String strSubstring = Integer.toBinaryString((1 << (i == 32 ? 31 : i)) | this.gpiPortLevel).substring(1);
        if (i != 32) {
            return strSubstring;
        }
        return "0" + strSubstring;
    }
}
