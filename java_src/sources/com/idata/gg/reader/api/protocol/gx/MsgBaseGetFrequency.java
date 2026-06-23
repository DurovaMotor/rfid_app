package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MsgBaseGetFrequency extends Message {
    private Boolean automatically;
    private List<Integer> listFreqCursor;
    private int mode;

    public MsgBaseGetFrequency() {
        this.mode = Integer.MAX_VALUE;
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_BASE;
            this.msgType.msgId = (byte) 6;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public MsgBaseGetFrequency(byte[] bArr) {
        this();
        if (bArr != null) {
            try {
                if (bArr.length <= 0) {
                    return;
                }
                BitBuffer bitBufferWrap = BitBuffer.wrap(bArr);
                bitBufferWrap.position(0);
                boolean z = true;
                if (bitBufferWrap.getIntUnsigned(8) != 1) {
                    z = false;
                }
                this.automatically = Boolean.valueOf(z);
                if (this.listFreqCursor == null) {
                    this.listFreqCursor = new ArrayList();
                }
                int intUnsigned = bitBufferWrap.getIntUnsigned(16);
                for (int i = 0; i < intUnsigned; i++) {
                    this.listFreqCursor.add(Integer.valueOf(bitBufferWrap.getIntUnsigned(8)));
                }
            } catch (Exception unused) {
            }
        }
    }

    public Boolean getAutomatically() {
        return this.automatically;
    }

    public void setAutomatically(Boolean bool) {
        this.automatically = bool;
    }

    public List<Integer> getListFreqCursor() {
        return this.listFreqCursor;
    }

    public void setListFreqCursor(List<Integer> list) {
        this.listFreqCursor = list;
    }

    public int getMode() {
        return this.mode;
    }

    public void setMode(int i) {
        this.mode = i;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        if (Integer.MAX_VALUE != this.mode) {
            bitBufferAllocateDynamic.putInt(1, 8);
            bitBufferAllocateDynamic.putInt(this.mode, 8);
        }
        this.cData = bitBufferAllocateDynamic.asByteArray();
        this.dataLen = this.cData.length;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackPack() {
        try {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            bitBufferAllocateDynamic.putInt(this.automatically.booleanValue() ? 1 : 0, 8);
            if (this.listFreqCursor != null && this.listFreqCursor.size() > 0) {
                bitBufferAllocateDynamic.putInt(this.listFreqCursor.size(), 16);
                Iterator<Integer> it = this.listFreqCursor.iterator();
                while (it.hasNext()) {
                    bitBufferAllocateDynamic.putLong(it.next().intValue(), 8);
                }
            }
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
        this.automatically = Boolean.valueOf(bitBufferWrap.getIntUnsigned(8) == 1);
        if (this.listFreqCursor == null) {
            this.listFreqCursor = new ArrayList();
        }
        int intUnsigned = bitBufferWrap.getIntUnsigned(16);
        for (int i = 0; i < intUnsigned; i++) {
            this.listFreqCursor.add(Integer.valueOf(bitBufferWrap.getIntUnsigned(8)));
        }
        setRtCode((byte) 0);
    }

    public String toString() {
        return "MsgBaseGetFrequency{automatically=" + this.automatically + ", listFreqCursor=" + this.listFreqCursor + '}';
    }
}
