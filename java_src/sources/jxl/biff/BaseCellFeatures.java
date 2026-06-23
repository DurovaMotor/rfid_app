package jxl.biff;

import java.util.Collection;
import jxl.Range;
import jxl.biff.DVParser;
import jxl.biff.drawing.ComboBox;
import jxl.biff.drawing.Comment;
import jxl.common.Assert;
import jxl.common.Logger;
import jxl.write.biff.CellValue;

/* JADX INFO: loaded from: classes.dex */
public class BaseCellFeatures {
    private static final double defaultCommentHeight = 4.0d;
    private static final double defaultCommentWidth = 3.0d;
    private ComboBox comboBox;
    private String comment;
    private Comment commentDrawing;
    private double commentHeight;
    private double commentWidth;
    private boolean dataValidation;
    private boolean dropDown;
    private DVParser dvParser;
    private DataValiditySettingsRecord validationSettings;
    private CellValue writableCell;
    public static Logger logger = Logger.getLogger(BaseCellFeatures.class);
    public static final ValidationCondition BETWEEN = new ValidationCondition(DVParser.BETWEEN);
    public static final ValidationCondition NOT_BETWEEN = new ValidationCondition(DVParser.NOT_BETWEEN);
    public static final ValidationCondition EQUAL = new ValidationCondition(DVParser.EQUAL);
    public static final ValidationCondition NOT_EQUAL = new ValidationCondition(DVParser.NOT_EQUAL);
    public static final ValidationCondition GREATER_THAN = new ValidationCondition(DVParser.GREATER_THAN);
    public static final ValidationCondition LESS_THAN = new ValidationCondition(DVParser.LESS_THAN);
    public static final ValidationCondition GREATER_EQUAL = new ValidationCondition(DVParser.GREATER_EQUAL);
    public static final ValidationCondition LESS_EQUAL = new ValidationCondition(DVParser.LESS_EQUAL);

    /* JADX INFO: Access modifiers changed from: protected */
    public static class ValidationCondition {
        private static ValidationCondition[] types = new ValidationCondition[0];
        private DVParser.Condition condition;

        ValidationCondition(DVParser.Condition condition) {
            this.condition = condition;
            ValidationCondition[] validationConditionArr = types;
            ValidationCondition[] validationConditionArr2 = new ValidationCondition[validationConditionArr.length + 1];
            types = validationConditionArr2;
            System.arraycopy(validationConditionArr, 0, validationConditionArr2, 0, validationConditionArr.length);
            types[validationConditionArr.length] = this;
        }

        public DVParser.Condition getCondition() {
            return this.condition;
        }
    }

    protected BaseCellFeatures() {
    }

    public BaseCellFeatures(BaseCellFeatures baseCellFeatures) {
        this.comment = baseCellFeatures.comment;
        this.commentWidth = baseCellFeatures.commentWidth;
        this.commentHeight = baseCellFeatures.commentHeight;
        this.dropDown = baseCellFeatures.dropDown;
        this.dataValidation = baseCellFeatures.dataValidation;
        this.validationSettings = baseCellFeatures.validationSettings;
        if (baseCellFeatures.dvParser != null) {
            this.dvParser = new DVParser(baseCellFeatures.dvParser);
        }
    }

    protected String getComment() {
        return this.comment;
    }

    public double getCommentWidth() {
        return this.commentWidth;
    }

    public double getCommentHeight() {
        return this.commentHeight;
    }

    public final void setWritableCell(CellValue cellValue) {
        this.writableCell = cellValue;
    }

    public void setReadComment(String str, double d, double d2) {
        this.comment = str;
        this.commentWidth = d;
        this.commentHeight = d2;
    }

    public void setValidationSettings(DataValiditySettingsRecord dataValiditySettingsRecord) {
        Assert.verify(dataValiditySettingsRecord != null);
        this.validationSettings = dataValiditySettingsRecord;
        this.dataValidation = true;
    }

    public void setComment(String str) {
        setComment(str, defaultCommentWidth, defaultCommentHeight);
    }

    public void setComment(String str, double d, double d2) {
        this.comment = str;
        this.commentWidth = d;
        this.commentHeight = d2;
        Comment comment = this.commentDrawing;
        if (comment != null) {
            comment.setCommentText(str);
            this.commentDrawing.setWidth(d);
            this.commentDrawing.setWidth(d2);
        }
    }

    public void removeComment() {
        this.comment = null;
        Comment comment = this.commentDrawing;
        if (comment != null) {
            this.writableCell.removeComment(comment);
            this.commentDrawing = null;
        }
    }

    public void removeDataValidation() {
        if (this.dataValidation) {
            DVParser dVParser = getDVParser();
            if (dVParser.extendedCellsValidation()) {
                logger.warn("Cannot remove data validation from " + jxl.CellReferenceHelper.getCellReference(this.writableCell) + " as it is part of the shared reference " + jxl.CellReferenceHelper.getCellReference(dVParser.getFirstColumn(), dVParser.getFirstRow()) + "-" + jxl.CellReferenceHelper.getCellReference(dVParser.getLastColumn(), dVParser.getLastRow()));
                return;
            }
            this.writableCell.removeDataValidation();
            clearValidationSettings();
        }
    }

