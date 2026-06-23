package jxl.biff.formula;

import androidx.core.internal.view.SupportMenu;
import jxl.biff.CellReferenceHelper;
import jxl.common.Assert;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
class ColumnRange extends Area {
    private static Logger logger = Logger.getLogger(ColumnRange.class);

    ColumnRange() {
    }

    ColumnRange(String str) {
        int iIndexOf = str.indexOf(":");
        Assert.verify(iIndexOf != -1);
        String strSubstring = str.substring(0, iIndexOf);
        String strSubstring2 = str.substring(iIndexOf + 1);
        setRangeData(CellReferenceHelper.getColumn(strSubstring), CellReferenceHelper.getColumn(strSubstring2), 0, SupportMenu.USER_MASK, CellReferenceHelper.isColumnRelative(strSubstring), CellReferenceHelper.isColumnRelative(strSubstring2), false, false);
    }

    @Override // jxl.biff.formula.Area, jxl.biff.formula.ParseItem
    public void getString(StringBuffer stringBuffer) {
        CellReferenceHelper.getColumnReference(getFirstColumn(), stringBuffer);
        stringBuffer.append(':');
        CellReferenceHelper.getColumnReference(getLastColumn(), stringBuffer);
    }
}
