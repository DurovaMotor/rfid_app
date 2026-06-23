package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;

/* JADX INFO: loaded from: classes.dex */
public class ParamGJbSimDataEncrypt extends Parameter {
    private String encryptData;
    private String tid;

    public String getTid() {
        return this.tid;
    }

    public void setTid(String str) {
        this.tid = str;
    }

    public String getEncryptData() {
        return this.encryptData;
    }

    public void setEncryptData(String str) {
        this.encryptData = str;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Parameter
    public byte[] toBytes() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        bitBufferAllocateDynamic.put(HexUtils.hexString2Bytes(this.tid));
        bitBufferAllocateDynamic.put(HexUtils.hexString2Bytes(this.encryptData));
        return bitBufferAllocateDynamic.asByteArray();
    }
}