    public void removeSharedDataValidation() {
        if (this.dataValidation) {
            this.writableCell.removeDataValidation();
            clearValidationSettings();
        }
    }

    public final void setCommentDrawing(Comment comment) {
        this.commentDrawing = comment;
    }

    public final Comment getCommentDrawing() {
        return this.commentDrawing;
    }

    public String getDataValidationList() {
        DataValiditySettingsRecord dataValiditySettingsRecord = this.validationSettings;
        if (dataValiditySettingsRecord == null) {
            return null;
        }
        return dataValiditySettingsRecord.getValidationFormula();
    }

    public void setDataValidationList(Collection collection) {
        if (this.dataValidation && getDVParser().extendedCellsValidation()) {
            logger.warn("Cannot set data validation on " + jxl.CellReferenceHelper.getCellReference(this.writableCell) + " as it is part of a shared data validation");
            return;
        }
        clearValidationSettings();
        this.dvParser = new DVParser(collection);
        this.dropDown = true;
        this.dataValidation = true;
    }

    public void setDataValidationRange(int i, int i2, int i3, int i4) {
        if (this.dataValidation && getDVParser().extendedCellsValidation()) {
            logger.warn("Cannot set data validation on " + jxl.CellReferenceHelper.getCellReference(this.writableCell) + " as it is part of a shared data validation");
            return;
        }
        clearValidationSettings();
        this.dvParser = new DVParser(i, i2, i3, i4);
        this.dropDown = true;
        this.dataValidation = true;
    }

    public void setDataValidationRange(String str) {
        if (this.dataValidation && getDVParser().extendedCellsValidation()) {
            logger.warn("Cannot set data validation on " + jxl.CellReferenceHelper.getCellReference(this.writableCell) + " as it is part of a shared data validation");
            return;
        }
        clearValidationSettings();
        this.dvParser = new DVParser(str);
        this.dropDown = true;
        this.dataValidation = true;
    }

    public void setNumberValidation(double d, ValidationCondition validationCondition) {
        if (this.dataValidation && getDVParser().extendedCellsValidation()) {
            logger.warn("Cannot set data validation on " + jxl.CellReferenceHelper.getCellReference(this.writableCell) + " as it is part of a shared data validation");
            return;
        }
        clearValidationSettings();
        this.dvParser = new DVParser(d, Double.NaN, validationCondition.getCondition());
        this.dropDown = false;
        this.dataValidation = true;
    }

    public void setNumberValidation(double d, double d2, ValidationCondition validationCondition) {
        if (this.dataValidation && getDVParser().extendedCellsValidation()) {
            logger.warn("Cannot set data validation on " + jxl.CellReferenceHelper.getCellReference(this.writableCell) + " as it is part of a shared data validation");
            return;
        }
        clearValidationSettings();
        this.dvParser = new DVParser(d, d2, validationCondition.getCondition());
        this.dropDown = false;
        this.dataValidation = true;
    }

    public boolean hasDataValidation() {
        return this.dataValidation;
    }

    private void clearValidationSettings() {
        this.validationSettings = null;
        this.dvParser = null;
        this.dropDown = false;
        this.comboBox = null;
        this.dataValidation = false;
    }

    public boolean hasDropDown() {
        return this.dropDown;
    }

    public void setComboBox(ComboBox comboBox) {
        this.comboBox = comboBox;
    }

    public DVParser getDVParser() {
        DVParser dVParser = this.dvParser;
        if (dVParser != null) {
            return dVParser;
        }
        if (this.validationSettings == null) {
            return null;
        }
        DVParser dVParser2 = new DVParser(this.validationSettings.getDVParser());
        this.dvParser = dVParser2;
        return dVParser2;
    }

    public void shareDataValidation(BaseCellFeatures baseCellFeatures) {
        if (this.dataValidation) {
            logger.warn("Attempting to share a data validation on cell " + jxl.CellReferenceHelper.getCellReference(this.writableCell) + " which already has a data validation");
            return;
        }
        clearValidationSettings();
        this.dvParser = baseCellFeatures.getDVParser();
        this.validationSettings = null;
        this.dataValidation = true;
        this.dropDown = baseCellFeatures.dropDown;
        this.comboBox = baseCellFeatures.comboBox;
    }

    public Range getSharedDataValidationRange() {
        if (!this.dataValidation) {
            return null;
        }
        DVParser dVParser = getDVParser();
        return new SheetRangeImpl(this.writableCell.getSheet(), dVParser.getFirstColumn(), dVParser.getFirstRow(), dVParser.getLastColumn(), dVParser.getLastRow());
    }
}
