package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LogBaseAccessInfo extends Message {
    private int antId;
    private byte[] bEpc;
    private String epc;
    private Long frequencyPoint;
    private List<OperateResult> operateList;
    private int pc;
    private int rssi;

    public String getEpc() {
        return this.epc;
    }

    public void setEpc(String str) {
        this.epc = str;
    }

    public byte[] getbEpc() {
        return this.bEpc;
    }

    public void setbEpc(byte[] bArr) {
        this.bEpc = bArr;
    }

    public int getPc() {
        return this.pc;
    }

    public void setPc(int i) {
        this.pc = i;
    }

    public int getAntId() {
        return this.antId;
    }

    public void setAntId(int i) {
        this.antId = i;
    }

    public int getRssi() {
        return this.rssi;
    }

    public void setRssi(int i) {
        this.rssi = i;
    }

    public Long getFrequencyPoint() {
        return this.frequencyPoint;
    }

    public void setFrequencyPoint(Long l) {
        this.frequencyPoint = l;
    }

    public List<OperateResult> getOperateList() {
        return this.operateList;
    }

    public void setOperateList(List<OperateResult> list) {
        this.operateList = list;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        if (this.cData == null || this.cData.length <= 0) {
            return;
        }
        BitBuffer bitBufferWrap = BitBuffer.wrap(this.cData);
        bitBufferWrap.position(0);
        byte[] bArr = new byte[bitBufferWrap.getIntUnsigned(16)];
        this.bEpc = bArr;
        byte[] bArr2 = bitBufferWrap.get(bArr);
        this.bEpc = bArr2;
        if (bArr2.length > 0) {
            this.epc = HexUtils.bytes2HexString(bArr2);
        }
        this.pc = bitBufferWrap.getIntUnsigned(16);
        this.antId = bitBufferWrap.getIntUnsigned(8);
        int i = 3;
        while (bitBufferWrap.position() / 8 < this.cData.length) {
            int intUnsigned = bitBufferWrap.getIntUnsigned(8);
            if (intUnsigned == 1) {
                this.rssi = bitBufferWrap.getIntUnsigned(8);
            } else if (intUnsigned == 2) {
                this.frequencyPoint = Long.valueOf(bitBufferWrap.getLongUnsigned(32));
            } else if (intUnsigned == i) {
                int intUnsigned2 = bitBufferWrap.getIntUnsigned(16);
                if (this.operateList == null) {
                    this.operateList = new ArrayList();
                }
                OperateResult operateResult = new OperateResult();
                operateResult.setResult(bitBufferWrap.getIntUnsigned(8));
                if (intUnsigned2 > 1) {
                    byte[] bArr3 = new byte[intUnsigned2 - 1];
                    bitBufferWrap.get(bArr3);
                    operateResult.setHexReadData(HexUtils.bytes2HexString(bArr3));
                }
                this.operateList.add(operateResult);
                i++;
            }
        }
    }

    public String toString() {
        return "LogBaseAccessInfo{epc='" + this.epc + "', pc=" + this.pc + ", antId=" + this.antId + ", rssi=" + this.rssi + ", frequencyPoint=" + this.frequencyPoint + ", operateList=" + this.operateList + '}';
    }

    public static class OperateResult {
        private String hexReadData;
        private int result;

        public int getResult() {
            return this.result;
        }

        public void setResult(int i) {
            this.result = i;
        }

        public String getHexReadData() {
            return this.hexReadData;
        }

        public void setHexReadData(String str) {
            this.hexReadData = str;
        }

        public String toString() {
            return "OperateResult{result=" + this.result + ", hexReadData='" + this.hexReadData + "'}";
        }
    }
}
