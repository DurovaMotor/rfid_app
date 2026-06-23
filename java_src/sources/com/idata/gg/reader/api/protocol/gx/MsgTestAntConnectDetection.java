package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;

/* JADX INFO: loaded from: classes.dex */
public class MsgTestAntConnectDetection extends Message {
    private int antCount;
    private int status;
    private int thresholdValue;

    public MsgTestAntConnectDetection() {
        this.thresholdValue = Integer.MAX_VALUE;
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_TEST;
            this.msgType.msgId = (byte) 25;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public MsgTestAntConnectDetection(byte[] bArr) {
        this();
        if (bArr != null) {
            try {
                if (bArr.length <= 0) {
                    return;
                }
                BitBuffer bitBufferWrap = BitBuffer.wrap(bArr);
                bitBufferWrap.position(0);
                while (bitBufferWrap.position() / 8 < bArr.length) {
                    if (bitBufferWrap.getByte() == 1) {
                        this.thresholdValue = bitBufferWrap.getIntUnsigned(8);
                    }
                }
            } catch (Exception unused) {
            }
        }
    }

    public int getThresholdValue() {
        return this.thresholdValue;
    }

    public void setThresholdValue(int i) {
        this.thresholdValue = i;
    }

    public int getAntCount() {
        return this.antCount;
    }

    public void setAntCount(int i) {
        this.antCount = i;
    }

    public int getStatus() {
        return this.status;
    }

    public void setStatus(int i) {
        this.status = i;
    }

    public StringBuilder toBinaryBuilder(int i) {
        String binaryString = Integer.toBinaryString(this.status);
        StringBuilder sb = new StringBuilder(binaryString);
        if (i - binaryString.length() > 0) {
            sb.reverse();
            sb.append(String.format("%0" + (i - binaryString.length()) + "d", 0));
            sb.reverse();
        }
        return sb;
    }

    public StringBuilder toBinaryBuilder() {
        return toBinaryBuilder(this.antCount);
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        try {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            if (Integer.MAX_VALUE != this.thresholdValue) {
                bitBufferAllocateDynamic.putInt(1, 8);
                bitBufferAllocateDynamic.putInt(this.thresholdValue, 8);
            }
            this.cData = bitBufferAllocateDynamic.asByteArray();
            this.dataLen = this.cData.length;
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackPack() {
        try {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            if (Integer.MAX_VALUE != this.thresholdValue) {
                bitBufferAllocateDynamic.putInt(1, 8);
                bitBufferAllocateDynamic.putInt(this.thresholdValue, 8);
            }
            this.cData = bitBufferAllocateDynamic.asByteArray();
            this.dataLen = this.cData.length;
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        if (this.cData == null || this.cData.length <= 0) {
            return;
        }
        BitBuffer bitBufferWrap = BitBuffer.wrap(this.cData);
        bitBufferWrap.position(0);
        this.antCount = bitBufferWrap.getIntUnsigned(8);
        this.status = bitBufferWrap.getIntUnsigned(32);
        setRtCode((byte) 0);
    }
}
