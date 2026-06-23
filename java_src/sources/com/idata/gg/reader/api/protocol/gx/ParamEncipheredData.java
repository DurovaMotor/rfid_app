package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;
import com.idata.gg.reader.api.utils.StringUtils;

/* JADX INFO: loaded from: classes.dex */
public class ParamEncipheredData extends Parameter {
    private byte[] bData;
    private int bitLength;
    private String hexData;

    public ParamEncipheredData() {
    }

    public ParamEncipheredData(int i, String str) {
        this.bitLength = i;
        this.hexData = str;
    }

    public int getBitLength() {
        return this.bitLength;
    }

    public void setBitLength(int i) {
        this.bitLength = i;
    }

    public String getHexData() {
        return this.hexData;
    }

    public void setHexData(String str) {
        if (StringUtils.isNullOfEmpty(str)) {
            return;
        }
        this.hexData = str;
        this.bData = HexUtils.hexString2Bytes(str);
    }

    public byte[] getbData() {
        return this.bData;
    }

    public void setbData(byte[] bArr) {
        this.bData = bArr;
    }

    public ParamEncipheredData(byte[] bArr) {
        if (bArr == null) {
            return;
        }
        try {
            BitBuffer bitBufferWrap = BitBuffer.wrap(bArr);
            bitBufferWrap.position(0);
            int intUnsigned = bitBufferWrap.getIntUnsigned(16);
            this.bitLength = intUnsigned;
            int i = intUnsigned / 8;
            byte[] bArr2 = new byte[i];
            this.bData = bArr2;
            if (i > 0) {
                byte[] bArr3 = bitBufferWrap.get(bArr2);
                this.bData = bArr3;
                this.hexData = HexUtils.bytes2HexString(bArr3);
            }
        } catch (Exception unused) {
        }
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Parameter
    public byte[] toBytes() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        bitBufferAllocateDynamic.putLong(this.bitLength, 16);
        bitBufferAllocateDynamic.put(this.bData);
        return bitBufferAllocateDynamic.asByteArray();
    }
}
