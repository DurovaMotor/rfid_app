.class public Lcom/uhf/util/ExcelUtil;
.super Ljava/lang/Object;
.source "ExcelUtil.java"


# static fields
.field private static final UTF8_ENCODING:Ljava/lang/String; = "UTF-8"

.field private static arial10font:Ljxl/write/WritableFont;

.field private static arial10format:Ljxl/write/WritableCellFormat;

.field private static arial12font:Ljxl/write/WritableFont;

.field private static arial12format:Ljxl/write/WritableCellFormat;

.field private static arial14font:Ljxl/write/WritableFont;

.field private static arial14format:Ljxl/write/WritableCellFormat;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static format()V
    .locals 4

    .line 42
    :try_start_0
    new-instance v0, Ljxl/write/WritableFont;

    sget-object v1, Ljxl/write/WritableFont;->ARIAL:Ljxl/write/WritableFont$FontName;

    const/16 v2, 0xe

    sget-object v3, Ljxl/write/WritableFont;->BOLD:Ljxl/write/WritableFont$BoldStyle;

    invoke-direct {v0, v1, v2, v3}, Ljxl/write/WritableFont;-><init>(Ljxl/write/WritableFont$FontName;ILjxl/write/WritableFont$BoldStyle;)V

    sput-object v0, Lcom/uhf/util/ExcelUtil;->arial14font:Ljxl/write/WritableFont;

    .line 43
    sget-object v1, Ljxl/format/Colour;->LIGHT_BLUE:Ljxl/format/Colour;

    invoke-virtual {v0, v1}, Ljxl/write/WritableFont;->setColour(Ljxl/format/Colour;)V

    .line 44
    new-instance v0, Ljxl/write/WritableCellFormat;

    sget-object v1, Lcom/uhf/util/ExcelUtil;->arial14font:Ljxl/write/WritableFont;

    invoke-direct {v0, v1}, Ljxl/write/WritableCellFormat;-><init>(Ljxl/write/WritableFont;)V

    sput-object v0, Lcom/uhf/util/ExcelUtil;->arial14format:Ljxl/write/WritableCellFormat;

    .line 45
    sget-object v1, Ljxl/format/Alignment;->CENTRE:Ljxl/format/Alignment;

    invoke-virtual {v0, v1}, Ljxl/write/WritableCellFormat;->setAlignment(Ljxl/format/Alignment;)V

    .line 46
    sget-object v0, Lcom/uhf/util/ExcelUtil;->arial14format:Ljxl/write/WritableCellFormat;

    sget-object v1, Ljxl/format/Border;->ALL:Ljxl/format/Border;

    sget-object v2, Ljxl/format/BorderLineStyle;->THIN:Ljxl/format/BorderLineStyle;

    invoke-virtual {v0, v1, v2}, Ljxl/write/WritableCellFormat;->setBorder(Ljxl/format/Border;Ljxl/format/BorderLineStyle;)V

    .line 47
    sget-object v0, Lcom/uhf/util/ExcelUtil;->arial14format:Ljxl/write/WritableCellFormat;

    sget-object v1, Ljxl/format/Colour;->VERY_LIGHT_YELLOW:Ljxl/format/Colour;

    invoke-virtual {v0, v1}, Ljxl/write/WritableCellFormat;->setBackground(Ljxl/format/Colour;)V

    .line 49
    new-instance v0, Ljxl/write/WritableFont;

    sget-object v1, Ljxl/write/WritableFont;->ARIAL:Ljxl/write/WritableFont$FontName;

    const/16 v2, 0xa

    sget-object v3, Ljxl/write/WritableFont;->BOLD:Ljxl/write/WritableFont$BoldStyle;

    invoke-direct {v0, v1, v2, v3}, Ljxl/write/WritableFont;-><init>(Ljxl/write/WritableFont$FontName;ILjxl/write/WritableFont$BoldStyle;)V

    sput-object v0, Lcom/uhf/util/ExcelUtil;->arial10font:Ljxl/write/WritableFont;

    .line 50
    new-instance v1, Ljxl/write/WritableCellFormat;

    invoke-direct {v1, v0}, Ljxl/write/WritableCellFormat;-><init>(Ljxl/write/WritableFont;)V

    sput-object v1, Lcom/uhf/util/ExcelUtil;->arial10format:Ljxl/write/WritableCellFormat;

    .line 51
    sget-object v0, Ljxl/format/Alignment;->CENTRE:Ljxl/format/Alignment;

    invoke-virtual {v1, v0}, Ljxl/write/WritableCellFormat;->setAlignment(Ljxl/format/Alignment;)V

    .line 52
    sget-object v0, Lcom/uhf/util/ExcelUtil;->arial10format:Ljxl/write/WritableCellFormat;

    sget-object v1, Ljxl/format/Border;->ALL:Ljxl/format/Border;

    sget-object v2, Ljxl/format/BorderLineStyle;->THIN:Ljxl/format/BorderLineStyle;

    invoke-virtual {v0, v1, v2}, Ljxl/write/WritableCellFormat;->setBorder(Ljxl/format/Border;Ljxl/format/BorderLineStyle;)V

    .line 53
    sget-object v0, Lcom/uhf/util/ExcelUtil;->arial10format:Ljxl/write/WritableCellFormat;

    sget-object v1, Ljxl/format/Colour;->GRAY_25:Ljxl/format/Colour;

    invoke-virtual {v0, v1}, Ljxl/write/WritableCellFormat;->setBackground(Ljxl/format/Colour;)V

    .line 55
    new-instance v0, Ljxl/write/WritableFont;

    sget-object v1, Ljxl/write/WritableFont;->ARIAL:Ljxl/write/WritableFont$FontName;

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Ljxl/write/WritableFont;-><init>(Ljxl/write/WritableFont$FontName;I)V

    sput-object v0, Lcom/uhf/util/ExcelUtil;->arial12font:Ljxl/write/WritableFont;

    .line 56
    new-instance v1, Ljxl/write/WritableCellFormat;

    invoke-direct {v1, v0}, Ljxl/write/WritableCellFormat;-><init>(Ljxl/write/WritableFont;)V

    sput-object v1, Lcom/uhf/util/ExcelUtil;->arial12format:Ljxl/write/WritableCellFormat;

    .line 58
    sget-object v0, Ljxl/format/Alignment;->CENTRE:Ljxl/format/Alignment;

    invoke-virtual {v1, v0}, Ljxl/write/WritableCellFormat;->setAlignment(Ljxl/format/Alignment;)V

    .line 60
    sget-object v0, Lcom/uhf/util/ExcelUtil;->arial12format:Ljxl/write/WritableCellFormat;

    sget-object v1, Ljxl/format/Border;->ALL:Ljxl/format/Border;

    sget-object v2, Ljxl/format/BorderLineStyle;->THIN:Ljxl/format/BorderLineStyle;

    invoke-virtual {v0, v1, v2}, Ljxl/write/WritableCellFormat;->setBorder(Ljxl/format/Border;Ljxl/format/BorderLineStyle;)V
    :try_end_0
    .catch Ljxl/write/WriteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 64
    invoke-virtual {v0}, Ljxl/write/WriteException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static initExcel(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 5

    .line 77
    invoke-static {}, Lcom/uhf/util/ExcelUtil;->format()V

    const/4 v0, 0x0

    .line 81
    :try_start_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/Export"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 82
    invoke-static {v1}, Lcom/uhf/util/ExcelUtil;->makeDir(Ljava/io/File;)V

    .line 83
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 84
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 85
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    .line 88
    :cond_0
    invoke-static {v2}, Ljxl/Workbook;->createWorkbook(Ljava/io/File;)Ljxl/write/WritableWorkbook;

    move-result-object v0

    const/4 v1, 0x0

    .line 90
    invoke-virtual {v0, p1, v1}, Ljxl/write/WritableWorkbook;->createSheet(Ljava/lang/String;I)Ljxl/write/WritableSheet;

    move-result-object p1

    .line 92
    new-instance v2, Ljxl/write/Label;

    sget-object v3, Lcom/uhf/util/ExcelUtil;->arial14format:Ljxl/write/WritableCellFormat;

    invoke-direct {v2, v1, v1, p0, v3}, Ljxl/write/Label;-><init>(IILjava/lang/String;Ljxl/format/CellFormat;)V

    invoke-interface {p1, v2}, Ljxl/write/WritableSheet;->addCell(Ljxl/write/WritableCell;)V

    move p0, v1

    .line 93
    :goto_0
    array-length v2, p2

    if-ge p0, v2, :cond_1

    .line 94
    new-instance v2, Ljxl/write/Label;

    aget-object v3, p2, p0

    sget-object v4, Lcom/uhf/util/ExcelUtil;->arial10format:Ljxl/write/WritableCellFormat;

    invoke-direct {v2, p0, v1, v3, v4}, Ljxl/write/Label;-><init>(IILjava/lang/String;Ljxl/format/CellFormat;)V

    invoke-interface {p1, v2}, Ljxl/write/WritableSheet;->addCell(Ljxl/write/WritableCell;)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_1
    const/16 p0, 0x154

    .line 97
    invoke-interface {p1, v1, p0}, Ljxl/write/WritableSheet;->setRowView(II)V

    .line 98
    invoke-virtual {v0}, Ljxl/write/WritableWorkbook;->write()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 104
    :try_start_1
    invoke-virtual {v0}, Ljxl/write/WritableWorkbook;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 100
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_2

    .line 104
    :try_start_3
    invoke-virtual {v0}, Ljxl/write/WritableWorkbook;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    .line 106
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_1
    return-void

    :goto_2
    if-eqz v0, :cond_3

    .line 104
    :try_start_4
    invoke-virtual {v0}, Ljxl/write/WritableWorkbook;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    :catch_2
    move-exception p1

    .line 106
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 107
    :cond_3
    :goto_3
    throw p0
.end method

.method public static makeDir(Ljava/io/File;)V
    .locals 1

    .line 174
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 175
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/ExcelUtil;->makeDir(Ljava/io/File;)V

    .line 177
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    return-void
.end method

.method public static writeObjListToExcel(Ljava/util/List;Ljava/lang/String;Landroid/content/Context;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    if-eqz p0, :cond_7

    .line 121
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_7

    const/4 v0, 0x0

    .line 125
    :try_start_0
    new-instance v1, Ljxl/WorkbookSettings;

    invoke-direct {v1}, Ljxl/WorkbookSettings;-><init>()V

    const-string v2, "UTF-8"

    .line 126
    invoke-virtual {v1, v2}, Ljxl/WorkbookSettings;->setEncoding(Ljava/lang/String;)V

    .line 127
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/Export"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 128
    invoke-static {v1}, Lcom/uhf/util/ExcelUtil;->makeDir(Ljava/io/File;)V

    .line 129
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 130
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    .line 131
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    .line 134
    :cond_0
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 135
    :try_start_1
    invoke-static {p1}, Ljxl/Workbook;->getWorkbook(Ljava/io/InputStream;)Ljxl/Workbook;

    move-result-object v1

    .line 136
    invoke-static {v2, v1}, Ljxl/Workbook;->createWorkbook(Ljava/io/File;Ljxl/Workbook;)Ljxl/write/WritableWorkbook;

    move-result-object v0

    const/4 v1, 0x0

    .line 137
    invoke-virtual {v0, v1}, Ljxl/write/WritableWorkbook;->getSheet(I)Ljxl/write/WritableSheet;

    move-result-object v2

    move v3, v1

    .line 139
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 140
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    move v5, v1

    .line 141
    :goto_1
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_1

    .line 142
    new-instance v6, Ljxl/write/Label;

    add-int/lit8 v7, v5, 0x1

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    sget-object v9, Lcom/uhf/util/ExcelUtil;->arial12format:Ljxl/write/WritableCellFormat;

    invoke-direct {v6, v3, v7, v8, v9}, Ljxl/write/Label;-><init>(IILjava/lang/String;Ljxl/format/CellFormat;)V

    invoke-interface {v2, v6}, Ljxl/write/WritableSheet;->addCell(Ljxl/write/WritableCell;)V

    .line 143
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0xf

    invoke-interface {v2, v5, v6}, Ljxl/write/WritableSheet;->setColumnView(II)V

    move v5, v7

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    const/16 v4, 0x15e

    .line 146
    invoke-interface {v2, v3, v4}, Ljxl/write/WritableSheet;->setRowView(II)V

    goto :goto_0

    .line 149
    :cond_2
    invoke-virtual {v0}, Ljxl/write/WritableWorkbook;->write()V

    const-string p0, "\u5bfc\u51faExcel\u6210\u529f"

    .line 150
    invoke-static {p2, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_3

    .line 156
    :try_start_2
    invoke-virtual {v0}, Ljxl/write/WritableWorkbook;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 158
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 164
    :cond_3
    :goto_2
    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4

    goto :goto_8

    :catch_1
    move-exception p0

    goto :goto_3

    :catchall_0
    move-exception p0

    move-object p1, v0

    goto :goto_5

    :catch_2
    move-exception p0

    move-object p1, v0

    .line 152
    :goto_3
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v0, :cond_4

    .line 156
    :try_start_5
    invoke-virtual {v0}, Ljxl/write/WritableWorkbook;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_4

    :catch_3
    move-exception p0

    .line 158
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_4
    if-eqz p1, :cond_7

    .line 164
    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_8

    :catch_4
    move-exception p0

    .line 166
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_8

    :catchall_1
    move-exception p0

    :goto_5
    if-eqz v0, :cond_5

    .line 156
    :try_start_7
    invoke-virtual {v0}, Ljxl/write/WritableWorkbook;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    goto :goto_6

    :catch_5
    move-exception p2

    .line 158
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :cond_5
    :goto_6
    if-eqz p1, :cond_6

    .line 164
    :try_start_8
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6

    goto :goto_7

    :catch_6
    move-exception p1

    .line 166
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 167
    :cond_6
    :goto_7
    throw p0

    :cond_7
    :goto_8
    return-void
.end method
