package jxl.write.biff;

import jxl.biff.Fonts;
import jxl.write.WritableFont;

/* JADX INFO: loaded from: classes.dex */
public class WritableFonts extends Fonts {
    public WritableFonts(WritableWorkbookImpl writableWorkbookImpl) {
        addFont(writableWorkbookImpl.getStyles().getArial10Pt());
        addFont(new WritableFont(WritableFont.ARIAL));
        addFont(new WritableFont(WritableFont.ARIAL));
        addFont(new WritableFont(WritableFont.ARIAL));
    }
}
