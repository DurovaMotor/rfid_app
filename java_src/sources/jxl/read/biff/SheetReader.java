package jxl.read.biff;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import jxl.Cell;
import jxl.CellFeatures;
import jxl.CellReferenceHelper;
import jxl.CellType;
import jxl.Range;
import jxl.SheetSettings;
import jxl.WorkbookSettings;
import jxl.biff.AutoFilter;
import jxl.biff.ContinueRecord;
import jxl.biff.DataValidation;
import jxl.biff.DataValiditySettingsRecord;
import jxl.biff.FormattingRecords;
import jxl.biff.Type;
import jxl.biff.WorkspaceInformationRecord;
import jxl.biff.drawing.Button;
import jxl.biff.drawing.CheckBox;
import jxl.biff.drawing.ComboBox;
import jxl.biff.drawing.Comment;
import jxl.biff.drawing.Drawing;
import jxl.biff.drawing.DrawingData;
import jxl.biff.drawing.DrawingDataException;
import jxl.biff.drawing.MsoDrawingRecord;
import jxl.biff.drawing.ObjRecord;
import jxl.biff.drawing.TextObjectRecord;
import jxl.biff.formula.FormulaException;
import jxl.common.Assert;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
final class SheetReader {
    private static Logger logger = Logger.getLogger(SheetReader.class);
    private AutoFilter autoFilter;
    private ButtonPropertySetRecord buttonPropertySet;
    private Cell[][] cells;
    private int[] columnBreaks;
    private DataValidation dataValidation;
    private DrawingData drawingData;
    private File excelFile;
    private FormattingRecords formattingRecords;
    private int maxColumnOutlineLevel;
    private int maxRowOutlineLevel;
    private Range[] mergedCells;
    private boolean nineteenFour;
    private int numCols;
    private int numRows;
    private PLSRecord plsRecord;
    private int[] rowBreaks;
    private SheetSettings settings;
    private SSTRecord sharedStrings;
    private SheetImpl sheet;
    private BOFRecord sheetBof;
    private int startPosition;
    private WorkbookParser workbook;
    private BOFRecord workbookBof;
    private WorkbookSettings workbookSettings;
    private WorkspaceInformationRecord workspaceOptions;
    private ArrayList columnInfosArray = new ArrayList();
    private ArrayList sharedFormulas = new ArrayList();
    private ArrayList hyperlinks = new ArrayList();
    private ArrayList conditionalFormats = new ArrayList();
    private ArrayList rowProperties = new ArrayList(10);
    private ArrayList charts = new ArrayList();
    private ArrayList drawings = new ArrayList();
    private ArrayList outOfBoundsCells = new ArrayList();

    SheetReader(File file, SSTRecord sSTRecord, FormattingRecords formattingRecords, BOFRecord bOFRecord, BOFRecord bOFRecord2, boolean z, WorkbookParser workbookParser, int i, SheetImpl sheetImpl) {
        this.excelFile = file;
        this.sharedStrings = sSTRecord;
        this.formattingRecords = formattingRecords;
        this.sheetBof = bOFRecord;
        this.workbookBof = bOFRecord2;
        this.nineteenFour = z;
        this.workbook = workbookParser;
        this.startPosition = i;
        this.sheet = sheetImpl;
        this.settings = new SheetSettings(sheetImpl);
        this.workbookSettings = this.workbook.getSettings();
    }

    private void addCell(Cell cell) {
        if (cell.getRow() < this.numRows && cell.getColumn() < this.numCols) {
            if (this.cells[cell.getRow()][cell.getColumn()] != null) {
                StringBuffer stringBuffer = new StringBuffer();
                CellReferenceHelper.getCellReference(cell.getColumn(), cell.getRow(), stringBuffer);
                logger.warn("Cell " + stringBuffer.toString() + " already contains data");
            }
            this.cells[cell.getRow()][cell.getColumn()] = cell;
            return;
        }
        this.outOfBoundsCells.add(cell);
    }

