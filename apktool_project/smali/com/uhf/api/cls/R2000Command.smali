.class public Lcom/uhf/api/cls/R2000Command;
.super Ljava/lang/Object;
.source "R2000Command.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uhf/api/cls/R2000Command$R2000CmdSatus;,
        Lcom/uhf/api/cls/R2000Command$R2000CmdCode;
    }
.end annotation


# static fields
.field private static crcTable:[I = null

.field public static fis:Ljava/io/FileInputStream; = null

.field public static final headerCode:B = -0x1t

.field public static is:Ljava/io/InputStream;

.field public static os:Ljava/io/OutputStream;


# instance fields
.field public Percent:I

.field public filename:Ljava/lang/String;

.field public fos:Ljava/io/FileOutputStream;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    new-array v0, v0, [I

    .line 176
    fill-array-data v0, :array_0

    sput-object v0, Lcom/uhf/api/cls/R2000Command;->crcTable:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x1021
        0x2042
        0x3063
        0x4084
        0x50a5
        0x60c6
        0x70e7
        0x8108
        0x9129
        0xa14a
        0xb16b
        0xc18c
        0xd1ad
        0xe1ce
        0xf1ef
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Build_ToOp_Cmds(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x5

    new-array v0, v0, [B

    const/4 v1, -0x1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    const/4 v1, 0x1

    aput-byte v2, v0, v1

    .line 313
    invoke-virtual {p0}, Lcom/uhf/api/cls/R2000Command$R2000CmdCode;->Value()I

    move-result p0

    int-to-byte p0, p0

    const/4 v3, 0x2

    aput-byte p0, v0, v3

    .line 314
    aget-byte p0, v0, v1

    and-int/lit16 p0, p0, 0xff

    add-int/2addr p0, v3

    invoke-static {v0, v1, p0}, Lcom/uhf/api/cls/R2000Command;->calcCRC([BII)[B

    move-result-object p0

    .line 315
    aget-byte v2, p0, v2

    const/4 v3, 0x3

    aput-byte v2, v0, v3

    .line 316
    aget-byte p0, p0, v1

    const/4 v1, 0x4

    aput-byte p0, v0, v1

    .line 320
    invoke-static {v0}, Lcom/uhf/api/cls/R2000Command;->SendAndRecvSlMsg([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static Build_ToOp_Cmds(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;[B)[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 326
    array-length v0, p1

    add-int/lit8 v0, v0, 0x5

    new-array v1, v0, [B

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 327
    aput-byte v2, v1, v3

    .line 328
    array-length v2, p1

    int-to-byte v2, v2

    const/4 v4, 0x1

    aput-byte v2, v1, v4

    .line 329
    invoke-virtual {p0}, Lcom/uhf/api/cls/R2000Command$R2000CmdCode;->Value()I

    move-result p0

    int-to-byte p0, p0

    const/4 v2, 0x2

    aput-byte p0, v1, v2

    move p0, v3

    .line 330
    :goto_0
    array-length v5, p1

    if-ge p0, v5, :cond_0

    add-int/lit8 v5, p0, 0x3

    .line 331
    aget-byte v6, p1, p0

    aput-byte v6, v1, v5

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 333
    :cond_0
    aget-byte p0, v1, v4

    and-int/lit16 p0, p0, 0xff

    add-int/2addr p0, v2

    invoke-static {v1, v4, p0}, Lcom/uhf/api/cls/R2000Command;->calcCRC([BII)[B

    move-result-object p0

    add-int/lit8 p1, v0, -0x2

    .line 334
    aget-byte v2, p0, v3

    aput-byte v2, v1, p1

    sub-int/2addr v0, v4

    .line 335
    aget-byte p0, p0, v4

    aput-byte p0, v1, v0

    .line 338
    invoke-static {v1}, Lcom/uhf/api/cls/R2000Command;->SendAndRecvSlMsg([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static Get_Build_ToOp_Cmds(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;)[B
    .locals 5

    const/4 v0, 0x5

    new-array v0, v0, [B

    const/4 v1, -0x1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    const/4 v1, 0x1

    aput-byte v2, v0, v1

    .line 146
    invoke-static {p0}, Lcom/uhf/api/cls/R2000Command$R2000CmdCode;->access$000(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;)I

    move-result p0

    int-to-byte p0, p0

    const/4 v3, 0x2

    aput-byte p0, v0, v3

    .line 147
    aget-byte p0, v0, v1

    const/4 v3, 0x4

    add-int/2addr p0, v3

    invoke-static {v0, v1, p0}, Lcom/uhf/api/cls/R2000Command;->calcCRC([BII)[B

    move-result-object p0

    .line 148
    aget-byte v2, p0, v2

    const/4 v4, 0x3

    aput-byte v2, v0, v4

    .line 149
    aget-byte p0, p0, v1

    aput-byte p0, v0, v3

    return-object v0
.end method

.method public static Get_Build_ToOp_Cmds(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;[B)[B
    .locals 6

    .line 155
    array-length v0, p1

    add-int/lit8 v0, v0, 0x5

    new-array v1, v0, [B

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 156
    aput-byte v2, v1, v3

    .line 157
    array-length v2, p1

    int-to-byte v2, v2

    const/4 v4, 0x1

    aput-byte v2, v1, v4

    .line 158
    invoke-static {p0}, Lcom/uhf/api/cls/R2000Command$R2000CmdCode;->access$000(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;)I

    move-result p0

    int-to-byte p0, p0

    const/4 v2, 0x2

    aput-byte p0, v1, v2

    move p0, v3

    .line 159
    :goto_0
    array-length v2, p1

    if-ge p0, v2, :cond_0

    add-int/lit8 v2, p0, 0x3

    .line 160
    aget-byte v5, p1, p0

    aput-byte v5, v1, v2

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 162
    :cond_0
    aget-byte p0, v1, v4

    add-int/lit8 p0, p0, 0x4

    invoke-static {v1, v4, p0}, Lcom/uhf/api/cls/R2000Command;->calcCRC([BII)[B

    move-result-object p0

    add-int/lit8 p1, v0, -0x2

    .line 163
    aget-byte v2, p0, v3

    aput-byte v2, v1, p1

    sub-int/2addr v0, v4

    .line 164
    aget-byte p0, p0, v4

    aput-byte p0, v1, v0

    return-object v1
.end method

.method private static SendAndRecvSlMsg([B)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 303
    sget-object v0, Lcom/uhf/api/cls/R2000Command;->os:Ljava/io/OutputStream;

    array-length v1, p0

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    const/4 v0, 0x2

    .line 305
    aget-byte p0, p0, v0

    invoke-static {p0}, Lcom/uhf/api/cls/R2000Command;->getResp(B)[B

    move-result-object p0

    return-object p0
.end method

.method public static Updatebyserial(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 344
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 345
    invoke-static {p0, v0}, Lcom/uhf/api/cls/R2000Command;->Updatebyserial(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public static Updatebyserial(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "ready to update failed status:"

    .line 348
    new-instance v1, Ljava/io/File;

    move-object/from16 v2, p0

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 349
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v2, v2

    const/4 v3, 0x5

    new-array v4, v3, [B

    .line 350
    fill-array-data v4, :array_0

    .line 351
    invoke-static {v4}, Lcom/uhf/api/cls/R2000Command;->SendAndRecvSlMsg([B)[B

    move-result-object v4

    const/4 v5, 0x3

    .line 352
    aget-byte v6, v4, v5

    const/4 v7, 0x4

    aget-byte v8, v4, v7

    add-int/2addr v6, v8

    if-nez v6, :cond_d

    .line 354
    move-object/from16 v6, p1

    check-cast v6, [F

    check-cast v6, [F

    const/4 v8, 0x1

    if-nez v6, :cond_0

    new-array v6, v8, [F

    :cond_0
    const v9, 0x3c23d70a    # 0.01f

    const/4 v10, 0x0

    .line 357
    aput v9, v6, v10

    const v9, 0x10a000

    const/16 v11, 0x9

    .line 359
    aget-byte v12, v4, v11

    const/16 v13, 0xff

    and-int/2addr v12, v13

    if-eq v12, v13, :cond_1

    packed-switch v12, :pswitch_data_0

    packed-switch v12, :pswitch_data_1

    goto :goto_0

    :pswitch_0
    const v9, 0x8003000

    goto :goto_0

    :pswitch_1
    const v9, 0x104000

    goto :goto_0

    :cond_1
    :pswitch_2
    const v9, 0x8008000

    .line 400
    :goto_0
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "T:"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v11, v4, v11

    and-int/2addr v11, v13

    invoke-static {v11}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " D:"

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " M:"

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 402
    new-instance v11, Ljava/io/FileInputStream;

    invoke-direct {v11, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sput-object v11, Lcom/uhf/api/cls/R2000Command;->fis:Ljava/io/FileInputStream;

    .line 404
    new-instance v11, Lcom/uhf/api/cls/R2000DataCmdReturn;

    invoke-direct {v11}, Lcom/uhf/api/cls/R2000DataCmdReturn;-><init>()V

    const/4 v12, 0x2

    const v16, 0x3ca3d70a    # 0.02f

    const/16 v13, 0x12

    .line 409
    :try_start_0
    sget-object v17, Lcom/uhf/api/cls/R2000Command$R2000CmdCode;->GetCurLayer:Lcom/uhf/api/cls/R2000Command$R2000CmdCode;

    invoke-static/range {v17 .. v17}, Lcom/uhf/api/cls/R2000Command;->Build_ToOp_Cmds(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;)[B

    move-result-object v3

    invoke-virtual {v11, v3}, Lcom/uhf/api/cls/R2000DataCmdReturn;->GetData([B)V

    .line 411
    invoke-virtual {v11}, Lcom/uhf/api/cls/R2000DataCmdReturn;->SData()B

    move-result v3

    if-ne v3, v13, :cond_3

    .line 412
    new-instance v3, Lcom/uhf/api/cls/R2000_calibration;

    invoke-direct {v3}, Lcom/uhf/api/cls/R2000_calibration;-><init>()V

    .line 413
    sget-object v13, Lcom/uhf/api/cls/R2000_calibration$R2000cmd;->DefaultConfig:Lcom/uhf/api/cls/R2000_calibration$R2000cmd;

    new-array v14, v12, [B

    const/16 v15, -0x55

    aput-byte v15, v14, v10

    aput-byte v8, v14, v8

    invoke-virtual {v3, v13, v14}, Lcom/uhf/api/cls/R2000_calibration;->GetSendCmd(Lcom/uhf/api/cls/R2000_calibration$R2000cmd;[B)[B

    move-result-object v3

    .line 414
    invoke-static {v3}, Lcom/uhf/api/cls/R2000Command;->SendAndRecvSlMsg([B)[B

    move-result-object v3

    .line 415
    aget-byte v8, v3, v5

    aget-byte v13, v3, v7

    add-int/2addr v8, v13

    if-nez v8, :cond_2

    .line 418
    sget-object v3, Lcom/uhf/api/cls/R2000Command$R2000CmdCode;->ReadyWriteFlash:Lcom/uhf/api/cls/R2000Command$R2000CmdCode;

    invoke-static {v3}, Lcom/uhf/api/cls/R2000Command;->Build_ToOp_Cmds(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;)[B

    move-result-object v3

    invoke-virtual {v11, v3}, Lcom/uhf/api/cls/R2000DataCmdReturn;->GetData([B)V

    goto :goto_1

    .line 416
    :cond_2
    new-instance v8, Ljava/lang/Exception;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v14, v3, v5

    shl-int/lit8 v14, v14, 0x8

    aget-byte v3, v3, v7

    or-int/2addr v3, v14

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v8, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v8

    .line 420
    :cond_3
    :goto_1
    aput v16, v6, v10

    const-wide/16 v13, 0x1f4

    .line 421
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    const-wide/16 v13, 0x3e8

    .line 424
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V

    .line 425
    sget-object v3, Lcom/uhf/api/cls/R2000Command$R2000CmdCode;->GetCurLayer:Lcom/uhf/api/cls/R2000Command$R2000CmdCode;

    invoke-static {v3}, Lcom/uhf/api/cls/R2000Command;->Build_ToOp_Cmds(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;)[B

    move-result-object v3

    invoke-virtual {v11, v3}, Lcom/uhf/api/cls/R2000DataCmdReturn;->GetData([B)V

    .line 426
    invoke-virtual {v11}, Lcom/uhf/api/cls/R2000DataCmdReturn;->SData()B

    move-result v3

    const/16 v8, 0x12

    if-ne v3, v8, :cond_5

    .line 427
    new-instance v3, Lcom/uhf/api/cls/R2000_calibration;

    invoke-direct {v3}, Lcom/uhf/api/cls/R2000_calibration;-><init>()V

    .line 428
    sget-object v8, Lcom/uhf/api/cls/R2000_calibration$R2000cmd;->DefaultConfig:Lcom/uhf/api/cls/R2000_calibration$R2000cmd;

    new-array v12, v12, [B

    fill-array-data v12, :array_1

    invoke-virtual {v3, v8, v12}, Lcom/uhf/api/cls/R2000_calibration;->GetSendCmd(Lcom/uhf/api/cls/R2000_calibration$R2000cmd;[B)[B

    move-result-object v3

    .line 429
    invoke-static {v3}, Lcom/uhf/api/cls/R2000Command;->SendAndRecvSlMsg([B)[B

    move-result-object v3

    .line 430
    aget-byte v8, v3, v5

    aget-byte v12, v3, v7

    add-int/2addr v8, v12

    if-nez v8, :cond_4

    .line 432
    sget-object v0, Lcom/uhf/api/cls/R2000Command$R2000CmdCode;->ReadyWriteFlash:Lcom/uhf/api/cls/R2000Command$R2000CmdCode;

    invoke-static {v0}, Lcom/uhf/api/cls/R2000Command;->Build_ToOp_Cmds(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;)[B

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/uhf/api/cls/R2000DataCmdReturn;->GetData([B)V

    goto :goto_2

    .line 431
    :cond_4
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v0, v3, v5

    shl-int/lit8 v0, v0, 0x8

    aget-byte v3, v3, v7

    or-int/2addr v0, v3

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 434
    :cond_5
    :goto_2
    aput v16, v6, v10

    const-wide/16 v7, 0x1f4

    .line 435
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V

    :goto_3
    move v0, v2

    move v3, v9

    :goto_4
    if-lez v0, :cond_8

    const/16 v5, 0x80

    :try_start_1
    new-array v7, v5, [B

    if-lt v0, v5, :cond_7

    .line 445
    sget-object v8, Lcom/uhf/api/cls/R2000Command;->fis:Ljava/io/FileInputStream;

    invoke-virtual {v8, v7, v10, v5}, Ljava/io/FileInputStream;->read([BII)I

    if-ne v0, v5, :cond_6

    :goto_5
    const/16 v8, 0xff

    goto :goto_6

    :cond_6
    move v8, v10

    goto :goto_6

    .line 451
    :cond_7
    sget-object v5, Lcom/uhf/api/cls/R2000Command;->fis:Ljava/io/FileInputStream;

    invoke-virtual {v5, v7, v10, v0}, Ljava/io/FileInputStream;->read([BII)I

    move v5, v0

    goto :goto_5

    .line 459
    :goto_6
    new-instance v12, Lcom/uhf/api/cls/R2000WriteFlashSendData;

    invoke-direct {v12, v8, v3, v7}, Lcom/uhf/api/cls/R2000WriteFlashSendData;-><init>(II[B)V

    .line 461
    sget-object v7, Lcom/uhf/api/cls/R2000Command$R2000CmdCode;->WriteFlash:Lcom/uhf/api/cls/R2000Command$R2000CmdCode;

    invoke-virtual {v12}, Lcom/uhf/api/cls/R2000WriteFlashSendData;->To_CmdData()[B

    move-result-object v8

    invoke-static {v7, v8}, Lcom/uhf/api/cls/R2000Command;->Build_ToOp_Cmds(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;[B)[B

    move-result-object v7

    invoke-virtual {v11, v7}, Lcom/uhf/api/cls/R2000DataCmdReturn;->GetData([B)V

    sub-int/2addr v0, v5

    add-int/2addr v3, v5

    sub-int v5, v3, v9

    int-to-double v7, v5

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    mul-double/2addr v7, v12

    int-to-double v12, v2

    div-double/2addr v7, v12

    const-wide v12, 0x3feeb851eb851eb8L    # 0.96

    mul-double/2addr v7, v12

    const-wide v12, 0x3f947ae147ae147bL    # 0.02

    add-double/2addr v7, v12

    double-to-float v5, v7

    .line 465
    aput v5, v6, v10
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    .line 468
    throw v0

    .line 470
    :cond_8
    sget-object v0, Lcom/uhf/api/cls/R2000Command;->fis:Ljava/io/FileInputStream;

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 472
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sput-object v0, Lcom/uhf/api/cls/R2000Command;->fis:Ljava/io/FileInputStream;

    .line 474
    new-array v1, v2, [B

    .line 475
    invoke-virtual {v0, v1, v10, v2}, Ljava/io/FileInputStream;->read([BII)I

    move-result v0

    if-eq v0, v2, :cond_a

    .line 477
    sget-object v0, Lcom/uhf/api/cls/R2000Command;->fis:Ljava/io/FileInputStream;

    invoke-virtual {v0, v1, v10, v2}, Ljava/io/FileInputStream;->read([BII)I

    move-result v0

    if-ne v0, v2, :cond_9

    goto :goto_7

    .line 479
    :cond_9
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "lost Firmware data"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 481
    :cond_a
    :goto_7
    new-instance v0, Lcom/uhf/api/cls/R2000CheckFlashSendData;

    invoke-direct {v0, v9, v1}, Lcom/uhf/api/cls/R2000CheckFlashSendData;-><init>(I[B)V

    .line 482
    sget-object v1, Lcom/uhf/api/cls/R2000Command$R2000CmdCode;->CheckFlash:Lcom/uhf/api/cls/R2000Command$R2000CmdCode;

    invoke-virtual {v0}, Lcom/uhf/api/cls/R2000CheckFlashSendData;->To_CmdData()[B

    move-result-object v0

    invoke-static {v1, v0}, Lcom/uhf/api/cls/R2000Command;->Build_ToOp_Cmds(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;[B)[B

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/uhf/api/cls/R2000DataCmdReturn;->GetData([B)V

    const v0, 0x3f7d70a4    # 0.99f

    .line 483
    aput v0, v6, v10

    move v0, v10

    :catch_2
    const/4 v1, 0x5

    if-ge v0, v1, :cond_b

    add-int/lit8 v0, v0, 0x1

    .line 489
    :try_start_2
    sget-object v1, Lcom/uhf/api/cls/R2000Command$R2000CmdCode;->CarrytoProgram:Lcom/uhf/api/cls/R2000Command$R2000CmdCode;

    invoke-static {v1}, Lcom/uhf/api/cls/R2000Command;->Build_ToOp_Cmds(Lcom/uhf/api/cls/R2000Command$R2000CmdCode;)[B

    move-result-object v1

    invoke-virtual {v11, v1}, Lcom/uhf/api/cls/R2000DataCmdReturn;->GetData([B)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const/high16 v1, 0x3f800000    # 1.0f

    .line 494
    aput v1, v6, v10

    const/4 v1, 0x5

    :cond_b
    if-ge v0, v1, :cond_c

    return-void

    .line 499
    :cond_c
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t boot Firmware:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 353
    :cond_d
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v4, v5

    shl-int/lit8 v2, v2, 0x8

    aget-byte v3, v4, v7

    or-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x31
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xa0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :array_0
    .array-data 1
        -0x1t
        0x0t
        0x3t
        0x1dt
        0xct
    .end array-data

    nop

    :array_1
    .array-data 1
        -0x55t
        0x1t
    .end array-data
.end method

.method public static calcCRC([BII)[B
    .locals 7

    const v0, 0xffff

    move v1, p1

    move v2, v0

    :goto_0
    add-int v3, p1, p2

    const/4 v4, 0x0

    if-ge v1, v3, :cond_0

    shl-int/lit8 v3, v2, 0x4

    .line 185
    aget-byte v5, p0, v1

    shr-int/lit8 v5, v5, 0x4

    and-int/lit8 v5, v5, 0xf

    or-int/2addr v3, v5

    sget-object v5, Lcom/uhf/api/cls/R2000Command;->crcTable:[I

    shr-int/lit8 v2, v2, 0xc

    aget v2, v5, v2

    xor-int/2addr v2, v3

    and-int/2addr v2, v0

    shl-int/lit8 v3, v2, 0x4

    .line 188
    aget-byte v6, p0, v1

    shr-int/lit8 v4, v6, 0x0

    and-int/lit8 v4, v4, 0xf

    or-int/2addr v3, v4

    shr-int/lit8 v2, v2, 0xc

    aget v2, v5, v2

    xor-int/2addr v2, v3

    and-int/2addr v2, v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    int-to-short p0, v2

    const/4 p1, 0x2

    new-array p1, p1, [B

    const p2, 0xff00

    and-int/2addr p2, p0

    shr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    aput-byte p2, p1, v4

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 p2, 0x1

    aput-byte p0, p1, p2

    return-object p1
.end method

.method public static getResp(B)[B
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x3e8

    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    .line 205
    :cond_0
    sget-object v3, Lcom/uhf/api/cls/R2000Command;->is:Ljava/io/InputStream;

    invoke-virtual {v3}, Ljava/io/InputStream;->available()I

    move-result v3

    const/16 v4, 0xfa

    const-wide/16 v5, 0x14

    const/4 v7, 0x1

    if-ge v3, v7, :cond_1

    .line 206
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    add-int/2addr v2, v7

    if-lt v2, v4, :cond_0

    .line 212
    :cond_1
    sget-object v2, Lcom/uhf/api/cls/R2000Command;->is:Ljava/io/InputStream;

    const/4 v3, 0x5

    invoke-virtual {v2, v0, v1, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-ge v2, v3, :cond_2

    .line 215
    sget-object v8, Lcom/uhf/api/cls/R2000Command;->is:Ljava/io/InputStream;

    add-int v9, v1, v2

    rsub-int/lit8 v2, v2, 0x5

    invoke-virtual {v8, v0, v9, v2}, Ljava/io/InputStream;->read([BII)I

    :cond_2
    move v2, v1

    :goto_0
    const/4 v8, 0x3

    const/4 v9, -0x1

    if-ge v2, v8, :cond_4

    .line 219
    aget-byte v8, v0, v2

    if-ne v8, v9, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    move v2, v1

    .line 225
    :goto_1
    aget-byte v8, v0, v1

    const-wide/16 v10, 0x5dc

    if-ne v8, v9, :cond_e

    add-int/lit8 v8, v2, 0x2

    .line 229
    aget-byte v9, v0, v8

    if-ne v9, p0, :cond_d

    move p0, v1

    .line 237
    :cond_5
    sget-object v9, Lcom/uhf/api/cls/R2000Command;->is:Ljava/io/InputStream;

    invoke-virtual {v9}, Ljava/io/InputStream;->available()I

    move-result v9

    if-ge v9, v7, :cond_6

    .line 238
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    add-int/2addr p0, v7

    if-lt p0, v4, :cond_5

    .line 246
    :cond_6
    aget-byte p0, v0, v8

    const/4 v4, 0x2

    if-ne p0, v4, :cond_8

    move p0, v1

    move v5, p0

    :cond_7
    add-int/lit8 v6, v2, 0x1

    .line 251
    aget-byte v8, v0, v6

    mul-int/lit8 v8, v8, 0x4

    add-int/2addr v8, v4

    if-ge p0, v8, :cond_a

    .line 252
    sget-object v8, Lcom/uhf/api/cls/R2000Command;->is:Ljava/io/InputStream;

    add-int v9, v3, p0

    aget-byte v6, v0, v6

    mul-int/lit8 v6, v6, 0x4

    add-int/2addr v6, v4

    sub-int/2addr v6, p0

    invoke-virtual {v8, v0, v9, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    add-int/2addr p0, v6

    add-int/2addr v5, v7

    if-lt v5, v3, :cond_7

    goto :goto_2

    :cond_8
    move p0, v1

    move v5, p0

    :cond_9
    add-int/lit8 v6, v2, 0x1

    .line 262
    aget-byte v8, v0, v6

    add-int/2addr v8, v4

    if-ge p0, v8, :cond_a

    .line 263
    sget-object v8, Lcom/uhf/api/cls/R2000Command;->is:Ljava/io/InputStream;

    add-int v9, v3, p0

    aget-byte v6, v0, v6

    add-int/2addr v6, v4

    sub-int/2addr v6, p0

    invoke-virtual {v8, v0, v9, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    add-int/2addr p0, v6

    add-int/2addr v5, v7

    if-lt v5, v3, :cond_9

    :cond_a
    :goto_2
    add-int/lit8 p0, v2, 0x1

    .line 271
    aget-byte p0, v0, p0

    add-int/lit8 p0, p0, 0x7

    new-array v3, p0, [B

    .line 272
    invoke-static {v0, v2, v3, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v0, p0, -0x2

    .line 275
    new-array v2, v0, [B

    .line 276
    invoke-static {v3, v1, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 277
    aget-byte v4, v2, v7

    add-int/lit8 v4, v4, 0x4

    invoke-static {v2, v7, v4}, Lcom/uhf/api/cls/R2000Command;->calcCRC([BII)[B

    move-result-object v2

    .line 279
    aget-byte v0, v3, v0

    aget-byte v1, v2, v1

    if-ne v0, v1, :cond_c

    sub-int/2addr p0, v7

    aget-byte p0, v3, p0

    aget-byte v0, v2, v7

    if-ne p0, v0, :cond_c

    .line 290
    new-instance p0, Lcom/uhf/api/cls/R2000Command;

    invoke-direct {p0}, Lcom/uhf/api/cls/R2000Command;-><init>()V

    invoke-virtual {p0, v3}, Lcom/uhf/api/cls/R2000Command;->getError([B)I

    move-result p0

    if-nez p0, :cond_b

    return-object v3

    .line 292
    :cond_b
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERROR:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 281
    :cond_c
    :try_start_0
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p0

    .line 284
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 287
    :goto_3
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "MSG_CRC_ERROR"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 230
    :cond_d
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V

    .line 231
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "opcode_err"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 226
    :cond_e
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V

    .line 227
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "interal_Msg_Format_err"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private toDlog(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private toDlogAPI(Ljava/lang/String;)V
    .locals 0

    return-void
.end method


# virtual methods
.method public getError([B)I
    .locals 2

    const/4 v0, 0x3

    .line 169
    aget-byte v0, p1, v0

    const/4 v1, 0x1

    .line 170
    aget-byte v1, p1, v1

    const/4 v1, 0x2

    aget-byte p1, p1, v1

    return v0
.end method

.method public run()V
    .locals 1

    .line 27
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/R2000Command;->filename:Ljava/lang/String;

    invoke-static {v0}, Lcom/uhf/api/cls/R2000Command;->Updatebyserial(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
