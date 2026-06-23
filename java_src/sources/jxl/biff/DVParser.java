package jxl.biff;

import java.text.DecimalFormat;
import java.text.MessageFormat;
import java.util.Collection;
import java.util.Iterator;
import jxl.WorkbookSettings;
import jxl.biff.formula.ExternalSheet;
import jxl.biff.formula.FormulaException;
import jxl.biff.formula.FormulaParser;
import jxl.biff.formula.ParseContext;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class DVParser {
    private static final int EMPTY_CELLS_ALLOWED_MASK = 256;
    private static final int MAX_COLUMNS = 255;
    private static final int MAX_ROWS = 65535;
    private static final int MAX_VALIDATION_LIST_LENGTH = 254;
    private static final int SHOW_ERROR_MASK = 524288;
    private static final int SHOW_PROMPT_MASK = 262144;
    private static final int STRING_LIST_GIVEN_MASK = 128;
    private static final int SUPPRESS_ARROW_MASK = 512;
    private int column1;
    private int column2;
    private Condition condition;
    private boolean copied;
    private boolean emptyCellsAllowed;
    private ErrorStyle errorStyle;
    private String errorText;
    private String errorTitle;
    private boolean extendedCellsValidation;
    private FormulaParser formula1;
    private String formula1String;
    private FormulaParser formula2;
    private String formula2String;
    private String promptText;
    private String promptTitle;
    private int row1;
    private int row2;
    private boolean showError;
    private boolean showPrompt;
    private boolean stringListGiven;
    private boolean suppressArrow;
    private DVType type;
    private static Logger logger = Logger.getLogger(DVParser.class);
    public static final DVType ANY = new DVType(0, "any");
    public static final DVType INTEGER = new DVType(1, "int");
    public static final DVType DECIMAL = new DVType(2, "dec");
    public static final DVType LIST = new DVType(3, "list");
    public static final DVType DATE = new DVType(4, "date");
    public static final DVType TIME = new DVType(5, "time");
    public static final DVType TEXT_LENGTH = new DVType(6, "strlen");
    public static final DVType FORMULA = new DVType(7, "form");
    public static final ErrorStyle STOP = new ErrorStyle(0);
    public static final ErrorStyle WARNING = new ErrorStyle(1);
    public static final ErrorStyle INFO = new ErrorStyle(2);
    public static final Condition BETWEEN = new Condition(0, "{0} <= x <= {1}");
    public static final Condition NOT_BETWEEN = new Condition(1, "!({0} <= x <= {1}");
    public static final Condition EQUAL = new Condition(2, "x == {0}");
    public static final Condition NOT_EQUAL = new Condition(3, "x != {0}");
    public static final Condition GREATER_THAN = new Condition(4, "x > {0}");
    public static final Condition LESS_THAN = new Condition(5, "x < {0}");
    public static final Condition GREATER_EQUAL = new Condition(6, "x >= {0}");
    public static final Condition LESS_EQUAL = new Condition(7, "x <= {0}");
    private static DecimalFormat DECIMAL_FORMAT = new DecimalFormat("#.#");

    public static class DVType {
        private static DVType[] types = new DVType[0];
        private String desc;
        private int value;

        DVType(int i, String str) {
            this.value = i;
            this.desc = str;
            DVType[] dVTypeArr = types;
            DVType[] dVTypeArr2 = new DVType[dVTypeArr.length + 1];
            types = dVTypeArr2;
            System.arraycopy(dVTypeArr, 0, dVTypeArr2, 0, dVTypeArr.length);
            types[dVTypeArr.length] = this;
        }

        static DVType getType(int i) {
            DVType dVType = null;
            int i2 = 0;
            while (true) {
                DVType[] dVTypeArr = types;
                if (i2 >= dVTypeArr.length || dVType != null) {
                    break;
                }
                if (dVTypeArr[i2].value == i) {
                    dVType = dVTypeArr[i2];
                }
                i2++;
            }
            return dVType;
        }

        public int getValue() {
            return this.value;
        }

        public String getDescription() {
            return this.desc;
        }
    }

    public static class ErrorStyle {
        private static ErrorStyle[] types = new ErrorStyle[0];
        private int value;

        ErrorStyle(int i) {
            this.value = i;
            ErrorStyle[] errorStyleArr = types;
            ErrorStyle[] errorStyleArr2 = new ErrorStyle[errorStyleArr.length + 1];
            types = errorStyleArr2;
            System.arraycopy(errorStyleArr, 0, errorStyleArr2, 0, errorStyleArr.length);
            types[errorStyleArr.length] = this;
        }

        static ErrorStyle getErrorStyle(int i) {
            ErrorStyle errorStyle = null;
            int i2 = 0;
            while (true) {
                ErrorStyle[] errorStyleArr = types;
                if (i2 >= errorStyleArr.length || errorStyle != null) {
                    break;
                }
                if (errorStyleArr[i2].value == i) {
                    errorStyle = errorStyleArr[i2];
                }
                i2++;
            }
            return errorStyle;
        }

        public int getValue() {
            return this.value;
        }
    }

    public static class Condition {
        private static Condition[] types = new Condition[0];
        private MessageFormat format;
        private int value;

        Condition(int i, String str) {
            this.value = i;
            this.format = new MessageFormat(str);
            Condition[] conditionArr = types;
            Condition[] conditionArr2 = new Condition[conditionArr.length + 1];
            types = conditionArr2;
            System.arraycopy(conditionArr, 0, conditionArr2, 0, conditionArr.length);
            types[conditionArr.length] = this;
        }

        static Condition getCondition(int i) {
            Condition condition = null;
            int i2 = 0;
            while (true) {
                Condition[] conditionArr = types;
                if (i2 >= conditionArr.length || condition != null) {
                    break;
                }
                if (conditionArr[i2].value == i) {
                    condition = conditionArr[i2];
                }
                i2++;
            }
            return condition;
        }

        public int getValue() {
            return this.value;
        }

        public String getConditionString(String str, String str2) {
            return this.format.format(new String[]{str, str2});
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:47:0x00da  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x00dc  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x00e8  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x00f5  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0104  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0106  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0112  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x0167  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x0179 A[Catch: FormulaException -> 0x01af, TryCatch #0 {FormulaException -> 0x01af, blocks: (B:66:0x016e, B:68:0x0179, B:70:0x0195), top: B:75:0x016e }] */
    /* JADX WARN: Removed duplicated region for block: B:70:0x0195 A[Catch: FormulaException -> 0x01af, TRY_LEAVE, TryCatch #0 {FormulaException -> 0x01af, blocks: (B:66:0x016e, B:68:0x0179, B:70:0x0195), top: B:75:0x016e }] */
    /* JADX WARN: Removed duplicated region for block: B:77:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public DVParser(byte[] r16, jxl.biff.formula.ExternalSheet r17, jxl.biff.WorkbookMethods r18, jxl.WorkbookSettings r19) {
        /*
            Method dump skipped, instruction units count: 486
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jxl.biff.DVParser.<init>(byte[], jxl.biff.formula.ExternalSheet, jxl.biff.WorkbookMethods, jxl.WorkbookSettings):void");
    }

    public DVParser(Collection collection) {
        this.copied = false;
        this.type = LIST;
        this.errorStyle = STOP;
        this.condition = BETWEEN;
        this.extendedCellsValidation = false;
        this.stringListGiven = true;
        this.emptyCellsAllowed = true;
        this.suppressArrow = false;
        this.showPrompt = true;
        this.showError = true;
        this.promptTitle = "\u0000";
        this.errorTitle = "\u0000";
        this.promptText = "\u0000";
        this.errorText = "\u0000";
        if (collection.size() == 0) {
            logger.warn("no validation strings - ignoring");
        }
        Iterator it = collection.iterator();
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(it.next().toString());
        while (it.hasNext()) {
            stringBuffer.append((char) 0);
            stringBuffer.append(' ');
            stringBuffer.append(it.next().toString());
        }
        if (stringBuffer.length() > MAX_VALIDATION_LIST_LENGTH) {
            logger.warn("Validation list exceeds maximum number of characters - truncating");
            stringBuffer.delete(MAX_VALIDATION_LIST_LENGTH, stringBuffer.length());
        }
        stringBuffer.insert(0, '\"');
        stringBuffer.append('\"');
        this.formula1String = stringBuffer.toString();
    }

    public DVParser(String str) {
        if (str.length() == 0) {
            this.copied = false;
            this.type = FORMULA;
            this.errorStyle = STOP;
            this.condition = EQUAL;
            this.extendedCellsValidation = false;
            this.stringListGiven = false;
            this.emptyCellsAllowed = false;
            this.suppressArrow = false;
            this.showPrompt = true;
            this.showError = true;
            this.promptTitle = "\u0000";
            this.errorTitle = "\u0000";
            this.promptText = "\u0000";
            this.errorText = "\u0000";
            this.formula1String = "\"\"";
            return;
        }
        this.copied = false;
        this.type = LIST;
        this.errorStyle = STOP;
        this.condition = BETWEEN;
        this.extendedCellsValidation = false;
        this.stringListGiven = false;
        this.emptyCellsAllowed = true;
        this.suppressArrow = false;
        this.showPrompt = true;
        this.showError = true;
        this.promptTitle = "\u0000";
        this.errorTitle = "\u0000";
        this.promptText = "\u0000";
        this.errorText = "\u0000";
        this.formula1String = str;
    }

    public DVParser(int i, int i2, int i3, int i4) {
        this.copied = false;
        this.type = LIST;
        this.errorStyle = STOP;
        this.condition = BETWEEN;
        this.extendedCellsValidation = false;
        this.stringListGiven = false;
        this.emptyCellsAllowed = true;
        this.suppressArrow = false;
        this.showPrompt = true;
        this.showError = true;
        this.promptTitle = "\u0000";
        this.errorTitle = "\u0000";
        this.promptText = "\u0000";
        this.errorText = "\u0000";
        StringBuffer stringBuffer = new StringBuffer();
        CellReferenceHelper.getCellReference(i, i2, stringBuffer);
        stringBuffer.append(':');
        CellReferenceHelper.getCellReference(i3, i4, stringBuffer);
        this.formula1String = stringBuffer.toString();
    }

    public DVParser(double d, double d2, Condition condition) {
        this.copied = false;
        this.type = DECIMAL;
        this.errorStyle = STOP;
        this.condition = condition;
        this.extendedCellsValidation = false;
        this.stringListGiven = false;
        this.emptyCellsAllowed = true;
        this.suppressArrow = false;
        this.showPrompt = true;
        this.showError = true;
        this.promptTitle = "\u0000";
        this.errorTitle = "\u0000";
        this.promptText = "\u0000";
        this.errorText = "\u0000";
        this.formula1String = DECIMAL_FORMAT.format(d);
        if (Double.isNaN(d2)) {
            return;
        }
        this.formula2String = DECIMAL_FORMAT.format(d2);
    }

    public DVParser(DVParser dVParser) {
        this.copied = true;
        this.type = dVParser.type;
        this.errorStyle = dVParser.errorStyle;
        this.condition = dVParser.condition;
        this.stringListGiven = dVParser.stringListGiven;
        this.emptyCellsAllowed = dVParser.emptyCellsAllowed;
        this.suppressArrow = dVParser.suppressArrow;
        this.showPrompt = dVParser.showPrompt;
        this.showError = dVParser.showError;
        this.promptTitle = dVParser.promptTitle;
        this.promptText = dVParser.promptText;
        this.errorTitle = dVParser.errorTitle;
        this.errorText = dVParser.errorText;
        this.extendedCellsValidation = dVParser.extendedCellsValidation;
        this.row1 = dVParser.row1;
        this.row2 = dVParser.row2;
        this.column1 = dVParser.column1;
        this.column2 = dVParser.column2;
        String str = dVParser.formula1String;
        if (str != null) {
            this.formula1String = str;
            this.formula2String = dVParser.formula2String;
            return;
        }
        try {
            this.formula1String = dVParser.formula1.getFormula();
            this.formula2String = dVParser.formula2 != null ? dVParser.formula2.getFormula() : null;
        } catch (FormulaException e) {
            logger.warn("Cannot parse validation formula:  " + e.getMessage());
        }
    }

    public byte[] getData() {
        FormulaParser formulaParser = this.formula1;
        byte[] bytes = formulaParser != null ? formulaParser.getBytes() : new byte[0];
        FormulaParser formulaParser2 = this.formula2;
        byte[] bytes2 = formulaParser2 != null ? formulaParser2.getBytes() : new byte[0];
        byte[] bArr = new byte[(this.promptTitle.length() * 2) + 4 + 3 + (this.errorTitle.length() * 2) + 3 + (this.promptText.length() * 2) + 3 + (this.errorText.length() * 2) + 3 + bytes.length + 2 + bytes2.length + 2 + 4 + 10];
        int value = this.type.getValue() | 0 | (this.errorStyle.getValue() << 4) | (this.condition.getValue() << 20);
        if (this.stringListGiven) {
            value |= 128;
        }
        if (this.emptyCellsAllowed) {
            value |= 256;
        }
        if (this.suppressArrow) {
            value |= 512;
        }
        if (this.showPrompt) {
            value |= 262144;
        }
        if (this.showError) {
            value |= 524288;
        }
        IntegerHelper.getFourBytes(value, bArr, 0);
        IntegerHelper.getTwoBytes(this.promptTitle.length(), bArr, 4);
        bArr[6] = 1;
        StringHelper.getUnicodeBytes(this.promptTitle, bArr, 7);
        int length = 7 + (this.promptTitle.length() * 2);
        IntegerHelper.getTwoBytes(this.errorTitle.length(), bArr, length);
        int i = length + 2;
        bArr[i] = 1;
        int i2 = i + 1;
        StringHelper.getUnicodeBytes(this.errorTitle, bArr, i2);
        int length2 = i2 + (this.errorTitle.length() * 2);
        IntegerHelper.getTwoBytes(this.promptText.length(), bArr, length2);
        int i3 = length2 + 2;
        bArr[i3] = 1;
        int i4 = i3 + 1;
        StringHelper.getUnicodeBytes(this.promptText, bArr, i4);
        int length3 = i4 + (this.promptText.length() * 2);
        IntegerHelper.getTwoBytes(this.errorText.length(), bArr, length3);
        int i5 = length3 + 2;
        bArr[i5] = 1;
        int i6 = i5 + 1;
        StringHelper.getUnicodeBytes(this.errorText, bArr, i6);
        int length4 = i6 + (this.errorText.length() * 2);
        IntegerHelper.getTwoBytes(bytes.length, bArr, length4);
        int i7 = length4 + 4;
        System.arraycopy(bytes, 0, bArr, i7, bytes.length);
        int length5 = i7 + bytes.length;
        IntegerHelper.getTwoBytes(bytes2.length, bArr, length5);
        int i8 = length5 + 4;
        System.arraycopy(bytes2, 0, bArr, i8, bytes2.length);
        int length6 = i8 + bytes2.length;
        IntegerHelper.getTwoBytes(1, bArr, length6);
        int i9 = length6 + 2;
        IntegerHelper.getTwoBytes(this.row1, bArr, i9);
        int i10 = i9 + 2;
        IntegerHelper.getTwoBytes(this.row2, bArr, i10);
        int i11 = i10 + 2;
        IntegerHelper.getTwoBytes(this.column1, bArr, i11);
        IntegerHelper.getTwoBytes(this.column2, bArr, i11 + 2);
        return bArr;
    }

    public void insertRow(int i) {
        FormulaParser formulaParser = this.formula1;
        if (formulaParser != null) {
            formulaParser.rowInserted(0, i, true);
        }
        FormulaParser formulaParser2 = this.formula2;
        if (formulaParser2 != null) {
            formulaParser2.rowInserted(0, i, true);
        }
        int i2 = this.row1;
        if (i2 >= i) {
            this.row1 = i2 + 1;
        }
        int i3 = this.row2;
        if (i3 < i || i3 == 65535) {
            return;
        }
        this.row2 = i3 + 1;
    }

    public void insertColumn(int i) {
        FormulaParser formulaParser = this.formula1;
        if (formulaParser != null) {
            formulaParser.columnInserted(0, i, true);
        }
        FormulaParser formulaParser2 = this.formula2;
        if (formulaParser2 != null) {
            formulaParser2.columnInserted(0, i, true);
        }
        int i2 = this.column1;
        if (i2 >= i) {
            this.column1 = i2 + 1;
        }
        int i3 = this.column2;
        if (i3 < i || i3 == 255) {
            return;
        }
        this.column2 = i3 + 1;
    }

    public void removeRow(int i) {
        FormulaParser formulaParser = this.formula1;
        if (formulaParser != null) {
            formulaParser.rowRemoved(0, i, true);
        }
        FormulaParser formulaParser2 = this.formula2;
        if (formulaParser2 != null) {
            formulaParser2.rowRemoved(0, i, true);
        }
        int i2 = this.row1;
        if (i2 > i) {
            this.row1 = i2 - 1;
        }
        int i3 = this.row2;
        if (i3 >= i) {
            this.row2 = i3 - 1;
        }
    }

    public void removeColumn(int i) {
        FormulaParser formulaParser = this.formula1;
        if (formulaParser != null) {
            formulaParser.columnRemoved(0, i, true);
        }
        FormulaParser formulaParser2 = this.formula2;
        if (formulaParser2 != null) {
            formulaParser2.columnRemoved(0, i, true);
        }
        int i2 = this.column1;
        if (i2 > i) {
            this.column1 = i2 - 1;
        }
        int i3 = this.column2;
        if (i3 < i || i3 == 255) {
            return;
        }
        this.column2 = i3 - 1;
    }

    public int getFirstColumn() {
        return this.column1;
    }

    public int getLastColumn() {
        return this.column2;
    }

    public int getFirstRow() {
        return this.row1;
    }

    public int getLastRow() {
        return this.row2;
    }

    String getValidationFormula() throws FormulaException {
        if (this.type == LIST) {
            return this.formula1.getFormula();
        }
        String formula = this.formula1.getFormula();
        FormulaParser formulaParser = this.formula2;
        return this.condition.getConditionString(formula, formulaParser != null ? formulaParser.getFormula() : null) + "; x " + this.type.getDescription();
    }

    public void setCell(int i, int i2, ExternalSheet externalSheet, WorkbookMethods workbookMethods, WorkbookSettings workbookSettings) throws FormulaException {
        if (this.extendedCellsValidation) {
            return;
        }
        this.row1 = i2;
        this.row2 = i2;
        this.column1 = i;
        this.column2 = i;
        FormulaParser formulaParser = new FormulaParser(this.formula1String, externalSheet, workbookMethods, workbookSettings, ParseContext.DATA_VALIDATION);
        this.formula1 = formulaParser;
        formulaParser.parse();
        if (this.formula2String != null) {
            FormulaParser formulaParser2 = new FormulaParser(this.formula2String, externalSheet, workbookMethods, workbookSettings, ParseContext.DATA_VALIDATION);
            this.formula2 = formulaParser2;
            formulaParser2.parse();
        }
    }

    public void extendCellValidation(int i, int i2) {
        this.row2 = this.row1 + i2;
        this.column2 = this.column1 + i;
        this.extendedCellsValidation = true;
    }

    public boolean extendedCellsValidation() {
        return this.extendedCellsValidation;
    }

    public boolean copied() {
        return this.copied;
    }
}
