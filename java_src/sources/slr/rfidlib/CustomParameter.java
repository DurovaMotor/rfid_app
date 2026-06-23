package slr.rfidlib;

/* JADX INFO: loaded from: classes.dex */
public class CustomParameter {
    private int status;
    private int lowTagNum = 30;
    private int lowMode = 14;
    private int middleTagNum = 100;
    private int middleMode = 13;
    private int highMode = 16;

    public int getStatus() {
        return this.status;
    }

    public void setStatus(int i) {
        this.status = i;
    }

    public int getLowTagNum() {
        return this.lowTagNum;
    }

    public void setLowTagNum(int i) {
        this.lowTagNum = i;
    }

    public int getLowMode() {
        return this.lowMode;
    }

    public void setLowMode(int i) {
        this.lowMode = i;
    }

    public int getMiddleTagNum() {
        return this.middleTagNum;
    }

    public void setMiddleTagNum(int i) {
        this.middleTagNum = i;
    }

    public int getMiddleMode() {
        return this.middleMode;
    }

    public void setMiddleMode(int i) {
        this.middleMode = i;
    }

    public int getHighMode() {
        return this.highMode;
    }

    public void setHighMode(int i) {
        this.highMode = i;
    }
}
