package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;
import com.idata.gg.reader.api.utils.StringUtils;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class MsgAppGetEasAlarm extends Message {
    private int alarmSwitch;
    private byte[] byteContent;
    private byte[] byteMask;
    private ActionParamFail fail;
    private int filterData;
    private String hexContent;
    private String hexMask;
    private int start;
    private ActionParamSuccess success;

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
    }

    public MsgAppGetEasAlarm() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_APP;
            this.msgType.msgId = (byte) 64;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public MsgAppGetEasAlarm(byte[] bArr) {
        this();
        if (bArr != null) {
            try {
                if (bArr.length <= 0) {
                    return;
                }
                BitBuffer bitBufferWrap = BitBuffer.wrap(bArr);
                bitBufferWrap.position(0);
                this.alarmSwitch = bitBufferWrap.getIntUnsigned(8);
                this.filterData = bitBufferWrap.getIntUnsigned(8);
                this.start = bitBufferWrap.getIntUnsigned(16);
                int intUnsigned = bitBufferWrap.getIntUnsigned(16);
                if (intUnsigned > 0) {
                    byte[] bArr2 = bitBufferWrap.get(new byte[intUnsigned]);
                    this.byteContent = bArr2;
                    this.hexContent = HexUtils.bytes2HexString(bArr2);
                }
                int intUnsigned2 = bitBufferWrap.getIntUnsigned(16);
                if (intUnsigned2 > 0) {
                    byte[] bArr3 = bitBufferWrap.get(new byte[intUnsigned2]);
                    this.byteMask = bArr3;
                    this.hexMask = HexUtils.bytes2HexString(bArr3);
                }
                while (bitBufferWrap.position() / 8 < bArr.length) {
                    int intUnsigned3 = bitBufferWrap.getIntUnsigned(8);
                    if (intUnsigned3 == 1) {
                        byte[] bArr4 = new byte[bitBufferWrap.getIntUnsigned(16)];
                        bitBufferWrap.get(bArr4);
                        this.success = new ActionParamSuccess(bArr4);
                    } else if (intUnsigned3 == 2) {
                        byte[] bArr5 = new byte[bitBufferWrap.getIntUnsigned(16)];
                        bitBufferWrap.get(bArr5);
                        this.fail = new ActionParamFail(bArr5);
                    }
                }
            } catch (Exception unused) {
            }
        }
    }

    public int getAlarmSwitch() {
        return this.alarmSwitch;
    }

    public void setAlarmSwitch(int i) {
        this.alarmSwitch = i;
    }

    public int getFilterData() {
        return this.filterData;
    }

    public void setFilterData(int i) {
        this.filterData = i;
    }

    public int getStart() {
        return this.start;
    }

    public void setStart(int i) {
        this.start = i;
    }

    public String getHexContent() {
        return this.hexContent;
    }

    public void setHexContent(String str) {
        this.hexContent = str;
        if (StringUtils.isNullOfEmpty(str)) {
            return;
        }
        this.byteContent = HexUtils.hexString2Bytes(this.hexContent);
    }

    public byte[] getByteContent() {
        return this.byteContent;
    }

    public void setByteContent(byte[] bArr) {
        this.byteContent = bArr;
    }

    public String getHexMask() {
        return this.hexMask;
    }

    public void setHexMask(String str) {
        this.hexMask = str;
        if (StringUtils.isNullOfEmpty(str)) {
            return;
        }
        this.byteMask = HexUtils.hexString2Bytes(this.hexMask);
    }

    public byte[] getByteMask() {
        return this.byteMask;
    }

    public void setByteMask(byte[] bArr) {
        this.byteMask = bArr;
    }

    public ActionParamSuccess getSuccess() {
        return this.success;
    }

    public void setSuccess(ActionParamSuccess actionParamSuccess) {
        this.success = actionParamSuccess;
    }

    public ActionParamFail getFail() {
        return this.fail;
    }

    public void setFail(ActionParamFail actionParamFail) {
        this.fail = actionParamFail;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackPack() {
        try {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            bitBufferAllocateDynamic.putInt(this.alarmSwitch, 8);
            bitBufferAllocateDynamic.putInt(this.filterData, 8);
            bitBufferAllocateDynamic.putInt(this.start, 16);
            if (this.hexContent != null) {
                bitBufferAllocateDynamic.putInt(this.hexContent.length(), 16);
                bitBufferAllocateDynamic.put(this.hexContent);
            }
            if (this.hexMask != null) {
                bitBufferAllocateDynamic.putInt(this.hexMask.length(), 16);
                bitBufferAllocateDynamic.put(this.hexMask);
            }
            if (this.success != null) {
                bitBufferAllocateDynamic.putInt(1, 8);
                byte[] bytes = this.success.toBytes();
                bitBufferAllocateDynamic.putInt(bytes.length, 16);
                bitBufferAllocateDynamic.put(bytes);
            }
            if (this.fail != null) {
                bitBufferAllocateDynamic.putInt(2, 8);
                byte[] bytes2 = this.fail.toBytes();
                bitBufferAllocateDynamic.putInt(bytes2.length, 16);
                bitBufferAllocateDynamic.put(bytes2);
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
        this.alarmSwitch = bitBufferWrap.getIntUnsigned(8);
        this.filterData = bitBufferWrap.getIntUnsigned(8);
        this.start = bitBufferWrap.getIntUnsigned(16);
        int intUnsigned = bitBufferWrap.getIntUnsigned(16);
        if (intUnsigned > 0) {
            byte[] bArr = bitBufferWrap.get(new byte[intUnsigned]);
            this.byteContent = bArr;
            this.hexContent = HexUtils.bytes2HexString(bArr);
        }
        int intUnsigned2 = bitBufferWrap.getIntUnsigned(16);
        if (intUnsigned2 > 0) {
            byte[] bArr2 = bitBufferWrap.get(new byte[intUnsigned2]);
            this.byteMask = bArr2;
            this.hexMask = HexUtils.bytes2HexString(bArr2);
        }
        while (bitBufferWrap.position() / 8 < this.cData.length) {
            int intUnsigned3 = bitBufferWrap.getIntUnsigned(8);
            if (intUnsigned3 == 1) {
                byte[] bArr3 = new byte[bitBufferWrap.getIntUnsigned(16)];
                bitBufferWrap.get(bArr3);
                this.success = new ActionParamSuccess(bArr3);
            } else if (intUnsigned3 == 2) {
                byte[] bArr4 = new byte[bitBufferWrap.getIntUnsigned(16)];
                bitBufferWrap.get(bArr4);
                this.fail = new ActionParamFail(bArr4);
            }
        }
        setRtCode((byte) 0);
    }

    public String toString() {
        return "MsgAppGetEasAlarm{alarmSwitch=" + this.alarmSwitch + ", filterData=" + this.filterData + ", start=" + this.start + ", hexContent='" + this.hexContent + "', byteContent=" + Arrays.toString(this.byteContent) + ", hexMask='" + this.hexMask + "', byteMask=" + Arrays.toString(this.byteMask) + ", success=" + this.success + ", fail=" + this.fail + '}';
    }
}
