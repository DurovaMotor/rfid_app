package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;
import com.idata.gg.reader.api.utils.StringUtils;

/* JADX INFO: loaded from: classes.dex */
public class MsgBaseSetGJbSIM extends Message {
    private ParamGJbSimCreatePwd createPwd;
    private ParamGJbSimDataDecrypt dataDecrypt;
    private ParamGJbSimDataEncrypt dataEncrypt;
    private ParamGJbSimEditPwd editPwd;
    private String managerPwd;
    private String result;

    public MsgBaseSetGJbSIM() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_BASE;
            this.msgType.msgId = (byte) 100;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public String getManagerPwd() {
        return this.managerPwd;
    }

    public void setManagerPwd(String str) {
        this.managerPwd = str;
    }

    public ParamGJbSimEditPwd getEditPwd() {
        return this.editPwd;
    }

    public void setEditPwd(ParamGJbSimEditPwd paramGJbSimEditPwd) {
        this.editPwd = paramGJbSimEditPwd;
    }

    public ParamGJbSimCreatePwd getCreatePwd() {
        return this.createPwd;
    }

    public void setCreatePwd(ParamGJbSimCreatePwd paramGJbSimCreatePwd) {
        this.createPwd = paramGJbSimCreatePwd;
    }

    public ParamGJbSimDataEncrypt getDataEncrypt() {
        return this.dataEncrypt;
    }

    public void setDataEncrypt(ParamGJbSimDataEncrypt paramGJbSimDataEncrypt) {
        this.dataEncrypt = paramGJbSimDataEncrypt;
    }

    public ParamGJbSimDataDecrypt getDataDecrypt() {
        return this.dataDecrypt;
    }

    public void setDataDecrypt(ParamGJbSimDataDecrypt paramGJbSimDataDecrypt) {
        this.dataDecrypt = paramGJbSimDataDecrypt;
    }

    public String getResult() {
        return this.result;
    }

    public void setResult(String str) {
        this.result = str;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        if (!StringUtils.isNullOfEmpty(this.managerPwd)) {
            byte[] bArrHexString2Bytes = HexUtils.hexString2Bytes(this.managerPwd);
            bitBufferAllocateDynamic.putInt(1, 8);
            bitBufferAllocateDynamic.put(bArrHexString2Bytes);
        }
        if (this.editPwd != null) {
            bitBufferAllocateDynamic.putInt(2, 8);
            bitBufferAllocateDynamic.put(this.editPwd.toBytes());
        }
        if (this.createPwd != null) {
            bitBufferAllocateDynamic.putInt(3, 8);
            bitBufferAllocateDynamic.put(this.createPwd.toBytes());
        }
        if (this.dataEncrypt != null) {
            bitBufferAllocateDynamic.putInt(4, 8);
            byte[] bytes = this.dataEncrypt.toBytes();
            bitBufferAllocateDynamic.putInt(bytes.length, 16);
            bitBufferAllocateDynamic.put(bytes);
        }
        if (this.dataDecrypt != null) {
            bitBufferAllocateDynamic.putInt(5, 8);
            byte[] bytes2 = this.dataDecrypt.toBytes();
            bitBufferAllocateDynamic.putInt(bytes2.length, 16);
            bitBufferAllocateDynamic.put(bytes2);
        }
        this.cData = bitBufferAllocateDynamic.asByteArray();
        this.dataLen = this.cData.length;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        if (this.cData == null || this.cData.length <= 0) {
            return;
        }
        byte b2 = this.cData[0];
        String str = "other error";
        if (b2 == 1) {
            byte b3 = this.cData[1];
            setRtCode(b3);
            if (b3 == 0) {
                str = "init success";
            } else if (b3 == 1) {
                str = "pwd error";
            } else if (b3 == 2) {
                str = "init fail";
            }
            setRtMsg(str);
            return;
        }
        if (b2 == 2) {
            byte b4 = this.cData[1];
            setRtCode(b4);
            setRtMsg(b4 == 0 ? "edit success" : "edit fail");
            return;
        }
        if (b2 == 3 || b2 == 4 || b2 == 5) {
            BitBuffer bitBufferWrap = BitBuffer.wrap(this.cData);
            bitBufferWrap.position(8);
            int intUnsigned = bitBufferWrap.getIntUnsigned(16);
            if (intUnsigned > 0) {
                int intUnsigned2 = bitBufferWrap.getIntUnsigned(8);
                setRtCode((byte) intUnsigned2);
                if (intUnsigned2 == 0) {
                    str = "success";
                } else if (intUnsigned2 == 1) {
                    str = "not init";
                }
                setRtMsg(str);
                if (intUnsigned2 == 0) {
                    byte[] bArr = new byte[intUnsigned - 1];
                    bitBufferWrap.get(bArr);
                    this.result = HexUtils.bytes2HexString(bArr);
                }
            }
        }
    }
}
