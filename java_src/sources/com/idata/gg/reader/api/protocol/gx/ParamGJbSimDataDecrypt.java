package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;

/* JADX INFO: loaded from: classes.dex */
public class ParamGJbSimDataDecrypt extends Parameter {
    private String decryptData;
    private String tid;

    public String getTid() {
        return this.tid;
    }

    public void setTid(String str) {
        this.tid = str;
    }

    public String getDecryptData() {
        return this.decryptData;
    }

    public void setDecryptData(String str) {
        this.decryptData = str;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Parameter
    public byte[] toBytes() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        bitBufferAllocateDynamic.put(HexUtils.hexString2Bytes(this.tid));
        bitBufferAllocateDynamic.put(HexUtils.hexString2Bytes(this.decryptData));
        return bitBufferAllocateDynamic.asByteArray();
    }
}
