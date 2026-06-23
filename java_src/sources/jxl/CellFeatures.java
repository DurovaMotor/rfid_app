package jxl;

import jxl.biff.BaseCellFeatures;

/* JADX INFO: loaded from: classes.dex */
public class CellFeatures extends BaseCellFeatures {
    public CellFeatures() {
    }

    protected CellFeatures(CellFeatures cellFeatures) {
        super(cellFeatures);
    }

    @Override // jxl.biff.BaseCellFeatures
    public String getComment() {
        return super.getComment();
    }

    @Override // jxl.biff.BaseCellFeatures
    public String getDataValidationList() {
        return super.getDataValidationList();
    }

    @Override // jxl.biff.BaseCellFeatures
    public Range getSharedDataValidationRange() {
        return super.getSharedDataValidationRange();
    }
}
