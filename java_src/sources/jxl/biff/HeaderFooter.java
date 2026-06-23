package jxl.biff;

import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public abstract class HeaderFooter {
    private static final String BOLD_TOGGLE = "&B";
    private static final String CENTRE = "&C";
    private static final String DATE = "&D";
    private static final String DOUBLE_UNDERLINE_TOGGLE = "&E";
    private static final String ITALICS_TOGGLE = "&I";
    private static final String LEFT_ALIGN = "&L";
    private static final String OUTLINE_TOGGLE = "&O";
    private static final String PAGENUM = "&P";
    private static final String RIGHT_ALIGN = "&R";
    private static final String SHADOW_TOGGLE = "&H";
    private static final String STRIKETHROUGH_TOGGLE = "&S";
    private static final String SUBSCRIPT_TOGGLE = "&Y";
    private static final String SUPERSCRIPT_TOGGLE = "&X";
    private static final String TIME = "&T";
    private static final String TOTAL_PAGENUM = "&N";
    private static final String UNDERLINE_TOGGLE = "&U";
    private static final String WORKBOOK_NAME = "&F";
    private static final String WORKSHEET_NAME = "&A";
    private static Logger logger = Logger.getLogger(HeaderFooter.class);
    private Contents centre;
    private Contents left;
    private Contents right;

    protected abstract Contents createContents();

    protected abstract Contents createContents(String str);

    protected abstract Contents createContents(Contents contents);

    /* JADX INFO: Access modifiers changed from: protected */
    public static class Contents {
        private StringBuffer contents;

        protected Contents() {
            this.contents = new StringBuffer();
        }

        protected Contents(String str) {
            this.contents = new StringBuffer(str);
        }

        protected Contents(Contents contents) {
            this.contents = new StringBuffer(contents.getContents());
        }

        protected String getContents() {
            StringBuffer stringBuffer = this.contents;
            return stringBuffer != null ? stringBuffer.toString() : "";
        }

        private void appendInternal(String str) {
            if (this.contents == null) {
                this.contents = new StringBuffer();
            }
            this.contents.append(str);
        }

        private void appendInternal(char c) {
            if (this.contents == null) {
                this.contents = new StringBuffer();
            }
            this.contents.append(c);
        }

        protected void append(String str) {
            appendInternal(str);
        }

        protected void toggleBold() {
            appendInternal(HeaderFooter.BOLD_TOGGLE);
        }

        protected void toggleUnderline() {
            appendInternal(HeaderFooter.UNDERLINE_TOGGLE);
        }

        protected void toggleItalics() {
            appendInternal(HeaderFooter.ITALICS_TOGGLE);
        }

        protected void toggleStrikethrough() {
            appendInternal(HeaderFooter.STRIKETHROUGH_TOGGLE);
        }

        protected void toggleDoubleUnderline() {
            appendInternal(HeaderFooter.DOUBLE_UNDERLINE_TOGGLE);
        }

        protected void toggleSuperScript() {
            appendInternal(HeaderFooter.SUPERSCRIPT_TOGGLE);
        }

        protected void toggleSubScript() {
            appendInternal(HeaderFooter.SUBSCRIPT_TOGGLE);
        }

        protected void toggleOutline() {
            appendInternal(HeaderFooter.OUTLINE_TOGGLE);
        }

        protected void toggleShadow() {
            appendInternal(HeaderFooter.SHADOW_TOGGLE);
        }

        protected void setFontName(String str) {
            appendInternal("&\"");
            appendInternal(str);
            appendInternal('\"');
        }

        protected boolean setFontSize(int i) {
            String string;
            if (i < 1 || i > 99) {
                return false;
            }
            if (i < 10) {
                string = "0" + i;
            } else {
                string = Integer.toString(i);
            }
            appendInternal('&');
            appendInternal(string);
            return true;
        }

        protected void appendPageNumber() {
            appendInternal(HeaderFooter.PAGENUM);
        }

        protected void appendTotalPages() {
            appendInternal(HeaderFooter.TOTAL_PAGENUM);
        }

        protected void appendDate() {
            appendInternal(HeaderFooter.DATE);
        }

        protected void appendTime() {
            appendInternal(HeaderFooter.TIME);
        }

        protected void appendWorkbookName() {
            appendInternal(HeaderFooter.WORKBOOK_NAME);
        }

        protected void appendWorkSheetName() {
            appendInternal(HeaderFooter.WORKSHEET_NAME);
        }

        protected void clear() {
            this.contents = null;
        }

        protected boolean empty() {
            StringBuffer stringBuffer = this.contents;
            return stringBuffer == null || stringBuffer.length() == 0;
        }
    }

    protected HeaderFooter() {
        this.left = createContents();
        this.right = createContents();
        this.centre = createContents();
    }

    protected HeaderFooter(HeaderFooter headerFooter) {
        this.left = createContents(headerFooter.left);
        this.right = createContents(headerFooter.right);
        this.centre = createContents(headerFooter.centre);
    }

    /* JADX WARN: Removed duplicated region for block: B:20:0x003f  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x005d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    protected HeaderFooter(java.lang.String r7) {
        /*
            r6 = this;
            r6.<init>()
            if (r7 == 0) goto La8
            int r0 = r7.length()
            if (r0 != 0) goto Ld
            goto La8
        Ld:
            java.lang.String r0 = "&L"
            int r0 = r7.indexOf(r0)
            java.lang.String r1 = "&R"
            int r1 = r7.indexOf(r1)
            java.lang.String r2 = "&C"
            int r2 = r7.indexOf(r2)
            r3 = -1
            if (r0 != r3) goto L2e
            if (r1 != r3) goto L2e
            if (r2 != r3) goto L2e
            jxl.biff.HeaderFooter$Contents r7 = r6.createContents(r7)
            r6.centre = r7
            goto L89
        L2e:
            if (r0 == r3) goto L4c
            int r4 = r7.length()
            if (r2 <= r0) goto L3d
            if (r1 <= r0) goto L3b
            if (r2 <= r1) goto L3b
            goto L3f
        L3b:
            r4 = r2
            goto L40
        L3d:
            if (r1 <= r0) goto L40
        L3f:
            r4 = r1
        L40:
            int r5 = r0 + 2
            java.lang.String r4 = r7.substring(r5, r4)
            jxl.biff.HeaderFooter$Contents r4 = r6.createContents(r4)
            r6.left = r4
        L4c:
            if (r1 == r3) goto L6a
            int r4 = r7.length()
            if (r2 <= r1) goto L5b
            if (r0 <= r1) goto L59
            if (r2 <= r0) goto L59
            goto L5d
        L59:
            r4 = r2
            goto L5e
        L5b:
            if (r0 <= r1) goto L5e
        L5d:
            r4 = r0
        L5e:
            int r5 = r1 + 2
            java.lang.String r4 = r7.substring(r5, r4)
            jxl.biff.HeaderFooter$Contents r4 = r6.createContents(r4)
            r6.right = r4
        L6a:
            if (r2 == r3) goto L89
            int r3 = r7.length()
            if (r1 <= r2) goto L79
            if (r0 <= r2) goto L77
            if (r1 <= r0) goto L77
            goto L7d
        L77:
            r0 = r1
            goto L7d
        L79:
            if (r0 <= r2) goto L7c
            goto L7d
        L7c:
            r0 = r3
        L7d:
            int r2 = r2 + 2
            java.lang.String r7 = r7.substring(r2, r0)
            jxl.biff.HeaderFooter$Contents r7 = r6.createContents(r7)
            r6.centre = r7
        L89:
            jxl.biff.HeaderFooter$Contents r7 = r6.left
            if (r7 != 0) goto L93
            jxl.biff.HeaderFooter$Contents r7 = r6.createContents()
            r6.left = r7
        L93:
            jxl.biff.HeaderFooter$Contents r7 = r6.centre
            if (r7 != 0) goto L9d
            jxl.biff.HeaderFooter$Contents r7 = r6.createContents()
            r6.centre = r7
        L9d:
            jxl.biff.HeaderFooter$Contents r7 = r6.right
            if (r7 != 0) goto La7
            jxl.biff.HeaderFooter$Contents r7 = r6.createContents()
            r6.right = r7
        La7:
            return
        La8:
            jxl.biff.HeaderFooter$Contents r7 = r6.createContents()
            r6.left = r7
            jxl.biff.HeaderFooter$Contents r7 = r6.createContents()
            r6.right = r7
            jxl.biff.HeaderFooter$Contents r7 = r6.createContents()
            r6.centre = r7
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: jxl.biff.HeaderFooter.<init>(java.lang.String):void");
    }

    public String toString() {
        StringBuffer stringBuffer = new StringBuffer();
        if (!this.left.empty()) {
            stringBuffer.append(LEFT_ALIGN);
            stringBuffer.append(this.left.getContents());
        }
        if (!this.centre.empty()) {
            stringBuffer.append(CENTRE);
            stringBuffer.append(this.centre.getContents());
        }
        if (!this.right.empty()) {
            stringBuffer.append(RIGHT_ALIGN);
            stringBuffer.append(this.right.getContents());
        }
        return stringBuffer.toString();
    }

    protected Contents getRightText() {
        return this.right;
    }

    protected Contents getCentreText() {
        return this.centre;
    }

    protected Contents getLeftText() {
        return this.left;
    }

    protected void clear() {
        this.left.clear();
        this.right.clear();
        this.centre.clear();
    }
}
