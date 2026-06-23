package com.idata.gg.reader.api.entity;

/* JADX INFO: loaded from: classes.dex */
public class GMulticast {
    private String connectMode;
    private String deviceType;
    private String dhcp;
    private String gateway;
    private String ip;
    private String mac;
    private String mask;
    private String remoteIP;
    private String remotePort;
    private String serverPort;
    private String workingMode;

    public String getMac() {
        return this.mac;
    }

    public void setMac(String str) {
        this.mac = str;
    }

    public String getIp() {
        return this.ip;
    }

    public void setIp(String str) {
        this.ip = str;
    }

    public String getServerPort() {
        return this.serverPort;
    }

    public void setServerPort(String str) {
        this.serverPort = str;
    }

    public String getRemoteIP() {
        return this.remoteIP;
    }

    public void setRemoteIP(String str) {
        this.remoteIP = str;
    }

    public String getRemotePort() {
        return this.remotePort;
    }

    public void setRemotePort(String str) {
        this.remotePort = str;
    }

    public String getWorkingMode() {
        return this.workingMode;
    }

    public void setWorkingMode(String str) {
        this.workingMode = str;
    }

    public String getConnectMode() {
        return this.connectMode;
    }

    public void setConnectMode(String str) {
        this.connectMode = str;
    }

    public String getDeviceType() {
        return this.deviceType;
    }

    public void setDeviceType(String str) {
        this.deviceType = str;
    }

    public String getDhcp() {
        return this.dhcp;
    }

    public void setDhcp(String str) {
        this.dhcp = str;
    }

    public String getMask() {
        return this.mask;
    }

    public void setMask(String str) {
        this.mask = str;
    }

    public String getGateway() {
        return this.gateway;
    }

    public void setGateway(String str) {
        this.gateway = str;
    }

    public GMulticast() {
        this.mac = "";
        this.ip = "";
        this.serverPort = "";
        this.remoteIP = "";
        this.remotePort = "";
        this.workingMode = "";
        this.connectMode = "";
        this.deviceType = "";
        this.dhcp = "";
        this.mask = "";
        this.gateway = "";
    }

    public GMulticast(String str) {
        this.mac = "";
        this.ip = "";
        this.serverPort = "";
        this.remoteIP = "";
        this.remotePort = "";
        this.workingMode = "";
        this.connectMode = "";
        this.deviceType = "";
        this.dhcp = "";
        this.mask = "";
        this.gateway = "";
        if (str.startsWith("^") && str.endsWith("$")) {
            String[] strArrSplit = str.trim().substring(1, str.length() - 1).split(",");
            if (strArrSplit.length == 11) {
                for (String str2 : strArrSplit) {
                    String[] strArrSplit2 = str2.split(":");
                    if (strArrSplit2.length == 2) {
                        switch (strArrSplit2[0]) {
                            case "RFID_READER_INFORMATION":
                                this.deviceType = strArrSplit2[1];
                                break;
                            case "IP":
                                this.ip = strArrSplit2[1];
                                break;
                            case "MASK":
                                this.mask = strArrSplit2[1];
                                break;
                            case "GATEWAY":
                                this.gateway = strArrSplit2[1];
                                break;
                            case "MAC":
                                this.mac = strArrSplit2[1].replace("-", ":");
                                break;
                            case "PORT":
                                this.serverPort = strArrSplit2[1];
                                break;
                            case "HOST_SERVER_IP":
                                this.remoteIP = strArrSplit2[1];
                                break;
                            case "HOST_SERVER_PORT":
                                this.remotePort = strArrSplit2[1];
                                break;
                            case "MODE":
                                this.workingMode = strArrSplit2[1];
                                break;
                            case "NET_STATE":
                                this.connectMode = strArrSplit2[1];
                                break;
                            case "DHCP_SW":
                                this.dhcp = strArrSplit2[1];
                                break;
                        }
                    }
                }
            }
        }
    }

    public String toString() {
        return "GMulticast{mac='" + this.mac + "', ip='" + this.ip + "', serverPort='" + this.serverPort + "', remoteIP='" + this.remoteIP + "', remotePort='" + this.remotePort + "', workingMode='" + this.workingMode + "', connectMode='" + this.connectMode + "', deviceType='" + this.deviceType + "', dhcp='" + this.dhcp + "', mask='" + this.mask + "', gateway='" + this.gateway + "'}";
    }
}
