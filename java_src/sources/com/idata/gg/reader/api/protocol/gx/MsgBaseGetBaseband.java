package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;

/* JADX INFO: loaded from: classes.dex */
public class MsgBaseGetBaseband extends Message {
    private int DR;
    private int Miller;
    private int PW;
    private int RTcal;
    private int TRcal;
    private int Tari;
    private int baseSpeed;
    private int inventoryFlag;
    private int modulationDepth;
    private int qValue;
    private int session;

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
    }

    public MsgBaseGetBaseband() {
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
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_BASE;
            this.msgType.msgId = (byte) 12;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public MsgBaseGetBaseband(byte[] bArr) {
        this();
        if (bArr != null) {
            try {
                if (bArr.length <= 0) {
                    return;
                }
                BitBuffer bitBufferWrap = BitBuffer.wrap(bArr);
                bitBufferWrap.position(0);
                this.baseSpeed = bitBufferWrap.getIntUnsigned(8);
                this.qValue = bitBufferWrap.getIntUnsigned(8);
                this.session = bitBufferWrap.getIntUnsigned(8);
                this.inventoryFlag = bitBufferWrap.getIntUnsigned(8);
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

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackPack() {
        try {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            if (Integer.MAX_VALUE != this.baseSpeed) {
                bitBufferAllocateDynamic.putLong(this.baseSpeed, 8);
            }
            if (Integer.MAX_VALUE != this.qValue) {
                bitBufferAllocateDynamic.putLong(this.qValue, 8);
            }
            if (Integer.MAX_VALUE != this.session) {
                bitBufferAllocateDynamic.putLong(this.session, 8);
            }
            if (Integer.MAX_VALUE != this.inventoryFlag) {
                bitBufferAllocateDynamic.putLong(this.inventoryFlag, 8);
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
        this.baseSpeed = bitBufferWrap.getIntUnsigned(8);
        this.qValue = bitBufferWrap.getIntUnsigned(8);
        this.session = bitBufferWrap.getIntUnsigned(8);
        this.inventoryFlag = bitBufferWrap.getIntUnsigned(8);
        while (bitBufferWrap.position() / 8 < this.cData.length) {
            switch (bitBufferWrap.getIntUnsigned(8)) {
                case 5:
                    this.Tari = bitBufferWrap.getIntUnsigned(8);
                    break;
                case 6:
                    this.DR = bitBufferWrap.getIntUnsigned(8);
                    break;
                case 7:
                    this.RTcal = bitBufferWrap.getIntUnsigned(8);
                    break;
                case 8:
                    this.TRcal = bitBufferWrap.getIntUnsigned(8);
                    break;
                case 9:
                    this.PW = bitBufferWrap.getIntUnsigned(8);
                    break;
                case 10:
                    this.modulationDepth = bitBufferWrap.getIntUnsigned(8);
                    break;
                case 11:
                    this.Miller = bitBufferWrap.getIntUnsigned(8);
                    break;
            }
        }
        setRtCode((byte) 0);
    }

    public String toString() {
        return "MsgBaseGetBaseband{baseSpeed=" + this.baseSpeed + ", qValue=" + this.qValue + ", session=" + this.session + ", inventoryFlag=" + this.inventoryFlag + ", Tari=" + this.Tari + ", DR=" + this.DR + ", RTcal=" + this.RTcal + ", TRcal=" + this.TRcal + ", PW=" + this.PW + ", modulationDepth=" + this.modulationDepth + ", Miller=" + this.Miller + '}';
    }
}
