package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class MsgAppGetReadiotLock extends Message {
    private ArrayList<Integer> lockState = new ArrayList<>();

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
    }

    public MsgAppGetReadiotLock() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_APP;
            this.msgType.msgId = (byte) -127;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public ArrayList<Integer> getLockState() {
        return this.lockState;
    }

    public void setLockState(ArrayList<Integer> arrayList) {
        this.lockState = arrayList;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        if (this.cData == null || this.cData.length <= 0) {
            return;
        }
        BitBuffer bitBufferWrap = BitBuffer.wrap(this.cData);
        bitBufferWrap.position(0);
        for (int i = 0; i < this.cData.length; i++) {
            this.lockState.add(Integer.valueOf(bitBufferWrap.getIntUnsigned(8)));
        }
        setRtCode((byte) 0);
    }
}
