package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.dal.GClient;
import com.idata.gg.reader.api.utils.BitBuffer;

/* JADX INFO: loaded from: classes.dex */
public class MsgAppGetLxAirPortParam extends Message {
    private int chargeState;
    private int electricQuantity;
    private int voltage;

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
    }

    public MsgAppGetLxAirPortParam() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_APP;
            this.msgType.msgId = (byte) 87;
            GClient gClient = new GClient();
            MsgAppGetLxAirPortParam msgAppGetLxAirPortParam = new MsgAppGetLxAirPortParam();
            gClient.sendSynMsg(msgAppGetLxAirPortParam);
            if (msgAppGetLxAirPortParam.getRtCode() == 0) {
                System.err.println(msgAppGetLxAirPortParam.toString());
            }
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public MsgAppGetLxAirPortParam(byte[] bArr) {
        this();
        if (bArr != null) {
            try {
                if (bArr.length <= 0) {
                    return;
                }
                BitBuffer bitBufferWrap = BitBuffer.wrap(bArr);
                bitBufferWrap.position(0);
                this.voltage = bitBufferWrap.getIntUnsigned(16);
                this.electricQuantity = bitBufferWrap.getIntUnsigned(8);
                this.chargeState = bitBufferWrap.getIntUnsigned(8);
            } catch (Exception unused) {
            }
        }
    }

    public int getVoltage() {
        return this.voltage;
    }

    public void setVoltage(int i) {
        this.voltage = i;
    }

    public int getElectricQuantity() {
        return this.electricQuantity;
    }

    public void setElectricQuantity(int i) {
        this.electricQuantity = i;
    }

    public int getChargeState() {
        return this.chargeState;
    }

    public void setChargeState(int i) {
        this.chargeState = i;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackPack() {
        try {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            bitBufferAllocateDynamic.putInt(this.voltage, 16);
            bitBufferAllocateDynamic.putInt(this.electricQuantity, 8);
            bitBufferAllocateDynamic.putInt(this.chargeState, 8);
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
        this.voltage = bitBufferWrap.getIntUnsigned(16);
        this.electricQuantity = bitBufferWrap.getIntUnsigned(8);
        this.chargeState = bitBufferWrap.getIntUnsigned(8);
        setRtCode((byte) 0);
    }

    public String toString() {
        return "MsgAppGetLxAirPortParam{voltage=" + this.voltage + ", electricQuantity=" + this.electricQuantity + ", chargeState=" + this.chargeState + '}';
    }
}
