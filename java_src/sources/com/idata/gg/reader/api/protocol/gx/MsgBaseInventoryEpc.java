package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;
import com.idata.gg.reader.api.utils.StringUtils;
import java.util.Hashtable;

/* JADX INFO: loaded from: classes.dex */
public class MsgBaseInventoryEpc extends Message {
    private int EPC_2V2_Authenticate;
    private Long antennaEnable;
    private int ctesius;
    private int emSensor;
    private int enableMultiFilter;
    private ParamEpcFilter filter;
    private String hexPassword;
    private int inventoryMode;
    private int monzaQtPeek;
    private ParamFastId paramFastId;
    private int quanray;
    private int quanray2;
    private ParamEpcReadEpc readEpc;
    private ParamEpcReadReserved readReserved;
    private ParamEpcReadTid readTid;
    private int readTs;
    private ParamEpcReadUserdata readUserdata;
    private int rfmicron;
    private int seed;
    private int timeout;

    public MsgBaseInventoryEpc() {
        this.monzaQtPeek = Integer.MAX_VALUE;
        this.rfmicron = Integer.MAX_VALUE;
        this.emSensor = Integer.MAX_VALUE;
        this.ctesius = Integer.MAX_VALUE;
        this.timeout = Integer.MAX_VALUE;
        this.EPC_2V2_Authenticate = Integer.MAX_VALUE;
        this.readTs = Integer.MAX_VALUE;
        this.enableMultiFilter = Integer.MAX_VALUE;
        this.quanray2 = Integer.MAX_VALUE;
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_BASE;
            this.msgType.msgId = (byte) 16;
            this.dataLen = 0;
        } catch (Exception unused) {
        }
    }

    public MsgBaseInventoryEpc(byte[] bArr) {
        this();
        if (bArr != null) {
            try {
                if (bArr.length <= 0) {
                    return;
                }
                BitBuffer bitBufferWrap = BitBuffer.wrap(bArr);
                bitBufferWrap.position(0);
                this.antennaEnable = Long.valueOf(bitBufferWrap.getLongUnsigned(32));
                this.inventoryMode = bitBufferWrap.getIntUnsigned(8);
                while (bitBufferWrap.position() / 8 < bArr.length) {
                    byte b2 = bitBufferWrap.getByte();
                    if (b2 == 18) {
                        this.ctesius = bitBufferWrap.getIntUnsigned(8);
                    } else if (b2 == 19) {
                        this.seed = bitBufferWrap.getIntUnsigned(8);
                    } else if (b2 != 32) {
                        switch (b2) {
                            case 1:
                                byte[] bArr2 = new byte[bitBufferWrap.getIntUnsigned(16)];
                                bitBufferWrap.get(bArr2);
                                this.filter = new ParamEpcFilter(bArr2);
                                break;
                            case 2:
                                byte[] bArr3 = new byte[2];
                                bitBufferWrap.get(bArr3);
                                this.readTid = new ParamEpcReadTid(bArr3);
                                break;
                            case 3:
                                byte[] bArr4 = new byte[3];
                                bitBufferWrap.get(bArr4);
                                this.readUserdata = new ParamEpcReadUserdata(bArr4);
                                break;
                            case 4:
                                byte[] bArr5 = new byte[3];
                                bitBufferWrap.get(bArr5);
                                this.readReserved = new ParamEpcReadReserved(bArr5);
                                break;
                            case 5:
                                byte[] bArr6 = new byte[4];
                                bitBufferWrap.get(bArr6);
                                this.hexPassword = HexUtils.bytes2HexString(bArr6);
                                break;
                            case 6:
                                this.monzaQtPeek = bitBufferWrap.getIntUnsigned(8);
                                break;
                            case 7:
                                this.rfmicron = bitBufferWrap.getIntUnsigned(8);
                                break;
                            case 8:
                                this.emSensor = bitBufferWrap.getIntUnsigned(8);
                                break;
                            case 9:
                                byte[] bArr7 = new byte[3];
                                bitBufferWrap.get(bArr7);
                                this.readEpc = new ParamEpcReadEpc(bArr7);
                                break;
                            case 10:
                                byte[] bArr8 = new byte[2];
                                bitBufferWrap.get(bArr8);
                                this.paramFastId = new ParamFastId(bArr8);
                                break;
                            default:
                                switch (b2) {
                                    case 22:
                                        this.quanray = bitBufferWrap.getIntUnsigned(8);
                                        break;
                                    case 23:
                                        this.timeout = bitBufferWrap.getIntUnsigned(32);
                                        break;
                                    case 24:
                                        this.enableMultiFilter = bitBufferWrap.getIntUnsigned(8);
                                        break;
                                }
                                break;
                        }
                    } else {
                        this.EPC_2V2_Authenticate = bitBufferWrap.getIntUnsigned(8);
                    }
                }
            } catch (Exception unused) {
            }
        }
    }

    public Long getAntennaEnable() {
        return this.antennaEnable;
    }

    public void setAntennaEnable(Long l) {
        this.antennaEnable = l;
    }

    public int getInventoryMode() {
        return this.inventoryMode;
    }

    public void setInventoryMode(int i) {
        this.inventoryMode = i;
    }

    public ParamEpcFilter getFilter() {
        return this.filter;
    }

    public void setFilter(ParamEpcFilter paramEpcFilter) {
        this.filter = paramEpcFilter;
    }

    public ParamEpcReadTid getReadTid() {
        return this.readTid;
    }

    public void setReadTid(ParamEpcReadTid paramEpcReadTid) {
        this.readTid = paramEpcReadTid;
    }

    public ParamEpcReadUserdata getReadUserdata() {
        return this.readUserdata;
    }

    public void setReadUserdata(ParamEpcReadUserdata paramEpcReadUserdata) {
        this.readUserdata = paramEpcReadUserdata;
    }

    public ParamEpcReadReserved getReadReserved() {
        return this.readReserved;
    }

    public void setReadReserved(ParamEpcReadReserved paramEpcReadReserved) {
        this.readReserved = paramEpcReadReserved;
    }

    public String getHexPassword() {
        return this.hexPassword;
    }

    public void setHexPassword(String str) {
        this.hexPassword = str;
    }

    public int getMonzaQtPeek() {
        return this.monzaQtPeek;
    }

    public void setMonzaQtPeek(int i) {
        this.monzaQtPeek = i;
    }

    public int getRfmicron() {
        return this.rfmicron;
    }

    public void setRfmicron(int i) {
        this.rfmicron = i;
    }

    public int getEmSensor() {
        return this.emSensor;
    }

    public void setEmSensor(int i) {
        this.emSensor = i;
    }

    public int getCtesius() {
        return this.ctesius;
    }

    public void setCtesius(int i) {
        this.ctesius = i;
    }

    public ParamEpcReadEpc getReadEpc() {
        return this.readEpc;
    }

    public void setReadEpc(ParamEpcReadEpc paramEpcReadEpc) {
        this.readEpc = paramEpcReadEpc;
    }

    public int getSeed() {
        return this.seed;
    }

    public void setSeed(int i) {
        this.seed = i;
    }

    public ParamFastId getParamFastId() {
        return this.paramFastId;
    }

    public void setParamFastId(ParamFastId paramFastId) {
        this.paramFastId = paramFastId;
    }

    public int getQuanray() {
        return this.quanray;
    }

    public void setQuanray(int i) {
        this.quanray = i;
    }

    public int getTimeout() {
        return this.timeout;
    }

    public void setTimeout(int i) {
        this.timeout = i;
    }

    public int getEPC_2V2_Authenticate() {
        return this.EPC_2V2_Authenticate;
    }

    public void setEPC_2V2_Authenticate(int i) {
        this.EPC_2V2_Authenticate = i;
    }

    public int getReadTs() {
        return this.readTs;
    }

    public void setReadTs(int i) {
        this.readTs = i;
    }

    public int getEnableMultiFilter() {
        return this.enableMultiFilter;
    }

    public void setEnableMultiFilter(int i) {
        this.enableMultiFilter = i;
    }

    public int getQuanray2() {
        return this.quanray2;
    }

    public void setQuanray2(int i) {
        this.quanray2 = i;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void pack() {
        try {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            bitBufferAllocateDynamic.putLong(this.antennaEnable.longValue(), 32);
            bitBufferAllocateDynamic.putLong(this.inventoryMode, 8);
            if (this.filter != null) {
                bitBufferAllocateDynamic.putInt(1, 8);
                byte[] bytes = this.filter.toBytes();
                bitBufferAllocateDynamic.putInt(bytes.length, 16);
                bitBufferAllocateDynamic.put(bytes);
            }
            if (this.readTid != null) {
                bitBufferAllocateDynamic.putInt(2, 8);
                bitBufferAllocateDynamic.put(this.readTid.toBytes());
            }
            if (this.readUserdata != null) {
                bitBufferAllocateDynamic.putInt(3, 8);
                bitBufferAllocateDynamic.put(this.readUserdata.toBytes());
            }
            if (this.readReserved != null) {
                bitBufferAllocateDynamic.putInt(4, 8);
                bitBufferAllocateDynamic.put(this.readReserved.toBytes());
            }
            if (!StringUtils.isNullOfEmpty(this.hexPassword)) {
                bitBufferAllocateDynamic.putInt(5, 8);
                bitBufferAllocateDynamic.put(HexUtils.hexString2Bytes(this.hexPassword));
            }
            if (this.monzaQtPeek != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(6, 8);
                bitBufferAllocateDynamic.putLong(this.monzaQtPeek, 8);
            }
            if (this.rfmicron != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(7, 8);
                bitBufferAllocateDynamic.putLong(this.rfmicron, 8);
            }
            if (this.emSensor != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(8, 8);
                bitBufferAllocateDynamic.putLong(this.emSensor, 8);
            }
            if (this.readEpc != null) {
                bitBufferAllocateDynamic.putInt(9, 8);
                bitBufferAllocateDynamic.put(this.readEpc.toBytes());
            }
            if (this.paramFastId != null) {
                bitBufferAllocateDynamic.putInt(10, 8);
                bitBufferAllocateDynamic.put(this.paramFastId.toBytes());
            }
            if (this.ctesius != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(18, 8);
                bitBufferAllocateDynamic.putInt(this.ctesius, 8);
            }
            if (this.seed != 0) {
                bitBufferAllocateDynamic.putInt(19, 8);
                bitBufferAllocateDynamic.putInt(this.seed, 8);
            }
            if (this.quanray != 0) {
                bitBufferAllocateDynamic.putInt(22, 8);
                bitBufferAllocateDynamic.putInt(this.quanray, 8);
            }
            if (this.timeout != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(23, 8);
                bitBufferAllocateDynamic.putInt(this.timeout, 32);
            }
            if (this.enableMultiFilter != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(24, 8);
                bitBufferAllocateDynamic.putInt(this.enableMultiFilter, 8);
            }
            if (this.EPC_2V2_Authenticate != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(32, 8);
                bitBufferAllocateDynamic.putInt(this.EPC_2V2_Authenticate, 8);
            }
            if (this.readTs != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(35, 8);
                bitBufferAllocateDynamic.putInt(this.readTs, 8);
            }
            if (this.quanray2 != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(37, 8);
                bitBufferAllocateDynamic.putInt(this.quanray2, 8);
            }
            this.cData = bitBufferAllocateDynamic.asByteArray();
            this.dataLen = this.cData.length;
        } catch (Exception unused) {
        }
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        Hashtable<Byte, String> hashtable = new Hashtable<Byte, String>() { // from class: com.idata.gg.reader.api.protocol.gx.MsgBaseInventoryEpc.1
            {
                put((byte) 0, "Success.");
                put((byte) 1, "Antenna port parameter error.");
                put((byte) 2, "Filter parameter error.");
                put((byte) 3, "TID parameter error.");
                put((byte) 4, "User parameter error.");
                put((byte) 5, "Reserve parameter error.");
                put((byte) 6, "Other error.");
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

    public String toString() {
        return "MsgBaseInventoryEpc{antennaEnable=" + this.antennaEnable + ", inventoryMode=" + this.inventoryMode + ", filter=" + this.filter + ", readTid=" + this.readTid + ", readUserdata=" + this.readUserdata + ", readReserved=" + this.readReserved + ", hexPassword='" + this.hexPassword + "', monzaQtPeek=" + this.monzaQtPeek + ", rfmicron=" + this.rfmicron + ", emSensor=" + this.emSensor + ", readEpc=" + this.readEpc + ", paramFastId=" + this.paramFastId + ", ctesius=" + this.ctesius + ", seed=" + this.seed + ", quanray=" + this.quanray + '}';
    }
}
