package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import java.util.Hashtable;

/* JADX INFO: loaded from: classes.dex */
public class MsgAppSetReadiotLock extends Message {
    private int cabinetNo;
    private int delay;
    private int lockNo;

    public MsgAppSetReadiotLock() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_APP;
            this.msgType.msgId = EnumG.BaseLogMid_Access;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public int getCabinetNo() {
        return this.cabinetNo;
    }

    public void setCabinetNo(int i) {
        this.cabinetNo = i;
    }

    public int getLockNo() {
        return this.lockNo;
    }

    public void setLockNo(int i) {
        this.lockNo = i;
    }

    public int getDelay() {
        return this.delay;
    }

    public void setDelay(int i) {
        this.delay = i;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        bitBufferAllocateDynamic.putInt(this.cabinetNo, 8);
        bitBufferAllocateDynamic.putInt(this.lockNo, 8);
        bitBufferAllocateDynamic.putInt(this.delay, 8);
        this.cData = bitBufferAllocateDynamic.asByteArray();
        this.dataLen = this.cData.length;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        Hashtable<Byte, String> hashtable = new Hashtable<Byte, String>() { // from class: com.idata.gg.reader.api.protocol.gx.MsgAppSetReadiotLock.1
            {
                put((byte) 0, "Success.");
                put((byte) 1, "Set Fail.");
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
