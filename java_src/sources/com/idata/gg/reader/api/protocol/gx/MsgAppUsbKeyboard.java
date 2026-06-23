package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.StringUtils;
import java.io.UnsupportedEncodingException;
import java.util.Hashtable;

/* JADX INFO: loaded from: classes.dex */
public class MsgAppUsbKeyboard extends Message {
    private int operationType;
    private String prefix;
    private String suffix;
    private int reportType = Integer.MAX_VALUE;
    private int encodingMethod = Integer.MAX_VALUE;

    public MsgAppUsbKeyboard() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_APP;
            this.msgType.msgId = (byte) 43;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public int getOperationType() {
        return this.operationType;
    }

    public void setOperationType(int i) {
        this.operationType = i;
    }

    public int getReportType() {
        return this.reportType;
    }

    public void setReportType(int i) {
        this.reportType = i;
    }

    public int getEncodingMethod() {
        return this.encodingMethod;
    }

    public void setEncodingMethod(int i) {
        this.encodingMethod = i;
    }

    public String getPrefix() {
        return this.prefix;
    }

    public void setPrefix(String str) {
        this.prefix = str;
    }

    public String getSuffix() {
        return this.suffix;
    }

    public void setSuffix(String str) {
        this.suffix = str;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        bitBufferAllocateDynamic.putLong(this.operationType, 8);
        if (this.operationType == 1) {
            if (this.reportType != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(1, 8);
                bitBufferAllocateDynamic.putLong(this.reportType, 8);
            }
            if (this.encodingMethod != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(2, 8);
                bitBufferAllocateDynamic.putLong(this.encodingMethod, 8);
            }
            if (!StringUtils.isNullOfEmpty(this.prefix)) {
                bitBufferAllocateDynamic.putInt(3, 8);
                bitBufferAllocateDynamic.putInt(this.prefix.length(), 16);
                bitBufferAllocateDynamic.put(this.prefix);
            } else {
                bitBufferAllocateDynamic.putInt(3, 8);
                bitBufferAllocateDynamic.putInt(0, 16);
            }
            if (!StringUtils.isNullOfEmpty(this.suffix)) {
                bitBufferAllocateDynamic.putInt(4, 8);
                bitBufferAllocateDynamic.putInt(this.suffix.length(), 16);
                bitBufferAllocateDynamic.put(this.suffix);
            } else {
                bitBufferAllocateDynamic.putInt(4, 8);
                bitBufferAllocateDynamic.putInt(0, 16);
            }
        }
        this.cData = bitBufferAllocateDynamic.asByteArray();
        this.dataLen = this.cData.length;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        int intUnsigned;
        Hashtable<Byte, String> hashtable = new Hashtable<Byte, String>() { // from class: com.idata.gg.reader.api.protocol.gx.MsgAppUsbKeyboard.1
            {
                put((byte) 0, "Success.");
                put((byte) 2, "Failed.");
            }
        };
        if (this.cData == null || this.cData.length <= 0) {
            return;
        }
        BitBuffer bitBufferWrap = BitBuffer.wrap(this.cData);
        bitBufferWrap.position(0);
        setRtCode((byte) bitBufferWrap.getIntUnsigned(8));
        if (hashtable.containsKey(Byte.valueOf(getRtCode()))) {
            setRtMsg(hashtable.get(Byte.valueOf(getRtCode())));
        }
        while (bitBufferWrap.position() / 8 < this.cData.length) {
            int intUnsigned2 = bitBufferWrap.getIntUnsigned(8);
            if (intUnsigned2 == 1) {
                this.reportType = bitBufferWrap.getIntUnsigned(8);
            } else if (intUnsigned2 == 2) {
                this.encodingMethod = bitBufferWrap.getIntUnsigned(8);
            } else if (intUnsigned2 == 3) {
                int intUnsigned3 = bitBufferWrap.getIntUnsigned(16);
                if (intUnsigned3 > 0) {
                    try {
                        this.prefix = new String(bitBufferWrap.get(new byte[intUnsigned3]), "ASCII");
                    } catch (UnsupportedEncodingException e) {
                        throw new RuntimeException(e);
                    }
                } else {
                    continue;
                }
            } else if (intUnsigned2 == 4 && (intUnsigned = bitBufferWrap.getIntUnsigned(16)) > 0) {
                try {
                    this.suffix = new String(bitBufferWrap.get(new byte[intUnsigned]), "ASCII");
                } catch (UnsupportedEncodingException e2) {
                    throw new RuntimeException(e2);
                }
            }
        }
    }
}
