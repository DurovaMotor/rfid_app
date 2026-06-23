package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;

/* JADX INFO: loaded from: classes.dex */
public class ParamGJbSimEditPwd extends Parameter {
    private String newManagerPwd;
    private String oldManagerPwd;

    public String getOldManagerPwd() {
        return this.oldManagerPwd;
    }

    public void setOldManagerPwd(String str) {
        this.oldManagerPwd = str;
    }

    public String getNewManagerPwd() {
        return this.newManagerPwd;
    }

    public void setNewManagerPwd(String str) {
        this.newManagerPwd = str;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Parameter
    public byte[] toBytes() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        bitBufferAllocateDynamic.put(HexUtils.hexString2Bytes(this.oldManagerPwd));
        bitBufferAllocateDynamic.put(HexUtils.hexString2Bytes(this.newManagerPwd));
        return bitBufferAllocateDynamic.asByteArray();
    }
}
