package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import java.util.Hashtable;

/* JADX INFO: loaded from: classes.dex */
public class MsgBaseInventoryHybrid extends Message {
    private Long antennaEnable;
    private Hybrid6bParam hybrid6bParam;
    private HybridEpcParam hybridEpcParam;
    private HybridGJbParam hybridGJbParam;
    private HybridGbParam hybridGbParam;
    private int inventoryMode;

    public MsgBaseInventoryHybrid() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_BASE;
            this.msgType.msgId = (byte) -96;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public MsgBaseInventoryHybrid(byte[] bArr) {
        this();
        if (bArr != null) {
            try {
                if (bArr.length <= 0) {
                    return;
                }
                BitBuffer bitBufferWrap = BitBuffer.wrap(bArr);
                bitBufferWrap.position(0);
                this.antennaEnable = Long.valueOf(bitBufferWrap.getLongUnsigned(32));
            } catch (Exception unused) {
            }
        }
    }

    public Long getAntennaEnable() {
        return this.antennaEnable;
    }

    public void setAntennaEnable(Long l) {
        this.antennaEnable = l;
    }

    public int getInventoryMode() {
        return this.inventoryMode;
    }

    public void setInventoryMode(int i) {
        this.inventoryMode = i;
    }

    public HybridEpcParam getHybridEpcParam() {
        return this.hybridEpcParam;
    }

    public void setHybridEpcParam(HybridEpcParam hybridEpcParam) {
        this.hybridEpcParam = hybridEpcParam;
    }

    public Hybrid6bParam getHybrid6bParam() {
        return this.hybrid6bParam;
    }

    public void setHybrid6bParam(Hybrid6bParam hybrid6bParam) {
        this.hybrid6bParam = hybrid6bParam;
    }

    public HybridGbParam getHybridGbParam() {
        return this.hybridGbParam;
    }

    public void setHybridGbParam(HybridGbParam hybridGbParam) {
        this.hybridGbParam = hybridGbParam;
    }

    public HybridGJbParam getHybridGJbParam() {
        return this.hybridGJbParam;
    }

    public void setHybridGJbParam(HybridGJbParam hybridGJbParam) {
        this.hybridGJbParam = hybridGJbParam;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        try {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            bitBufferAllocateDynamic.putLong(this.antennaEnable.longValue(), 32);
            bitBufferAllocateDynamic.putInt(this.inventoryMode, 8);
            if (this.hybridEpcParam != null) {
                bitBufferAllocateDynamic.putInt(1, 8);
                byte[] bytes = this.hybridEpcParam.toBytes();
                if (bytes.length != 0) {
                    bitBufferAllocateDynamic.putInt(bytes.length, 16);
                    bitBufferAllocateDynamic.put(bytes);
                } else {
                    bitBufferAllocateDynamic.putInt(0, 16);
                }
            }
            if (this.hybrid6bParam != null) {
                bitBufferAllocateDynamic.putInt(2, 8);
                byte[] bytes2 = this.hybrid6bParam.toBytes();
                if (bytes2.length != 0) {
                    bitBufferAllocateDynamic.putInt(bytes2.length, 16);
                    bitBufferAllocateDynamic.put(bytes2);
                } else {
                    bitBufferAllocateDynamic.putInt(0, 16);
                }
            }
            if (this.hybridGbParam != null) {
                bitBufferAllocateDynamic.putInt(3, 8);
                byte[] bytes3 = this.hybridGbParam.toBytes();
                if (bytes3.length != 0) {
                    bitBufferAllocateDynamic.putInt(bytes3.length, 16);
                    bitBufferAllocateDynamic.put(bytes3);
                } else {
                    bitBufferAllocateDynamic.putInt(0, 16);
                }
            }
            if (this.hybridGJbParam != null) {
                bitBufferAllocateDynamic.putInt(4, 8);
                byte[] bytes4 = this.hybridGJbParam.toBytes();
                if (bytes4.length != 0) {
                    bitBufferAllocateDynamic.putInt(bytes4.length, 16);
                    bitBufferAllocateDynamic.put(bytes4);
                } else {
                    bitBufferAllocateDynamic.putInt(0, 16);
                }
            }
            this.cData = bitBufferAllocateDynamic.asByteArray();
            this.dataLen = this.cData.length;
        } catch (Exception unused) {
        }
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        Hashtable<Byte, String> hashtable = new Hashtable<Byte, String>() { // from class: com.idata.gg.reader.api.protocol.gx.MsgBaseInventoryHybrid.1
            {
                put((byte) 0, "Success.");
                put((byte) 1, "Other error.");
            }
        };
        if (this.cData == null || this.cData.length != 1) {
            return;
        }
        setRtCode(this.cData[0]);
        if (hashtable.containsKey(Byte.valueOf(this.cData[0]))) {
            setRtMsg(hashtable.get(Byte.valueOf(this.cData[0])));
        }
    }
}
