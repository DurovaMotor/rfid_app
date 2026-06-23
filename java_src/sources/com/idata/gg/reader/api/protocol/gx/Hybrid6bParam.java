package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;

/* JADX INFO: loaded from: classes.dex */
public class Hybrid6bParam extends Parameter {
    private int area;
    private Param6bReadUserdata readUserdata;

    public int getArea() {
        return this.area;
    }

    public void setArea(int i) {
        this.area = i;
    }

    public Param6bReadUserdata getReadUserdata() {
        return this.readUserdata;
    }

    public void setReadUserdata(Param6bReadUserdata param6bReadUserdata) {
        this.readUserdata = param6bReadUserdata;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Parameter
    public byte[] toBytes() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        bitBufferAllocateDynamic.putLong(this.area, 8);
        if (this.readUserdata != null) {
            bitBufferAllocateDynamic.putInt(1, 8);
            bitBufferAllocateDynamic.put(this.readUserdata.toBytes());
        }
        return bitBufferAllocateDynamic.asByteArray();
    }
}
