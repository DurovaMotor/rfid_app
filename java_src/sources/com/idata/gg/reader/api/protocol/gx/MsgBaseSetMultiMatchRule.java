package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import java.util.Hashtable;

/* JADX INFO: loaded from: classes.dex */
public class MsgBaseSetMultiMatchRule extends Message {
    private ParamEpcFilter filter;
    private Long packetNumber;

    public MsgBaseSetMultiMatchRule() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_BASE;
            this.msgType.msgId = (byte) 24;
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
            if (this.filter != null) {
                byte[] bytes = this.filter.toBytes();
                bitBufferAllocateDynamic.putInt(bytes.length, 16);
                bitBufferAllocateDynamic.put(bytes);
            } else {
                bitBufferAllocateDynamic.putInt(0, 16);
            }
            this.cData = bitBufferAllocateDynamic.asByteArray();
            this.dataLen = this.cData.length;
        } catch (Exception unused) {
        }
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        Hashtable<Byte, String> hashtable = new Hashtable<Byte, String>() { // from class: com.idata.gg.reader.api.protocol.gx.MsgBaseSetMultiMatchRule.1
            {
                put((byte) 0, "Success.");
                put((byte) 1, "Fail.");
            }
        };
        if (this.cData == null || this.cData.length <= 0) {
            return;
        }
        BitBuffer bitBufferWrap = BitBuffer.wrap(this.cData);
        bitBufferWrap.position(0);
        this.packetNumber = Long.valueOf(bitBufferWrap.getLong(32));
        byte byteUnsigned = bitBufferWrap.getByteUnsigned(8);
        setRtCode(byteUnsigned);
        if (hashtable.containsKey(Byte.valueOf(byteUnsigned))) {
            setRtMsg(hashtable.get(Byte.valueOf(byteUnsigned)));
        }
    }
}
