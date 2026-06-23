package com.idata.gg.reader.api.protocol.gx;

import com.idata.gg.reader.api.utils.BitBuffer;
import com.idata.gg.reader.api.utils.HexUtils;
import com.idata.gg.reader.api.utils.StringUtils;

/* JADX INFO: loaded from: classes.dex */
public class ParamAccessOperate extends Parameter {
    private String hexReadData;
    private int interval;
    private Parameter parameter;
    private int result;
    private int type;

    public ParamAccessOperate(int i, int i2, Parameter parameter) {
        this.type = i;
        this.interval = i2;
        this.parameter = parameter;
    }

    public ParamAccessOperate() {
    }

    public static ParamAccessOperate Read(int i, int i2, int i3, int i4) {
        return new ParamAccessOperate(0, i, new Read(i2, i3, i4));
    }

    public static ParamAccessOperate Write(int i, int i2, int i3, String str) {
        return new ParamAccessOperate(1, i, new Write(i2, i3, str));
    }

    public static ParamAccessOperate Lock(int i, int i2, int i3) {
        return new ParamAccessOperate(1, i, new Lock(i2, i3));
    }

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }

    public int getInterval() {
        return this.interval;
    }

    public void setInterval(int i) {
        this.interval = i;
    }

    public Parameter getParameter() {
        return this.parameter;
    }

    public void setParameter(Parameter parameter) {
        this.parameter = parameter;
    }

    public int getResult() {
        return this.result;
    }

    public void setResult(int i) {
        this.result = i;
    }

    public String getHexReadData() {
        return this.hexReadData;
    }

    public void setHexReadData(String str) {
        this.hexReadData = str;
    }

    @Override // com.idata.gg.reader.api.protocol.gx.Parameter
    public byte[] toBytes() {
        BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
        bitBufferAllocateDynamic.putLong(this.type, 8);
        bitBufferAllocateDynamic.putLong(this.interval, 32);
        bitBufferAllocateDynamic.put(this.parameter.toBytes());
        return bitBufferAllocateDynamic.asByteArray();
    }

    public String toString() {
        return "ParamAccessOperate{type=" + this.type + ", interval=" + this.interval + ", parameter=" + this.parameter + ", result=" + this.result + ", hexReadData='" + this.hexReadData + "'}";
    }

    public static class Read extends Parameter {
        private int area;
        private int len;
        private int start;

        public Read(int i, int i2, int i3) {
            this.area = i;
            this.start = i2;
            this.len = i3;
        }

        public Read() {
        }

        public int getArea() {
            return this.area;
        }

        public void setArea(int i) {
            this.area = i;
        }

        public int getStart() {
            return this.start;
        }

        public void setStart(int i) {
            this.start = i;
        }

        public int getLen() {
            return this.len;
        }

        public void setLen(int i) {
            this.len = i;
        }

        @Override // com.idata.gg.reader.api.protocol.gx.Parameter
        public byte[] toBytes() {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            bitBufferAllocateDynamic.putLong(this.area, 8);
            bitBufferAllocateDynamic.putLong(this.start, 16);
            bitBufferAllocateDynamic.putLong(this.len, 8);
            return bitBufferAllocateDynamic.asByteArray();
        }

        public String toString() {
            return "Read{area=" + this.area + ", start=" + this.start + ", len=" + this.len + '}';
        }
    }

    public static class Write extends Parameter {
        private int area;
        private String hexWriteData;
        private int start;

        public Write() {
        }

        public Write(int i, int i2, String str) {
            this.area = i;
            this.start = i2;
            this.hexWriteData = str;
        }

        public int getArea() {
            return this.area;
        }

        public void setArea(int i) {
            this.area = i;
        }

        public int getStart() {
            return this.start;
        }

        public void setStart(int i) {
            this.start = i;
        }

        public String getHexWriteData() {
            return this.hexWriteData;
        }

        public void setHexWriteData(String str) {
            this.hexWriteData = str;
        }

        @Override // com.idata.gg.reader.api.protocol.gx.Parameter
        public byte[] toBytes() {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            bitBufferAllocateDynamic.putLong(this.area, 8);
            bitBufferAllocateDynamic.putLong(this.start, 16);
            if (!StringUtils.isNullOfEmpty(this.hexWriteData)) {
                bitBufferAllocateDynamic.put(HexUtils.hexString2Bytes(this.hexWriteData));
            }
            return bitBufferAllocateDynamic.asByteArray();
        }

        public String toString() {
            return "Write{area=" + this.area + ", start=" + this.start + ", hexWriteData='" + this.hexWriteData + "'}";
        }
    }

    public static class Lock extends Parameter {
        private int area;
        private int type;

        public Lock() {
        }

        public Lock(int i, int i2) {
            this.area = i;
            this.type = i2;
        }

        public int getArea() {
            return this.area;
        }

        public void setArea(int i) {
            this.area = i;
        }

        public int getType() {
            return this.type;
        }

        public void setType(int i) {
            this.type = i;
        }

        @Override // com.idata.gg.reader.api.protocol.gx.Parameter
        public byte[] toBytes() {
            BitBuffer bitBufferAllocateDynamic = BitBuffer.allocateDynamic();
            bitBufferAllocateDynamic.putLong(this.area, 8);
            bitBufferAllocateDynamic.putLong(this.type, 8);
            return bitBufferAllocateDynamic.asByteArray();
        }

        public String toString() {
            return "Lock{area=" + this.area + ", type=" + this.type + '}';
        }
    }
}
