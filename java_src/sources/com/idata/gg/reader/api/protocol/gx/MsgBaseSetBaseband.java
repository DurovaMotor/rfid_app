package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import java.util.Hashtable;

/* JADX INFO: loaded from: classes.dex */
public class MsgBaseSetBaseband extends Message {
    private int DR;
    private int Miller;
    private int PW;
    private int RTcal;
    private int TRcal;
    private int Tari;
    private int baseSpeed;
    private int inventoryFlag;
    private int modulationDepth;
    private int powerDownSave;
    private int qValue;
    private int session;

    public MsgBaseSetBaseband() {
        this.baseSpeed = Integer.MAX_VALUE;
        this.qValue = Integer.MAX_VALUE;
        this.session = Integer.MAX_VALUE;
        this.inventoryFlag = Integer.MAX_VALUE;
        this.Tari = Integer.MAX_VALUE;
        this.DR = Integer.MAX_VALUE;
        this.RTcal = Integer.MAX_VALUE;
        this.TRcal = Integer.MAX_VALUE;
        this.PW = Integer.MAX_VALUE;
        this.modulationDepth = Integer.MAX_VALUE;
        this.Miller = Integer.MAX_VALUE;
        this.powerDownSave = Integer.MAX_VALUE;
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_BASE;
            this.msgType.msgId = (byte) 11;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public MsgBaseSetBaseband(byte[] bArr) {
        this();
        if (bArr != null) {
            try {
                if (bArr.length <= 0) {
                    return;
                }
                BitBuffer bitBufferWrap = BitBuffer.wrap(bArr);
                bitBufferWrap.position(0);
                while (bitBufferWrap.position() / 8 < bArr.length) {
                    byte b2 = bitBufferWrap.getByte();
                    if (b2 == 1) {
                        this.baseSpeed = bitBufferWrap.getIntUnsigned(8);
                    } else if (b2 == 2) {
                        this.qValue = bitBufferWrap.getIntUnsigned(8);
                    } else if (b2 == 3) {
                        this.session = bitBufferWrap.getIntUnsigned(8);
                    } else if (b2 == 4) {
                        this.inventoryFlag = bitBufferWrap.getIntUnsigned(8);
                    }
                }
            } catch (Exception unused) {
            }
        }
    }

    public int getBaseSpeed() {
        return this.baseSpeed;
    }

    public void setBaseSpeed(int i) {
        this.baseSpeed = i;
    }

    public int getqValue() {
        return this.qValue;
    }

    public void setqValue(int i) {
        this.qValue = i;
    }

    public int getSession() {
        return this.session;
    }

    public void setSession(int i) {
        this.session = i;
    }

    public int getInventoryFlag() {
        return this.inventoryFlag;
    }

    public void setInventoryFlag(int i) {
        this.inventoryFlag = i;
    }

    public int getTari() {
        return this.Tari;
    }

    public void setTari(int i) {
        this.Tari = i;
    }

    public int getDR() {
        return this.DR;
    }

    public void setDR(int i) {
        this.DR = i;
    }

    public int getRTcal() {
        return this.RTcal;
    }

    public void setRTcal(int i) {
        this.RTcal = i;
    }

    public int getTRcal() {
        return this.TRcal;
    }

    public void setTRcal(int i) {
        this.TRcal = i;
    }

    public int getPW() {
        return this.PW;
    }

    public void setPW(int i) {
        this.PW = i;
    }

    public int getModulationDepth() {
        return this.modulationDepth;
    }

    public void setModulationDepth(int i) {
        this.modulationDepth = i;
    }

    public int getMiller() {
        return this.Miller;
    }

    public void setMiller(int i) {
        this.Miller = i;
    }

    public int getPowerDownSave() {
        return this.powerDownSave;
    }

    public void setPowerDownSave(int i) {
        this.powerDownSave = i;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        if (Integer.MAX_VALUE != this.baseSpeed) {
            bitBufferAllocateDynamic.putInt(1, 8);
            bitBufferAllocateDynamic.putLong(this.baseSpeed, 8);
        }
        if (Integer.MAX_VALUE != this.qValue) {
            bitBufferAllocateDynamic.putInt(2, 8);
            bitBufferAllocateDynamic.putLong(this.qValue, 8);
        }
        if (Integer.MAX_VALUE != this.session) {
            bitBufferAllocateDynamic.putInt(3, 8);
            bitBufferAllocateDynamic.putLong(this.session, 8);
        }
        if (Integer.MAX_VALUE != this.inventoryFlag) {
            bitBufferAllocateDynamic.putInt(4, 8);
            bitBufferAllocateDynamic.putLong(this.inventoryFlag, 8);
        }
        if (Integer.MAX_VALUE != this.Tari) {
            bitBufferAllocateDynamic.putInt(5, 8);
            bitBufferAllocateDynamic.putLong(this.Tari, 8);
        }
        if (Integer.MAX_VALUE != this.DR) {
            bitBufferAllocateDynamic.putInt(6, 8);
            bitBufferAllocateDynamic.putLong(this.DR, 8);
        }
        if (Integer.MAX_VALUE != this.RTcal) {
            bitBufferAllocateDynamic.putInt(7, 8);
            bitBufferAllocateDynamic.putLong(this.RTcal, 8);
        }
        if (Integer.MAX_VALUE != this.TRcal) {
            bitBufferAllocateDynamic.putInt(8, 8);
            bitBufferAllocateDynamic.putLong(this.TRcal, 8);
        }
        if (Integer.MAX_VALUE != this.PW) {
            bitBufferAllocateDynamic.putInt(9, 8);
            bitBufferAllocateDynamic.putLong(this.PW, 8);
        }
        if (Integer.MAX_VALUE != this.modulationDepth) {
            bitBufferAllocateDynamic.putInt(10, 8);
            bitBufferAllocateDynamic.putLong(this.modulationDepth, 8);
        }
        if (Integer.MAX_VALUE != this.Miller) {
            bitBufferAllocateDynamic.putInt(11, 8);
            bitBufferAllocateDynamic.putLong(this.Miller, 8);
        }
        if (Integer.MAX_VALUE != this.powerDownSave) {
            bitBufferAllocateDynamic.putInt(255, 8);
            bitBufferAllocateDynamic.putInt(this.powerDownSave, 8);
        }
        this.cData = bitBufferAllocateDynamic.asByteArray();
        this.dataLen = this.cData.length;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        Hashtable<Byte, String> hashtable = new Hashtable<Byte, String>() { // from class: com.idata.gg.reader.api.protocol.gx.MsgBaseSetBaseband.1
            {
                put((byte) 0, "Success.");
                put((byte) 1, "Parameter not supported.");
                put((byte) 2, "Q value parameter error.");
                put((byte) 3, "Session parameter error.");
                put((byte) 4, "Inventory parameter error.");
                put((byte) 5, "Other error.");
                put((byte) 6, "Save failure.");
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
