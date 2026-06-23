package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;

/* JADX INFO: loaded from: classes.dex */
public class MsgBaseGetMultiMatchRule extends Message {
    private ParamEpcFilter filter;
    private Long packetNumber;

    public MsgBaseGetMultiMatchRule() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_BASE;
            this.msgType.msgId = (byte) 25;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public Long getPacketNumber() {
        return this.packetNumber;
    }

    public void setPacketNumber(Long l) {
        this.packetNumber = l;
    }

    public ParamEpcFilter getFilter() {
        return this.filter;
    }

    public void setFilter(ParamEpcFilter paramEpcFilter) {
        this.filter = paramEpcFilter;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        try {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            bitBufferAllocateDynamic.put(this.packetNumber.longValue(), 32);
            this.cData = bitBufferAllocateDynamic.asByteArray();
            this.dataLen = this.cData.length;
        } catch (Exception unused) {
        }
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        if (this.cData == null || this.cData.length <= 0) {
            return;
        }
        BitBuffer bitBufferWrap = BitBuffer.wrap(this.cData);
        bitBufferWrap.position(0);
        this.packetNumber = Long.valueOf(bitBufferWrap.getLong(32));
        int intUnsigned = bitBufferWrap.getIntUnsigned(16);
        if (intUnsigned > 0) {
            byte[] bArr = new byte[intUnsigned];
            bitBufferWrap.get(bArr);
            this.filter = new ParamEpcFilter(bArr);
        }
        setRtCode((byte) 0);
    }
}
