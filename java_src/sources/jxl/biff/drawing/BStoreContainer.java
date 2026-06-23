package jxl.biff.drawing;

import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
class BStoreContainer extends EscherContainer {
    private static Logger logger = Logger.getLogger(BStoreContainer.class);
    private int numBlips;

    public BStoreContainer(EscherRecordData escherRecordData) {
        super(escherRecordData);
        this.numBlips = getInstance();
    }

    public BStoreContainer() {
        super(EscherRecordType.BSTORE_CONTAINER);
    }

    void setNumBlips(int i) {
        this.numBlips = i;
        setInstance(i);
    }

    public int getNumBlips() {
        return this.numBlips;
    }

    public BlipStoreEntry getDrawing(int i) {
        return (BlipStoreEntry) getChildren()[i];
    }
}
