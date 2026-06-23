package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;
import com.idata.gg.reader.api.utils.StringUtils;
import java.util.Hashtable;

/* JADX INFO: loaded from: classes.dex */
public class MsgBaseSafeCertification extends Message {
    private String key;
    private ParamEncipheredData paramEncipheredData;
    private String token1;
    private int token2result;

    public MsgBaseSafeCertification() {
        this.token2result = Integer.MAX_VALUE;
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_BASE;
            this.msgType.msgId = (byte) -16;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public MsgBaseSafeCertification(byte[] bArr) {
        this();
        if (bArr != null) {
            try {
                if (bArr.length <= 0) {
                    return;
                }
                BitBuffer bitBufferWrap = BitBuffer.wrap(bArr);
                bitBufferWrap.position(0);
                while (bitBufferWrap.position() / 8 < bArr.length) {
                    byte b2 = bitBufferWrap.getByte();
                    if (b2 == 1) {
                        int intUnsigned = bitBufferWrap.getIntUnsigned(64);
                        byte[] bArr2 = new byte[intUnsigned];
                        if (intUnsigned > 0) {
                            this.token1 = HexUtils.bytes2HexString(bitBufferWrap.get(bArr2));
                        }
                    } else if (b2 == 2) {
                        this.token2result = bitBufferWrap.getIntUnsigned(8);
                    } else if (b2 == 3) {
                        byte[] bArr3 = new byte[2];
                        bitBufferWrap.get(bArr3);
                        this.paramEncipheredData = new ParamEncipheredData(bArr3);
                    } else if (b2 == 4) {
                        this.key = bitBufferWrap.getString(bitBufferWrap.getIntUnsigned(8) * 8);
                    }
                }
            } catch (Exception unused) {
            }
        }
    }

    public String getToken1() {
        return this.token1;
    }

    public void setToken1(String str) {
        this.token1 = str;
    }

    public int getToken2result() {
        return this.token2result;
    }

    public void setToken2result(int i) {
        this.token2result = i;
    }

    public ParamEncipheredData getParamEncipheredData() {
        return this.paramEncipheredData;
    }

    public void setParamEncipheredData(ParamEncipheredData paramEncipheredData) {
        this.paramEncipheredData = paramEncipheredData;
    }

    public String getKey() {
        return this.key;
    }

    public void setKey(String str) {
        this.key = str;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        try {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            if (this.token1 != null) {
                bitBufferAllocateDynamic.putInt(1, 8);
                bitBufferAllocateDynamic.put(HexUtils.hexString2Bytes(this.token1));
            }
            if (Integer.MAX_VALUE != this.token2result) {
                bitBufferAllocateDynamic.putInt(2, 8);
                bitBufferAllocateDynamic.put(this.token2result, 8);
            }
            if (this.paramEncipheredData != null) {
                bitBufferAllocateDynamic.putInt(3, 8);
                byte[] bytes = this.paramEncipheredData.toBytes();
                bitBufferAllocateDynamic.putInt(bytes.length, 16);
                bitBufferAllocateDynamic.put(bytes);
            }
            if (!StringUtils.isNullOfEmpty(this.key)) {
                bitBufferAllocateDynamic.putInt(4, 8);
                byte[] bArrHexString2Bytes = HexUtils.hexString2Bytes(this.key);
                bitBufferAllocateDynamic.putInt(bArrHexString2Bytes.length, 16);
                bitBufferAllocateDynamic.put(bArrHexString2Bytes);
            }
            this.cData = bitBufferAllocateDynamic.asByteArray();
            this.dataLen = this.cData.length;
        } catch (Exception unused) {
        }
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        Hashtable<Byte, String> hashtable = new Hashtable<Byte, String>() { // from class: com.idata.gg.reader.api.protocol.gx.MsgBaseSafeCertification.1
            {
                put((byte) 0, "Success.");
                put((byte) 1, "Failure.");
            }
        };
        if (this.cData == null || this.cData.length != 1) {
            return;
        }
        setRtCode(this.cData[0]);
        if (hashtable.containsKey(Byte.valueOf(this.cData[0]))) {
            setRtMsg(hashtable.get(Byte.valueOf(this.cData[0])));
        }
    }
}
