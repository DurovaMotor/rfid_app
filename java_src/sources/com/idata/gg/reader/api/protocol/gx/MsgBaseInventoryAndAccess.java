package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;
import com.idata.gg.reader.api.utils.StringUtils;
import java.util.Hashtable;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MsgBaseInventoryAndAccess extends Message {
    private Long antennaEnable;
    private ParamEpcFilter filter;
    private String hexPassword;
    private int inventoryMode;
    private List<ParamAccessOperate> operateList;
    private int timeout = Integer.MAX_VALUE;

    public MsgBaseInventoryAndAccess() {
        try {
            this.msgType = new MsgType();
            this.msgType.mt_8_11 = EnumG.MSG_TYPE_BIT_BASE;
            this.msgType.msgId = (byte) -93;
            this.dataLen = 0;
        } catch (Exception unused) {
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

    public String getHexPassword() {
        return this.hexPassword;
    }

    public void setHexPassword(String str) {
        this.hexPassword = str;
    }

    public List<ParamAccessOperate> getOperateList() {
        return this.operateList;
    }

    public void setOperateList(List<ParamAccessOperate> list) {
        this.operateList = list;
    }

    public int getTimeout() {
        return this.timeout;
    }

    public void setTimeout(int i) {
        this.timeout = i;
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
            if (!StringUtils.isNullOfEmpty(this.hexPassword)) {
                bitBufferAllocateDynamic.putInt(2, 8);
                bitBufferAllocateDynamic.put(HexUtils.hexString2Bytes(this.hexPassword));
            }
            if (this.operateList != null && !this.operateList.isEmpty()) {
                for (int i = 0; i < this.operateList.size(); i++) {
                    bitBufferAllocateDynamic.putInt(i + 3, 8);
                    byte[] bytes2 = this.operateList.get(i).toBytes();
                    bitBufferAllocateDynamic.putInt(bytes2.length, 16);
                    bitBufferAllocateDynamic.put(bytes2);
                }
            }
            if (this.timeout != Integer.MAX_VALUE) {
                bitBufferAllocateDynamic.putInt(23, 8);
                bitBufferAllocateDynamic.putInt(this.timeout, 32);
            }
            this.cData = bitBufferAllocateDynamic.asByteArray();
            this.dataLen = this.cData.length;
        } catch (Exception unused) {
        }
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Message
    public void ackUnpack() {
        Hashtable<Byte, String> hashtable = new Hashtable<Byte, String>() { // from class: com.idata.gg.reader.api.protocol.gx.MsgBaseInventoryAndAccess.1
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
}
