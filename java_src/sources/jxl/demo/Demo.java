package jxl.demo;

import jxl.Cell;
import jxl.Range;
import jxl.Workbook;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class Demo {
    private static final int CSVFormat = 13;
    private static final int XMLFormat = 14;
    private static Logger logger = Logger.getLogger(Demo.class);

    private static void displayHelp() {
        System.err.println("Command format:  Demo [-unicode] [-csv] [-hide] excelfile");
        System.err.println("                 Demo -xml [-format]  excelfile");
        System.err.println("                 Demo -readwrite|-rw excelfile output");
        System.err.println("                 Demo -biffdump | -bd | -wa | -write | -formulas | -features | -escher | -escherdg excelfile");
        System.err.println("                 Demo -ps excelfile [property] [output]");
        System.err.println("                 Demo -version | -logtest | -h | -help");
    }

    /* JADX WARN: Removed duplicated region for block: B:89:0x0207  */
    /* JADX WARN: Removed duplicated region for block: B:91:0x020d A[Catch: all -> 0x0217, TRY_ENTER, TryCatch #0 {all -> 0x0217, blocks: (B:91:0x020d, B:95:0x021c, B:97:0x0228, B:99:0x023f, B:101:0x0256, B:103:0x026d, B:105:0x0283, B:107:0x0292, B:109:0x029f, B:111:0x02a3, B:112:0x02a8, B:113:0x02b3, B:115:0x02c0, B:119:0x02d3, B:118:0x02cc), top: B:123:0x020b }] */
    /* JADX WARN: Removed duplicated region for block: B:94:0x021a  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static void main(java.lang.String[] r21) {
        /*
            Method dump skipped, instruction units count: 740
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: jxl.demo.Demo.main(java.lang.String[]):void");
    }

    private static void findTest(Workbook workbook) {
        logger.info("Find test");
        Cell cellFindCellByName = workbook.findCellByName("named1");
        if (cellFindCellByName != null) {
            logger.info("named1 contents:  " + cellFindCellByName.getContents());
        }
        Cell cellFindCellByName2 = workbook.findCellByName("named2");
        if (cellFindCellByName2 != null) {
            logger.info("named2 contents:  " + cellFindCellByName2.getContents());
        }
        Cell cellFindCellByName3 = workbook.findCellByName("namedrange");
        if (cellFindCellByName3 != null) {
            logger.info("named2 contents:  " + cellFindCellByName3.getContents());
        }
        Range[] rangeArrFindByName = workbook.findByName("namedrange");
        if (rangeArrFindByName != null) {
            Cell topLeft = rangeArrFindByName[0].getTopLeft();
            logger.info("namedrange top left contents:  " + topLeft.getContents());
            Cell bottomRight = rangeArrFindByName[0].getBottomRight();
            logger.info("namedrange bottom right contents:  " + bottomRight.getContents());
        }
        Range[] rangeArrFindByName2 = workbook.findByName("nonadjacentrange");
        if (rangeArrFindByName2 != null) {
            for (int i = 0; i < rangeArrFindByName2.length; i++) {
                Cell topLeft2 = rangeArrFindByName2[i].getTopLeft();
                logger.info("nonadjacent top left contents:  " + topLeft2.getContents());
                Cell bottomRight2 = rangeArrFindByName2[i].getBottomRight();
                logger.info("nonadjacent bottom right contents:  " + bottomRight2.getContents());
            }
        }
        Range[] rangeArrFindByName3 = workbook.findByName("horizontalnonadjacentrange");
        if (rangeArrFindByName3 != null) {
            for (int i2 = 0; i2 < rangeArrFindByName3.length; i2++) {
                Cell topLeft3 = rangeArrFindByName3[i2].getTopLeft();
                logger.info("horizontalnonadjacent top left contents:  " + topLeft3.getContents());
                Cell bottomRight3 = rangeArrFindByName3[i2].getBottomRight();
                logger.info("horizontalnonadjacent bottom right contents:  " + bottomRight3.getContents());
            }
        }
    }
}
