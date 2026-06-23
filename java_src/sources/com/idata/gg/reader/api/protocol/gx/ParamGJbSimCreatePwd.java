package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;

/* JADX INFO: loaded from: classes.dex */
public class ParamGJbSimCreatePwd extends Parameter {
    private int mode;
    private int pwdIndex;
    private String tid;

    public String getTid() {
        return this.tid;
    }

    public void setTid(String str) {
        this.tid = str;
    }

    public int getPwdIndex() {
        return this.pwdIndex;
    }

    public void setPwdIndex(int i) {
        this.pwdIndex = i;
    }

    public int getMode() {
        return this.mode;
    }

    public void setMode(int i) {
        this.mode = i;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Parameter
    public byte[] toBytes() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        bitBufferAllocateDynamic.put(HexUtils.hexString2Bytes(this.tid));
        bitBufferAllocateDynamic.putInt(this.pwdIndex, 16);
        bitBufferAllocateDynamic.putInt(this.mode, 8);
        return bitBufferAllocateDynamic.asByteArray();
    }
}