    /* JADX WARN: Removed duplicated region for block: B:106:0x035a  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    final void read() {
        /*
            Method dump skipped, instruction units count: 2832
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jxl.read.biff.SheetReader.read():void");
    }

    private boolean addToSharedFormulas(BaseSharedFormulaRecord baseSharedFormulaRecord) {
        int size = this.sharedFormulas.size();
        boolean zAdd = false;
        for (int i = 0; i < size && !zAdd; i++) {
            zAdd = ((SharedFormulaRecord) this.sharedFormulas.get(i)).add(baseSharedFormulaRecord);
        }
        return zAdd;
    }

    private Cell revertSharedFormula(BaseSharedFormulaRecord baseSharedFormulaRecord) {
        int pos = this.excelFile.getPos();
        this.excelFile.setPos(baseSharedFormulaRecord.getFilePos());
        Record record = baseSharedFormulaRecord.getRecord();
        File file = this.excelFile;
        FormattingRecords formattingRecords = this.formattingRecords;
        WorkbookParser workbookParser = this.workbook;
        FormulaRecord formulaRecord = new FormulaRecord(record, file, formattingRecords, workbookParser, workbookParser, FormulaRecord.ignoreSharedFormula, this.sheet, this.workbookSettings);
        try {
            Cell formula = formulaRecord.getFormula();
            if (formulaRecord.getFormula().getType() == CellType.NUMBER_FORMULA) {
                NumberFormulaRecord numberFormulaRecord = (NumberFormulaRecord) formulaRecord.getFormula();
                if (this.formattingRecords.isDate(formulaRecord.getXFIndex())) {
                    formula = new DateFormulaRecord(numberFormulaRecord, this.formattingRecords, this.workbook, this.workbook, this.nineteenFour, this.sheet);
                }
            }
            this.excelFile.setPos(pos);
            return formula;
        } catch (FormulaException e) {
            logger.warn(CellReferenceHelper.getCellReference(formulaRecord.getColumn(), formulaRecord.getRow()) + " " + e.getMessage());
            return null;
        }
    }

    final int getNumRows() {
        return this.numRows;
    }

    final int getNumCols() {
        return this.numCols;
    }

    final Cell[][] getCells() {
        return this.cells;
    }

    final ArrayList getRowProperties() {
        return this.rowProperties;
    }

    final ArrayList getColumnInfosArray() {
        return this.columnInfosArray;
    }

    final ArrayList getHyperlinks() {
        return this.hyperlinks;
    }

    final ArrayList getConditionalFormats() {
        return this.conditionalFormats;
    }

    final AutoFilter getAutoFilter() {
        return this.autoFilter;
    }

    final ArrayList getCharts() {
        return this.charts;
    }

    final ArrayList getDrawings() {
        return this.drawings;
    }

    final DataValidation getDataValidation() {
        return this.dataValidation;
    }

    final Range[] getMergedCells() {
        return this.mergedCells;
    }

    final SheetSettings getSettings() {
        return this.settings;
    }

    final int[] getRowBreaks() {
        return this.rowBreaks;
    }

    final int[] getColumnBreaks() {
        return this.columnBreaks;
    }

    final WorkspaceInformationRecord getWorkspaceOptions() {
        return this.workspaceOptions;
    }

    final PLSRecord getPLS() {
        return this.plsRecord;
    }

    final ButtonPropertySetRecord getButtonPropertySet() {
        return this.buttonPropertySet;
    }

    private void addCellComment(int i, int i2, String str, double d, double d2) {
        Cell cell = this.cells[i2][i];
        if (cell == null) {
            logger.warn("Cell at " + CellReferenceHelper.getCellReference(i, i2) + " not present - adding a blank");
            MulBlankCell mulBlankCell = new MulBlankCell(i2, i, 0, this.formattingRecords, this.sheet);
            CellFeatures cellFeatures = new CellFeatures();
            cellFeatures.setReadComment(str, d, d2);
            mulBlankCell.setCellFeatures(cellFeatures);
            addCell(mulBlankCell);
            return;
        }
        if (cell instanceof CellFeaturesAccessor) {
            CellFeaturesAccessor cellFeaturesAccessor = (CellFeaturesAccessor) cell;
            CellFeatures cellFeatures2 = cellFeaturesAccessor.getCellFeatures();
            if (cellFeatures2 == null) {
                cellFeatures2 = new CellFeatures();
                cellFeaturesAccessor.setCellFeatures(cellFeatures2);
            }
            cellFeatures2.setReadComment(str, d, d2);
            return;
        }
        logger.warn("Not able to add comment to cell type " + cell.getClass().getName() + " at " + CellReferenceHelper.getCellReference(i, i2));
    }

    private void addCellValidation(int i, int i2, int i3, int i4, DataValiditySettingsRecord dataValiditySettingsRecord) {
        while (i2 <= i4) {
            for (int i5 = i; i5 <= i3; i5++) {
                Cell cell = null;
                Cell[][] cellArr = this.cells;
                if (cellArr.length > i2 && cellArr[i2].length > i5) {
                    cell = cellArr[i2][i5];
                }
                if (cell == null) {
                    MulBlankCell mulBlankCell = new MulBlankCell(i2, i5, 0, this.formattingRecords, this.sheet);
                    CellFeatures cellFeatures = new CellFeatures();
                    cellFeatures.setValidationSettings(dataValiditySettingsRecord);
                    mulBlankCell.setCellFeatures(cellFeatures);
                    addCell(mulBlankCell);
                } else if (cell instanceof CellFeaturesAccessor) {
                    CellFeaturesAccessor cellFeaturesAccessor = (CellFeaturesAccessor) cell;
                    CellFeatures cellFeatures2 = cellFeaturesAccessor.getCellFeatures();
                    if (cellFeatures2 == null) {
                        cellFeatures2 = new CellFeatures();
                        cellFeaturesAccessor.setCellFeatures(cellFeatures2);
                    }
                    cellFeatures2.setValidationSettings(dataValiditySettingsRecord);
                } else {
                    logger.warn("Not able to add comment to cell type " + cell.getClass().getName() + " at " + CellReferenceHelper.getCellReference(i5, i2));
                }
            }
            i2++;
        }
    }

    private void handleObjectRecord(ObjRecord objRecord, MsoDrawingRecord msoDrawingRecord, HashMap map) {
        if (msoDrawingRecord == null) {
            logger.warn("Object record is not associated with a drawing  record - ignoring");
            return;
        }
        try {
            if (objRecord.getType() == ObjRecord.PICTURE) {
                if (this.drawingData == null) {
                    this.drawingData = new DrawingData();
                }
                this.drawings.add(new Drawing(msoDrawingRecord, objRecord, this.drawingData, this.workbook.getDrawingGroup(), this.sheet));
                return;
            }
            if (objRecord.getType() == ObjRecord.EXCELNOTE) {
                if (this.drawingData == null) {
                    this.drawingData = new DrawingData();
                }
                Comment comment = new Comment(msoDrawingRecord, objRecord, this.drawingData, this.workbook.getDrawingGroup(), this.workbookSettings);
                Record next = this.excelFile.next();
                if (next.getType() == Type.MSODRAWING || next.getType() == Type.CONTINUE) {
                    comment.addMso(new MsoDrawingRecord(next));
                    next = this.excelFile.next();
                }
                Assert.verify(next.getType() == Type.TXO);
                comment.setTextObject(new TextObjectRecord(next));
                Record next2 = this.excelFile.next();
                Assert.verify(next2.getType() == Type.CONTINUE);
                comment.setText(new ContinueRecord(next2));
                Record next3 = this.excelFile.next();
                if (next3.getType() == Type.CONTINUE) {
                    comment.setFormatting(new ContinueRecord(next3));
                }
                map.put(new Integer(comment.getObjectId()), comment);
                return;
            }
            if (objRecord.getType() == ObjRecord.COMBOBOX) {
                if (this.drawingData == null) {
                    this.drawingData = new DrawingData();
                }
                this.drawings.add(new ComboBox(msoDrawingRecord, objRecord, this.drawingData, this.workbook.getDrawingGroup(), this.workbookSettings));
                return;
            }
            if (objRecord.getType() == ObjRecord.CHECKBOX) {
                if (this.drawingData == null) {
                    this.drawingData = new DrawingData();
                }
                CheckBox checkBox = new CheckBox(msoDrawingRecord, objRecord, this.drawingData, this.workbook.getDrawingGroup(), this.workbookSettings);
                Record next4 = this.excelFile.next();
                Assert.verify(next4.getType() == Type.MSODRAWING || next4.getType() == Type.CONTINUE);
                if (next4.getType() == Type.MSODRAWING || next4.getType() == Type.CONTINUE) {
                    checkBox.addMso(new MsoDrawingRecord(next4));
                    next4 = this.excelFile.next();
                }
                Assert.verify(next4.getType() == Type.TXO);
                TextObjectRecord textObjectRecord = new TextObjectRecord(next4);
                checkBox.setTextObject(textObjectRecord);
                if (textObjectRecord.getTextLength() == 0) {
                    return;
                }
                Record next5 = this.excelFile.next();
                Assert.verify(next5.getType() == Type.CONTINUE);
                checkBox.setText(new ContinueRecord(next5));
                Record next6 = this.excelFile.next();
                if (next6.getType() == Type.CONTINUE) {
                    checkBox.setFormatting(new ContinueRecord(next6));
                }
                this.drawings.add(checkBox);
                return;
            }
            if (objRecord.getType() == ObjRecord.BUTTON) {
                if (this.drawingData == null) {
                    this.drawingData = new DrawingData();
                }
                Button button = new Button(msoDrawingRecord, objRecord, this.drawingData, this.workbook.getDrawingGroup(), this.workbookSettings);
                Record next7 = this.excelFile.next();
                Assert.verify(next7.getType() == Type.MSODRAWING || next7.getType() == Type.CONTINUE);
                if (next7.getType() == Type.MSODRAWING || next7.getType() == Type.CONTINUE) {
                    button.addMso(new MsoDrawingRecord(next7));
                    next7 = this.excelFile.next();
                }
                Assert.verify(next7.getType() == Type.TXO);
                button.setTextObject(new TextObjectRecord(next7));
                Record next8 = this.excelFile.next();
                Assert.verify(next8.getType() == Type.CONTINUE);
                button.setText(new ContinueRecord(next8));
                Record next9 = this.excelFile.next();
                if (next9.getType() == Type.CONTINUE) {
                    button.setFormatting(new ContinueRecord(next9));
                }
                this.drawings.add(button);
                return;
            }
            if (objRecord.getType() == ObjRecord.TEXT) {
                logger.warn(objRecord.getType() + " Object on sheet \"" + this.sheet.getName() + "\" not supported - omitting");
                if (this.drawingData == null) {
                    this.drawingData = new DrawingData();
                }
                this.drawingData.addData(msoDrawingRecord.getData());
                Record next10 = this.excelFile.next();
                Assert.verify(next10.getType() == Type.MSODRAWING || next10.getType() == Type.CONTINUE);
                if (next10.getType() == Type.MSODRAWING || next10.getType() == Type.CONTINUE) {
                    this.drawingData.addRawData(new MsoDrawingRecord(next10).getData());
                    next10 = this.excelFile.next();
                }
                Assert.verify(next10.getType() == Type.TXO);
                if (this.workbook.getDrawingGroup() != null) {
                    this.workbook.getDrawingGroup().setDrawingsOmitted(msoDrawingRecord, objRecord);
                    return;
                }
                return;
            }
            if (objRecord.getType() != ObjRecord.CHART) {
                logger.warn(objRecord.getType() + " Object on sheet \"" + this.sheet.getName() + "\" not supported - omitting");
                if (this.drawingData == null) {
                    this.drawingData = new DrawingData();
                }
                this.drawingData.addData(msoDrawingRecord.getData());
                if (this.workbook.getDrawingGroup() != null) {
                    this.workbook.getDrawingGroup().setDrawingsOmitted(msoDrawingRecord, objRecord);
                }
            }
        } catch (DrawingDataException e) {
            logger.warn(e.getMessage() + "...disabling drawings for the remainder of the workbook");
            this.workbookSettings.setDrawingsDisabled(true);
        }
    }

    DrawingData getDrawingData() {
        return this.drawingData;
    }

    private void handleOutOfBoundsCells() {
        int iMax = this.numRows;
        int iMax2 = this.numCols;
        for (Cell cell : this.outOfBoundsCells) {
            iMax = Math.max(iMax, cell.getRow() + 1);
            iMax2 = Math.max(iMax2, cell.getColumn() + 1);
        }
        if (iMax2 > this.numCols) {
            for (int i = 0; i < this.numRows; i++) {
                Cell[] cellArr = new Cell[iMax2];
                Cell[] cellArr2 = this.cells[i];
                System.arraycopy(cellArr2, 0, cellArr, 0, cellArr2.length);
                this.cells[i] = cellArr;
            }
        }
        if (iMax > this.numRows) {
            Cell[][] cellArr3 = new Cell[iMax][];
            Cell[][] cellArr4 = this.cells;
            System.arraycopy(cellArr4, 0, cellArr3, 0, cellArr4.length);
            this.cells = cellArr3;
            for (int i2 = this.numRows; i2 < iMax; i2++) {
                cellArr3[i2] = new Cell[iMax2];
            }
        }
        this.numRows = iMax;
        this.numCols = iMax2;
        Iterator it = this.outOfBoundsCells.iterator();
        while (it.hasNext()) {
            addCell((Cell) it.next());
        }
        this.outOfBoundsCells.clear();
    }

    public int getMaxColumnOutlineLevel() {
        return this.maxColumnOutlineLevel;
    }

    public int getMaxRowOutlineLevel() {
        return this.maxRowOutlineLevel;
    }
}
