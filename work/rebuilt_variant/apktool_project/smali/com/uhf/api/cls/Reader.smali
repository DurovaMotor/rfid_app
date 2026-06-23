.class public Lcom/uhf/api/cls/Reader;
.super Ljava/lang/Object;
.source "Reader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uhf/api/cls/Reader$IT_E7v2_notify;,
        Lcom/uhf/api/cls/Reader$IT_E7_notify;,
        Lcom/uhf/api/cls/Reader$IT_S2_notify;,
        Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;,
        Lcom/uhf/api/cls/Reader$IT_CT_notify;,
        Lcom/uhf/api/cls/Reader$Tagnotify;,
        Lcom/uhf/api/cls/Reader$Exceptionotify;,
        Lcom/uhf/api/cls/Reader$MsgObj;,
        Lcom/uhf/api/cls/Reader$SpecObject;,
        Lcom/uhf/api/cls/Reader$DeviceSerialNumber;,
        Lcom/uhf/api/cls/Reader$IT_MODE;,
        Lcom/uhf/api/cls/Reader$AntPortsVSWR;,
        Lcom/uhf/api/cls/Reader$FrequencyVSWR;,
        Lcom/uhf/api/cls/Reader$Inv_Potls_ST;,
        Lcom/uhf/api/cls/Reader$Inv_Potl;,
        Lcom/uhf/api/cls/Reader$HoptableData_ST;,
        Lcom/uhf/api/cls/Reader$deviceVersion;,
        Lcom/uhf/api/cls/Reader$ReaderVersion;,
        Lcom/uhf/api/cls/Reader$ConnAnts_ST;,
        Lcom/uhf/api/cls/Reader$EmbededData_ST;,
        Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;,
        Lcom/uhf/api/cls/Reader$Default_Param;,
        Lcom/uhf/api/cls/Reader$TagSelector_ST;,
        Lcom/uhf/api/cls/Reader$TagFilter_ST;,
        Lcom/uhf/api/cls/Reader$Reader_Ip;,
        Lcom/uhf/api/cls/Reader$EmbededSecureRead_ST;,
        Lcom/uhf/api/cls/Reader$HardwareDetails;,
        Lcom/uhf/api/cls/Reader$AntPowerConf;,
        Lcom/uhf/api/cls/Reader$AntPower;,
        Lcom/uhf/api/cls/Reader$NXP_U8_InventoryModePara;,
        Lcom/uhf/api/cls/Reader$ALIENHiggs3BlockReadLockPara;,
        Lcom/uhf/api/cls/Reader$NXPEASAlarmResult;,
        Lcom/uhf/api/cls/Reader$NXPEASAlarmPara;,
        Lcom/uhf/api/cls/Reader$NXPChangeEASPara;,
        Lcom/uhf/api/cls/Reader$IMPINJM4QtResult;,
        Lcom/uhf/api/cls/Reader$CustomParam_ST;,
        Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;,
        Lcom/uhf/api/cls/Reader$TAGINFO;,
        Lcom/uhf/api/cls/Reader$BackReadGpiTriState;,
        Lcom/uhf/api/cls/Reader$Mtr_Param;,
        Lcom/uhf/api/cls/Reader$CustomCmdType;,
        Lcom/uhf/api/cls/Reader$READER_ERR;,
        Lcom/uhf/api/cls/Reader$Reader_Type;,
        Lcom/uhf/api/cls/Reader$Lock_Type;,
        Lcom/uhf/api/cls/Reader$Lock_Obj;,
        Lcom/uhf/api/cls/Reader$SL_TagProtocol;,
        Lcom/uhf/api/cls/Reader$MaindBoard_Type;,
        Lcom/uhf/api/cls/Reader$Region_Conf;,
        Lcom/uhf/api/cls/Reader$Module_Type;
    }
.end annotation


# static fields
.field public static final HOPTABLECNT:I = 0x64

.field public static final MAXANTCNT:I = 0x10

.field public static final MAXEMBDATALEN:I = 0x80

.field public static final MAXEPCBYTESCNT:I = 0x3e

.field public static final MAXINVPOTLSCNT:I = 0x6

.field public static final MAXIPSTRLEN:I = 0x32

.field public static final isDebug:Z = false


# instance fields
.field protected final IT_CT_M1_STEP1:I

.field final IT_CT_M1_STEP2:I

.field protected final IT_CT_M1_TESTFORDJ_STEP1:I

.field final IT_CT_M1_TESTFORDJ_STEP2:I

.field final IT_CT_M2_STEP1:I

.field final IT_CT_M2_STEP2:I

.field final IT_CT_M3:I

.field IT_CT_c:I

.field IT_CT_fres_NA:[I

.field IT_CT_fres_cn:[I

.field protected IT_CT_m1_cycle:I

.field protected IT_CT_m1_keep:I

.field protected IT_CT_m1_toma:I

.field protected IT_CT_m2_cycle:I

.field protected IT_CT_m2_keepcount:I

.field protected IT_CT_m2_toma:I

.field protected IT_CT_m2_tomc:I

.field protected IT_CT_m3_cycleread:I

.field protected IT_CT_m3_cyclestop:I

.field protected IT_CT_m3_toma:I

.field IT_CT_start:J

.field IT_CT_step:I

.field protected IT_CT_step_init:I

.field IT_CT_thread:Ljava/lang/Thread;

.field protected final IT_E7_M1_STEP1:I

.field final IT_E7_M1_STEP2:I

.field final IT_E7_M1_STEP3:I

.field final IT_E7_M1_STEP4:I

.field final IT_E7_M1_STEP5:I

.field IT_E7_centrefre:I

.field protected IT_E7_ctagcount:I

.field protected IT_E7_ctagcount2:I

.field protected IT_E7_ctagcount3:I

.field IT_E7_highfre:I

.field IT_E7_istargetA:Z

.field IT_E7_lowfre:I

.field protected IT_E7_m1_cycle:I

.field protected IT_E7_m1_cycle2:I

.field protected IT_E7_m1_cycle3:I

.field IT_E7_pow:I

.field protected IT_E7_rfm:I

.field IT_E7_rg:Lcom/uhf/api/cls/Reader$Region_Conf;

.field IT_E7_start:J

.field IT_E7_step:I

.field IT_E7_thread:Ljava/lang/Thread;

.field protected final IT_S2_M1_STEP1:I

.field final IT_S2_M1_STEP2:I

.field protected IT_S2_ctagcount:I

.field protected IT_S2_ctagcount2:I

.field IT_S2_istargetA:Z

.field protected IT_S2_m1_cycle:I

.field protected IT_S2_m1_cycle2:I

.field IT_S2_start:J

.field IT_S2_step:I

.field IT_S2_thread:Ljava/lang/Thread;

.field private final JniBytesBufferLength:I

.field addr:Ljava/lang/String;

.field protected gpitriListener:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/uhf/api/cls/GpiTriggerListener;",
            ">;"
        }
    .end annotation
.end field

.field protected gpitriboundListener:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/uhf/api/cls/GpiTriggerBoundaryListener;",
            ">;"
        }
    .end annotation
.end field

.field hReader:[I

.field isExfastmode:I

.field isIT_CT_run:Z

.field isIT_E7_run:Z

.field isIT_S2_run:Z

.field isfilterpw:Z

.field it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

.field japi:Lcom/uhf/api/cls/JniModuleAPI;

.field lockobj_newadd:Ljava/util/concurrent/locks/Lock;

.field m_BackReadAnts:[I

.field m_BackReadAntsCnt:I

.field m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

.field m_FastReadOption:I

.field m_IsReadThRunning:Z

.field m_IsReadingForAll:Z

.field m_ThreadForAll:Ljava/lang/Thread;

.field m_ThreadForAllid:J

.field m_gError:I

.field pantcnt:I

.field pants:[I

.field poption:I

.field port:I

.field quetagstr:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected readExceptionListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/uhf/api/cls/ReadExceptionListener;",
            ">;"
        }
    .end annotation
.end field

.field protected readListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/uhf/api/cls/ReadListener;",
            ">;"
        }
    .end annotation
.end field

.field setpower:Lcom/uhf/api/cls/Reader$AntPowerConf;

.field totalcount:I

.field totalcountlast:I

.field vstaticstarttick:J


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 1356
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1f4

    .line 1167
    iput v0, p0, Lcom/uhf/api/cls/Reader;->JniBytesBufferLength:I

    const/16 v1, 0x10

    new-array v2, v1, [I

    .line 1183
    iput-object v2, p0, Lcom/uhf/api/cls/Reader;->m_BackReadAnts:[I

    const/16 v2, 0xf

    .line 1195
    iput v2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m1_keep:I

    const/4 v2, 0x5

    .line 1196
    iput v2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m1_toma:I

    const/16 v3, 0x3e8

    .line 1197
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m1_cycle:I

    const/16 v3, 0xa

    .line 1200
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m2_keepcount:I

    .line 1201
    iput v0, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m2_cycle:I

    const/16 v4, 0x14

    .line 1202
    iput v4, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m2_toma:I

    .line 1203
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m2_tomc:I

    const/16 v3, 0x12c

    .line 1205
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m3_cycleread:I

    const/16 v3, 0xc8

    .line 1206
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m3_cyclestop:I

    const/4 v3, 0x1

    .line 1207
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m3_toma:I

    const/4 v4, 0x0

    .line 1210
    iput v4, p0, Lcom/uhf/api/cls/Reader;->IT_CT_M1_STEP1:I

    .line 1211
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_CT_M1_STEP2:I

    const/4 v5, 0x2

    .line 1212
    iput v5, p0, Lcom/uhf/api/cls/Reader;->IT_CT_M2_STEP1:I

    const/4 v6, 0x3

    .line 1213
    iput v6, p0, Lcom/uhf/api/cls/Reader;->IT_CT_M2_STEP2:I

    const/4 v7, 0x4

    .line 1214
    iput v7, p0, Lcom/uhf/api/cls/Reader;->IT_CT_M3:I

    .line 1215
    iput v2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_M1_TESTFORDJ_STEP1:I

    const/4 v2, 0x6

    .line 1216
    iput v2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_M1_TESTFORDJ_STEP2:I

    .line 1219
    iput v4, p0, Lcom/uhf/api/cls/Reader;->IT_CT_step_init:I

    .line 1221
    iput v4, p0, Lcom/uhf/api/cls/Reader;->totalcountlast:I

    .line 1232
    iput v4, p0, Lcom/uhf/api/cls/Reader;->IT_S2_M1_STEP1:I

    .line 1233
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_S2_M1_STEP2:I

    .line 1234
    iput v0, p0, Lcom/uhf/api/cls/Reader;->IT_S2_m1_cycle:I

    const/16 v2, 0x32

    .line 1235
    iput v2, p0, Lcom/uhf/api/cls/Reader;->IT_S2_ctagcount:I

    const/16 v8, 0x64

    .line 1236
    iput v8, p0, Lcom/uhf/api/cls/Reader;->IT_S2_m1_cycle2:I

    .line 1237
    iput v5, p0, Lcom/uhf/api/cls/Reader;->IT_S2_ctagcount2:I

    .line 1244
    iput v4, p0, Lcom/uhf/api/cls/Reader;->IT_E7_M1_STEP1:I

    .line 1245
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_M1_STEP2:I

    .line 1246
    iput v5, p0, Lcom/uhf/api/cls/Reader;->IT_E7_M1_STEP3:I

    .line 1247
    iput v6, p0, Lcom/uhf/api/cls/Reader;->IT_E7_M1_STEP4:I

    .line 1248
    iput v7, p0, Lcom/uhf/api/cls/Reader;->IT_E7_M1_STEP5:I

    const/16 v6, 0x65

    .line 1249
    iput v6, p0, Lcom/uhf/api/cls/Reader;->IT_E7_rfm:I

    .line 1250
    iput v0, p0, Lcom/uhf/api/cls/Reader;->IT_E7_m1_cycle:I

    .line 1251
    iput v2, p0, Lcom/uhf/api/cls/Reader;->IT_E7_ctagcount:I

    .line 1252
    iput v8, p0, Lcom/uhf/api/cls/Reader;->IT_E7_m1_cycle2:I

    .line 1253
    iput v5, p0, Lcom/uhf/api/cls/Reader;->IT_E7_ctagcount2:I

    const/16 v0, 0x46

    .line 1254
    iput v0, p0, Lcom/uhf/api/cls/Reader;->IT_E7_m1_cycle3:I

    .line 1255
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_ctagcount3:I

    const v0, 0xdf732

    .line 1257
    iput v0, p0, Lcom/uhf/api/cls/Reader;->IT_E7_centrefre:I

    const v0, 0xdc46a

    .line 1258
    iput v0, p0, Lcom/uhf/api/cls/Reader;->IT_E7_lowfre:I

    const v0, 0xe2612

    .line 1259
    iput v0, p0, Lcom/uhf/api/cls/Reader;->IT_E7_highfre:I

    const/16 v0, 0xce4

    .line 1260
    iput v0, p0, Lcom/uhf/api/cls/Reader;->IT_E7_pow:I

    .line 1262
    iput v4, p0, Lcom/uhf/api/cls/Reader;->isExfastmode:I

    .line 1267
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->lockobj_newadd:Ljava/util/concurrent/locks/Lock;

    .line 1268
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->quetagstr:Ljava/util/Vector;

    const/16 v0, 0x18

    new-array v0, v0, [I

    .line 1269
    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_NA:[I

    new-array v0, v1, [I

    .line 1272
    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_cn:[I

    .line 1276
    iput-boolean v4, p0, Lcom/uhf/api/cls/Reader;->isfilterpw:Z

    new-array v0, v3, [I

    .line 1357
    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    .line 1358
    new-instance v0, Lcom/uhf/api/cls/JniModuleAPI;

    invoke-direct {v0}, Lcom/uhf/api/cls/JniModuleAPI;-><init>()V

    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    .line 1359
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->readListeners:Ljava/util/List;

    .line 1360
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->readExceptionListeners:Ljava/util/List;

    .line 1361
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->gpitriListener:Ljava/util/List;

    .line 1362
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->gpitriboundListener:Ljava/util/List;

    return-void

    nop

    :array_0
    .array-data 4
        0xdf926
        0xe2612
        0xdc65e
        0xdf34a
        0xe1e42
        0xdce2e
        0xdfb1a
        0xe241e
        0xdc852
        0xdef62
        0xe0ea2
        0xdd40a
        0xdff02
        0xe1a5a
        0xdd216
        0xdf732
        0xe1866
        0xdd9e6
        0xe06d2
        0xe222a
        0xdddce
        0xde3aa
        0xe147e
        0xdeb7a
    .end array-data

    :array_1
    .array-data 4
        0xe1401
        0xe1ad7
        0xe0c31
        0xe1307
        0xe19dd
        0xe0d2b
        0xe14fb
        0xe18e3
        0xe0e25
        0xe120d
        0xe17e9
        0xe0f1f
        0xe16ef
        0xe1113
        0xe15f5
        0xe1019
    .end array-data
.end method

.method private ALOGS(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private AsyncStartReading_IT_E7([III)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 4130
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4132
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v3, :cond_0

    return-object v2

    .line 4135
    :cond_0
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    const/4 v3, 0x0

    aget-object v1, v1, v3

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 4137
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v1, v2, :cond_1

    return-object v1

    :cond_1
    new-array v1, v0, [I

    aput v3, v1, v3

    const-string v2, "set S2,tarA,gen2code 107"

    .line 4157
    invoke-direct {p0, v2}, Lcom/uhf/api/cls/Reader;->toDlog(Ljava/lang/String;)V

    const/4 v2, 0x2

    aput v2, v1, v3

    .line 4159
    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_SESSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v4, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4161
    sget-object v5, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v4, v5, :cond_2

    return-object v4

    :cond_2
    aput v3, v1, v3

    .line 4166
    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TARGET:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v4, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4168
    sget-object v5, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v4, v5, :cond_3

    return-object v4

    .line 4170
    :cond_3
    iput-boolean v0, p0, Lcom/uhf/api/cls/Reader;->IT_E7_istargetA:Z

    const/16 v4, 0x6b

    aput v4, v1, v3

    .line 4173
    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TAGENCODING:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v4, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4174
    sget-object v5, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v4, v5, :cond_4

    return-object v4

    :cond_4
    new-array v4, v0, [I

    .line 4180
    sget-object v5, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_RF_MAXPOWER:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v5, v4}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v5

    .line 4182
    sget-object v6, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v5, v6, :cond_5

    return-object v5

    .line 4184
    :cond_5
    new-instance v5, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    invoke-direct {v5, p0}, Lcom/uhf/api/cls/Reader$HoptableData_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 4185
    sget-object v6, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_HOPTABLE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v6, v5}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v6

    .line 4187
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "set S2,tarA, pw "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/uhf/api/cls/Reader;->IT_E7_pow:I

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " frec "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/uhf/api/cls/Reader;->IT_E7_centrefre:I

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " rf "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/uhf/api/cls/Reader;->IT_E7_rfm:I

    .line 4188
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " set gen2code:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v8, p0, Lcom/uhf/api/cls/Reader;->IT_E7_rfm:I

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 4187
    invoke-direct {p0, v7}, Lcom/uhf/api/cls/Reader;->toDlog(Ljava/lang/String;)V

    .line 4190
    sget-object v7, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v6, v7, :cond_6

    return-object v6

    .line 4192
    :cond_6
    iget-object v6, v5, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    iget v5, v5, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    invoke-virtual {p0, v6, v5}, Lcom/uhf/api/cls/Reader;->Sort([II)[I

    move-result-object v5

    .line 4193
    array-length v6, v5

    div-int/2addr v6, v2

    aget v2, v5, v6

    iput v2, p0, Lcom/uhf/api/cls/Reader;->IT_E7_centrefre:I

    .line 4194
    aget v4, v4, v3

    iput v4, p0, Lcom/uhf/api/cls/Reader;->IT_E7_pow:I

    .line 4195
    invoke-virtual {p0, p1, v2, v4}, Lcom/uhf/api/cls/Reader;->SetFilterSessioninTargetA([III)I

    .line 4197
    iget v2, p0, Lcom/uhf/api/cls/Reader;->IT_E7_rfm:I

    aput v2, v1, v3

    .line 4198
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TAGENCODING:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 4199
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v1, v2, :cond_7

    return-object v1

    .line 4202
    :cond_7
    iput-object p1, p0, Lcom/uhf/api/cls/Reader;->pants:[I

    .line 4203
    iput p2, p0, Lcom/uhf/api/cls/Reader;->pantcnt:I

    .line 4204
    iput p3, p0, Lcom/uhf/api/cls/Reader;->poption:I

    .line 4206
    invoke-virtual {p0, p1, p2, p3}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 4207
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq p1, p2, :cond_8

    return-object p1

    .line 4210
    :cond_8
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->Reset_IT()V

    .line 4211
    iput-boolean v0, p0, Lcom/uhf/api/cls/Reader;->isIT_E7_run:Z

    const-string p2, "---init"

    .line 4212
    invoke-direct {p0, p2}, Lcom/uhf/api/cls/Reader;->toDlog(Ljava/lang/String;)V

    .line 4213
    new-instance p2, Lcom/uhf/api/cls/Reader$IT_E7_notify;

    invoke-direct {p2, p0, p0}, Lcom/uhf/api/cls/Reader$IT_E7_notify;-><init>(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader;)V

    .line 4214
    new-instance p3, Ljava/lang/Thread;

    invoke-direct {p3, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_thread:Ljava/lang/Thread;

    .line 4215
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_step:I

    .line 4216
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    return-object p1
.end method

.method private AsyncStartReading_IT_E7v2([III)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 4224
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4226
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v3, :cond_0

    return-object v2

    :cond_0
    const/4 v2, 0x0

    .line 4229
    aget-object v3, v1, v2

    iput-object v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_rg:Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 4230
    sget-object v3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    aget-object v1, v1, v2

    invoke-virtual {p0, v3, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 4232
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v1, v3, :cond_1

    return-object v1

    :cond_1
    new-array v1, v0, [I

    aput v2, v1, v2

    const-string v3, "set S2,tarA,gen2code 107"

    .line 4237
    invoke-direct {p0, v3}, Lcom/uhf/api/cls/Reader;->toDlog(Ljava/lang/String;)V

    const/4 v3, 0x2

    aput v3, v1, v2

    .line 4239
    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_SESSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v4, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4241
    sget-object v5, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v4, v5, :cond_2

    return-object v4

    :cond_2
    const/4 v4, -0x1

    aput v4, v1, v2

    .line 4247
    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_Q:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v4, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4249
    sget-object v5, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v4, v5, :cond_3

    return-object v4

    :cond_3
    aput v2, v1, v2

    .line 4253
    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TARGET:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v4, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4255
    sget-object v5, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v4, v5, :cond_4

    return-object v4

    .line 4257
    :cond_4
    iput-boolean v0, p0, Lcom/uhf/api/cls/Reader;->IT_E7_istargetA:Z

    const/16 v4, 0x6b

    aput v4, v1, v2

    .line 4260
    sget-object v4, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TAGENCODING:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v4, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v4

    .line 4261
    sget-object v5, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v4, v5, :cond_5

    return-object v4

    :cond_5
    new-array v4, v0, [I

    .line 4267
    sget-object v5, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_RF_MAXPOWER:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v5, v4}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v5

    .line 4269
    sget-object v6, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v5, v6, :cond_6

    return-object v5

    .line 4271
    :cond_6
    new-instance v5, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    invoke-direct {v5, p0}, Lcom/uhf/api/cls/Reader$HoptableData_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 4272
    sget-object v6, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_HOPTABLE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v6, v5}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v6

    .line 4276
    sget-object v7, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v6, v7, :cond_7

    return-object v6

    .line 4278
    :cond_7
    iget-object v6, v5, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    iget v5, v5, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    invoke-virtual {p0, v6, v5}, Lcom/uhf/api/cls/Reader;->Sort([II)[I

    move-result-object v5

    .line 4279
    array-length v6, v5

    sub-int/2addr v6, v0

    aget v6, v5, v6

    iput v6, p0, Lcom/uhf/api/cls/Reader;->IT_E7_highfre:I

    .line 4280
    aget v6, v5, v2

    iput v6, p0, Lcom/uhf/api/cls/Reader;->IT_E7_lowfre:I

    .line 4281
    array-length v6, v5

    div-int/2addr v6, v3

    aget v3, v5, v6

    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_centrefre:I

    .line 4282
    aget v3, v4, v2

    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_pow:I

    .line 4283
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "set S2,tarA, pw "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/uhf/api/cls/Reader;->IT_E7_pow:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " frec "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/uhf/api/cls/Reader;->IT_E7_centrefre:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " frel "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/uhf/api/cls/Reader;->IT_E7_lowfre:I

    .line 4284
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " freh "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/uhf/api/cls/Reader;->IT_E7_highfre:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " rf "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/uhf/api/cls/Reader;->IT_E7_rfm:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 4283
    invoke-direct {p0, v3}, Lcom/uhf/api/cls/Reader;->toDlog(Ljava/lang/String;)V

    .line 4285
    iget v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_centrefre:I

    iget v4, p0, Lcom/uhf/api/cls/Reader;->IT_E7_pow:I

    invoke-virtual {p0, p1, v3, v4}, Lcom/uhf/api/cls/Reader;->SetFilterSessioninTargetA([III)I

    .line 4286
    iget v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_lowfre:I

    iget v4, p0, Lcom/uhf/api/cls/Reader;->IT_E7_pow:I

    invoke-virtual {p0, p1, v3, v4}, Lcom/uhf/api/cls/Reader;->SetFilterSessioninTargetA([III)I

    .line 4287
    iget v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_highfre:I

    iget v4, p0, Lcom/uhf/api/cls/Reader;->IT_E7_pow:I

    invoke-virtual {p0, p1, v3, v4}, Lcom/uhf/api/cls/Reader;->SetFilterSessioninTargetA([III)I

    .line 4290
    iget v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_rfm:I

    aput v3, v1, v2

    .line 4291
    sget-object v3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TAGENCODING:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v3, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 4292
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v1, v3, :cond_8

    return-object v1

    .line 4295
    :cond_8
    iput-object p1, p0, Lcom/uhf/api/cls/Reader;->pants:[I

    .line 4296
    iput p2, p0, Lcom/uhf/api/cls/Reader;->pantcnt:I

    .line 4297
    iput p3, p0, Lcom/uhf/api/cls/Reader;->poption:I

    .line 4299
    invoke-virtual {p0, p1, p2, p3}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 4300
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq p1, p2, :cond_9

    return-object p1

    .line 4303
    :cond_9
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->Reset_IT()V

    .line 4304
    iput-boolean v0, p0, Lcom/uhf/api/cls/Reader;->isIT_E7_run:Z

    const-string p2, "---init"

    .line 4305
    invoke-direct {p0, p2}, Lcom/uhf/api/cls/Reader;->toDlog(Ljava/lang/String;)V

    .line 4306
    new-instance p2, Lcom/uhf/api/cls/Reader$IT_E7v2_notify;

    invoke-direct {p2, p0, p0}, Lcom/uhf/api/cls/Reader$IT_E7v2_notify;-><init>(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader;)V

    .line 4307
    new-instance p3, Ljava/lang/Thread;

    invoke-direct {p3, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_thread:Ljava/lang/Thread;

    .line 4308
    iput v2, p0, Lcom/uhf/api/cls/Reader;->IT_E7_step:I

    .line 4309
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    return-object p1
.end method

.method private AsyncStartReading_IT_S2([III)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 7

    const/4 v0, 0x1

    new-array v1, v0, [Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 4040
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4042
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v3, :cond_0

    return-object v2

    .line 4045
    :cond_0
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    const/4 v3, 0x0

    aget-object v1, v1, v3

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 4047
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v1, v2, :cond_1

    return-object v1

    :cond_1
    new-array v1, v0, [I

    aput v3, v1, v3

    .line 4051
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_SESSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4053
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v4, :cond_2

    return-object v2

    .line 4056
    :cond_2
    aget v2, v1, v3

    const-string v4, "set S2"

    const/4 v5, 0x2

    if-eqz v2, :cond_5

    aget v2, v1, v3

    if-ne v2, v0, :cond_3

    goto :goto_0

    .line 4063
    :cond_3
    aget v2, v1, v3

    const/4 v6, 0x3

    if-ne v2, v5, :cond_4

    const-string v2, "set S3"

    .line 4064
    invoke-direct {p0, v2}, Lcom/uhf/api/cls/Reader;->toDlog(Ljava/lang/String;)V

    aput v6, v1, v3

    .line 4066
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_SESSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4068
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v4, :cond_6

    return-object v2

    .line 4070
    :cond_4
    aget v2, v1, v3

    if-ne v2, v6, :cond_6

    .line 4071
    invoke-direct {p0, v4}, Lcom/uhf/api/cls/Reader;->toDlog(Ljava/lang/String;)V

    aput v5, v1, v3

    .line 4073
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_SESSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4075
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v4, :cond_6

    return-object v2

    .line 4057
    :cond_5
    :goto_0
    invoke-direct {p0, v4}, Lcom/uhf/api/cls/Reader;->toDlog(Ljava/lang/String;)V

    aput v5, v1, v3

    .line 4059
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_SESSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4061
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v4, :cond_6

    return-object v2

    :cond_6
    aput v3, v1, v3

    .line 4080
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TARGET:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 4082
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v4, :cond_7

    return-object v2

    .line 4084
    :cond_7
    iput-boolean v0, p0, Lcom/uhf/api/cls/Reader;->IT_S2_istargetA:Z

    const/16 v2, 0x13

    aput v2, v1, v3

    .line 4087
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TAGENCODING:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 4088
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v1, v2, :cond_8

    return-object v1

    .line 4092
    :cond_8
    iput-object p1, p0, Lcom/uhf/api/cls/Reader;->pants:[I

    .line 4093
    iput p2, p0, Lcom/uhf/api/cls/Reader;->pantcnt:I

    .line 4094
    iput p3, p0, Lcom/uhf/api/cls/Reader;->poption:I

    .line 4096
    invoke-virtual {p0, p1, p2, p3}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 4097
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq p1, p2, :cond_9

    return-object p1

    .line 4100
    :cond_9
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->Reset_IT()V

    .line 4101
    iput-boolean v0, p0, Lcom/uhf/api/cls/Reader;->isIT_S2_run:Z

    const-string p2, "---init"

    .line 4102
    invoke-direct {p0, p2}, Lcom/uhf/api/cls/Reader;->toDlog(Ljava/lang/String;)V

    .line 4103
    new-instance p2, Lcom/uhf/api/cls/Reader$IT_S2_notify;

    invoke-direct {p2, p0, p0}, Lcom/uhf/api/cls/Reader$IT_S2_notify;-><init>(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader;)V

    .line 4104
    new-instance p3, Ljava/lang/Thread;

    invoke-direct {p3, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p3, p0, Lcom/uhf/api/cls/Reader;->IT_S2_thread:Ljava/lang/Thread;

    .line 4105
    iput v3, p0, Lcom/uhf/api/cls/Reader;->IT_S2_step:I

    .line 4106
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    return-object p1
.end method

.method private CLOGS()V
    .locals 0

    return-void
.end method

.method public static FirmwareLoadFromSerialPort(Ljava/lang/String;Ljava/lang/String;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 0

    .line 2879
    invoke-static {p0, p1}, Lcom/uhf/api/cls/JniModuleAPI;->FirmwareLoadFromSerialPort(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 2880
    invoke-static {p0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p0

    return-object p0
.end method

.method public static GetDeviceVersion(Ljava/lang/String;Lcom/uhf/api/cls/Reader$deviceVersion;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 13

    const/16 v0, 0x9

    new-array v0, v0, [B

    .line 2772
    invoke-static {p0, v0}, Lcom/uhf/api/cls/JniModuleAPI;->GetDeviceVersion(Ljava/lang/String;[B)I

    move-result p0

    .line 2773
    invoke-static {p0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p0

    .line 2774
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p0, v1, :cond_1

    const/4 v1, 0x0

    .line 2775
    aget-byte v2, v0, v1

    const/16 v3, 0x8

    const/4 v4, 0x7

    const/4 v5, 0x6

    const/4 v6, 0x5

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v10, 0x1

    const-string v11, "."

    if-ne v2, v10, :cond_0

    .line 2776
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v2, v0, v10

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    .line 2777
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v0, v9

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    .line 2778
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v0, v8

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    .line 2779
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v0, v7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    .line 2781
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v2, v0, v6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    .line 2782
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v0, v5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    .line 2783
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v0, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    .line 2784
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v0, v0, v3

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    goto/16 :goto_0

    :cond_0
    new-array v2, v10, [B

    .line 2787
    aget-byte v10, v0, v10

    aput-byte v10, v2, v1

    .line 2788
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iput-object v10, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    .line 2789
    aget-byte v9, v0, v9

    aput-byte v9, v2, v1

    .line 2790
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    .line 2791
    aget-byte v8, v0, v8

    aput-byte v8, v2, v1

    .line 2792
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    .line 2793
    aget-byte v7, v0, v7

    aput-byte v7, v2, v1

    .line 2794
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->hardwareVer:Ljava/lang/String;

    .line 2796
    aget-byte v6, v0, v6

    aput-byte v6, v2, v1

    .line 2797
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    .line 2798
    aget-byte v5, v0, v5

    aput-byte v5, v2, v1

    .line 2799
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    .line 2800
    aget-byte v4, v0, v4

    aput-byte v4, v2, v1

    .line 2801
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    .line 2802
    aget-byte v0, v0, v3

    aput-byte v0, v2, v1

    .line 2803
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/uhf/api/cls/Reader$deviceVersion;->softwareVer:Ljava/lang/String;

    :cond_1
    :goto_0
    return-object p0
.end method

.method private GetIntFrByteArray([BI)I
    .locals 2

    .line 1915
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 p2, p2, 0x3

    aget-byte p1, p1, p2

    and-int/lit16 p1, p1, 0xff

    or-int/2addr p1, v0

    return p1
.end method

.method public static GetSDKVersion()Ljava/lang/String;
    .locals 2

    .line 2766
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "jarVersion:20220322"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "soVersion:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/uhf/api/cls/JniModuleAPI;->GetSDKVersion()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private GpiTriContains(Lcom/uhf/api/cls/GpiInfo_ST;Lcom/uhf/api/cls/GpiInfo_ST;)Z
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 3410
    :goto_0
    iget v2, p1, Lcom/uhf/api/cls/GpiInfo_ST;->gpiCount:I

    const/4 v3, 0x1

    if-ge v1, v2, :cond_1

    .line 3411
    iget-object v2, p2, Lcom/uhf/api/cls/GpiInfo_ST;->gpiStats:[Lcom/uhf/api/cls/GpiState_ST;

    iget-object v4, p1, Lcom/uhf/api/cls/GpiInfo_ST;->gpiStats:[Lcom/uhf/api/cls/GpiState_ST;

    aget-object v4, v4, v1

    iget v4, v4, Lcom/uhf/api/cls/GpiState_ST;->GpiId:I

    sub-int/2addr v4, v3

    aget-object v2, v2, v4

    iget v2, v2, Lcom/uhf/api/cls/GpiState_ST;->State:I

    iget-object v3, p1, Lcom/uhf/api/cls/GpiInfo_ST;->gpiStats:[Lcom/uhf/api/cls/GpiState_ST;

    aget-object v3, v3, v1

    iget v3, v3, Lcom/uhf/api/cls/GpiState_ST;->State:I

    if-eq v2, v3, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v3
.end method

.method public static RebootReader(Ljava/lang/String;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 0

    .line 2885
    invoke-static {p0}, Lcom/uhf/api/cls/JniModuleAPI;->RebootReader(Ljava/lang/String;)I

    move-result p0

    .line 2886
    invoke-static {p0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p0

    return-object p0
.end method

.method private SendandRev([BILcom/uhf/api/cls/Reader$MsgObj;)I
    .locals 10

    .line 3290
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "send:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/uhf/api/cls/Reader;->toDlogAPI(Ljava/lang/String;)V

    .line 3292
    array-length v0, p1

    invoke-virtual {p0, p1, v0, p2}, Lcom/uhf/api/cls/Reader;->DataTransportSend([BII)I

    move-result p1

    const p2, 0xfefd

    if-eqz p1, :cond_0

    return p2

    .line 3297
    :cond_0
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 3300
    iget-object v0, p3, Lcom/uhf/api/cls/Reader$MsgObj;->soh:[B

    const/4 v1, 0x1

    const/16 v2, 0x3e8

    invoke-virtual {p0, v0, v1, v2}, Lcom/uhf/api/cls/Reader;->DataTransportRecv([BII)I

    move-result v0

    .line 3301
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p3, Lcom/uhf/api/cls/Reader$MsgObj;->soh:[B

    invoke-static {v4}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, -0x2

    if-eq v0, v4, :cond_11

    const/4 v4, -0x3

    if-ne v0, v4, :cond_1

    goto/16 :goto_0

    :cond_1
    const/4 v4, -0x1

    if-ne v0, v4, :cond_2

    .line 3306
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_IO_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    invoke-virtual {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->value()I

    move-result p1

    return p1

    :cond_2
    const/4 v5, -0x4

    if-ne v0, v5, :cond_5

    .line 3309
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->FlushDummyData2Mod()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    sget-object p3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq p1, p3, :cond_3

    .line 3310
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_IO_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    invoke-virtual {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->value()I

    move-result p1

    return p1

    .line 3312
    :cond_3
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->TestModLive()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    sget-object p3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, p3, :cond_4

    return p2

    :cond_4
    const p1, 0xfefe

    return p1

    .line 3319
    :cond_5
    iget-object v0, p3, Lcom/uhf/api/cls/Reader$MsgObj;->soh:[B

    const/4 v5, 0x0

    aget-byte v0, v0, v5

    const/16 v6, 0xff

    and-int/2addr v0, v6

    if-eq v0, v6, :cond_7

    .line 3320
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->FlushDummyData2Mod()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    sget-object p3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq p1, p3, :cond_6

    .line 3321
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_IO_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    invoke-virtual {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->value()I

    move-result p1

    return p1

    :cond_6
    return p2

    .line 3329
    :cond_7
    iget-object v0, p3, Lcom/uhf/api/cls/Reader$MsgObj;->dataLen:[B

    invoke-virtual {p0, v0, v1, v2}, Lcom/uhf/api/cls/Reader;->DataTransportRecv([BII)I

    move-result v0

    if-ne v0, v4, :cond_8

    return p2

    .line 3332
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p3, Lcom/uhf/api/cls/Reader$MsgObj;->dataLen:[B

    invoke-static {v3}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3334
    iget-object v3, p3, Lcom/uhf/api/cls/Reader$MsgObj;->opCode:[B

    invoke-virtual {p0, v3, v1, v2}, Lcom/uhf/api/cls/Reader;->DataTransportRecv([BII)I

    move-result v3

    if-ne v3, v4, :cond_9

    return p2

    .line 3337
    :cond_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p3, Lcom/uhf/api/cls/Reader$MsgObj;->opCode:[B

    invoke-static {v0}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3339
    iget-object v3, p3, Lcom/uhf/api/cls/Reader$MsgObj;->status:[B

    const/4 v7, 0x2

    invoke-virtual {p0, v3, v7, v2}, Lcom/uhf/api/cls/Reader;->DataTransportRecv([BII)I

    move-result v3

    if-ne v3, v4, :cond_a

    return p2

    .line 3342
    :cond_a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p3, Lcom/uhf/api/cls/Reader$MsgObj;->status:[B

    invoke-static {v0}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3344
    iget-object v3, p3, Lcom/uhf/api/cls/Reader$MsgObj;->dataLen:[B

    aget-byte v3, v3, v5

    if-lez v3, :cond_c

    .line 3345
    iget-object v3, p3, Lcom/uhf/api/cls/Reader$MsgObj;->data:[B

    iget-object v8, p3, Lcom/uhf/api/cls/Reader$MsgObj;->dataLen:[B

    aget-byte v8, v8, v5

    invoke-virtual {p0, v3, v8, v2}, Lcom/uhf/api/cls/Reader;->DataTransportRecv([BII)I

    move-result v3

    if-ne v3, v4, :cond_b

    return p2

    .line 3349
    :cond_b
    iget-object v3, p3, Lcom/uhf/api/cls/Reader$MsgObj;->dataLen:[B

    aget-byte v3, v3, v5

    new-array v3, v3, [B

    .line 3350
    iget-object v8, p3, Lcom/uhf/api/cls/Reader$MsgObj;->data:[B

    iget-object v9, p3, Lcom/uhf/api/cls/Reader$MsgObj;->dataLen:[B

    aget-byte v9, v9, v5

    invoke-static {v8, v5, v3, v5, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3351
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3354
    :cond_c
    iget-object v3, p3, Lcom/uhf/api/cls/Reader$MsgObj;->crc:[B

    invoke-virtual {p0, v3, v7, v2}, Lcom/uhf/api/cls/Reader;->DataTransportRecv([BII)I

    move-result v2

    if-ne v2, v4, :cond_d

    return p2

    .line 3357
    :cond_d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "revd:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p3, Lcom/uhf/api/cls/Reader$MsgObj;->crc:[B

    invoke-static {v0}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/uhf/api/cls/Reader;->toDlogAPI(Ljava/lang/String;)V

    .line 3359
    iget-object v0, p3, Lcom/uhf/api/cls/Reader$MsgObj;->crc:[B

    aget-byte v0, v0, v5

    and-int/2addr v0, v6

    shl-int/lit8 v0, v0, 0x8

    iget-object v2, p3, Lcom/uhf/api/cls/Reader$MsgObj;->crc:[B

    aget-byte v1, v2, v1

    and-int/2addr v1, v6

    or-int/2addr v0, v1

    int-to-short v0, v0

    .line 3361
    invoke-virtual {p3}, Lcom/uhf/api/cls/Reader$MsgObj;->getcheckcrcdata()[B

    move-result-object p3

    invoke-static {p3}, Lcom/uhf/api/cls/R2000_calibration;->calcCrc_short([B)S

    move-result p3

    if-eq p3, v0, :cond_f

    .line 3363
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->FlushDummyData2Mod()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    sget-object p3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq p1, p3, :cond_e

    .line 3364
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_IO_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    invoke-virtual {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->value()I

    move-result p1

    return p1

    :cond_e
    return p2

    .line 3370
    :cond_f
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq p1, p2, :cond_10

    .line 3371
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->FlushDummyData2Mod()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq p1, p2, :cond_10

    .line 3372
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_IO_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    invoke-virtual {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->value()I

    move-result p1

    return p1

    :cond_10
    return v5

    :cond_11
    :goto_0
    return p2
.end method

.method static synthetic access$000(Lcom/uhf/api/cls/Reader;I)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lcom/uhf/api/cls/Reader;->errhandle(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/GpiInfo_ST;Lcom/uhf/api/cls/GpiInfo_ST;)Z
    .locals 0

    .line 10
    invoke-direct {p0, p1, p2}, Lcom/uhf/api/cls/Reader;->GpiTriContains(Lcom/uhf/api/cls/GpiInfo_ST;Lcom/uhf/api/cls/GpiInfo_ST;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/uhf/api/cls/Reader;Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lcom/uhf/api/cls/Reader;->toDlogAPI(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/uhf/api/cls/Reader;Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lcom/uhf/api/cls/Reader;->ALOGS(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lcom/uhf/api/cls/Reader;->errhandle2(Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lcom/uhf/api/cls/Reader;->errhandle_IT(Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/uhf/api/cls/Reader;Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lcom/uhf/api/cls/Reader;->toDlog(Ljava/lang/String;)V

    return-void
.end method

.method public static bytes_Hexstr([B)Ljava/lang/String;
    .locals 6

    .line 2630
    new-instance v0, Ljava/lang/StringBuffer;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    const/4 v1, 0x0

    move v2, v1

    .line 2632
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    .line 2633
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 2634
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x2

    if-ge v4, v5, :cond_0

    .line 2635
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 2636
    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2638
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private bytestochars([B)[C
    .locals 3

    .line 1379
    array-length v0, p1

    new-array v0, v0, [C

    const/4 v1, 0x0

    .line 1381
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 1382
    aget-byte v2, p1, v1

    int-to-char v2, v2

    aput-char v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private charstobytes([C)[B
    .locals 4

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 1393
    :goto_0
    array-length v3, p1

    if-ge v1, v3, :cond_1

    .line 1394
    aget-char v3, p1, v1

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1399
    :cond_1
    new-array v1, v2, [B

    :goto_1
    if-ge v0, v2, :cond_2

    .line 1401
    aget-char v3, p1, v0

    int-to-byte v3, v3

    aput-byte v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-object v1
.end method

.method private errhandle(I)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 3562
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 3563
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v0, v1, :cond_1

    .line 3564
    iput p1, p0, Lcom/uhf/api/cls/Reader;->m_gError:I

    .line 3565
    iget-object p1, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-boolean p1, p1, Lcom/uhf/api/cls/BackReadOption;->IsFastRead:Z

    if-eqz p1, :cond_0

    const-wide/16 v1, 0x1f4

    .line 3567
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3572
    :catch_0
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    :cond_0
    const/4 p1, 0x0

    .line 3574
    iput-boolean p1, p0, Lcom/uhf/api/cls/Reader;->m_IsReadingForAll:Z

    .line 3575
    iget-object p1, p0, Lcom/uhf/api/cls/Reader;->readExceptionListeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_1

    .line 3576
    new-instance p1, Lcom/uhf/api/cls/Reader$Exceptionotify;

    invoke-direct {p1, p0, p0, v0}, Lcom/uhf/api/cls/Reader$Exceptionotify;-><init>(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)V

    .line 3577
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3578
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_1
    return-object v0
.end method

.method private errhandle2(Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 2

    .line 3586
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq p1, v0, :cond_1

    .line 3587
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-boolean v0, v0, Lcom/uhf/api/cls/BackReadOption;->IsFastRead:Z

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x1f4

    .line 3589
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3594
    :catch_0
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    :cond_0
    const/4 v0, 0x0

    .line 3596
    iput-boolean v0, p0, Lcom/uhf/api/cls/Reader;->m_IsReadingForAll:Z

    .line 3597
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->readExceptionListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 3598
    new-instance v0, Lcom/uhf/api/cls/Reader$Exceptionotify;

    invoke-direct {v0, p0, p0, p1}, Lcom/uhf/api/cls/Reader$Exceptionotify;-><init>(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)V

    .line 3599
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 3600
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_1
    return-object p1
.end method

.method private errhandle_IT(Lcom/uhf/api/cls/Reader$READER_ERR;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 4436
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq p1, v0, :cond_5

    .line 4437
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 4439
    :cond_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_S2:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v0, v1, :cond_1

    .line 4440
    iput-boolean v2, p0, Lcom/uhf/api/cls/Reader;->isIT_S2_run:Z

    goto :goto_1

    .line 4441
    :cond_1
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7v2:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v0, v1, :cond_4

    .line 4442
    :cond_2
    iput-boolean v2, p0, Lcom/uhf/api/cls/Reader;->isIT_E7_run:Z

    goto :goto_1

    .line 4438
    :cond_3
    :goto_0
    iput-boolean v2, p0, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    .line 4444
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4445
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->readExceptionListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_5

    .line 4446
    new-instance v0, Lcom/uhf/api/cls/Reader$Exceptionotify;

    invoke-direct {v0, p0, p0, p1}, Lcom/uhf/api/cls/Reader$Exceptionotify;-><init>(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader$READER_ERR;)V

    .line 4447
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 4448
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_5
    return-object p1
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
.method public AsyncGetNextTag(Lcom/uhf/api/cls/Reader$TAGINFO;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 10

    .line 2720
    monitor-enter p0

    const/16 v0, 0x1f4

    :try_start_0
    new-array v0, v0, [B

    .line 2723
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {v1, v2, v0}, Lcom/uhf/api/cls/JniModuleAPI;->AsyncGetNextTag_BaseType(I[B)I

    move-result v1

    .line 2724
    invoke-static {v1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 2726
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v2, :cond_0

    .line 2728
    aget-byte v2, v0, v3

    iput v2, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->ReadCnt:I

    const/4 v2, 0x1

    .line 2729
    aget-byte v4, v0, v2

    iput v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->RSSI:I

    const/4 v4, 0x3

    const/4 v5, 0x2

    .line 2730
    aget-byte v6, v0, v5

    iput-byte v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->AntennaID:B

    .line 2731
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    const/4 v6, 0x4

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0x10

    shl-int/2addr v6, v7

    or-int/2addr v4, v6

    const/4 v6, 0x5

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v8, 0x8

    shl-int/2addr v6, v8

    or-int/2addr v4, v6

    const/4 v6, 0x6

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v4, v6

    iput v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->Frequency:I

    const/4 v4, 0x7

    .line 2734
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    aget-byte v6, v0, v8

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v7

    or-int/2addr v4, v6

    const/16 v6, 0x9

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v8

    or-int/2addr v4, v6

    const/16 v6, 0xa

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v4, v6

    iput v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->TimeStamp:I

    const/16 v4, 0xb

    .line 2737
    iget-object v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->Res:[B

    const/16 v9, 0xc

    aget-byte v4, v0, v4

    aput-byte v4, v6, v3

    .line 2738
    iget-object v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->Res:[B

    const/16 v6, 0xd

    aget-byte v9, v0, v9

    aput-byte v9, v4, v2

    .line 2739
    aget-byte v4, v0, v6

    and-int/lit16 v4, v4, 0xff

    shl-int/2addr v4, v8

    const/16 v6, 0xe

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v4, v6

    const/16 v6, 0xf

    .line 2741
    iget-object v9, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    aget-byte v6, v0, v6

    aput-byte v6, v9, v3

    .line 2742
    iget-object v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    const/16 v9, 0x11

    aget-byte v7, v0, v7

    aput-byte v7, v6, v2

    .line 2743
    new-array v6, v4, [B

    iput-object v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    int-to-short v6, v4

    .line 2744
    iput-short v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->Epclen:S

    .line 2745
    iget-object v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    invoke-static {v0, v9, v6, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v9, v4

    .line 2747
    iget-object v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->CRC:[B

    add-int/lit8 v6, v9, 0x1

    aget-byte v7, v0, v9

    aput-byte v7, v4, v3

    .line 2748
    iget-object v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->CRC:[B

    add-int/lit8 v7, v6, 0x1

    aget-byte v6, v0, v6

    aput-byte v6, v4, v2

    add-int/lit8 v2, v7, 0x1

    .line 2749
    aget-byte v4, v0, v7

    invoke-static {v4}, Lcom/uhf/api/cls/Reader$SL_TagProtocol;->valueOf(I)Lcom/uhf/api/cls/Reader$SL_TagProtocol;

    move-result-object v4

    iput-object v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->protocol:Lcom/uhf/api/cls/Reader$SL_TagProtocol;

    .line 2750
    aget-byte v4, v0, v2

    and-int/lit16 v4, v4, 0xff

    shl-int/2addr v4, v8

    add-int/lit8 v6, v2, 0x1

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v4, v6

    add-int/2addr v2, v5

    .line 2752
    new-array v5, v4, [B

    iput-object v5, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    int-to-short v5, v4

    .line 2753
    iput-short v5, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    if-lez v4, :cond_0

    .line 2755
    iget-object p1, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    invoke-static {v0, v2, p1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2760
    :cond_0
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    .line 2761
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public AsyncGetTagCount([I)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 2687
    monitor-enter p0

    .line 2688
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1, p1}, Lcom/uhf/api/cls/JniModuleAPI;->AsyncGetTagCount(I[I)I

    move-result p1

    .line 2690
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 2691
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 2692
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 2669
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AsyncStartReading- [] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/uhf/api/cls/Reader;->toDlogAPI(Ljava/lang/String;)V

    .line 2670
    monitor-enter p0

    .line 2671
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/uhf/api/cls/JniModuleAPI;->AsyncStartReading(I[III)I

    move-result p1

    .line 2672
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 2673
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 2674
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public AsyncStartReading_IT(Lcom/uhf/api/cls/Reader$IT_MODE;[III)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 2

    .line 3857
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AsyncStartReading_IT:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/uhf/api/cls/Reader$IT_MODE;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " l:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " o:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/uhf/api/cls/Reader;->toDlogAPI(Ljava/lang/String;)V

    .line 3858
    iput-object p1, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    .line 3859
    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-eq p1, v0, :cond_4

    iget-object p1, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 3861
    :cond_0
    iget-object p1, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne p1, v0, :cond_1

    .line 3862
    invoke-direct {p0, p2, p3, p4}, Lcom/uhf/api/cls/Reader;->AsyncStartReading_IT_E7([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    return-object p1

    .line 3863
    :cond_1
    iget-object p1, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7v2:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne p1, v0, :cond_2

    .line 3864
    invoke-direct {p0, p2, p3, p4}, Lcom/uhf/api/cls/Reader;->AsyncStartReading_IT_E7v2([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    return-object p1

    .line 3865
    :cond_2
    iget-object p1, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7StopP:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne p1, v0, :cond_3

    .line 3866
    invoke-virtual {p0, p2, p3, p4}, Lcom/uhf/api/cls/Reader;->AsyncStartReading_IT_CT_StopP([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    return-object p1

    .line 3868
    :cond_3
    invoke-direct {p0, p2, p3, p4}, Lcom/uhf/api/cls/Reader;->AsyncStartReading_IT_S2([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    return-object p1

    .line 3860
    :cond_4
    :goto_0
    invoke-virtual {p0, p2, p3, p4}, Lcom/uhf/api/cls/Reader;->AsyncStartReading_IT_CT([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    return-object p1
.end method

.method public AsyncStartReading_IT_CT([III)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Lcom/uhf/api/cls/Reader$Region_Conf;

    .line 3878
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 3880
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    const/4 v4, 0x0

    if-ne v2, v3, :cond_11

    .line 3881
    aget-object v2, v1, v4

    sget-object v3, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NA:Lcom/uhf/api/cls/Reader$Region_Conf;

    if-eq v2, v3, :cond_0

    aget-object v2, v1, v4

    sget-object v3, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC:Lcom/uhf/api/cls/Reader$Region_Conf;

    if-ne v2, v3, :cond_11

    .line 3882
    :cond_0
    new-instance v2, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    invoke-direct {v2, p0}, Lcom/uhf/api/cls/Reader$HoptableData_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 3883
    sget-object v3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_HOPTABLE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v3, v2}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v3

    .line 3888
    sget-object v5, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v3, v5, :cond_11

    .line 3889
    aget-object v5, v1, v4

    sget-object v6, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NA:Lcom/uhf/api/cls/Reader$Region_Conf;

    if-ne v5, v6, :cond_8

    .line 3890
    iget v1, v2, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    const/16 v5, 0x32

    if-ne v1, v5, :cond_1

    move v5, v0

    goto :goto_3

    .line 3892
    :cond_1
    iget v1, v2, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    iget-object v5, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_NA:[I

    array-length v5, v5

    if-ne v1, v5, :cond_6

    move v1, v4

    move v5, v1

    .line 3894
    :goto_0
    iget v6, v2, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    if-ge v1, v6, :cond_7

    move v6, v4

    .line 3896
    :goto_1
    iget-object v7, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_NA:[I

    array-length v7, v7

    if-ge v6, v7, :cond_3

    .line 3897
    iget-object v7, v2, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    aget v7, v7, v1

    iget-object v8, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_NA:[I

    aget v8, v8, v6

    if-ne v7, v8, :cond_2

    move v6, v0

    goto :goto_2

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    move v6, v4

    :goto_2
    if-nez v6, :cond_4

    goto :goto_3

    .line 3907
    :cond_4
    iget v6, v2, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    sub-int/2addr v6, v0

    if-ne v1, v6, :cond_5

    move v5, v0

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_6
    move v5, v4

    :cond_7
    :goto_3
    if-eqz v5, :cond_10

    .line 3913
    new-instance v1, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    invoke-direct {v1, p0}, Lcom/uhf/api/cls/Reader$HoptableData_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 3914
    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_NA:[I

    array-length v2, v2

    iput v2, v1, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    .line 3915
    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_NA:[I

    iput-object v2, v1, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    .line 3917
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_HOPTABLE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v3

    .line 3919
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v3, v1, :cond_10

    return-object v3

    .line 3924
    :cond_8
    aget-object v1, v1, v4

    sget-object v5, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC:Lcom/uhf/api/cls/Reader$Region_Conf;

    if-ne v1, v5, :cond_10

    .line 3925
    iget v1, v2, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    const/16 v5, 0x10

    if-ne v1, v5, :cond_9

    move v5, v0

    goto :goto_7

    .line 3927
    :cond_9
    iget v1, v2, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    iget-object v5, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_cn:[I

    array-length v5, v5

    if-ne v1, v5, :cond_e

    move v1, v4

    move v5, v1

    .line 3928
    :goto_4
    iget v6, v2, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    if-ge v1, v6, :cond_f

    move v6, v4

    .line 3930
    :goto_5
    iget-object v7, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_NA:[I

    array-length v7, v7

    if-ge v6, v7, :cond_b

    .line 3931
    iget-object v7, v2, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    aget v7, v7, v1

    iget-object v8, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_NA:[I

    aget v8, v8, v6

    if-ne v7, v8, :cond_a

    move v6, v0

    goto :goto_6

    :cond_a
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    :cond_b
    move v6, v4

    :goto_6
    if-nez v6, :cond_c

    goto :goto_7

    .line 3941
    :cond_c
    iget v6, v2, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    sub-int/2addr v6, v0

    if-ne v1, v6, :cond_d

    move v5, v0

    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_e
    move v5, v4

    :cond_f
    :goto_7
    if-eqz v5, :cond_10

    .line 3947
    new-instance v1, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    invoke-direct {v1, p0}, Lcom/uhf/api/cls/Reader$HoptableData_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 3948
    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_cn:[I

    array-length v2, v2

    iput v2, v1, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    .line 3949
    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_fres_cn:[I

    iput-object v2, v1, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    .line 3951
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_HOPTABLE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v3

    .line 3953
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v3, v1, :cond_10

    return-object v3

    .line 3959
    :cond_10
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v3, v1, :cond_11

    return-object v3

    .line 3966
    :cond_11
    iput-object p1, p0, Lcom/uhf/api/cls/Reader;->pants:[I

    .line 3967
    iput p2, p0, Lcom/uhf/api/cls/Reader;->pantcnt:I

    .line 3968
    iput p3, p0, Lcom/uhf/api/cls/Reader;->poption:I

    .line 3970
    new-instance v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    invoke-direct {v1, p0}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    const-string v2, "Reader/Ex10fastmode"

    .line 3971
    iput-object v2, v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    const/16 v2, 0x16

    new-array v3, v2, [B

    new-array v2, v2, [B

    .line 3974
    iput-object v2, v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 3975
    sget-object v5, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v5, v1}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 3976
    aget-byte v2, v2, v4

    iput v2, p0, Lcom/uhf/api/cls/Reader;->isExfastmode:I

    .line 3978
    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v5, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v2, v5, :cond_12

    aput-byte v0, v3, v4

    goto :goto_8

    :cond_12
    aput-byte v4, v3, v4

    :goto_8
    const/16 v2, 0x14

    aput-byte v2, v3, v0

    move v5, v4

    :goto_9
    if-ge v5, v2, :cond_13

    add-int/lit8 v6, v5, 0x2

    .line 3986
    aput-byte v4, v3, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 3987
    :cond_13
    iput-object v3, v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 3988
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 3990
    invoke-virtual {p0, p1, p2, p3}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 3992
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->Reset_IT_CT()V

    .line 3993
    iput-boolean v0, p0, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    .line 3995
    new-instance p2, Lcom/uhf/api/cls/Reader$IT_CT_notify;

    invoke-direct {p2, p0, p0}, Lcom/uhf/api/cls/Reader$IT_CT_notify;-><init>(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader;)V

    .line 3996
    new-instance p3, Ljava/lang/Thread;

    invoke-direct {p3, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p3, p0, Lcom/uhf/api/cls/Reader;->IT_CT_thread:Ljava/lang/Thread;

    .line 3997
    iget p2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_step_init:I

    iput p2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    .line 3998
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    return-object p1
.end method

.method public AsyncStartReading_IT_CT_StopP([III)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 7

    .line 4005
    iput-object p1, p0, Lcom/uhf/api/cls/Reader;->pants:[I

    .line 4006
    iput p2, p0, Lcom/uhf/api/cls/Reader;->pantcnt:I

    .line 4007
    iput p3, p0, Lcom/uhf/api/cls/Reader;->poption:I

    .line 4009
    new-instance v0, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    invoke-direct {v0, p0}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    const-string v1, "Reader/Ex10fastmode"

    .line 4010
    iput-object v1, v0, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    const/16 v1, 0x16

    new-array v2, v1, [B

    new-array v1, v1, [B

    .line 4013
    iput-object v1, v0, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 4014
    sget-object v3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v3, v0}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    const/4 v3, 0x0

    .line 4015
    aget-byte v1, v1, v3

    iput v1, p0, Lcom/uhf/api/cls/Reader;->isExfastmode:I

    const/4 v1, 0x1

    aput-byte v1, v2, v3

    const/16 v4, 0x14

    aput-byte v4, v2, v1

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_0

    add-int/lit8 v6, v5, 0x2

    .line 4020
    aput-byte v3, v2, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 4021
    :cond_0
    iput-object v2, v0, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 4022
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v0}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 4024
    invoke-virtual {p0, p1, p2, p3}, Lcom/uhf/api/cls/Reader;->AsyncStartReading([III)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 4026
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->Reset_IT_CT()V

    .line 4027
    iput-boolean v1, p0, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    .line 4029
    new-instance p2, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;

    invoke-direct {p2, p0, p0}, Lcom/uhf/api/cls/Reader$IT_CT_StopP_notify;-><init>(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader;)V

    .line 4030
    new-instance p3, Ljava/lang/Thread;

    invoke-direct {p3, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p3, p0, Lcom/uhf/api/cls/Reader;->IT_CT_thread:Ljava/lang/Thread;

    const/4 p2, 0x4

    .line 4031
    iput p2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    .line 4032
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    return-object p1
.end method

.method public AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    const-string v0, "AsyncStopReading"

    .line 2678
    invoke-direct {p0, v0}, Lcom/uhf/api/cls/Reader;->toDlogAPI(Ljava/lang/String;)V

    .line 2679
    monitor-enter p0

    .line 2680
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/uhf/api/cls/JniModuleAPI;->AsyncStopReading(I)I

    move-result v0

    .line 2681
    invoke-static {v0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 2682
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 2683
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public AsyncStopReading_IT()Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 7

    .line 4333
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_8

    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v0, v1, :cond_0

    goto :goto_3

    .line 4363
    :cond_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-eq v0, v1, :cond_5

    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7v2:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v0, v1, :cond_1

    goto :goto_1

    .line 4380
    :cond_1
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_S2:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v0, v1, :cond_3

    .line 4381
    iput-boolean v2, p0, Lcom/uhf/api/cls/Reader;->isIT_S2_run:Z

    .line 4382
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 4383
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->IT_S2_thread:Ljava/lang/Thread;

    if-eqz v1, :cond_2

    .line 4385
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 4388
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_2
    :goto_0
    return-object v0

    .line 4392
    :cond_3
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7StopP:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v0, v1, :cond_4

    .line 4393
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading_IT_CT()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    return-object v0

    .line 4395
    :cond_4
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OP_INVALID:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object v0

    .line 4364
    :cond_5
    :goto_1
    iput-boolean v2, p0, Lcom/uhf/api/cls/Reader;->isIT_E7_run:Z

    .line 4366
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 4367
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->IT_E7_thread:Ljava/lang/Thread;

    if-eqz v1, :cond_6

    .line 4369
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v1

    .line 4372
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 4375
    :cond_6
    :goto_2
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->pants:[I

    iget v2, p0, Lcom/uhf/api/cls/Reader;->IT_E7_centrefre:I

    iget v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_pow:I

    invoke-virtual {p0, v1, v2, v3}, Lcom/uhf/api/cls/Reader;->SetFilterSessioninTargetA([III)I

    .line 4376
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v2, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7v2:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v1, v2, :cond_7

    .line 4377
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->pants:[I

    iget v2, p0, Lcom/uhf/api/cls/Reader;->IT_E7_lowfre:I

    iget v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_pow:I

    invoke-virtual {p0, v1, v2, v3}, Lcom/uhf/api/cls/Reader;->SetFilterSessioninTargetA([III)I

    .line 4378
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->pants:[I

    iget v2, p0, Lcom/uhf/api/cls/Reader;->IT_E7_highfre:I

    iget v3, p0, Lcom/uhf/api/cls/Reader;->IT_E7_pow:I

    invoke-virtual {p0, v1, v2, v3}, Lcom/uhf/api/cls/Reader;->SetFilterSessioninTargetA([III)I

    :cond_7
    return-object v0

    .line 4335
    :cond_8
    :goto_3
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading_IT_CT()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 4338
    new-instance v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    invoke-direct {v1, p0}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    const-string v3, "Reader/Ex10fastmode"

    .line 4339
    iput-object v3, v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    const/16 v3, 0x16

    new-array v3, v3, [B

    .line 4343
    iget v4, p0, Lcom/uhf/api/cls/Reader;->isExfastmode:I

    const/16 v5, 0x14

    const/4 v6, 0x1

    if-nez v4, :cond_a

    aput-byte v2, v3, v2

    aput-byte v5, v3, v6

    move v4, v2

    :goto_4
    if-ge v4, v5, :cond_9

    add-int/lit8 v6, v4, 0x2

    .line 4348
    aput-byte v2, v3, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 4349
    :cond_9
    iput-object v3, v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 4350
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    goto :goto_6

    :cond_a
    aput-byte v6, v3, v2

    aput-byte v5, v3, v6

    move v4, v2

    :goto_5
    if-ge v4, v5, :cond_b

    add-int/lit8 v6, v4, 0x2

    .line 4357
    aput-byte v2, v3, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 4358
    :cond_b
    iput-object v3, v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 4359
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    :goto_6
    return-object v0
.end method

.method public AsyncStopReading_IT_CT()Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 2

    const/4 v0, 0x0

    .line 4319
    iput-boolean v0, p0, Lcom/uhf/api/cls/Reader;->isIT_CT_run:Z

    .line 4320
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 4321
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->IT_CT_thread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    .line 4323
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 4326
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_0
    :goto_0
    return-object v0
.end method

.method public BlockErase(IIII[BS)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 8

    .line 1754
    monitor-enter p0

    .line 1755
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move v7, p6

    invoke-virtual/range {v0 .. v7}, Lcom/uhf/api/cls/JniModuleAPI;->BlockErase(IIIII[BS)I

    move-result p1

    .line 1756
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1757
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1758
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public BlockPermaLock(IIII[B[BS)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 11

    move-object v1, p0

    .line 1745
    monitor-enter p0

    .line 1746
    :try_start_0
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v0, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v3, 0x0

    aget v3, v0, v3

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v10, p7

    invoke-virtual/range {v2 .. v10}, Lcom/uhf/api/cls/JniModuleAPI;->BlockPermaLock(IIIII[B[BS)I

    move-result v0

    .line 1747
    invoke-static {v0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 1748
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1749
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public CloseReader()V
    .locals 3

    const-string v0, "CloseReader-"

    .line 1485
    invoke-direct {p0, v0}, Lcom/uhf/api/cls/Reader;->toDlogAPI(Ljava/lang/String;)V

    .line 1486
    monitor-enter p0

    .line 1487
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/uhf/api/cls/JniModuleAPI;->CloseReader(I)V

    const-string v0, ""

    .line 1488
    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->addr:Ljava/lang/String;

    .line 1489
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    aput v2, v0, v2

    .line 1490
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->readListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1491
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->readExceptionListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1492
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->gpitriListener:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1493
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->gpitriboundListener:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1494
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public CustomCmd(ILcom/uhf/api/cls/Reader$CustomCmdType;Ljava/lang/Object;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 19

    move-object/from16 v1, p0

    .line 1786
    monitor-enter p0

    .line 1788
    :try_start_0
    sget-object v0, Lcom/uhf/api/cls/Reader$1;->$SwitchMap$com$uhf$api$cls$Reader$CustomCmdType:[I

    invoke-virtual/range {p2 .. p2}, Lcom/uhf/api/cls/Reader$CustomCmdType;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/16 v2, 0xb

    const/4 v3, 0x6

    const/4 v4, 0x1

    const/4 v5, 0x7

    const/4 v6, 0x5

    const v7, 0xff00

    const/4 v8, 0x0

    const/4 v9, 0x4

    const/16 v10, 0x8

    if-eq v0, v4, :cond_4

    const/4 v11, 0x2

    if-eq v0, v11, :cond_3

    const/4 v12, 0x3

    if-eq v0, v12, :cond_2

    if-eq v0, v9, :cond_1

    if-eq v0, v6, :cond_0

    .line 1855
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OP_NOT_SUPPORTED:Lcom/uhf/api/cls/Reader$READER_ERR;

    monitor-exit p0

    return-object v0

    .line 1848
    :cond_0
    move-object/from16 v0, p3

    check-cast v0, Lcom/uhf/api/cls/Reader$NXP_U8_InventoryModePara;

    .line 1849
    iget-object v0, v0, Lcom/uhf/api/cls/Reader$NXP_U8_InventoryModePara;->Mode:[B

    new-array v2, v4, [B

    :goto_0
    move-object/from16 v17, v0

    move-object/from16 v18, v2

    goto/16 :goto_1

    :cond_1
    new-array v0, v6, [B

    new-array v3, v6, [B

    .line 1838
    move-object/from16 v5, p3

    check-cast v5, Lcom/uhf/api/cls/Reader$NXPEASAlarmPara;

    .line 1839
    iget-byte v6, v5, Lcom/uhf/api/cls/Reader$NXPEASAlarmPara;->DR:B

    aput-byte v6, v0, v8

    .line 1840
    iput-byte v2, v5, Lcom/uhf/api/cls/Reader$NXPEASAlarmPara;->MC:B

    aput-byte v2, v0, v4

    .line 1841
    iget-byte v2, v5, Lcom/uhf/api/cls/Reader$NXPEASAlarmPara;->TrExt:B

    aput-byte v2, v0, v11

    .line 1842
    iget-short v2, v5, Lcom/uhf/api/cls/Reader$NXPEASAlarmPara;->TimeOut:S

    and-int/2addr v2, v7

    shr-int/2addr v2, v10

    int-to-byte v2, v2

    aput-byte v2, v0, v12

    .line 1843
    iget-short v2, v5, Lcom/uhf/api/cls/Reader$NXPEASAlarmPara;->TimeOut:S

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v9

    move-object/from16 v17, v0

    move-object/from16 v18, v3

    goto/16 :goto_1

    :cond_2
    new-array v0, v5, [B

    new-array v2, v5, [B

    .line 1828
    move-object/from16 v4, p3

    check-cast v4, Lcom/uhf/api/cls/Reader$NXPChangeEASPara;

    .line 1829
    iget-object v5, v4, Lcom/uhf/api/cls/Reader$NXPChangeEASPara;->AccessPwd:[B

    invoke-static {v5, v8, v0, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1830
    iget v5, v4, Lcom/uhf/api/cls/Reader$NXPChangeEASPara;->isSet:I

    int-to-byte v5, v5

    aput-byte v5, v0, v9

    .line 1831
    iget-short v5, v4, Lcom/uhf/api/cls/Reader$NXPChangeEASPara;->TimeOut:S

    and-int/2addr v5, v7

    shr-int/2addr v5, v10

    int-to-byte v5, v5

    aput-byte v5, v0, v6

    .line 1832
    iget-short v4, v4, Lcom/uhf/api/cls/Reader$NXPChangeEASPara;->TimeOut:S

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    goto :goto_0

    :cond_3
    new-array v0, v5, [B

    new-array v2, v5, [B

    .line 1818
    move-object/from16 v4, p3

    check-cast v4, Lcom/uhf/api/cls/Reader$ALIENHiggs3BlockReadLockPara;

    .line 1819
    iget-object v5, v4, Lcom/uhf/api/cls/Reader$ALIENHiggs3BlockReadLockPara;->AccessPwd:[B

    invoke-static {v5, v8, v0, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1820
    iget-byte v5, v4, Lcom/uhf/api/cls/Reader$ALIENHiggs3BlockReadLockPara;->BlkBits:B

    aput-byte v5, v0, v9

    .line 1821
    iget-short v5, v4, Lcom/uhf/api/cls/Reader$ALIENHiggs3BlockReadLockPara;->TimeOut:S

    and-int/2addr v5, v7

    shr-int/2addr v5, v10

    int-to-byte v5, v5

    aput-byte v5, v0, v6

    .line 1822
    iget-short v4, v4, Lcom/uhf/api/cls/Reader$ALIENHiggs3BlockReadLockPara;->TimeOut:S

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    goto :goto_0

    .line 1790
    :cond_4
    move-object/from16 v0, p3

    check-cast v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;

    const/16 v4, 0x16

    new-array v4, v4, [B

    const/16 v11, 0xa

    new-array v12, v11, [B

    .line 1793
    iget-object v13, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->AccessPwd:[B

    invoke-static {v13, v8, v4, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1794
    iget v13, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->CmdType:I

    const/high16 v14, -0x1000000

    and-int/2addr v13, v14

    shr-int/lit8 v13, v13, 0x18

    int-to-byte v13, v13

    aput-byte v13, v4, v9

    .line 1795
    iget v9, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->CmdType:I

    const/high16 v13, 0xff0000

    and-int/2addr v9, v13

    const/16 v15, 0x10

    shr-int/2addr v9, v15

    int-to-byte v9, v9

    aput-byte v9, v4, v6

    .line 1796
    iget v6, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->CmdType:I

    and-int/2addr v6, v7

    shr-int/2addr v6, v10

    int-to-byte v6, v6

    aput-byte v6, v4, v3

    .line 1797
    iget v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->CmdType:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v4, v5

    .line 1798
    iget v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->MemType:I

    and-int/2addr v3, v14

    shr-int/lit8 v3, v3, 0x18

    int-to-byte v3, v3

    aput-byte v3, v4, v10

    const/16 v3, 0x9

    .line 1799
    iget v5, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->MemType:I

    and-int/2addr v5, v13

    shr-int/2addr v5, v15

    int-to-byte v5, v5

    aput-byte v5, v4, v3

    .line 1800
    iget v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->MemType:I

    and-int/2addr v3, v7

    shr-int/2addr v3, v10

    int-to-byte v3, v3

    aput-byte v3, v4, v11

    .line 1801
    iget v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->MemType:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    const/16 v2, 0xc

    .line 1802
    iget v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->PersistType:I

    and-int/2addr v3, v14

    shr-int/lit8 v3, v3, 0x18

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    const/16 v2, 0xd

    .line 1803
    iget v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->PersistType:I

    and-int/2addr v3, v13

    shr-int/2addr v3, v15

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    const/16 v2, 0xe

    .line 1804
    iget v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->PersistType:I

    and-int/2addr v3, v7

    shr-int/2addr v3, v10

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    const/16 v2, 0xf

    .line 1805
    iget v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->PersistType:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    .line 1806
    iget v2, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->RangeType:I

    and-int/2addr v2, v14

    shr-int/lit8 v2, v2, 0x18

    int-to-byte v2, v2

    aput-byte v2, v4, v15

    const/16 v2, 0x11

    .line 1807
    iget v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->RangeType:I

    and-int/2addr v3, v13

    shr-int/2addr v3, v15

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    const/16 v2, 0x12

    .line 1808
    iget v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->RangeType:I

    and-int/2addr v3, v7

    shr-int/2addr v3, v10

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    const/16 v2, 0x13

    .line 1809
    iget v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->RangeType:I

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    const/16 v2, 0x14

    .line 1811
    iget-short v3, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->TimeOut:S

    and-int/2addr v3, v7

    shr-int/2addr v3, v10

    int-to-byte v3, v3

    aput-byte v3, v4, v2

    const/16 v2, 0x15

    .line 1812
    iget-short v0, v0, Lcom/uhf/api/cls/Reader$IMPINJM4QtPara;->TimeOut:S

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    aput-byte v0, v4, v2

    move-object/from16 v17, v4

    move-object/from16 v18, v12

    .line 1857
    :goto_1
    iget-object v13, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v0, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v14, v0, v8

    invoke-virtual/range {p2 .. p2}, Lcom/uhf/api/cls/Reader$CustomCmdType;->value()I

    move-result v16

    move/from16 v15, p1

    invoke-virtual/range {v13 .. v18}, Lcom/uhf/api/cls/JniModuleAPI;->CustomCmd_BaseType(III[B[B)I

    move-result v0

    .line 1858
    invoke-static {v0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 1860
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1861
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public CustomCmd_BaseType(II[B[B)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 6

    .line 1865
    monitor-enter p0

    .line 1866
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    move v2, p1

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/uhf/api/cls/JniModuleAPI;->CustomCmd_BaseType(III[B[B)I

    move-result p1

    .line 1867
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1868
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1869
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public DataTransportRecv([BII)I
    .locals 3

    .line 2899
    monitor-enter p0

    .line 2900
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/uhf/api/cls/JniModuleAPI;->DataTransportRecv(I[BII)I

    move-result p1

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    .line 2901
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public DataTransportSend([BII)I
    .locals 3

    .line 2892
    monitor-enter p0

    .line 2893
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/uhf/api/cls/JniModuleAPI;->DataTransportSend(I[BII)I

    move-result p1

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    .line 2894
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public EraseDataOnReader()Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 1762
    monitor-enter p0

    .line 1763
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/uhf/api/cls/JniModuleAPI;->EraseDataOnReader(I)I

    move-result v0

    .line 1764
    invoke-static {v0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 1765
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1766
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method FlushDummyData2Mod()Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 5

    const/16 v0, 0xff

    new-array v1, v0, [B

    const/4 v2, -0x1

    const/4 v3, 0x0

    aput-byte v2, v1, v3

    const/4 v2, -0x6

    const/4 v4, 0x1

    aput-byte v2, v1, v4

    const/4 v2, 0x2

    aput-byte v3, v1, v2

    const/4 v2, 0x3

    :goto_0
    if-ge v2, v0, :cond_0

    .line 3000
    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/16 v2, 0x7d0

    .line 3002
    invoke-virtual {p0, v1, v0, v2}, Lcom/uhf/api/cls/Reader;->DataTransportSend([BII)I

    .line 3004
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object v0
.end method

.method public GetGPI(I[I)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 1881
    monitor-enter p0

    .line 1882
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1, p1, p2}, Lcom/uhf/api/cls/JniModuleAPI;->GetGPI(II[I)I

    move-result p1

    .line 1883
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1884
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1885
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public GetGPIEx(Lcom/uhf/api/cls/GpiInfo_ST;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 6

    .line 1889
    monitor-enter p0

    const/16 v0, 0x1f4

    :try_start_0
    new-array v0, v0, [B

    .line 1891
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {v1, v2, v0}, Lcom/uhf/api/cls/JniModuleAPI;->GetGPIEx_BaseType(I[B)I

    move-result v1

    .line 1892
    invoke-static {v1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 1893
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v2, :cond_0

    .line 1894
    aget-byte v2, v0, v3

    iput v2, p1, Lcom/uhf/api/cls/GpiInfo_ST;->gpiCount:I

    .line 1895
    :goto_0
    iget v2, p1, Lcom/uhf/api/cls/GpiInfo_ST;->gpiCount:I

    if-ge v3, v2, :cond_0

    .line 1896
    iget-object v2, p1, Lcom/uhf/api/cls/GpiInfo_ST;->gpiStats:[Lcom/uhf/api/cls/GpiState_ST;

    aget-object v2, v2, v3

    mul-int/lit8 v4, v3, 0x2

    add-int/lit8 v5, v4, 0x1

    aget-byte v5, v0, v5

    iput v5, v2, Lcom/uhf/api/cls/GpiState_ST;->GpiId:I

    .line 1897
    iget-object v2, p1, Lcom/uhf/api/cls/GpiInfo_ST;->gpiStats:[Lcom/uhf/api/cls/GpiState_ST;

    aget-object v2, v2, v3

    add-int/lit8 v4, v4, 0x2

    aget-byte v4, v0, v4

    iput v4, v2, Lcom/uhf/api/cls/GpiState_ST;->State:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1900
    :cond_0
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    .line 1901
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public GetHardwareDetails(Lcom/uhf/api/cls/Reader$HardwareDetails;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 5

    .line 1447
    monitor-enter p0

    const/16 v0, 0x1f4

    :try_start_0
    new-array v0, v0, [B

    .line 1449
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {v1, v2, v0}, Lcom/uhf/api/cls/JniModuleAPI;->GetHardwareDetails_BaseType(I[B)I

    move-result v1

    .line 1450
    invoke-static {v1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 1451
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v2, :cond_6

    .line 1452
    aget-byte v2, v0, v3

    invoke-static {v2}, Lcom/uhf/api/cls/Reader$Module_Type;->valueOf(I)Lcom/uhf/api/cls/Reader$Module_Type;

    move-result-object v2

    iput-object v2, p1, Lcom/uhf/api/cls/Reader$HardwareDetails;->module:Lcom/uhf/api/cls/Reader$Module_Type;

    const/4 v2, 0x1

    .line 1454
    aget-byte v3, v0, v2

    const/4 v4, 0x2

    if-eqz v3, :cond_5

    if-eq v3, v2, :cond_4

    if-eq v3, v4, :cond_3

    const/4 v2, 0x3

    if-eq v3, v2, :cond_2

    const/4 v2, 0x4

    if-eq v3, v2, :cond_1

    const/4 v2, 0x5

    if-eq v3, v2, :cond_0

    goto :goto_0

    .line 1471
    :cond_0
    sget-object v2, Lcom/uhf/api/cls/Reader$MaindBoard_Type;->MAINBOARD_ARM9_WIFI:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    iput-object v2, p1, Lcom/uhf/api/cls/Reader$HardwareDetails;->board:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    goto :goto_0

    .line 1468
    :cond_1
    sget-object v2, Lcom/uhf/api/cls/Reader$MaindBoard_Type;->MAINBOARD_ARM9:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    iput-object v2, p1, Lcom/uhf/api/cls/Reader$HardwareDetails;->board:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    goto :goto_0

    .line 1465
    :cond_2
    sget-object v2, Lcom/uhf/api/cls/Reader$MaindBoard_Type;->MAINBOARD_WIFI:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    iput-object v2, p1, Lcom/uhf/api/cls/Reader$HardwareDetails;->board:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    goto :goto_0

    .line 1462
    :cond_3
    sget-object v2, Lcom/uhf/api/cls/Reader$MaindBoard_Type;->MAINBOARD_SERIAL:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    iput-object v2, p1, Lcom/uhf/api/cls/Reader$HardwareDetails;->board:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    goto :goto_0

    .line 1459
    :cond_4
    sget-object v2, Lcom/uhf/api/cls/Reader$MaindBoard_Type;->MAINBOARD_ARM7:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    iput-object v2, p1, Lcom/uhf/api/cls/Reader$HardwareDetails;->board:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    goto :goto_0

    .line 1456
    :cond_5
    sget-object v2, Lcom/uhf/api/cls/Reader$MaindBoard_Type;->MAINBOARD_NONE:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    iput-object v2, p1, Lcom/uhf/api/cls/Reader$HardwareDetails;->board:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    .line 1474
    :goto_0
    aget-byte v0, v0, v4

    invoke-static {v0}, Lcom/uhf/api/cls/Reader$Reader_Type;->valueOf(I)Lcom/uhf/api/cls/Reader$Reader_Type;

    move-result-object v0

    iput-object v0, p1, Lcom/uhf/api/cls/Reader$HardwareDetails;->logictype:Lcom/uhf/api/cls/Reader$Reader_Type;

    .line 1475
    iget v0, p0, Lcom/uhf/api/cls/Reader;->port:I

    iput v0, p1, Lcom/uhf/api/cls/Reader$HardwareDetails;->antportnumbers:I

    .line 1477
    :cond_6
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    .line 1478
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public GetLastDetailError(Lcom/uhf/api/cls/ErrInfo;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 6

    .line 2851
    monitor-enter p0

    const/16 v0, 0x1f4

    :try_start_0
    new-array v0, v0, [B

    .line 2853
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {v1, v2, v0}, Lcom/uhf/api/cls/JniModuleAPI;->GetLastDetailError_BaseType(I[B)I

    move-result v1

    .line 2854
    invoke-static {v1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 2856
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v2, :cond_0

    .line 2857
    aget-byte v2, v0, v3

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x18

    const/4 v4, 0x1

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v2, v4

    const/4 v4, 0x2

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v2, v4

    const/4 v4, 0x3

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v2, v4

    iput v2, p1, Lcom/uhf/api/cls/ErrInfo;->derrcode:I

    const/4 v2, 0x4

    .line 2859
    aget-byte v4, v0, v2

    new-array v4, v4, [B

    const/4 v5, 0x5

    .line 2860
    aget-byte v2, v0, v2

    invoke-static {v0, v5, v4, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2862
    :try_start_1
    new-instance v0, Ljava/lang/String;

    const-string v2, "ascii"

    invoke-direct {v0, v4, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    iput-object v0, p1, Lcom/uhf/api/cls/ErrInfo;->errstr:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2866
    :catch_0
    :cond_0
    :try_start_2
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    .line 2867
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public GetNextTag(Lcom/uhf/api/cls/Reader$TAGINFO;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 10

    .line 1666
    monitor-enter p0

    const/16 v0, 0xe6

    :try_start_0
    new-array v0, v0, [B

    .line 1669
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-virtual {v1, v2, v0}, Lcom/uhf/api/cls/JniModuleAPI;->GetNextTag_BaseType(I[B)I

    move-result v1

    .line 1670
    invoke-static {v1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v1

    .line 1672
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v1, v2, :cond_0

    .line 1674
    aget-byte v2, v0, v3

    and-int/lit16 v2, v2, 0xff

    iput v2, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->ReadCnt:I

    const/4 v2, 0x1

    .line 1675
    aget-byte v4, v0, v2

    iput v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->RSSI:I

    const/4 v4, 0x3

    const/4 v5, 0x2

    .line 1676
    aget-byte v6, v0, v5

    iput-byte v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->AntennaID:B

    .line 1677
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    const/4 v6, 0x4

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0x10

    shl-int/2addr v6, v7

    or-int/2addr v4, v6

    const/4 v6, 0x5

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    const/16 v8, 0x8

    shl-int/2addr v6, v8

    or-int/2addr v4, v6

    const/4 v6, 0x6

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v4, v6

    iput v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->Frequency:I

    const/4 v4, 0x7

    .line 1680
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    aget-byte v6, v0, v8

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v7

    or-int/2addr v4, v6

    const/16 v6, 0x9

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v8

    or-int/2addr v4, v6

    const/16 v6, 0xa

    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v4, v6

    iput v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->TimeStamp:I

    const/16 v4, 0xb

    .line 1683
    iget-object v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->Res:[B

    const/16 v9, 0xc

    aget-byte v4, v0, v4

    aput-byte v4, v6, v3

    .line 1684
    iget-object v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->Res:[B

    const/16 v6, 0xd

    aget-byte v9, v0, v9

    aput-byte v9, v4, v2

    .line 1685
    aget-byte v4, v0, v6

    shl-int/2addr v4, v8

    const/16 v6, 0xe

    aget-byte v6, v0, v6

    or-int/2addr v4, v6

    const/16 v6, 0xf

    .line 1687
    iget-object v9, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    aget-byte v6, v0, v6

    aput-byte v6, v9, v3

    .line 1688
    iget-object v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    const/16 v9, 0x11

    aget-byte v7, v0, v7

    aput-byte v7, v6, v2

    .line 1689
    new-array v6, v4, [B

    iput-object v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    int-to-short v6, v4

    .line 1690
    iput-short v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->Epclen:S

    .line 1691
    iget-object v6, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    invoke-static {v0, v9, v6, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v9, v4

    .line 1693
    iget-object v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->CRC:[B

    add-int/lit8 v6, v9, 0x1

    aget-byte v7, v0, v9

    aput-byte v7, v4, v3

    .line 1694
    iget-object v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->CRC:[B

    add-int/lit8 v7, v6, 0x1

    aget-byte v6, v0, v6

    aput-byte v6, v4, v2

    .line 1695
    aget-byte v2, v0, v7

    shl-int/2addr v2, v8

    add-int/lit8 v4, v7, 0x1

    aget-byte v4, v0, v4

    or-int/2addr v2, v4

    add-int/2addr v7, v5

    .line 1697
    new-array v4, v2, [B

    iput-object v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    int-to-short v4, v2

    .line 1698
    iput-short v4, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    if-lez v2, :cond_0

    .line 1700
    iget-object p1, p1, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    invoke-static {v0, v7, p1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1705
    :cond_0
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    .line 1706
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public GetNextTag_BaseType([B)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 1710
    monitor-enter p0

    .line 1711
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1, p1}, Lcom/uhf/api/cls/JniModuleAPI;->GetNextTag_BaseType(I[B)I

    move-result p1

    .line 1712
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1713
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1714
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public GetReaderAddress()Ljava/lang/String;
    .locals 1

    .line 1443
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->addr:Ljava/lang/String;

    return-object v0
.end method

.method public GetSerialNumber(Lcom/uhf/api/cls/Reader$DeviceSerialNumber;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 8

    .line 2814
    monitor-enter p0

    :try_start_0
    const-string v0, ""

    .line 2816
    new-instance v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    invoke-direct {v1, p0}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    const-string v2, "reader/rdrdetails"

    .line 2817
    iput-object v2, v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    .line 2818
    sget-object v2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v2, v1}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 2819
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v2, v3, :cond_0

    .line 2820
    monitor-exit p0

    return-object v2

    :cond_0
    const/4 v3, 0x4

    new-array v4, v3, [B

    .line 2823
    iget-object v5, v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 v6, 0x1c

    const/4 v7, 0x0

    invoke-static {v5, v6, v4, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2824
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/16 v3, 0xc

    if-ge v7, v3, :cond_1

    .line 2827
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    add-int/lit8 v4, v7, 0x10

    aget-byte v0, v0, v4

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 2830
    :cond_1
    new-instance v1, Lcom/uhf/api/cls/Reader$HardwareDetails;

    invoke-direct {v1, p0}, Lcom/uhf/api/cls/Reader$HardwareDetails;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 2831
    invoke-virtual {p0, v1}, Lcom/uhf/api/cls/Reader;->GetHardwareDetails(Lcom/uhf/api/cls/Reader$HardwareDetails;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 2832
    iget-object v3, v1, Lcom/uhf/api/cls/Reader$HardwareDetails;->board:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    sget-object v4, Lcom/uhf/api/cls/Reader$MaindBoard_Type;->MAINBOARD_ARM9:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    if-ne v3, v4, :cond_2

    .line 2833
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "A9"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 2834
    :cond_2
    iget-object v1, v1, Lcom/uhf/api/cls/Reader$HardwareDetails;->board:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    sget-object v3, Lcom/uhf/api/cls/Reader$MaindBoard_Type;->MAINBOARD_ARM7:Lcom/uhf/api/cls/Reader$MaindBoard_Type;

    if-ne v1, v3, :cond_3

    .line 2835
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "A7"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 2837
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SE"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2838
    :goto_1
    iput-object v0, p1, Lcom/uhf/api/cls/Reader$DeviceSerialNumber;->serailNumber:Ljava/lang/String;

    .line 2839
    monitor-exit p0

    return-object v2

    :catchall_0
    move-exception p1

    .line 2840
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public GetTagData(ICII[B[BS)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 11

    move-object v1, p0

    .line 1499
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GetTagData-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1500
    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1499
    invoke-direct {p0, v0}, Lcom/uhf/api/cls/Reader;->toDlogAPI(Ljava/lang/String;)V

    .line 1501
    monitor-enter p0

    .line 1502
    :try_start_0
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v0, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v3, 0x0

    aget v3, v0, v3

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v10, p7

    invoke-virtual/range {v2 .. v10}, Lcom/uhf/api/cls/JniModuleAPI;->GetTagData(IICII[B[BS)I

    move-result v0

    .line 1503
    invoke-static {v0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 1504
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1505
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public Hex2Str([BI[C)V
    .locals 5

    const/16 v0, 0x10

    new-array v1, v0, [C

    .line 1368
    fill-array-data v1, :array_0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p2, :cond_1

    mul-int/lit8 v3, v2, 0x2

    .line 1371
    aget-byte v4, p1, v2

    and-int/lit16 v4, v4, 0xff

    div-int/2addr v4, v0

    aget-char v4, v1, v4

    aput-char v4, p3, v3

    add-int/lit8 v3, v3, 0x1

    .line 1372
    array-length v4, p3

    if-ge v3, v4, :cond_0

    .line 1373
    aget-byte v4, p1, v2

    and-int/lit16 v4, v4, 0xff

    rem-int/2addr v4, v0

    aget-char v4, v1, v4

    aput-char v4, p3, v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void

    nop

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method public InitReader(Ljava/lang/String;Lcom/uhf/api/cls/Reader$Reader_Type;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 2

    .line 1410
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    invoke-virtual {p2}, Lcom/uhf/api/cls/Reader$Reader_Type;->value()I

    move-result p2

    invoke-virtual {v0, v1, p1, p2}, Lcom/uhf/api/cls/JniModuleAPI;->InitReader([ILjava/lang/String;I)I

    move-result p1

    .line 1411
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    return-object p1
.end method

.method public InitReader_Notype(Ljava/lang/String;I)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 1422
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InitReader_Notype-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/uhf/api/cls/Reader;->toDlogAPI(Ljava/lang/String;)V

    .line 1423
    monitor-enter p0

    .line 1424
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    invoke-virtual {v0, v1, p1, p2}, Lcom/uhf/api/cls/JniModuleAPI;->InitReader_Notype([ILjava/lang/String;I)I

    move-result v0

    .line 1425
    invoke-static {v0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 1426
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 1427
    iput-object p1, p0, Lcom/uhf/api/cls/Reader;->addr:Ljava/lang/String;

    .line 1428
    iput p2, p0, Lcom/uhf/api/cls/Reader;->port:I

    .line 1429
    new-instance p1, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    invoke-direct {p1, p0}, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    const/4 p2, 0x1

    .line 1430
    iput p2, p1, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potlcnt:I

    new-array p2, p2, [Lcom/uhf/api/cls/Reader$Inv_Potl;

    .line 1431
    iput-object p2, p1, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    .line 1432
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    new-instance v1, Lcom/uhf/api/cls/Reader$Inv_Potl;

    invoke-direct {v1, p0}, Lcom/uhf/api/cls/Reader$Inv_Potl;-><init>(Lcom/uhf/api/cls/Reader;)V

    aput-object v1, p2, v2

    .line 1433
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    aget-object p2, p2, v2

    const/16 v1, 0x1e

    iput v1, p2, Lcom/uhf/api/cls/Reader$Inv_Potl;->weight:I

    .line 1434
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    aget-object p2, p2, v2

    sget-object v1, Lcom/uhf/api/cls/Reader$SL_TagProtocol;->SL_TAG_PROTOCOL_GEN2:Lcom/uhf/api/cls/Reader$SL_TagProtocol;

    iput-object v1, p2, Lcom/uhf/api/cls/Reader$Inv_Potl;->potl:Lcom/uhf/api/cls/Reader$SL_TagProtocol;

    .line 1435
    sget-object p2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_TAG_INVPOTL:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, p2, p1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    goto :goto_0

    .line 1437
    :cond_0
    iget-object p1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    aput v2, p1, v2

    .line 1438
    :goto_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    .line 1439
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public KillTag(I[BS)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 1727
    monitor-enter p0

    .line 1728
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/uhf/api/cls/JniModuleAPI;->KillTag(II[BS)I

    move-result p1

    .line 1729
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1730
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1731
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public Lock180006BTag(IIIS)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 6

    .line 1736
    monitor-enter p0

    .line 1737
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/uhf/api/cls/JniModuleAPI;->Lock180006BTag(IIIIS)I

    move-result p1

    .line 1738
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1739
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1740
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public LockTag(IBS[BS)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 7

    .line 1719
    monitor-enter p0

    .line 1720
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/uhf/api/cls/JniModuleAPI;->LockTag(IIBS[BS)I

    move-result p1

    .line 1721
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1722
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1723
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 17

    move-object/from16 v1, p0

    .line 1922
    monitor-enter p0

    const/16 v2, 0x1f4

    :try_start_0
    new-array v2, v2, [B

    .line 1925
    sget-object v3, Lcom/uhf/api/cls/Reader$1;->$SwitchMap$com$uhf$api$cls$Reader$Mtr_Param:[I

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const v4, 0xff00

    const/16 v5, 0x9

    const/4 v6, 0x7

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v9, 0x5

    const/4 v10, 0x4

    const/4 v11, 0x3

    const/4 v12, 0x2

    const/16 v13, 0x8

    const/4 v14, 0x1

    const/4 v15, 0x0

    packed-switch v3, :pswitch_data_0

    .line 2285
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    goto/16 :goto_14

    .line 2179
    :pswitch_0
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$Default_Param;

    .line 2182
    iget-object v5, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v5}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v2, v15

    .line 2185
    iget-object v5, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v6, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_SAVEINMODULE_BAUD:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-eq v5, v6, :cond_4

    iget-object v5, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v6, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_SESSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-eq v5, v6, :cond_4

    iget-object v5, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v6, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_Q:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-eq v5, v6, :cond_4

    iget-object v5, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v6, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TARGET:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v5, v6, :cond_0

    goto :goto_1

    .line 2189
    :cond_0
    iget-object v5, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v6, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_RF_ANTPOWER:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v5, v6, :cond_1

    goto :goto_1

    .line 2190
    :cond_1
    iget-object v5, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v6, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v5, v6, :cond_2

    goto :goto_1

    .line 2191
    :cond_2
    iget-object v5, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v6, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_SAVEINMODULE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v5, v6, :cond_3

    .line 2192
    iget-object v5, v3, Lcom/uhf/api/cls/Reader$Default_Param;->subkey:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    .line 2193
    array-length v6, v5

    int-to-byte v6, v6

    aput-byte v6, v2, v12

    move v9, v11

    move v6, v15

    .line 2194
    :goto_0
    array-length v10, v5

    if-ge v6, v10, :cond_5

    add-int/lit8 v10, v9, 0x1

    .line 2195
    aget-byte v16, v5, v6

    aput-byte v16, v2, v9

    add-int/lit8 v6, v6, 0x1

    move v9, v10

    goto :goto_0

    .line 2197
    :cond_3
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    monitor-exit p0

    return-object v2

    :cond_4
    :goto_1
    move v9, v12

    .line 2199
    :cond_5
    iget-object v5, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v6, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v6, v6, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v10

    invoke-virtual {v5, v6, v10, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v5

    .line 2200
    aget-byte v6, v2, v14

    if-ne v6, v14, :cond_6

    move v6, v14

    goto :goto_2

    :cond_6
    move v6, v15

    :goto_2
    iput-boolean v6, v3, Lcom/uhf/api/cls/Reader$Default_Param;->isdefault:Z

    if-nez v5, :cond_23

    .line 2202
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v10, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_SAVEINMODULE_BAUD:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-eq v6, v10, :cond_14

    iget-object v6, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v10, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_SESSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-eq v6, v10, :cond_14

    iget-object v6, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v10, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_Q:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-eq v6, v10, :cond_14

    iget-object v6, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v10, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TARGET:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v6, v10, :cond_7

    goto/16 :goto_6

    .line 2215
    :cond_7
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v10, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_RF_ANTPOWER:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v6, v10, :cond_a

    .line 2217
    iget-boolean v4, v3, Lcom/uhf/api/cls/Reader$Default_Param;->isdefault:Z

    if-eqz v4, :cond_8

    .line 2218
    iput-object v8, v3, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    goto/16 :goto_15

    .line 2220
    :cond_8
    new-instance v4, Lcom/uhf/api/cls/Reader$AntPowerConf;

    invoke-direct {v4, v1}, Lcom/uhf/api/cls/Reader$AntPowerConf;-><init>(Lcom/uhf/api/cls/Reader;)V

    add-int/lit8 v6, v9, 0x1

    .line 2221
    aget-byte v7, v2, v9

    iput v7, v4, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    .line 2222
    iget v7, v4, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    new-array v7, v7, [Lcom/uhf/api/cls/Reader$AntPower;

    .line 2223
    :goto_3
    iget v8, v4, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    if-ge v15, v8, :cond_9

    .line 2224
    new-instance v8, Lcom/uhf/api/cls/Reader$AntPower;

    invoke-direct {v8, v1}, Lcom/uhf/api/cls/Reader$AntPower;-><init>(Lcom/uhf/api/cls/Reader;)V

    aput-object v8, v7, v15

    .line 2225
    aget-object v8, v7, v15

    add-int/lit8 v9, v6, 0x1

    aget-byte v6, v2, v6

    iput v6, v8, Lcom/uhf/api/cls/Reader$AntPower;->antid:I

    .line 2226
    aget-object v6, v7, v15

    aget-byte v8, v2, v9

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v13

    add-int/lit8 v10, v9, 0x1

    aget-byte v10, v2, v10

    and-int/lit16 v10, v10, 0xff

    or-int/2addr v8, v10

    int-to-short v8, v8

    iput-short v8, v6, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    add-int/lit8 v9, v9, 0x2

    .line 2228
    aget-object v6, v7, v15

    aget-byte v8, v2, v9

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v13

    add-int/lit8 v10, v9, 0x1

    aget-byte v10, v2, v10

    and-int/lit16 v10, v10, 0xff

    or-int/2addr v8, v10

    int-to-short v8, v8

    iput-short v8, v6, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    add-int/lit8 v9, v9, 0x2

    add-int/lit8 v6, v9, 0x2

    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    .line 2233
    :cond_9
    iput-object v7, v4, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    .line 2234
    iput-object v4, v3, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    goto/16 :goto_15

    .line 2236
    :cond_a
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v10, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v6, v10, :cond_c

    .line 2237
    iget-boolean v4, v3, Lcom/uhf/api/cls/Reader$Default_Param;->isdefault:Z

    if-eqz v4, :cond_b

    .line 2238
    iput-object v8, v3, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    goto/16 :goto_15

    .line 2240
    :cond_b
    aget-byte v2, v2, v9

    invoke-static {v2}, Lcom/uhf/api/cls/Reader$Region_Conf;->valueOf(I)Lcom/uhf/api/cls/Reader$Region_Conf;

    move-result-object v2

    iput-object v2, v3, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    goto/16 :goto_15

    .line 2242
    :cond_c
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v10, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_SAVEINMODULE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v6, v10, :cond_23

    .line 2244
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$Default_Param;->subkey:Ljava/lang/String;

    const-string v10, "modulesave/hpupload"

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_f

    .line 2245
    iget-boolean v6, v3, Lcom/uhf/api/cls/Reader$Default_Param;->isdefault:Z

    if-eqz v6, :cond_d

    .line 2246
    iput-object v8, v3, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    goto/16 :goto_15

    :cond_d
    new-array v6, v7, [I

    :goto_4
    if-ge v15, v7, :cond_e

    add-int/lit8 v8, v9, 0x1

    .line 2251
    aget v10, v6, v15

    const/high16 v11, -0x1000000

    and-int/2addr v10, v11

    shr-int/lit8 v10, v10, 0x18

    int-to-byte v10, v10

    aput-byte v10, v2, v9

    add-int/lit8 v9, v8, 0x1

    .line 2252
    aget v10, v6, v15

    const/high16 v11, 0xff0000

    and-int/2addr v10, v11

    shr-int/lit8 v10, v10, 0x10

    int-to-byte v10, v10

    aput-byte v10, v2, v8

    add-int/lit8 v8, v9, 0x1

    .line 2253
    aget v10, v6, v15

    and-int/2addr v10, v4

    shr-int/2addr v10, v13

    int-to-byte v10, v10

    aput-byte v10, v2, v9

    add-int/lit8 v9, v8, 0x1

    .line 2254
    aget v10, v6, v15

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    aput-byte v10, v2, v8

    add-int/lit8 v15, v15, 0x1

    goto :goto_4

    .line 2257
    :cond_e
    iput-object v6, v3, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    goto/16 :goto_15

    .line 2260
    :cond_f
    iget-object v4, v3, Lcom/uhf/api/cls/Reader$Default_Param;->subkey:Ljava/lang/String;

    const-string v6, "modulesave/antport"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    .line 2262
    iget-boolean v4, v3, Lcom/uhf/api/cls/Reader$Default_Param;->isdefault:Z

    if-eqz v4, :cond_10

    .line 2263
    iput-object v8, v3, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    goto/16 :goto_15

    .line 2265
    :cond_10
    aget-byte v4, v2, v9

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    add-int/lit8 v6, v9, 0x1

    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x10

    or-int/2addr v4, v6

    add-int/lit8 v6, v9, 0x2

    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v13

    or-int/2addr v4, v6

    add-int/2addr v9, v11

    aget-byte v2, v2, v9

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v2, v4

    .line 2268
    new-instance v4, Ljava/util/Vector;

    invoke-direct {v4}, Ljava/util/Vector;-><init>()V

    :goto_5
    const/16 v6, 0x20

    if-ge v15, v6, :cond_12

    shr-int v6, v2, v15

    and-int/2addr v6, v14

    if-ne v6, v14, :cond_11

    add-int/lit8 v6, v15, 0x1

    .line 2272
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    add-int/lit8 v15, v15, 0x1

    goto :goto_5

    .line 2274
    :cond_12
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/Integer;

    .line 2275
    invoke-interface {v4, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v3, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    goto/16 :goto_15

    .line 2279
    :cond_13
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    monitor-exit p0

    return-object v2

    .line 2207
    :cond_14
    :goto_6
    iget-boolean v4, v3, Lcom/uhf/api/cls/Reader$Default_Param;->isdefault:Z

    if-eqz v4, :cond_15

    .line 2208
    iput-object v8, v3, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    goto/16 :goto_15

    .line 2210
    :cond_15
    aget-byte v4, v2, v9

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    add-int/lit8 v6, v9, 0x1

    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x10

    or-int/2addr v4, v6

    add-int/lit8 v6, v9, 0x2

    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v13

    or-int/2addr v4, v6

    add-int/2addr v9, v11

    aget-byte v2, v2, v9

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v2, v4

    .line 2213
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, v3, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    goto/16 :goto_15

    .line 2174
    :pswitch_1
    move-object/from16 v2, p2

    check-cast v2, [B

    check-cast v2, [B

    .line 2175
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v3, v4, v5, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v5

    goto/16 :goto_15

    .line 2119
    :pswitch_2
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2122
    :try_start_1
    iget-object v4, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    const-string v5, "US-ASCII"

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2127
    :catch_0
    :try_start_2
    aget-byte v4, v8, v15

    const/16 v5, 0x30

    if-ne v4, v5, :cond_16

    .line 2130
    iget-object v4, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v4, v4, v15

    .line 2131
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v6, v6, v15

    aput-byte v6, v2, v15

    if-ne v4, v11, :cond_18

    .line 2133
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v6, v6, v14

    aput-byte v6, v2, v14

    .line 2134
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v6, v6, v12

    aput-byte v6, v2, v12

    .line 2135
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v6, v6, v11

    aput-byte v6, v2, v11

    .line 2136
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v6, v6, v10

    aput-byte v6, v2, v10

    goto :goto_8

    .line 2140
    :cond_16
    array-length v4, v8

    invoke-static {v8, v15, v2, v15, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2141
    array-length v4, v8

    aput-byte v15, v2, v4

    .line 2143
    iget-object v4, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    if-eqz v4, :cond_17

    move v4, v15

    .line 2145
    :goto_7
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    array-length v6, v6

    if-ge v4, v6, :cond_17

    add-int/lit8 v6, v4, 0x32

    .line 2146
    iget-object v7, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v7, v7, v4

    aput-byte v7, v2, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_17
    move v4, v15

    .line 2149
    :cond_18
    :goto_8
    iget-object v6, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v7, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v7, v7, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v9

    invoke-virtual {v6, v7, v9, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v6

    if-nez v6, :cond_1a

    .line 2152
    aget-byte v7, v8, v15

    if-ne v7, v5, :cond_19

    if-ne v4, v11, :cond_1a

    :goto_9
    if-ge v15, v10, :cond_1a

    .line 2157
    iget-object v4, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v5, v2, v15

    aput-byte v5, v4, v15

    add-int/lit8 v15, v15, 0x1

    goto :goto_9

    .line 2162
    :cond_19
    aget-byte v4, v2, v15

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    aget-byte v5, v2, v14

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    aget-byte v5, v2, v12

    and-int/lit16 v5, v5, 0xff

    shl-int/2addr v5, v13

    or-int/2addr v4, v5

    aget-byte v5, v2, v11

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v4, v5

    const/16 v5, 0x32

    sub-int/2addr v4, v5

    .line 2166
    new-array v7, v4, [B

    iput-object v7, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 2167
    iget-object v3, v3, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    invoke-static {v2, v5, v3, v15, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1a
    move v5, v6

    goto/16 :goto_15

    .line 2105
    :pswitch_3
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v3, v4, v5, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v5

    if-nez v5, :cond_23

    .line 2107
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$Reader_Ip;

    aget-byte v4, v2, v15

    new-array v4, v4, [B

    iput-object v4, v3, Lcom/uhf/api/cls/Reader$Reader_Ip;->ip:[B

    .line 2108
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$Reader_Ip;

    aget-byte v4, v2, v14

    new-array v4, v4, [B

    iput-object v4, v3, Lcom/uhf/api/cls/Reader$Reader_Ip;->mask:[B

    .line 2109
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$Reader_Ip;

    aget-byte v4, v2, v12

    new-array v4, v4, [B

    iput-object v4, v3, Lcom/uhf/api/cls/Reader$Reader_Ip;->gateway:[B

    .line 2112
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$Reader_Ip;

    iget-object v3, v3, Lcom/uhf/api/cls/Reader$Reader_Ip;->ip:[B

    aget-byte v4, v2, v15

    invoke-static {v2, v11, v3, v15, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2113
    aget-byte v3, v2, v15

    add-int/2addr v3, v11

    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$Reader_Ip;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader$Reader_Ip;->mask:[B

    aget-byte v6, v2, v14

    invoke-static {v2, v3, v4, v15, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2114
    aget-byte v3, v2, v15

    add-int/2addr v3, v11

    aget-byte v4, v2, v14

    add-int/2addr v3, v4

    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$Reader_Ip;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader$Reader_Ip;->gateway:[B

    aget-byte v6, v2, v12

    invoke-static {v2, v3, v4, v15, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_15

    .line 2067
    :pswitch_4
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;

    .line 2068
    iget v5, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->andid:I

    int-to-byte v5, v5

    aput-byte v5, v2, v15

    .line 2069
    iget-object v5, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->region:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {v5}, Lcom/uhf/api/cls/Reader$Region_Conf;->value()I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v2, v14

    .line 2070
    iget-short v5, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->power:S

    and-int/2addr v4, v5

    shr-int/2addr v4, v13

    int-to-byte v4, v4

    aput-byte v4, v2, v12

    .line 2071
    iget-short v4, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->power:S

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v11

    .line 2072
    iget v4, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->frecount:I

    shr-int/lit8 v4, v4, 0x18

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v10

    .line 2073
    iget v4, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->frecount:I

    shr-int/lit8 v4, v4, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v9

    .line 2074
    iget v4, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->frecount:I

    shr-int/2addr v4, v13

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v7

    .line 2075
    iget v4, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->frecount:I

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v2, v6

    .line 2076
    iget v4, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->frecount:I

    and-int/lit16 v4, v4, -0x100

    if-lez v4, :cond_1b

    move v4, v14

    goto :goto_a

    :cond_1b
    move v4, v15

    .line 2077
    :goto_a
    iget v5, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->frecount:I

    and-int/lit16 v5, v5, 0xff

    move v6, v15

    :goto_b
    if-ge v6, v5, :cond_1c

    mul-int/lit8 v7, v6, 0x4

    add-int/2addr v7, v13

    .line 2079
    iget-object v8, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->vswrs:[Lcom/uhf/api/cls/Reader$FrequencyVSWR;

    aget-object v8, v8, v6

    iget v8, v8, Lcom/uhf/api/cls/Reader$FrequencyVSWR;->frequency:I

    shr-int/lit8 v8, v8, 0x18

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v2, v7

    add-int/lit8 v8, v7, 0x1

    .line 2080
    iget-object v9, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->vswrs:[Lcom/uhf/api/cls/Reader$FrequencyVSWR;

    aget-object v9, v9, v6

    iget v9, v9, Lcom/uhf/api/cls/Reader$FrequencyVSWR;->frequency:I

    shr-int/lit8 v9, v9, 0x10

    and-int/lit16 v9, v9, 0xff

    int-to-byte v9, v9

    aput-byte v9, v2, v8

    add-int/lit8 v8, v7, 0x2

    .line 2081
    iget-object v9, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->vswrs:[Lcom/uhf/api/cls/Reader$FrequencyVSWR;

    aget-object v9, v9, v6

    iget v9, v9, Lcom/uhf/api/cls/Reader$FrequencyVSWR;->frequency:I

    shr-int/2addr v9, v13

    and-int/lit16 v9, v9, 0xff

    int-to-byte v9, v9

    aput-byte v9, v2, v8

    add-int/lit8 v7, v7, 0x3

    .line 2082
    iget-object v8, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->vswrs:[Lcom/uhf/api/cls/Reader$FrequencyVSWR;

    aget-object v8, v8, v6

    iget v8, v8, Lcom/uhf/api/cls/Reader$FrequencyVSWR;->frequency:I

    shr-int/2addr v8, v15

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v2, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_b

    .line 2084
    :cond_1c
    iget-object v5, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v6, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v6, v6, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v7

    invoke-virtual {v5, v6, v7, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v5

    if-nez v5, :cond_23

    .line 2086
    aget-byte v6, v2, v15

    and-int/lit16 v6, v6, 0xff

    iput v6, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->frecount:I

    .line 2087
    :goto_c
    iget v6, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->frecount:I

    if-ge v15, v6, :cond_23

    .line 2088
    iget-object v6, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->vswrs:[Lcom/uhf/api/cls/Reader$FrequencyVSWR;

    aget-object v6, v6, v15

    mul-int/lit8 v7, v15, 0x5

    add-int/2addr v7, v14

    aget-byte v8, v2, v7

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v8, v8, 0x18

    add-int/lit8 v9, v7, 0x1

    aget-byte v9, v2, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x10

    or-int/2addr v8, v9

    add-int/lit8 v9, v7, 0x2

    aget-byte v9, v2, v9

    and-int/lit16 v9, v9, 0xff

    shl-int/2addr v9, v13

    or-int/2addr v8, v9

    add-int/lit8 v9, v7, 0x3

    aget-byte v9, v2, v9

    and-int/lit16 v9, v9, 0xff

    or-int/2addr v8, v9

    iput v8, v6, Lcom/uhf/api/cls/Reader$FrequencyVSWR;->frequency:I

    if-eqz v4, :cond_1d

    add-int/lit8 v7, v7, 0x4

    .line 2093
    aget-byte v6, v2, v7

    int-to-float v6, v6

    .line 2094
    iget-object v7, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->vswrs:[Lcom/uhf/api/cls/Reader$FrequencyVSWR;

    aget-object v7, v7, v15

    iput v6, v7, Lcom/uhf/api/cls/Reader$FrequencyVSWR;->vswr:F

    goto :goto_d

    :cond_1d
    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    add-int/lit8 v7, v7, 0x4

    .line 2096
    aget-byte v6, v2, v7

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    const/high16 v7, 0x41200000    # 10.0f

    div-float/2addr v6, v7

    const/high16 v7, 0x41a00000    # 20.0f

    div-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 2098
    iget-object v7, v3, Lcom/uhf/api/cls/Reader$AntPortsVSWR;->vswrs:[Lcom/uhf/api/cls/Reader$FrequencyVSWR;

    aget-object v7, v7, v15

    const/high16 v8, 0x3f800000    # 1.0f

    add-float v9, v6, v8

    sub-float/2addr v6, v8

    div-float/2addr v9, v6

    iput v9, v7, Lcom/uhf/api/cls/Reader$FrequencyVSWR;->vswr:F

    :goto_d
    add-int/lit8 v15, v15, 0x1

    goto :goto_c

    .line 2048
    :pswitch_5
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v3, v4, v5, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v5

    if-nez v5, :cond_23

    .line 2050
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    aget-byte v4, v2, v15

    iput v4, v3, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    move v3, v15

    .line 2052
    :goto_e
    aget-byte v4, v2, v15

    if-ge v3, v4, :cond_23

    .line 2058
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    mul-int/lit8 v6, v3, 0x4

    add-int/lit8 v7, v6, 0x1

    aget-byte v7, v2, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x18

    add-int/lit8 v8, v6, 0x2

    aget-byte v8, v2, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v8, v8, 0x10

    or-int/2addr v7, v8

    add-int/lit8 v8, v6, 0x3

    aget-byte v8, v2, v8

    and-int/lit16 v8, v8, 0xff

    shl-int/2addr v8, v13

    or-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x4

    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v6, v7

    aput v6, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 2039
    :pswitch_6
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v3, v4, v5, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v5

    if-nez v5, :cond_23

    .line 2041
    aget-byte v3, v2, v15

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    aget-byte v4, v2, v14

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    aget-byte v4, v2, v12

    and-int/lit16 v4, v4, 0xff

    shl-int/2addr v4, v13

    or-int/2addr v3, v4

    aget-byte v2, v2, v11

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v2, v3

    .line 2043
    move-object/from16 v3, p2

    check-cast v3, [Lcom/uhf/api/cls/Reader$Region_Conf;

    check-cast v3, [Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-static {v2}, Lcom/uhf/api/cls/Reader$Region_Conf;->valueOf(I)Lcom/uhf/api/cls/Reader$Region_Conf;

    move-result-object v2

    aput-object v2, v3, v15

    goto/16 :goto_15

    .line 2002
    :pswitch_7
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v3, v4, v5, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v5

    if-nez v5, :cond_23

    .line 2004
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$ReaderVersion;

    .line 2005
    aget-byte v4, v2, v15

    if-ne v4, v14, :cond_1e

    aget-byte v4, v2, v14

    if-nez v4, :cond_1e

    aget-byte v4, v2, v12

    if-nez v4, :cond_1e

    .line 2006
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v8, v2, v15

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "."

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    .line 2007
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v2, v14

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "."

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    .line 2008
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v2, v12

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "."

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    .line 2009
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v2, v11

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    .line 2011
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    aget-byte v8, v2, v10

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "."

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    .line 2012
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v8, v2, v9

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "."

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    .line 2013
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v7, v2, v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "."

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    .line 2014
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-byte v2, v2, v6

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    goto/16 :goto_15

    :cond_1e
    new-array v4, v14, [B

    .line 2017
    aget-byte v8, v2, v15

    aput-byte v8, v4, v15

    .line 2018
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "."

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    .line 2019
    aget-byte v8, v2, v14

    aput-byte v8, v4, v15

    .line 2020
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "."

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    .line 2021
    aget-byte v8, v2, v12

    aput-byte v8, v4, v15

    .line 2022
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "."

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    .line 2023
    aget-byte v8, v2, v11

    aput-byte v8, v4, v15

    .line 2024
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->hardwareVer:Ljava/lang/String;

    .line 2026
    aget-byte v8, v2, v10

    aput-byte v8, v4, v15

    .line 2027
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "."

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    .line 2028
    aget-byte v8, v2, v9

    aput-byte v8, v4, v15

    .line 2029
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    .line 2030
    aget-byte v7, v2, v7

    aput-byte v7, v4, v15

    .line 2031
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    .line 2032
    aget-byte v2, v2, v6

    aput-byte v2, v4, v15

    .line 2033
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/uhf/api/cls/Reader$ReaderVersion;->softwareVer:Ljava/lang/String;

    goto/16 :goto_15

    .line 1992
    :pswitch_8
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v3, v4, v5, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v5

    if-nez v5, :cond_23

    .line 1994
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$ConnAnts_ST;

    aget-byte v4, v2, v15

    iput v4, v3, Lcom/uhf/api/cls/Reader$ConnAnts_ST;->antcnt:I

    move v3, v15

    .line 1995
    :goto_f
    aget-byte v4, v2, v15

    if-ge v3, v4, :cond_23

    .line 1996
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$ConnAnts_ST;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader$ConnAnts_ST;->connectedants:[I

    add-int/lit8 v6, v3, 0x1

    aget-byte v7, v2, v6

    aput v7, v4, v3

    move v3, v6

    goto :goto_f

    .line 1979
    :pswitch_9
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v3, v4, v5, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v5

    if-nez v5, :cond_23

    .line 1981
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    aget-byte v4, v2, v15

    iput v4, v3, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potlcnt:I

    .line 1982
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    aget-byte v4, v2, v15

    new-array v4, v4, [Lcom/uhf/api/cls/Reader$Inv_Potl;

    iput-object v4, v3, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    move v3, v15

    .line 1983
    :goto_10
    aget-byte v4, v2, v15

    if-ge v3, v4, :cond_23

    .line 1984
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    new-instance v6, Lcom/uhf/api/cls/Reader$Inv_Potl;

    invoke-direct {v6, v1}, Lcom/uhf/api/cls/Reader$Inv_Potl;-><init>(Lcom/uhf/api/cls/Reader;)V

    aput-object v6, v4, v3

    .line 1985
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    aget-object v4, v4, v3

    mul-int/lit8 v6, v3, 0x5

    add-int/lit8 v7, v6, 0x1

    aget-byte v7, v2, v7

    invoke-static {v7}, Lcom/uhf/api/cls/Reader$SL_TagProtocol;->valueOf(I)Lcom/uhf/api/cls/Reader$SL_TagProtocol;

    move-result-object v7

    iput-object v7, v4, Lcom/uhf/api/cls/Reader$Inv_Potl;->potl:Lcom/uhf/api/cls/Reader$SL_TagProtocol;

    .line 1986
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    aget-object v4, v4, v3

    add-int/lit8 v6, v6, 0x2

    invoke-direct {v1, v2, v6}, Lcom/uhf/api/cls/Reader;->GetIntFrByteArray([BI)I

    move-result v6

    iput v6, v4, Lcom/uhf/api/cls/Reader$Inv_Potl;->weight:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 1965
    :pswitch_a
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v8

    invoke-virtual {v3, v4, v8, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v3

    if-nez v3, :cond_21

    .line 1967
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    aget-byte v8, v2, v14

    iput v8, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bank:I

    .line 1968
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    aget-byte v8, v2, v12

    shl-int/lit8 v8, v8, 0x18

    aget-byte v11, v2, v11

    shl-int/lit8 v11, v11, 0x10

    or-int/2addr v8, v11

    aget-byte v11, v2, v10

    shl-int/2addr v11, v13

    or-int/2addr v8, v11

    aget-byte v9, v2, v9

    and-int/lit16 v9, v9, 0xff

    or-int/2addr v8, v9

    iput v8, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->startaddr:I

    .line 1969
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    aget-byte v7, v2, v7

    shl-int/lit8 v7, v7, 0x18

    aget-byte v6, v2, v6

    shl-int/lit8 v6, v6, 0x10

    or-int/2addr v6, v7

    aget-byte v7, v2, v13

    shl-int/2addr v7, v13

    or-int/2addr v6, v7

    aget-byte v5, v2, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v5, v6

    iput v5, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bytecnt:I

    .line 1970
    aget-byte v4, v2, v15

    const/16 v5, 0xe

    const/16 v6, 0xa

    if-ne v4, v5, :cond_1f

    .line 1971
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->accesspwd:[B

    invoke-static {v2, v6, v4, v15, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto/16 :goto_11

    .line 1972
    :cond_1f
    aget-byte v2, v2, v15

    if-ne v2, v6, :cond_21

    .line 1973
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    const/4 v4, 0x0

    iput-object v4, v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;->accesspwd:[B

    goto :goto_11

    .line 1951
    :pswitch_b
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v8

    invoke-virtual {v3, v4, v8, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v3

    if-nez v3, :cond_21

    .line 1953
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    aget-byte v8, v2, v15

    iput v8, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->bank:I

    .line 1954
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    aget-byte v8, v2, v14

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v8, v8, 0x18

    aget-byte v12, v2, v12

    shl-int/lit8 v12, v12, 0x10

    or-int/2addr v8, v12

    aget-byte v11, v2, v11

    shl-int/2addr v11, v13

    or-int/2addr v8, v11

    aget-byte v10, v2, v10

    and-int/lit16 v10, v10, 0xff

    or-int/2addr v8, v10

    iput v8, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->startaddr:I

    .line 1955
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    aget-byte v8, v2, v9

    shl-int/lit8 v8, v8, 0x18

    aget-byte v7, v2, v7

    shl-int/lit8 v7, v7, 0x10

    or-int/2addr v7, v8

    aget-byte v6, v2, v6

    shl-int/2addr v6, v13

    or-int/2addr v6, v7

    aget-byte v7, v2, v13

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v6, v7

    iput v6, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->flen:I

    .line 1956
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->flen:I

    div-int/2addr v4, v13

    .line 1957
    move-object/from16 v6, p2

    check-cast v6, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v6, v6, Lcom/uhf/api/cls/Reader$TagFilter_ST;->flen:I

    rem-int/2addr v6, v13

    if-eqz v6, :cond_20

    add-int/lit8 v4, v4, 0x1

    .line 1959
    :cond_20
    move-object/from16 v6, p2

    check-cast v6, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget-object v6, v6, Lcom/uhf/api/cls/Reader$TagFilter_ST;->fdata:[B

    invoke-static {v2, v5, v6, v15, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1960
    move-object/from16 v6, p2

    check-cast v6, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    add-int/2addr v4, v5

    aget-byte v2, v2, v4

    iput v2, v6, Lcom/uhf/api/cls/Reader$TagFilter_ST;->isInvert:I

    :cond_21
    :goto_11
    move v5, v3

    goto/16 :goto_15

    .line 1927
    :pswitch_c
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v3, v4, v5, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v5

    if-nez v5, :cond_23

    .line 1929
    move-object/from16 v3, p2

    check-cast v3, Lcom/uhf/api/cls/Reader$AntPowerConf;

    aget-byte v4, v2, v15

    iput v4, v3, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    move v3, v15

    .line 1930
    :goto_12
    aget-byte v4, v2, v15

    if-ge v3, v4, :cond_22

    .line 1931
    new-instance v4, Lcom/uhf/api/cls/Reader$AntPower;

    invoke-direct {v4, v1}, Lcom/uhf/api/cls/Reader$AntPower;-><init>(Lcom/uhf/api/cls/Reader;)V

    mul-int/lit8 v6, v3, 0x5

    add-int/lit8 v7, v6, 0x1

    .line 1932
    aget-byte v7, v2, v7

    iput v7, v4, Lcom/uhf/api/cls/Reader$AntPower;->antid:I

    add-int/lit8 v7, v6, 0x2

    .line 1933
    aget-byte v7, v2, v7

    shl-int/2addr v7, v13

    add-int/lit8 v8, v6, 0x3

    aget-byte v8, v2, v8

    and-int/lit16 v8, v8, 0xff

    or-int/2addr v7, v8

    int-to-short v7, v7

    iput-short v7, v4, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    add-int/lit8 v7, v6, 0x4

    .line 1934
    aget-byte v7, v2, v7

    shl-int/2addr v7, v13

    add-int/lit8 v6, v6, 0x5

    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v6, v7

    int-to-short v6, v6

    iput-short v6, v4, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    .line 1935
    move-object/from16 v6, p2

    check-cast v6, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v6, v6, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aput-object v4, v6, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 1938
    :cond_22
    iget-boolean v2, v1, Lcom/uhf/api/cls/Reader;->isfilterpw:Z

    if-eqz v2, :cond_23

    .line 1939
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->setpower:Lcom/uhf/api/cls/Reader$AntPowerConf;

    if-eqz v2, :cond_23

    .line 1940
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->setpower:Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget v3, v3, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    iput v3, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    .line 1941
    :goto_13
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->setpower:Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget v2, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    if-ge v15, v2, :cond_23

    .line 1942
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v2, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v2, v2, v15

    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->setpower:Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v3, v3, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v3, v3, v15

    iget-short v3, v3, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    iput-short v3, v2, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    .line 1943
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v2, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v2, v2, v15

    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->setpower:Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v3, v3, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v3, v3, v15

    iget-short v3, v3, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    iput-short v3, v2, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    add-int/lit8 v15, v15, 0x1

    goto :goto_13

    .line 2285
    :goto_14
    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v15

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v3, v4, v5, v2}, Lcom/uhf/api/cls/JniModuleAPI;->ParamGet_BaseType(II[B)I

    move-result v5

    if-nez v5, :cond_23

    .line 2287
    move-object/from16 v3, p2

    check-cast v3, [I

    check-cast v3, [I

    .line 2288
    aget-byte v4, v2, v15

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    aget-byte v6, v2, v14

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x10

    or-int/2addr v4, v6

    aget-byte v6, v2, v12

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v13

    or-int/2addr v4, v6

    aget-byte v2, v2, v11

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v2, v4

    aput v2, v3, v15

    .line 2297
    :cond_23
    :goto_15
    invoke-static {v5}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 2298
    monitor-exit p0

    return-object v2

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 2299
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 18

    move-object/from16 v1, p0

    .line 2303
    monitor-enter p0

    const/16 v2, 0x1f4

    :try_start_0
    new-array v3, v2, [B

    .line 2306
    sget-object v4, Lcom/uhf/api/cls/Reader$1;->$SwitchMap$com$uhf$api$cls$Reader$Mtr_Param:[I

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->ordinal()I

    move-result v5

    aget v4, v4, v5

    const/4 v7, 0x6

    const/16 v8, 0x30

    const/4 v9, 0x0

    const/4 v10, 0x5

    const/4 v11, 0x4

    const/4 v12, 0x2

    const/4 v13, 0x3

    const/high16 v14, 0xff0000

    const/high16 v15, -0x1000000

    const/16 v2, 0x10

    const v16, 0xff00

    const/16 v17, 0x8

    const/4 v6, 0x1

    const/4 v5, 0x0

    packed-switch v4, :pswitch_data_0

    .line 2614
    :pswitch_0
    move-object/from16 v4, p2

    check-cast v4, [I

    goto/16 :goto_16

    .line 2472
    :pswitch_1
    move-object/from16 v4, p2

    check-cast v4, [Ljava/lang/String;

    check-cast v4, [Ljava/lang/String;

    if-nez v4, :cond_0

    .line 2474
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v3, v3, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v4

    invoke-virtual {v2, v3, v4, v9}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2476
    :cond_0
    new-instance v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;

    invoke-direct {v7, v1}, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 2477
    array-length v9, v4

    if-eqz v9, :cond_9

    array-length v9, v4

    if-le v9, v2, :cond_1

    goto/16 :goto_5

    .line 2480
    :cond_1
    array-length v9, v4

    iput v9, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectorcnt:I

    move v9, v5

    .line 2481
    :goto_0
    array-length v12, v4

    if-ge v9, v12, :cond_6

    .line 2482
    aget-object v12, v4, v9

    if-nez v12, :cond_2

    .line 2483
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    monitor-exit p0

    return-object v2

    .line 2484
    :cond_2
    aget-object v12, v4, v9

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-gt v12, v8, :cond_5

    aget-object v12, v4, v9

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    rem-int/2addr v12, v11

    if-eqz v12, :cond_3

    goto :goto_2

    .line 2486
    :cond_3
    iget-object v12, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v12, v12, v9

    iput v6, v12, Lcom/uhf/api/cls/Reader$TagSelector_ST;->bank:I

    .line 2487
    aget-object v12, v4, v9

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_4

    .line 2488
    iget-object v12, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v12, v12, v9

    iput v2, v12, Lcom/uhf/api/cls/Reader$TagSelector_ST;->startaddr:I

    .line 2489
    iget-object v12, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v12, v12, v9

    iput v10, v12, Lcom/uhf/api/cls/Reader$TagSelector_ST;->slen:I

    .line 2490
    iget-object v12, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v12, v12, v9

    iget-object v12, v12, Lcom/uhf/api/cls/Reader$TagSelector_ST;->sdata:[B

    aput-byte v5, v12, v5

    goto :goto_1

    .line 2493
    :cond_4
    iget-object v12, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v12, v12, v9

    const/16 v13, 0x20

    iput v13, v12, Lcom/uhf/api/cls/Reader$TagSelector_ST;->startaddr:I

    .line 2494
    iget-object v12, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v12, v12, v9

    aget-object v13, v4, v9

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    mul-int/2addr v13, v11

    iput v13, v12, Lcom/uhf/api/cls/Reader$TagSelector_ST;->slen:I

    .line 2495
    aget-object v12, v4, v9

    aget-object v13, v4, v9

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    iget-object v8, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v8, v8, v9

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$TagSelector_ST;->sdata:[B

    invoke-virtual {v1, v12, v13, v8}, Lcom/uhf/api/cls/Reader;->Str2Hex(Ljava/lang/String;I[B)V

    :goto_1
    add-int/lit8 v9, v9, 0x1

    const/16 v8, 0x30

    goto :goto_0

    .line 2485
    :cond_5
    :goto_2
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    monitor-exit p0

    return-object v2

    .line 2501
    :cond_6
    iget v4, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectorcnt:I

    int-to-byte v4, v4

    aput-byte v4, v3, v5

    move v4, v5

    move v8, v6

    .line 2502
    :goto_3
    iget v9, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectorcnt:I

    if-ge v4, v9, :cond_8

    add-int/lit8 v9, v8, 0x1

    .line 2503
    iget-object v10, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v10, v10, v4

    iget v10, v10, Lcom/uhf/api/cls/Reader$TagSelector_ST;->bank:I

    int-to-byte v10, v10

    aput-byte v10, v3, v8

    add-int/lit8 v8, v9, 0x1

    .line 2504
    iget-object v10, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v10, v10, v4

    iget v10, v10, Lcom/uhf/api/cls/Reader$TagSelector_ST;->startaddr:I

    and-int/2addr v10, v15

    shr-int/lit8 v10, v10, 0x18

    int-to-byte v10, v10

    aput-byte v10, v3, v9

    add-int/lit8 v9, v8, 0x1

    .line 2505
    iget-object v10, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v10, v10, v4

    iget v10, v10, Lcom/uhf/api/cls/Reader$TagSelector_ST;->startaddr:I

    and-int/2addr v10, v14

    shr-int/2addr v10, v2

    int-to-byte v10, v10

    aput-byte v10, v3, v8

    add-int/lit8 v8, v9, 0x1

    .line 2506
    iget-object v10, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v10, v10, v4

    iget v10, v10, Lcom/uhf/api/cls/Reader$TagSelector_ST;->startaddr:I

    and-int v10, v10, v16

    shr-int/lit8 v10, v10, 0x8

    int-to-byte v10, v10

    aput-byte v10, v3, v9

    add-int/lit8 v9, v8, 0x1

    .line 2507
    iget-object v10, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v10, v10, v4

    iget v10, v10, Lcom/uhf/api/cls/Reader$TagSelector_ST;->startaddr:I

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    aput-byte v10, v3, v8

    add-int/lit8 v8, v9, 0x1

    .line 2508
    iget-object v10, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v10, v10, v4

    iget v10, v10, Lcom/uhf/api/cls/Reader$TagSelector_ST;->slen:I

    int-to-byte v10, v10

    aput-byte v10, v3, v9

    .line 2509
    iget-object v9, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v9, v9, v4

    iget v9, v9, Lcom/uhf/api/cls/Reader$TagSelector_ST;->slen:I

    rem-int/lit8 v9, v9, 0x8

    if-nez v9, :cond_7

    iget-object v9, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v9, v9, v4

    iget v9, v9, Lcom/uhf/api/cls/Reader$TagSelector_ST;->slen:I

    div-int/lit8 v9, v9, 0x8

    goto :goto_4

    :cond_7
    iget-object v9, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v9, v9, v4

    iget v9, v9, Lcom/uhf/api/cls/Reader$TagSelector_ST;->slen:I

    div-int/lit8 v9, v9, 0x8

    add-int/2addr v9, v6

    .line 2511
    :goto_4
    iget-object v10, v7, Lcom/uhf/api/cls/Reader$MultiTagSelectors_ST;->tagselectors:[Lcom/uhf/api/cls/Reader$TagSelector_ST;

    aget-object v10, v10, v4

    iget-object v10, v10, Lcom/uhf/api/cls/Reader$TagSelector_ST;->sdata:[B

    invoke-static {v10, v5, v3, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v8, v9

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 2514
    :cond_8
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2478
    :cond_9
    :goto_5
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    monitor-exit p0

    return-object v2

    .line 2547
    :pswitch_2
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$Default_Param;

    .line 2549
    iget-object v8, v4, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {v8}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, v3, v5

    .line 2550
    iget-boolean v8, v4, Lcom/uhf/api/cls/Reader$Default_Param;->isdefault:Z

    if-eqz v8, :cond_a

    move v8, v6

    goto :goto_6

    :cond_a
    move v8, v5

    :goto_6
    int-to-byte v8, v8

    aput-byte v8, v3, v6

    .line 2551
    iget-object v8, v4, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v9, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_SAVEINMODULE_BAUD:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-eq v8, v9, :cond_14

    iget-object v8, v4, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v9, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_SESSION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-eq v8, v9, :cond_14

    iget-object v8, v4, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v9, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_Q:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-eq v8, v9, :cond_14

    iget-object v8, v4, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v9, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_POTL_GEN2_TARGET:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v8, v9, :cond_b

    goto/16 :goto_b

    .line 2560
    :cond_b
    iget-object v8, v4, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v9, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_RF_ANTPOWER:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v8, v9, :cond_c

    .line 2561
    iget-object v2, v4, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    check-cast v2, Lcom/uhf/api/cls/Reader$AntPowerConf;

    .line 2562
    iget v4, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    int-to-byte v4, v4

    aput-byte v4, v3, v12

    move v4, v5

    .line 2564
    :goto_7
    iget v6, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    if-ge v4, v6, :cond_15

    add-int/lit8 v6, v13, 0x1

    .line 2565
    iget-object v7, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v7, v7, v4

    iget v7, v7, Lcom/uhf/api/cls/Reader$AntPower;->antid:I

    int-to-byte v7, v7

    aput-byte v7, v3, v13

    add-int/lit8 v7, v6, 0x1

    .line 2566
    iget-object v8, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v8, v8, v4

    iget-short v8, v8, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    and-int v8, v8, v16

    shr-int/lit8 v8, v8, 0x8

    int-to-byte v8, v8

    aput-byte v8, v3, v6

    add-int/lit8 v6, v7, 0x1

    .line 2567
    iget-object v8, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v8, v8, v4

    iget-short v8, v8, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v7, v6, 0x1

    .line 2568
    iget-object v8, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v8, v8, v4

    iget-short v8, v8, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    and-int v8, v8, v16

    shr-int/lit8 v8, v8, 0x8

    int-to-byte v8, v8

    aput-byte v8, v3, v6

    add-int/lit8 v6, v7, 0x1

    .line 2569
    iget-object v8, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v8, v8, v4

    iget-short v8, v8, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v7, v6, 0x1

    .line 2570
    aput-byte v5, v3, v6

    add-int/lit8 v13, v7, 0x1

    .line 2571
    aput-byte v5, v3, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 2573
    :cond_c
    iget-object v8, v4, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v9, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_FREQUENCY_REGION:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v8, v9, :cond_d

    .line 2574
    iget-object v2, v4, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    check-cast v2, Lcom/uhf/api/cls/Reader$Region_Conf;

    iget v2, v2, Lcom/uhf/api/cls/Reader$Region_Conf;->p_v:I

    int-to-byte v2, v2

    aput-byte v2, v3, v12

    goto/16 :goto_c

    .line 2575
    :cond_d
    iget-object v8, v4, Lcom/uhf/api/cls/Reader$Default_Param;->key:Lcom/uhf/api/cls/Reader$Mtr_Param;

    sget-object v9, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_SAVEINMODULE:Lcom/uhf/api/cls/Reader$Mtr_Param;

    if-ne v8, v9, :cond_13

    .line 2576
    iget-object v8, v4, Lcom/uhf/api/cls/Reader$Default_Param;->subkey:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->getBytes()[B

    move-result-object v8

    .line 2577
    array-length v9, v8

    int-to-byte v9, v9

    aput-byte v9, v3, v12

    move v9, v5

    .line 2578
    :goto_8
    array-length v10, v8

    if-ge v9, v10, :cond_e

    add-int/lit8 v10, v13, 0x1

    .line 2579
    aget-byte v11, v8, v9

    aput-byte v11, v3, v13

    add-int/lit8 v9, v9, 0x1

    move v13, v10

    goto :goto_8

    .line 2580
    :cond_e
    iget-object v8, v4, Lcom/uhf/api/cls/Reader$Default_Param;->subkey:Ljava/lang/String;

    const-string v9, "modulesave/hpupload"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 2581
    iget-object v4, v4, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    check-cast v4, [I

    check-cast v4, [I

    move v6, v5

    :goto_9
    if-ge v6, v7, :cond_15

    add-int/lit8 v8, v13, 0x1

    .line 2584
    aget v9, v4, v6

    and-int/2addr v9, v15

    shr-int/lit8 v9, v9, 0x18

    int-to-byte v9, v9

    aput-byte v9, v3, v13

    add-int/lit8 v9, v8, 0x1

    .line 2585
    aget v10, v4, v6

    and-int/2addr v10, v14

    shr-int/2addr v10, v2

    int-to-byte v10, v10

    aput-byte v10, v3, v8

    add-int/lit8 v8, v9, 0x1

    .line 2586
    aget v10, v4, v6

    and-int v10, v10, v16

    shr-int/lit8 v10, v10, 0x8

    int-to-byte v10, v10

    aput-byte v10, v3, v9

    add-int/lit8 v13, v8, 0x1

    .line 2587
    aget v9, v4, v6

    and-int/lit16 v9, v9, 0xff

    int-to-byte v9, v9

    aput-byte v9, v3, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    .line 2589
    :cond_f
    iget-object v7, v4, Lcom/uhf/api/cls/Reader$Default_Param;->subkey:Ljava/lang/String;

    const-string v8, "modulesave/antport"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11

    .line 2591
    iget-object v4, v4, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    check-cast v4, [Ljava/lang/Integer;

    check-cast v4, [Ljava/lang/Integer;

    move v7, v5

    move v8, v7

    .line 2593
    :goto_a
    array-length v9, v4

    if-ge v7, v9, :cond_10

    .line 2595
    aget-object v9, v4, v7

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    sub-int/2addr v9, v6

    shl-int v9, v6, v9

    or-int/2addr v8, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_a

    :cond_10
    add-int/lit8 v4, v13, 0x1

    and-int v6, v8, v15

    shr-int/lit8 v6, v6, 0x18

    int-to-byte v6, v6

    .line 2598
    aput-byte v6, v3, v13

    add-int/lit8 v6, v4, 0x1

    and-int v7, v8, v14

    shr-int/lit8 v2, v7, 0x10

    int-to-byte v2, v2

    .line 2599
    aput-byte v2, v3, v4

    add-int/lit8 v2, v6, 0x1

    and-int v4, v8, v16

    shr-int/lit8 v4, v4, 0x8

    int-to-byte v4, v4

    .line 2600
    aput-byte v4, v3, v6

    and-int/lit16 v4, v8, 0xff

    int-to-byte v4, v4

    .line 2601
    aput-byte v4, v3, v2

    goto :goto_c

    .line 2603
    :cond_11
    iget-object v2, v4, Lcom/uhf/api/cls/Reader$Default_Param;->subkey:Ljava/lang/String;

    const-string v4, "modulesave/default"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    goto :goto_c

    .line 2607
    :cond_12
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    monitor-exit p0

    return-object v2

    .line 2609
    :cond_13
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    monitor-exit p0

    return-object v2

    .line 2555
    :cond_14
    :goto_b
    iget-object v4, v4, Lcom/uhf/api/cls/Reader$Default_Param;->val:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    and-int v6, v4, v15

    shr-int/lit8 v6, v6, 0x18

    int-to-byte v6, v6

    aput-byte v6, v3, v12

    and-int v6, v4, v14

    shr-int/lit8 v2, v6, 0x10

    int-to-byte v2, v2

    aput-byte v2, v3, v13

    and-int v2, v4, v16

    shr-int/lit8 v2, v2, 0x8

    int-to-byte v2, v2

    aput-byte v2, v3, v11

    and-int/lit16 v2, v4, 0xff

    int-to-byte v2, v2

    aput-byte v2, v3, v10

    .line 2610
    :cond_15
    :goto_c
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2446
    :pswitch_3
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v3, v3, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v4

    move-object/from16 v5, p2

    check-cast v5, [B

    check-cast v5, [B

    invoke-virtual {v2, v3, v4, v5}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2520
    :pswitch_4
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$CustomParam_ST;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2523
    :try_start_1
    iget-object v4, v2, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    const-string v7, "US-ASCII"

    invoke-virtual {v4, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2527
    :catch_0
    :try_start_2
    aget-byte v4, v9, v5

    const/16 v7, 0x30

    if-ne v4, v7, :cond_16

    .line 2531
    iget-object v4, v2, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    iget-object v7, v2, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    array-length v7, v7

    invoke-static {v4, v5, v3, v12, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2532
    iget-object v2, v2, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    array-length v2, v2

    int-to-short v2, v2

    and-int v4, v2, v16

    shr-int/lit8 v4, v4, 0x8

    int-to-byte v4, v4

    aput-byte v4, v3, v5

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v3, v6

    goto :goto_d

    .line 2537
    :cond_16
    array-length v4, v9

    invoke-static {v9, v5, v3, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2538
    array-length v4, v9

    aput-byte v5, v3, v4

    .line 2539
    iget-object v4, v2, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    array-length v4, v4

    and-int v4, v4, v16

    shr-int/lit8 v4, v4, 0x8

    int-to-byte v4, v4

    const/16 v6, 0x30

    aput-byte v4, v3, v6

    const/16 v4, 0x31

    .line 2540
    iget-object v6, v2, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    array-length v6, v6

    and-int/lit16 v6, v6, 0xff

    int-to-byte v6, v6

    aput-byte v6, v3, v4

    .line 2541
    iget-object v4, v2, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 v6, 0x32

    iget-object v2, v2, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    array-length v2, v2

    invoke-static {v4, v5, v3, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2543
    :goto_d
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2433
    :pswitch_5
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$Reader_Ip;

    iget-object v2, v2, Lcom/uhf/api/cls/Reader$Reader_Ip;->ip:[B

    array-length v2, v2

    .line 2434
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$Reader_Ip;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader$Reader_Ip;->mask:[B

    array-length v4, v4

    .line 2435
    move-object/from16 v7, p2

    check-cast v7, Lcom/uhf/api/cls/Reader$Reader_Ip;

    iget-object v7, v7, Lcom/uhf/api/cls/Reader$Reader_Ip;->gateway:[B

    array-length v7, v7

    int-to-byte v8, v2

    aput-byte v8, v3, v5

    int-to-byte v8, v4

    aput-byte v8, v3, v6

    int-to-byte v6, v7

    aput-byte v6, v3, v12

    .line 2439
    move-object/from16 v6, p2

    check-cast v6, Lcom/uhf/api/cls/Reader$Reader_Ip;

    iget-object v6, v6, Lcom/uhf/api/cls/Reader$Reader_Ip;->ip:[B

    invoke-static {v6, v5, v3, v13, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2440
    move-object/from16 v6, p2

    check-cast v6, Lcom/uhf/api/cls/Reader$Reader_Ip;

    iget-object v6, v6, Lcom/uhf/api/cls/Reader$Reader_Ip;->mask:[B

    add-int/2addr v2, v13

    invoke-static {v6, v5, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2441
    move-object/from16 v6, p2

    check-cast v6, Lcom/uhf/api/cls/Reader$Reader_Ip;

    iget-object v6, v6, Lcom/uhf/api/cls/Reader$Reader_Ip;->gateway:[B

    add-int/2addr v2, v4

    invoke-static {v6, v5, v3, v2, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2442
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2419
    :pswitch_6
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$HoptableData_ST;->lenhtb:I

    int-to-byte v4, v4

    aput-byte v4, v3, v5

    move v4, v5

    .line 2421
    :goto_e
    aget-byte v6, v3, v5

    if-ge v4, v6, :cond_17

    mul-int/lit8 v6, v4, 0x4

    add-int/lit8 v7, v6, 0x1

    .line 2422
    move-object/from16 v8, p2

    check-cast v8, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    aget v8, v8, v4

    and-int/2addr v8, v15

    shr-int/lit8 v8, v8, 0x18

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v7, v6, 0x2

    .line 2423
    move-object/from16 v8, p2

    check-cast v8, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    aget v8, v8, v4

    and-int/2addr v8, v14

    shr-int/2addr v8, v2

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v7, v6, 0x3

    .line 2424
    move-object/from16 v8, p2

    check-cast v8, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    aget v8, v8, v4

    and-int v8, v8, v16

    shr-int/lit8 v8, v8, 0x8

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v6, v6, 0x4

    .line 2425
    move-object/from16 v7, p2

    check-cast v7, Lcom/uhf/api/cls/Reader$HoptableData_ST;

    iget-object v7, v7, Lcom/uhf/api/cls/Reader$HoptableData_ST;->htb:[I

    aget v7, v7, v4

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v3, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    .line 2427
    :cond_17
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2410
    :pswitch_7
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {v4}, Lcom/uhf/api/cls/Reader$Region_Conf;->value()I

    move-result v4

    and-int v7, v4, v15

    shr-int/lit8 v7, v7, 0x18

    int-to-byte v7, v7

    aput-byte v7, v3, v5

    and-int v7, v4, v14

    shr-int/lit8 v2, v7, 0x10

    int-to-byte v2, v2

    aput-byte v2, v3, v6

    and-int v2, v4, v16

    shr-int/lit8 v2, v2, 0x8

    int-to-byte v2, v2

    aput-byte v2, v3, v12

    and-int/lit16 v2, v4, 0xff

    int-to-byte v2, v2

    aput-byte v2, v3, v13

    .line 2415
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2397
    :pswitch_8
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potlcnt:I

    int-to-byte v4, v4

    aput-byte v4, v3, v5

    move v4, v5

    .line 2398
    :goto_f
    aget-byte v6, v3, v5

    if-ge v4, v6, :cond_18

    mul-int/lit8 v6, v4, 0x5

    add-int/lit8 v7, v6, 0x1

    .line 2399
    move-object/from16 v8, p2

    check-cast v8, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    aget-object v8, v8, v4

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$Inv_Potl;->potl:Lcom/uhf/api/cls/Reader$SL_TagProtocol;

    invoke-virtual {v8}, Lcom/uhf/api/cls/Reader$SL_TagProtocol;->value()I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v7, v6, 0x2

    .line 2400
    move-object/from16 v8, p2

    check-cast v8, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    aget-object v8, v8, v4

    iget v8, v8, Lcom/uhf/api/cls/Reader$Inv_Potl;->weight:I

    and-int/2addr v8, v15

    shr-int/lit8 v8, v8, 0x18

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v7, v6, 0x3

    .line 2401
    move-object/from16 v8, p2

    check-cast v8, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    aget-object v8, v8, v4

    iget v8, v8, Lcom/uhf/api/cls/Reader$Inv_Potl;->weight:I

    and-int/2addr v8, v14

    shr-int/2addr v8, v2

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v7, v6, 0x4

    .line 2402
    move-object/from16 v8, p2

    check-cast v8, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    aget-object v8, v8, v4

    iget v8, v8, Lcom/uhf/api/cls/Reader$Inv_Potl;->weight:I

    and-int v8, v8, v16

    shr-int/lit8 v8, v8, 0x8

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v6, v6, 0x5

    .line 2403
    move-object/from16 v7, p2

    check-cast v7, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;

    iget-object v7, v7, Lcom/uhf/api/cls/Reader$Inv_Potls_ST;->potls:[Lcom/uhf/api/cls/Reader$Inv_Potl;

    aget-object v7, v7, v4

    iget v7, v7, Lcom/uhf/api/cls/Reader$Inv_Potl;->weight:I

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v3, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 2406
    :cond_18
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2373
    :pswitch_9
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    if-eqz v4, :cond_1b

    .line 2374
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->accesspwd:[B

    const/16 v8, 0xa

    if-nez v4, :cond_19

    aput-byte v8, v3, v5

    goto :goto_10

    :cond_19
    const/16 v4, 0xe

    aput-byte v4, v3, v5

    .line 2378
    :goto_10
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bank:I

    int-to-byte v4, v4

    aput-byte v4, v3, v6

    .line 2379
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->startaddr:I

    and-int/2addr v4, v15

    shr-int/lit8 v4, v4, 0x18

    int-to-byte v4, v4

    aput-byte v4, v3, v12

    .line 2380
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->startaddr:I

    and-int/2addr v4, v14

    shr-int/2addr v4, v2

    int-to-byte v4, v4

    aput-byte v4, v3, v13

    .line 2381
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->startaddr:I

    and-int v4, v4, v16

    shr-int/lit8 v4, v4, 0x8

    int-to-byte v4, v4

    aput-byte v4, v3, v11

    .line 2382
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->startaddr:I

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v3, v10

    .line 2384
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bytecnt:I

    and-int/2addr v4, v15

    shr-int/lit8 v4, v4, 0x18

    int-to-byte v4, v4

    aput-byte v4, v3, v7

    .line 2385
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bytecnt:I

    and-int/2addr v4, v14

    shr-int/lit8 v2, v4, 0x10

    int-to-byte v2, v2

    const/4 v4, 0x7

    aput-byte v2, v3, v4

    .line 2386
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget v2, v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bytecnt:I

    and-int v2, v2, v16

    shr-int/lit8 v2, v2, 0x8

    int-to-byte v2, v2

    aput-byte v2, v3, v17

    .line 2387
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget v2, v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bytecnt:I

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    const/16 v4, 0x9

    aput-byte v2, v3, v4

    .line 2388
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget-object v2, v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;->accesspwd:[B

    if-eqz v2, :cond_1a

    .line 2389
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    iget-object v2, v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;->accesspwd:[B

    invoke-static {v2, v5, v3, v8, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2390
    :cond_1a
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2392
    :cond_1b
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v3, v3, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v4

    invoke-virtual {v2, v3, v4, v9}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2349
    :pswitch_a
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    if-eqz v4, :cond_1d

    .line 2350
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->bank:I

    int-to-byte v4, v4

    aput-byte v4, v3, v5

    .line 2351
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->startaddr:I

    and-int/2addr v4, v15

    shr-int/lit8 v4, v4, 0x18

    int-to-byte v4, v4

    aput-byte v4, v3, v6

    .line 2352
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->startaddr:I

    and-int/2addr v4, v14

    shr-int/2addr v4, v2

    int-to-byte v4, v4

    aput-byte v4, v3, v12

    .line 2353
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->startaddr:I

    and-int v4, v4, v16

    shr-int/lit8 v4, v4, 0x8

    int-to-byte v4, v4

    aput-byte v4, v3, v13

    .line 2354
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->startaddr:I

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v3, v11

    .line 2356
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->flen:I

    and-int/2addr v4, v15

    shr-int/lit8 v4, v4, 0x18

    int-to-byte v4, v4

    aput-byte v4, v3, v10

    .line 2357
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->flen:I

    and-int/2addr v4, v14

    shr-int/lit8 v2, v4, 0x10

    int-to-byte v2, v2

    aput-byte v2, v3, v7

    .line 2358
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v2, v2, Lcom/uhf/api/cls/Reader$TagFilter_ST;->flen:I

    and-int v2, v2, v16

    shr-int/lit8 v2, v2, 0x8

    int-to-byte v2, v2

    const/4 v4, 0x7

    aput-byte v2, v3, v4

    .line 2359
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v2, v2, Lcom/uhf/api/cls/Reader$TagFilter_ST;->flen:I

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v3, v17

    .line 2361
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v2, v2, Lcom/uhf/api/cls/Reader$TagFilter_ST;->flen:I

    div-int/lit8 v2, v2, 0x8

    .line 2362
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->flen:I

    rem-int/lit8 v4, v4, 0x8

    if-eqz v4, :cond_1c

    add-int/lit8 v2, v2, 0x1

    .line 2364
    :cond_1c
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget-object v4, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->fdata:[B

    const/16 v6, 0x9

    invoke-static {v4, v5, v3, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v2, v6

    .line 2365
    move-object/from16 v4, p2

    check-cast v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;

    iget v4, v4, Lcom/uhf/api/cls/Reader$TagFilter_ST;->isInvert:I

    int-to-byte v4, v4

    aput-byte v4, v3, v2

    .line 2366
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2368
    :cond_1d
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v3, v3, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v4

    invoke-virtual {v2, v3, v4, v9}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto/16 :goto_17

    .line 2308
    :pswitch_b
    move-object/from16 v2, p2

    check-cast v2, Lcom/uhf/api/cls/Reader$AntPowerConf;

    .line 2309
    iget-boolean v4, v1, Lcom/uhf/api/cls/Reader;->isfilterpw:Z

    if-eqz v4, :cond_25

    move v4, v5

    .line 2311
    :goto_11
    iget v7, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    if-ge v4, v7, :cond_1f

    .line 2312
    iget-object v7, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v7, v7, v4

    iget-short v7, v7, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    const/16 v8, 0x1f4

    if-lt v7, v8, :cond_20

    iget-object v7, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v7, v7, v4

    iget-short v7, v7, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    if-ge v7, v8, :cond_1e

    goto :goto_12

    :cond_1e
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_1f
    move v6, v5

    :cond_20
    :goto_12
    if-eqz v6, :cond_24

    .line 2318
    new-instance v4, Lcom/uhf/api/cls/Reader$AntPowerConf;

    invoke-direct {v4, v1}, Lcom/uhf/api/cls/Reader$AntPowerConf;-><init>(Lcom/uhf/api/cls/Reader;)V

    iput-object v4, v1, Lcom/uhf/api/cls/Reader;->setpower:Lcom/uhf/api/cls/Reader$AntPowerConf;

    .line 2319
    iget v6, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    iput v6, v4, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    move v4, v5

    .line 2320
    :goto_13
    iget v6, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    if-ge v4, v6, :cond_21

    .line 2321
    iget-object v6, v1, Lcom/uhf/api/cls/Reader;->setpower:Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v6, v6, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    new-instance v7, Lcom/uhf/api/cls/Reader$AntPower;

    invoke-direct {v7, v1}, Lcom/uhf/api/cls/Reader$AntPower;-><init>(Lcom/uhf/api/cls/Reader;)V

    aput-object v7, v6, v4

    .line 2322
    iget-object v6, v1, Lcom/uhf/api/cls/Reader;->setpower:Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v6, v6, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v6, v6, v4

    iget-object v7, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v7, v7, v4

    iget-short v7, v7, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    iput-short v7, v6, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    .line 2323
    iget-object v6, v1, Lcom/uhf/api/cls/Reader;->setpower:Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v6, v6, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v6, v6, v4

    iget-object v7, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v7, v7, v4

    iget-short v7, v7, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    iput-short v7, v6, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :cond_21
    move v4, v5

    .line 2326
    :goto_14
    iget v6, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    if-ge v4, v6, :cond_26

    .line 2327
    iget-object v6, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v6, v6, v4

    iget-short v6, v6, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    const/16 v7, 0x1f4

    if-ge v6, v7, :cond_22

    .line 2328
    iget-object v6, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v6, v6, v4

    iput-short v7, v6, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    .line 2329
    :cond_22
    iget-object v6, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v6, v6, v4

    iget-short v6, v6, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    const/16 v7, 0x1f4

    if-ge v6, v7, :cond_23

    .line 2330
    iget-object v6, v2, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v6, v6, v4

    iput-short v7, v6, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    :cond_23
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    .line 2334
    :cond_24
    iput-object v9, v1, Lcom/uhf/api/cls/Reader;->setpower:Lcom/uhf/api/cls/Reader$AntPowerConf;

    :cond_25
    move-object/from16 v2, p2

    .line 2337
    :cond_26
    move-object v4, v2

    check-cast v4, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget v4, v4, Lcom/uhf/api/cls/Reader$AntPowerConf;->antcnt:I

    int-to-byte v4, v4

    aput-byte v4, v3, v5

    move v4, v5

    .line 2338
    :goto_15
    aget-byte v6, v3, v5

    if-ge v4, v6, :cond_27

    mul-int/lit8 v6, v4, 0x5

    add-int/lit8 v7, v6, 0x1

    .line 2339
    move-object v8, v2

    check-cast v8, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v8, v8, v4

    iget v8, v8, Lcom/uhf/api/cls/Reader$AntPower;->antid:I

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v7, v6, 0x2

    .line 2340
    move-object v8, v2

    check-cast v8, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v8, v8, v4

    iget-short v8, v8, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    and-int v8, v8, v16

    shr-int/lit8 v8, v8, 0x8

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v7, v6, 0x3

    .line 2341
    move-object v8, v2

    check-cast v8, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v8, v8, v4

    iget-short v8, v8, Lcom/uhf/api/cls/Reader$AntPower;->readPower:S

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v7, v6, 0x4

    .line 2342
    move-object v8, v2

    check-cast v8, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v8, v8, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v8, v8, v4

    iget-short v8, v8, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    and-int v8, v8, v16

    shr-int/lit8 v8, v8, 0x8

    int-to-byte v8, v8

    aput-byte v8, v3, v7

    add-int/lit8 v6, v6, 0x5

    .line 2343
    move-object v7, v2

    check-cast v7, Lcom/uhf/api/cls/Reader$AntPowerConf;

    iget-object v7, v7, Lcom/uhf/api/cls/Reader$AntPowerConf;->Powers:[Lcom/uhf/api/cls/Reader$AntPower;

    aget-object v7, v7, v4

    iget-short v7, v7, Lcom/uhf/api/cls/Reader$AntPower;->writePower:S

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    aput-byte v7, v3, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    .line 2345
    :cond_27
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    goto :goto_17

    .line 2614
    :goto_16
    check-cast v4, [I

    aget v4, v4, v5

    and-int v7, v4, v15

    shr-int/lit8 v7, v7, 0x18

    int-to-byte v7, v7

    aput-byte v7, v3, v5

    and-int v7, v4, v14

    shr-int/lit8 v2, v7, 0x10

    int-to-byte v2, v2

    aput-byte v2, v3, v6

    and-int v2, v4, v16

    shr-int/lit8 v2, v2, 0x8

    int-to-byte v2, v2

    aput-byte v2, v3, v12

    and-int/lit16 v2, v4, 0xff

    int-to-byte v2, v2

    aput-byte v2, v3, v13

    .line 2619
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v4, v4, v5

    invoke-virtual/range {p1 .. p1}, Lcom/uhf/api/cls/Reader$Mtr_Param;->value()I

    move-result v5

    invoke-virtual {v2, v4, v5, v3}, Lcom/uhf/api/cls/JniModuleAPI;->ParamSet_BaseType(II[B)I

    move-result v2

    .line 2624
    :goto_17
    invoke-static {v2}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 2625
    monitor-exit p0

    return-object v2

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 2626
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_0
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public PsamTransceiver(II[B[I[B[BS)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 11

    move-object v1, p0

    .line 1906
    monitor-enter p0

    .line 1907
    :try_start_0
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v0, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v3, 0x0

    aget v3, v0, v3

    move v4, p1

    move v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v10, p7

    invoke-virtual/range {v2 .. v10}, Lcom/uhf/api/cls/JniModuleAPI;->PsamTransceiver(III[B[I[B[BS)I

    move-result v0

    .line 1909
    invoke-static {v0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 1910
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1911
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public ReadDataOnReader(I[BI)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 1778
    monitor-enter p0

    .line 1779
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/uhf/api/cls/JniModuleAPI;->ReadDataOnReader(II[BI)I

    move-result p1

    .line 1780
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1781
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1782
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public ReadTagLED(ISSLcom/uhf/api/cls/R2000_calibration$TagLED_DATA;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 10

    .line 2942
    monitor-enter p0

    const/16 v0, 0x12c

    :try_start_0
    new-array v0, v0, [B

    const/4 v1, 0x1

    new-array v8, v1, [I

    .line 2945
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v9, 0x0

    aget v2, v2, v9

    move v3, p1

    move v4, p3

    move v5, p2

    move-object v6, v0

    move-object v7, v8

    invoke-virtual/range {v1 .. v7}, Lcom/uhf/api/cls/JniModuleAPI;->ReadTagLED(IISS[B[I)I

    move-result p1

    if-nez p1, :cond_0

    .line 2947
    new-instance p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;

    new-instance p3, Lcom/uhf/api/cls/R2000_calibration;

    invoke-direct {p3}, Lcom/uhf/api/cls/R2000_calibration;-><init>()V

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget v1, v8, v9

    invoke-direct {p2, p3, v0, v1}, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;-><init>(Lcom/uhf/api/cls/R2000_calibration;[BI)V

    .line 2948
    iget p3, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtAntenna:I

    iput p3, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtAntenna:I

    .line 2949
    iget p3, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtFrequency:I

    iput p3, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtFrequency:I

    .line 2950
    iget p3, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtLqi:I

    iput p3, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtLqi:I

    .line 2951
    iget p3, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtPhase:I

    iput p3, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtPhase:I

    .line 2952
    iget p3, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtPro:I

    iput p3, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtPro:I

    .line 2953
    iget p3, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtReadCount:I

    iput p3, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtReadCount:I

    .line 2954
    iget p3, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtTsmp:I

    iput p3, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->pvtTsmp:I

    const/4 p3, 0x2

    new-array v0, p3, [B

    .line 2955
    iput-object v0, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->tagcrc:[B

    new-array v0, p3, [B

    .line 2956
    iput-object v0, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->tagpc:[B

    .line 2957
    iget-object v0, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->tagepc:[B

    array-length v0, v0

    new-array v0, v0, [B

    iput-object v0, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->tagepc:[B

    .line 2958
    iget-object v0, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->tagcrc:[B

    iget-object v1, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->tagcrc:[B

    invoke-static {v0, v9, v1, v9, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2959
    iget-object v0, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->tagepc:[B

    iget-object v1, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->tagepc:[B

    iget-object v2, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->tagepc:[B

    array-length v2, v2

    invoke-static {v0, v9, v1, v9, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2960
    iget-object v0, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->tagpc:[B

    iget-object v1, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->tagpc:[B

    invoke-static {v0, v9, v1, v9, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2961
    iget-object p3, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->BankData:[B

    if-eqz p3, :cond_0

    .line 2962
    iget-object p3, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->BankData:[B

    array-length p3, p3

    new-array p3, p3, [B

    iput-object p3, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->BankData:[B

    .line 2963
    iget-object p3, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->BankData:[B

    iget-object p4, p4, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->BankData:[B

    iget-object p2, p2, Lcom/uhf/api/cls/R2000_calibration$TagLED_DATA;->BankData:[B

    array-length p2, p2

    invoke-static {p3, v9, p4, v9, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2967
    :cond_0
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 2968
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 2969
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public ReadTagTemperature(ICIIIIIS[BLcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p10

    .line 2907
    monitor-enter p0

    const/16 v2, 0x12c

    :try_start_0
    new-array v2, v2, [B

    const/4 v3, 0x1

    new-array v15, v3, [I

    .line 2910
    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v4, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v14, 0x0

    aget v4, v4, v14

    add-int v5, p5, p6

    add-int v9, v5, p7

    move/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v10, p6

    move/from16 v11, p7

    move/from16 v12, p8

    move-object/from16 v13, p9

    move-object v14, v2

    invoke-virtual/range {v3 .. v15}, Lcom/uhf/api/cls/JniModuleAPI;->ReadTagTemperature(IICIIIIIS[B[B[I)I

    move-result v3

    if-nez v3, :cond_1

    .line 2914
    new-instance v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;

    new-instance v5, Lcom/uhf/api/cls/R2000_calibration;

    invoke-direct {v5}, Lcom/uhf/api/cls/R2000_calibration;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move/from16 v6, p4

    invoke-direct {v4, v5, v2, v6}, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;-><init>(Lcom/uhf/api/cls/R2000_calibration;[BI)V

    .line 2915
    iget v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtAntenna:I

    iput v2, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtAntenna:I

    .line 2916
    iget v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtFrequency:I

    iput v2, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtFrequency:I

    .line 2917
    iget v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtLqi:I

    iput v2, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtLqi:I

    .line 2918
    iget v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtPhase:I

    iput v2, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtPhase:I

    .line 2919
    iget v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtPro:I

    iput v2, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtPro:I

    .line 2920
    iget v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtReadCount:I

    iput v2, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtReadCount:I

    .line 2921
    iget v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtTsmp:I

    iput v2, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtTsmp:I

    const/4 v2, 0x2

    new-array v5, v2, [B

    .line 2922
    iput-object v5, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagcrc:[B

    new-array v5, v2, [B

    .line 2923
    iput-object v5, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagpc:[B

    .line 2924
    iget-object v5, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagepc:[B

    array-length v5, v5

    new-array v5, v5, [B

    iput-object v5, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagepc:[B

    .line 2925
    iget-object v5, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagcrc:[B

    iget-object v6, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagcrc:[B

    const/4 v7, 0x0

    invoke-static {v5, v7, v6, v7, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2926
    iget-object v5, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagepc:[B

    iget-object v6, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagepc:[B

    iget-object v8, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagepc:[B

    array-length v8, v8

    invoke-static {v5, v7, v6, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2927
    iget-object v5, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagpc:[B

    iget-object v6, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagpc:[B

    invoke-static {v5, v7, v6, v7, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2928
    iget-object v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->BankData:[B

    if-eqz v2, :cond_0

    .line 2929
    iget-object v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->BankData:[B

    array-length v2, v2

    new-array v2, v2, [B

    iput-object v2, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->BankData:[B

    .line 2930
    iget-object v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->BankData:[B

    iget-object v5, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->BankData:[B

    iget-object v6, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->BankData:[B

    array-length v6, v6

    invoke-static {v2, v7, v5, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2932
    :cond_0
    iget-object v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->temperdata:[B

    array-length v2, v2

    new-array v2, v2, [B

    iput-object v2, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->temperdata:[B

    .line 2933
    iget-object v2, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->temperdata:[B

    iget-object v0, v0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->temperdata:[B

    iget-object v4, v4, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->temperdata:[B

    array-length v4, v4

    invoke-static {v2, v7, v0, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2935
    :cond_1
    invoke-static {v3}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 2936
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 2937
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public ResetRfidModule()Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 2871
    monitor-enter p0

    .line 2872
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/uhf/api/cls/JniModuleAPI;->ResetRfidModule(I)I

    move-result v0

    .line 2873
    invoke-static {v0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 2874
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 2875
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public Reset_IT()V
    .locals 4

    .line 4422
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v0, v1, :cond_0

    goto :goto_1

    .line 4426
    :cond_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7v2:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 4429
    :cond_1
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_S2:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v0, v1, :cond_4

    .line 4430
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/uhf/api/cls/Reader;->IT_S2_start:J

    .line 4431
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/uhf/api/cls/Reader;->IT_S2_start:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    goto :goto_2

    .line 4427
    :cond_2
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/uhf/api/cls/Reader;->IT_E7_start:J

    .line 4428
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/uhf/api/cls/Reader;->IT_E7_start:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    goto :goto_2

    .line 4423
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->Reset_IT_CT()V

    .line 4424
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    sget-object v1, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne v0, v1, :cond_4

    .line 4425
    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->it_mode_V:Lcom/uhf/api/cls/Reader$IT_MODE;

    :cond_4
    :goto_2
    return-void
.end method

.method public Reset_IT_CT()V
    .locals 4

    .line 4404
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->quetagstr:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    const/4 v0, 0x0

    .line 4408
    iput v0, p0, Lcom/uhf/api/cls/Reader;->totalcount:I

    .line 4409
    iput v0, p0, Lcom/uhf/api/cls/Reader;->totalcountlast:I

    .line 4411
    iget v1, p0, Lcom/uhf/api/cls/Reader;->IT_CT_step_init:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 4412
    iput v1, p0, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    goto :goto_0

    .line 4414
    :cond_0
    iput v0, p0, Lcom/uhf/api/cls/Reader;->IT_CT_step:I

    .line 4415
    :goto_0
    iput v0, p0, Lcom/uhf/api/cls/Reader;->IT_CT_c:I

    .line 4416
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    .line 4417
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/uhf/api/cls/Reader;->IT_CT_start:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/uhf/api/cls/Reader;->vstaticstarttick:J

    return-void
.end method

.method public SaveDataOnReader(I[BI)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 1770
    monitor-enter p0

    .line 1771
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/uhf/api/cls/JniModuleAPI;->SaveDataOnReader(II[BI)I

    move-result p1

    .line 1772
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1773
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1774
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public SetFilterSessioninTargetA([III)I
    .locals 2

    .line 2974
    new-instance v0, Lcom/uhf/api/cls/R2000_calibration$FilterS2inA_DATA;

    new-instance v1, Lcom/uhf/api/cls/R2000_calibration;

    invoke-direct {v1}, Lcom/uhf/api/cls/R2000_calibration;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, v1, p1, p2, p3}, Lcom/uhf/api/cls/R2000_calibration$FilterS2inA_DATA;-><init>(Lcom/uhf/api/cls/R2000_calibration;[III)V

    .line 2975
    new-instance p1, Lcom/uhf/api/cls/R2000_calibration;

    invoke-direct {p1}, Lcom/uhf/api/cls/R2000_calibration;-><init>()V

    .line 2976
    sget-object p2, Lcom/uhf/api/cls/R2000_calibration$R2000cmd;->S2TA:Lcom/uhf/api/cls/R2000_calibration$R2000cmd;

    invoke-virtual {v0}, Lcom/uhf/api/cls/R2000_calibration$FilterS2inA_DATA;->ToByteData()[B

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/uhf/api/cls/R2000_calibration;->GetSendCmd(Lcom/uhf/api/cls/R2000_calibration$R2000cmd;[B)[B

    move-result-object p1

    .line 2979
    new-instance p2, Lcom/uhf/api/cls/Reader$MsgObj;

    invoke-direct {p2, p0}, Lcom/uhf/api/cls/Reader$MsgObj;-><init>(Lcom/uhf/api/cls/Reader;)V

    const/16 p3, 0x1388

    .line 2980
    invoke-direct {p0, p1, p3, p2}, Lcom/uhf/api/cls/Reader;->SendandRev([BILcom/uhf/api/cls/Reader$MsgObj;)I

    move-result p1

    if-eqz p1, :cond_0

    return p1

    .line 2984
    :cond_0
    iget-object p1, p2, Lcom/uhf/api/cls/Reader$MsgObj;->status:[B

    const/4 p3, 0x0

    aget-byte p1, p1, p3

    shl-int/lit8 p1, p1, 0x8

    iget-object p2, p2, Lcom/uhf/api/cls/Reader$MsgObj;->status:[B

    const/4 p3, 0x1

    aget-byte p2, p2, p3

    or-int/2addr p1, p2

    return p1
.end method

.method public SetGPO(II)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 3

    .line 1873
    monitor-enter p0

    .line 1874
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1, p1, p2}, Lcom/uhf/api/cls/JniModuleAPI;->SetGPO(III)I

    move-result p1

    .line 1875
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1876
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1877
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public Set_IT_Params(Lcom/uhf/api/cls/Reader$IT_MODE;[Ljava/lang/Object;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1289
    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq p1, v0, :cond_4

    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7CT:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-eq p1, v0, :cond_4

    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7StopP:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne p1, v0, :cond_0

    goto/16 :goto_1

    .line 1314
    :cond_0
    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_S2:Lcom/uhf/api/cls/Reader$IT_MODE;

    const-string v6, "Length must be 4 and type must be Integer."

    if-ne p1, v0, :cond_1

    .line 1318
    :try_start_0
    aget-object p1, p2, v4

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_S2_m1_cycle:I

    .line 1319
    aget-object p1, p2, v5

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_S2_ctagcount:I

    .line 1321
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_S2_m1_cycle2:I

    .line 1322
    aget-object p1, p2, v2

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_S2_ctagcount2:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v5

    .line 1325
    :catch_0
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1329
    :cond_1
    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-eq p1, v0, :cond_3

    sget-object v0, Lcom/uhf/api/cls/Reader$IT_MODE;->IT_MODE_E7v2:Lcom/uhf/api/cls/Reader$IT_MODE;

    if-ne p1, v0, :cond_2

    goto :goto_0

    :cond_2
    return v4

    .line 1333
    :cond_3
    :goto_0
    :try_start_1
    aget-object p1, p2, v4

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_E7_m1_cycle:I

    .line 1334
    aget-object p1, p2, v5

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_E7_ctagcount:I

    .line 1336
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_E7_m1_cycle2:I

    .line 1337
    aget-object p1, p2, v2

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_E7_ctagcount2:I

    .line 1339
    aget-object p1, p2, v1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_E7_rfm:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return v5

    .line 1341
    :catch_1
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, v6}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1293
    :cond_4
    :goto_1
    :try_start_2
    aget-object p1, p2, v4

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m1_keep:I

    .line 1294
    aget-object p1, p2, v5

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m1_toma:I

    .line 1305
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m3_cycleread:I

    .line 1306
    aget-object p1, p2, v2

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m3_cyclestop:I

    .line 1307
    aget-object p1, p2, v1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m3_toma:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    return v5

    .line 1310
    :catch_2
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "check paramters Length and data type must be Integer."

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public Setdutycycle(I)V
    .locals 4

    if-ltz p1, :cond_1

    const/16 v0, 0xb

    if-le p1, v0, :cond_0

    goto :goto_0

    :cond_0
    int-to-double v0, p1

    const-wide v2, 0x3fa999999999999aL    # 0.05

    mul-double/2addr v0, v2

    const-wide v2, 0x407f400000000000L    # 500.0

    mul-double/2addr v0, v2

    double-to-int p1, v0

    .line 1352
    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m3_cyclestop:I

    rsub-int p1, p1, 0x1f4

    .line 1353
    iput p1, p0, Lcom/uhf/api/cls/Reader;->IT_CT_m3_cycleread:I

    :cond_1
    :goto_0
    return-void
.end method

.method Sort([II)[I
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_2

    move v2, v0

    :goto_1
    if-ge v2, p2, :cond_1

    .line 4115
    aget v3, p1, v1

    aget v4, p1, v2

    if-ge v3, v4, :cond_0

    .line 4116
    aget v3, p1, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 4117
    aget v4, p1, v2

    aput v4, p1, v1

    .line 4118
    aput v3, p1, v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 4122
    :cond_2
    new-array v1, p2, [I

    .line 4123
    invoke-static {p1, v0, v1, v0, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method public SpecParamsForReader(IZLcom/uhf/api/cls/Reader$SpecObject;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 12

    .line 3031
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-nez p1, :cond_7

    .line 3034
    new-instance p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;

    invoke-direct {p1, p0}, Lcom/uhf/api/cls/Reader$CustomParam_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    const-string v0, "R2000/oemregister"

    .line 3036
    iput-object v0, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamName:Ljava/lang/String;

    const-string v0, "reg:"

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz p2, :cond_4

    if-eqz p3, :cond_3

    .line 3039
    invoke-virtual {p3}, Lcom/uhf/api/cls/Reader$SpecObject;->Val()Ljava/lang/Object;

    move-result-object p2

    instance-of p2, p2, Lcom/uhf/api/cls/Reader$Region_Conf;

    if-nez p2, :cond_0

    goto/16 :goto_2

    :cond_0
    new-array p2, v3, [B

    .line 3044
    iput-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 3045
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    int-to-byte v6, v5

    aput-byte v6, p2, v5

    .line 3046
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    int-to-byte v7, v5

    aput-byte v7, p2, v4

    .line 3047
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    int-to-byte v8, v5

    aput-byte v8, p2, v2

    .line 3048
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    int-to-byte v9, v4

    aput-byte v9, p2, v1

    .line 3049
    sget-object p2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, p2, p1}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p2

    new-array v10, v3, [B

    .line 3051
    sget-object v11, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p2, v11, :cond_2

    move p2, v5

    :goto_0
    if-ge p2, v3, :cond_1

    .line 3053
    iget-object v11, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v11, v11, p2

    aput-byte v11, v10, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 3054
    :cond_1
    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v10}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/16 p2, 0x8

    new-array v0, p2, [B

    .line 3058
    iput-object v0, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 3060
    iget-object v0, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v6, v0, v5

    .line 3061
    iget-object v0, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v7, v0, v4

    .line 3062
    iget-object v0, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v8, v0, v2

    .line 3063
    iget-object v0, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v9, v0, v1

    .line 3064
    iget-object v0, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v6, v10, v5

    aput-byte v6, v0, v3

    .line 3065
    iget-object v0, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v6, v10, v4

    const/4 v7, 0x5

    aput-byte v6, v0, v7

    .line 3066
    sget-object v0, Lcom/uhf/api/cls/Reader$1;->$SwitchMap$com$uhf$api$cls$Reader$Region_Conf:[I

    invoke-virtual {p3}, Lcom/uhf/api/cls/Reader$SpecObject;->Val()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3}, Lcom/uhf/api/cls/Reader$Region_Conf;->ordinal()I

    move-result p3

    aget p3, v0, p3

    const/4 v0, 0x7

    const/4 v6, 0x6

    packed-switch p3, :pswitch_data_0

    .line 3146
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object p1

    .line 3143
    :pswitch_0
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0x17

    aput-byte p3, p2, v6

    goto/16 :goto_1

    .line 3140
    :pswitch_1
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0x16

    aput-byte p3, p2, v6

    goto/16 :goto_1

    .line 3137
    :pswitch_2
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0x15

    aput-byte p3, p2, v6

    goto/16 :goto_1

    .line 3134
    :pswitch_3
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0x14

    aput-byte p3, p2, v6

    goto/16 :goto_1

    .line 3131
    :pswitch_4
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0x13

    aput-byte p3, p2, v6

    goto/16 :goto_1

    .line 3128
    :pswitch_5
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0x12

    aput-byte p3, p2, v6

    goto/16 :goto_1

    .line 3125
    :pswitch_6
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0x11

    aput-byte p3, p2, v6

    goto/16 :goto_1

    .line 3122
    :pswitch_7
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0x10

    aput-byte p3, p2, v6

    goto/16 :goto_1

    .line 3119
    :pswitch_8
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0xf

    aput-byte p3, p2, v6

    goto/16 :goto_1

    .line 3116
    :pswitch_9
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0xd

    aput-byte p3, p2, v6

    goto :goto_1

    .line 3113
    :pswitch_a
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0xc

    aput-byte p3, p2, v6

    goto :goto_1

    .line 3110
    :pswitch_b
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0xb

    aput-byte p3, p2, v6

    goto :goto_1

    .line 3107
    :pswitch_c
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0xa

    aput-byte p3, p2, v6

    goto :goto_1

    .line 3104
    :pswitch_d
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0x9

    aput-byte p3, p2, v6

    goto :goto_1

    .line 3101
    :pswitch_e
    iget-object p3, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte p2, p3, v6

    goto :goto_1

    .line 3098
    :pswitch_f
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v0, p2, v6

    goto :goto_1

    .line 3095
    :pswitch_10
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v6, p2, v6

    goto :goto_1

    .line 3092
    :pswitch_11
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v7, p2, v6

    goto :goto_1

    .line 3089
    :pswitch_12
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v2, p2, v6

    goto :goto_1

    .line 3086
    :pswitch_13
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    const/16 p3, 0xe

    aput-byte p3, p2, v6

    goto :goto_1

    .line 3083
    :pswitch_14
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v5, p2, v6

    goto :goto_1

    .line 3080
    :pswitch_15
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v5, p2, v6

    goto :goto_1

    .line 3077
    :pswitch_16
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v5, p2, v6

    goto :goto_1

    .line 3074
    :pswitch_17
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v3, p2, v6

    goto :goto_1

    .line 3071
    :pswitch_18
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v1, p2, v6

    goto :goto_1

    .line 3068
    :pswitch_19
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aput-byte v4, p2, v6

    .line 3148
    :goto_1
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte p3, v10, v1

    aput-byte p3, p2, v0

    .line 3149
    sget-object p2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, p2, p1}, Lcom/uhf/api/cls/Reader;->ParamSet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    return-object p1

    .line 3056
    :cond_2
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_CMD_FAILED_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object p1

    .line 3041
    :cond_3
    :goto_2
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object p1

    :cond_4
    new-array p2, v3, [B

    .line 3153
    iput-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    .line 3154
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    int-to-byte v6, v5

    aput-byte v6, p2, v5

    .line 3155
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    int-to-byte v6, v5

    aput-byte v6, p2, v4

    .line 3156
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    int-to-byte v6, v5

    aput-byte v6, p2, v2

    .line 3157
    iget-object p2, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    int-to-byte v4, v4

    aput-byte v4, p2, v1

    .line 3158
    sget-object p2, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_CUSTOM:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, p2, p1}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p2

    .line 3159
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p2, v1, :cond_6

    new-array v1, v3, [B

    :goto_3
    if-ge v5, v3, :cond_5

    .line 3162
    iget-object v4, p1, Lcom/uhf/api/cls/Reader$CustomParam_ST;->ParamVal:[B

    aget-byte v4, v4, v5

    aput-byte v4, v1, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 3163
    :cond_5
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/uhf/api/cls/Reader;->bytes_Hexstr([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 3165
    aget-byte p1, v1, v2

    and-int/lit16 p1, p1, 0xff

    packed-switch p1, :pswitch_data_1

    goto/16 :goto_4

    .line 3237
    :pswitch_1a
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_CE_LOW_HIGH:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 3234
    :pswitch_1b
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_RUSSIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 3231
    :pswitch_1c
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PERU:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 3228
    :pswitch_1d
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NEW_ZEALAND:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 3225
    :pswitch_1e
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_INDONESIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 3222
    :pswitch_1f
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PHILIPPINES:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 3219
    :pswitch_20
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_ISRAEL:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 3216
    :pswitch_21
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_VIETNAM:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto/16 :goto_4

    .line 3213
    :pswitch_22
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_URUGUAY:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3180
    :pswitch_23
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_IN:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3210
    :pswitch_24
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_AUSTRALIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3207
    :pswitch_25
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_SINGAPORE:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3204
    :pswitch_26
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_THAILAND:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3201
    :pswitch_27
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_BRAZIL:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3198
    :pswitch_28
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_SOUTH_AFRICA:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3195
    :pswitch_29
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_MALAYSIA:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3192
    :pswitch_2a
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_TAIWAN:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3189
    :pswitch_2b
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_HK:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3186
    :pswitch_2c
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_CE_HIGH:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3173
    :pswitch_2d
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_KR:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3170
    :pswitch_2e
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_EU3:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3183
    :pswitch_2f
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_JP:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3167
    :pswitch_30
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_NA:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    goto :goto_4

    .line 3176
    :pswitch_31
    sget-object p1, Lcom/uhf/api/cls/Reader$Region_Conf;->RG_PRC:Lcom/uhf/api/cls/Reader$Region_Conf;

    invoke-virtual {p3, p1}, Lcom/uhf/api/cls/Reader$SpecObject;->Set(Ljava/lang/Object;)V

    :cond_6
    :goto_4
    move-object v0, p2

    :cond_7
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
    .end packed-switch
.end method

.method public StartReading([IILcom/uhf/api/cls/BackReadOption;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 6

    .line 3419
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "StartReading- [] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p3, Lcom/uhf/api/cls/BackReadOption;->IsFastRead:Z

    if-eqz v1, :cond_0

    const-string v1, "fast"

    goto :goto_0

    :cond_0
    const-string v1, "general"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/uhf/api/cls/Reader;->toDlogAPI(Ljava/lang/String;)V

    .line 3420
    invoke-direct {p0}, Lcom/uhf/api/cls/Reader;->CLOGS()V

    .line 3421
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 3422
    iget-boolean v1, p0, Lcom/uhf/api/cls/Reader;->m_IsReadingForAll:Z

    if-eqz v1, :cond_1

    .line 3423
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OP_EXECING:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object p1

    :cond_1
    const/4 v1, 0x1

    .line 3424
    iput-boolean v1, p0, Lcom/uhf/api/cls/Reader;->m_IsReadingForAll:Z

    .line 3425
    iput-object p3, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    .line 3428
    iget-boolean v2, p3, Lcom/uhf/api/cls/BackReadOption;->IsGPITrigger:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_d

    .line 3429
    iget-object v2, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget-object v2, v2, Lcom/uhf/api/cls/GPITrigger;->TriggerType:Lcom/uhf/api/cls/GpiTrigger_Type;

    sget-object v4, Lcom/uhf/api/cls/GpiTrigger_Type;->GPITRIGGER_TRI1START_TIMEOUTSTOP:Lcom/uhf/api/cls/GpiTrigger_Type;

    if-eq v2, v4, :cond_2

    iget-object v2, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget-object v2, v2, Lcom/uhf/api/cls/GPITrigger;->TriggerType:Lcom/uhf/api/cls/GpiTrigger_Type;

    sget-object v4, Lcom/uhf/api/cls/GpiTrigger_Type;->GPITRIGGER_TRI1ORTRI2START_TIMEOUTSTOP:Lcom/uhf/api/cls/GpiTrigger_Type;

    if-ne v2, v4, :cond_3

    .line 3431
    :cond_2
    iget-object v2, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget v2, v2, Lcom/uhf/api/cls/GPITrigger;->StopTriggerTimeout:I

    const/4 v4, 0x5

    if-ge v2, v4, :cond_3

    .line 3432
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object p1

    .line 3435
    :cond_3
    new-instance v2, Lcom/uhf/api/cls/Reader$HardwareDetails;

    invoke-direct {v2, p0}, Lcom/uhf/api/cls/Reader$HardwareDetails;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 3436
    invoke-virtual {p0, v2}, Lcom/uhf/api/cls/Reader;->GetHardwareDetails(Lcom/uhf/api/cls/Reader$HardwareDetails;)Lcom/uhf/api/cls/Reader$READER_ERR;

    .line 3437
    iget-object v4, v2, Lcom/uhf/api/cls/Reader$HardwareDetails;->logictype:Lcom/uhf/api/cls/Reader$Reader_Type;

    sget-object v5, Lcom/uhf/api/cls/Reader$Reader_Type;->MODULE_ARM7_FOUR_ANTS:Lcom/uhf/api/cls/Reader$Reader_Type;

    if-eq v4, v5, :cond_5

    iget-object v4, v2, Lcom/uhf/api/cls/Reader$HardwareDetails;->logictype:Lcom/uhf/api/cls/Reader$Reader_Type;

    sget-object v5, Lcom/uhf/api/cls/Reader$Reader_Type;->M6E_ARM7_FOUR_ANTS:Lcom/uhf/api/cls/Reader$Reader_Type;

    if-eq v4, v5, :cond_5

    iget-object v4, v2, Lcom/uhf/api/cls/Reader$HardwareDetails;->logictype:Lcom/uhf/api/cls/Reader$Reader_Type;

    sget-object v5, Lcom/uhf/api/cls/Reader$Reader_Type;->MODULE_ARM7_TWO_ANTS:Lcom/uhf/api/cls/Reader$Reader_Type;

    if-eq v4, v5, :cond_5

    iget-object v2, v2, Lcom/uhf/api/cls/Reader$HardwareDetails;->logictype:Lcom/uhf/api/cls/Reader$Reader_Type;

    sget-object v4, Lcom/uhf/api/cls/Reader$Reader_Type;->SL_COMMN_READER:Lcom/uhf/api/cls/Reader$Reader_Type;

    if-ne v2, v4, :cond_4

    goto :goto_1

    :cond_4
    const/4 v2, 0x2

    goto :goto_2

    :cond_5
    :goto_1
    const/4 v2, 0x4

    .line 3445
    :goto_2
    iget-object v4, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget-object v4, v4, Lcom/uhf/api/cls/GPITrigger;->GpiTrigger1States:Lcom/uhf/api/cls/GpiInfo_ST;

    iget v4, v4, Lcom/uhf/api/cls/GpiInfo_ST;->gpiCount:I

    if-le v4, v2, :cond_6

    .line 3446
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object p1

    :cond_6
    move v4, v3

    .line 3448
    :goto_3
    iget-object v5, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget-object v5, v5, Lcom/uhf/api/cls/GPITrigger;->GpiTrigger1States:Lcom/uhf/api/cls/GpiInfo_ST;

    iget v5, v5, Lcom/uhf/api/cls/GpiInfo_ST;->gpiCount:I

    if-ge v4, v5, :cond_9

    .line 3449
    iget-object v5, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget-object v5, v5, Lcom/uhf/api/cls/GPITrigger;->GpiTrigger1States:Lcom/uhf/api/cls/GpiInfo_ST;

    iget-object v5, v5, Lcom/uhf/api/cls/GpiInfo_ST;->gpiStats:[Lcom/uhf/api/cls/GpiState_ST;

    aget-object v5, v5, v4

    iget v5, v5, Lcom/uhf/api/cls/GpiState_ST;->GpiId:I

    if-lt v5, v1, :cond_8

    iget-object v5, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget-object v5, v5, Lcom/uhf/api/cls/GPITrigger;->GpiTrigger1States:Lcom/uhf/api/cls/GpiInfo_ST;

    iget-object v5, v5, Lcom/uhf/api/cls/GpiInfo_ST;->gpiStats:[Lcom/uhf/api/cls/GpiState_ST;

    aget-object v5, v5, v4

    iget v5, v5, Lcom/uhf/api/cls/GpiState_ST;->GpiId:I

    if-le v5, v2, :cond_7

    goto :goto_4

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 3451
    :cond_8
    :goto_4
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object p1

    .line 3453
    :cond_9
    iget-object v4, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget-object v4, v4, Lcom/uhf/api/cls/GPITrigger;->TriggerType:Lcom/uhf/api/cls/GpiTrigger_Type;

    sget-object v5, Lcom/uhf/api/cls/GpiTrigger_Type;->GPITRIGGER_TRI1START_TRI2STOP:Lcom/uhf/api/cls/GpiTrigger_Type;

    if-ne v4, v5, :cond_d

    .line 3454
    iget-object v4, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget-object v4, v4, Lcom/uhf/api/cls/GPITrigger;->GpiTrigger2States:Lcom/uhf/api/cls/GpiInfo_ST;

    iget v4, v4, Lcom/uhf/api/cls/GpiInfo_ST;->gpiCount:I

    if-le v4, v2, :cond_a

    .line 3455
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object p1

    :cond_a
    move v4, v3

    .line 3456
    :goto_5
    iget-object v5, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget-object v5, v5, Lcom/uhf/api/cls/GPITrigger;->GpiTrigger2States:Lcom/uhf/api/cls/GpiInfo_ST;

    iget v5, v5, Lcom/uhf/api/cls/GpiInfo_ST;->gpiCount:I

    if-ge v4, v5, :cond_d

    .line 3457
    iget-object v5, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget-object v5, v5, Lcom/uhf/api/cls/GPITrigger;->GpiTrigger2States:Lcom/uhf/api/cls/GpiInfo_ST;

    iget-object v5, v5, Lcom/uhf/api/cls/GpiInfo_ST;->gpiStats:[Lcom/uhf/api/cls/GpiState_ST;

    aget-object v5, v5, v4

    iget v5, v5, Lcom/uhf/api/cls/GpiState_ST;->GpiId:I

    if-lt v5, v1, :cond_c

    iget-object v5, p3, Lcom/uhf/api/cls/BackReadOption;->GpiTrigger:Lcom/uhf/api/cls/GPITrigger;

    iget-object v5, v5, Lcom/uhf/api/cls/GPITrigger;->GpiTrigger2States:Lcom/uhf/api/cls/GpiInfo_ST;

    iget-object v5, v5, Lcom/uhf/api/cls/GpiInfo_ST;->gpiStats:[Lcom/uhf/api/cls/GpiState_ST;

    aget-object v5, v5, v4

    iget v5, v5, Lcom/uhf/api/cls/GpiState_ST;->GpiId:I

    if-le v5, v2, :cond_b

    goto :goto_6

    :cond_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 3459
    :cond_c
    :goto_6
    sget-object p1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_INVALID_PARA:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object p1

    .line 3464
    :cond_d
    iget-object p3, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-boolean p3, p3, Lcom/uhf/api/cls/BackReadOption;->IsFastRead:Z

    if-eqz p3, :cond_15

    .line 3466
    iget-object p3, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-object p3, p3, Lcom/uhf/api/cls/BackReadOption;->TMFlags:Lcom/uhf/api/cls/TagMetaFlags;

    iget-boolean p3, p3, Lcom/uhf/api/cls/TagMetaFlags;->IsReadCnt:Z

    if-eqz p3, :cond_e

    int-to-short p3, v1

    goto :goto_7

    :cond_e
    move p3, v3

    .line 3468
    :goto_7
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-object v1, v1, Lcom/uhf/api/cls/BackReadOption;->TMFlags:Lcom/uhf/api/cls/TagMetaFlags;

    iget-boolean v1, v1, Lcom/uhf/api/cls/TagMetaFlags;->IsRSSI:Z

    if-eqz v1, :cond_f

    or-int/lit8 p3, p3, 0x2

    int-to-short p3, p3

    .line 3470
    :cond_f
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-object v1, v1, Lcom/uhf/api/cls/BackReadOption;->TMFlags:Lcom/uhf/api/cls/TagMetaFlags;

    iget-boolean v1, v1, Lcom/uhf/api/cls/TagMetaFlags;->IsAntennaID:Z

    if-eqz v1, :cond_10

    or-int/lit8 p3, p3, 0x4

    int-to-short p3, p3

    .line 3472
    :cond_10
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-object v1, v1, Lcom/uhf/api/cls/BackReadOption;->TMFlags:Lcom/uhf/api/cls/TagMetaFlags;

    iget-boolean v1, v1, Lcom/uhf/api/cls/TagMetaFlags;->IsFrequency:Z

    if-eqz v1, :cond_11

    or-int/lit8 p3, p3, 0x8

    int-to-short p3, p3

    .line 3474
    :cond_11
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-object v1, v1, Lcom/uhf/api/cls/BackReadOption;->TMFlags:Lcom/uhf/api/cls/TagMetaFlags;

    iget-boolean v1, v1, Lcom/uhf/api/cls/TagMetaFlags;->IsTimestamp:Z

    if-eqz v1, :cond_12

    or-int/lit8 p3, p3, 0x10

    int-to-short p3, p3

    .line 3476
    :cond_12
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-object v1, v1, Lcom/uhf/api/cls/BackReadOption;->TMFlags:Lcom/uhf/api/cls/TagMetaFlags;

    iget-boolean v1, v1, Lcom/uhf/api/cls/TagMetaFlags;->IsRFU:Z

    if-eqz v1, :cond_13

    or-int/lit8 p3, p3, 0x20

    int-to-short p3, p3

    .line 3478
    :cond_13
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-object v1, v1, Lcom/uhf/api/cls/BackReadOption;->TMFlags:Lcom/uhf/api/cls/TagMetaFlags;

    iget-boolean v1, v1, Lcom/uhf/api/cls/TagMetaFlags;->IsEmdData:Z

    if-eqz v1, :cond_14

    or-int/lit16 p3, p3, 0x80

    int-to-short p3, p3

    .line 3480
    :cond_14
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iput-short v3, v1, Lcom/uhf/api/cls/BackReadOption;->ReadDuration:S

    .line 3481
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    const/16 v2, 0x32

    iput v2, v1, Lcom/uhf/api/cls/BackReadOption;->ReadInterval:I

    shl-int/lit8 p3, p3, 0x8

    .line 3482
    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-char v1, v1, Lcom/uhf/api/cls/BackReadOption;->FastReadDutyRation:C

    or-int/2addr p3, v1

    or-int/lit16 p3, p3, 0x80

    iput p3, p0, Lcom/uhf/api/cls/Reader;->m_FastReadOption:I

    .line 3483
    iget-object p3, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-boolean p3, p3, Lcom/uhf/api/cls/BackReadOption;->IsGPITrigger:Z

    if-nez p3, :cond_15

    .line 3484
    iget-object p3, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v0, v0, v3

    iget v1, p0, Lcom/uhf/api/cls/Reader;->m_FastReadOption:I

    invoke-virtual {p3, v0, p1, p2, v1}, Lcom/uhf/api/cls/JniModuleAPI;->AsyncStartReading(I[III)I

    move-result p3

    .line 3485
    invoke-direct {p0, p3}, Lcom/uhf/api/cls/Reader;->errhandle(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 3486
    sget-object p3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v0, p3, :cond_15

    return-object v0

    .line 3491
    :cond_15
    iput p2, p0, Lcom/uhf/api/cls/Reader;->m_BackReadAntsCnt:I

    :goto_8
    if-ge v3, p2, :cond_16

    .line 3493
    iget-object p3, p0, Lcom/uhf/api/cls/Reader;->m_BackReadAnts:[I

    aget v1, p1, v3

    aput v1, p3, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 3496
    :cond_16
    new-instance p1, Lcom/uhf/api/cls/Reader$Tagnotify;

    invoke-direct {p1, p0, p0}, Lcom/uhf/api/cls/Reader$Tagnotify;-><init>(Lcom/uhf/api/cls/Reader;Lcom/uhf/api/cls/Reader;)V

    .line 3497
    new-instance p2, Ljava/lang/Thread;

    invoke-direct {p2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p2, p0, Lcom/uhf/api/cls/Reader;->m_ThreadForAll:Ljava/lang/Thread;

    .line 3502
    invoke-virtual {p2}, Ljava/lang/Thread;->getId()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/uhf/api/cls/Reader;->m_ThreadForAllid:J

    .line 3503
    iget-object p1, p0, Lcom/uhf/api/cls/Reader;->m_ThreadForAll:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-object v0
.end method

.method public StopReading()Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 4

    const-string v0, "StopReading"

    .line 3509
    invoke-direct {p0, v0}, Lcom/uhf/api/cls/Reader;->toDlogAPI(Ljava/lang/String;)V

    .line 3511
    iget-boolean v0, p0, Lcom/uhf/api/cls/Reader;->m_IsReadingForAll:Z

    if-nez v0, :cond_0

    .line 3512
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 3513
    iput-boolean v0, p0, Lcom/uhf/api/cls/Reader;->m_IsReadingForAll:Z

    .line 3514
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 3515
    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/uhf/api/cls/Reader;->m_ThreadForAllid:J

    .line 3516
    iget-object v2, p0, Lcom/uhf/api/cls/Reader;->m_ThreadForAll:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    .line 3517
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-boolean v0, v0, Lcom/uhf/api/cls/BackReadOption;->IsFastRead:Z

    if-eqz v0, :cond_1

    .line 3518
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v0, v1, :cond_1

    .line 3519
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "err 1892"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/uhf/api/cls/Reader$READER_ERR;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/uhf/api/cls/Reader;->ALOGS(Ljava/lang/String;)V

    return-object v0

    .line 3522
    :cond_1
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object v0

    .line 3526
    :cond_2
    :goto_0
    iget-boolean v0, p0, Lcom/uhf/api/cls/Reader;->m_IsReadThRunning:Z

    if-nez v0, :cond_4

    const/4 v0, 0x0

    .line 3535
    iput-object v0, p0, Lcom/uhf/api/cls/Reader;->m_ThreadForAll:Ljava/lang/Thread;

    .line 3536
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->m_BackReadOp:Lcom/uhf/api/cls/BackReadOption;

    iget-boolean v0, v0, Lcom/uhf/api/cls/BackReadOption;->IsFastRead:Z

    if-eqz v0, :cond_3

    .line 3537
    invoke-virtual {p0}, Lcom/uhf/api/cls/Reader;->AsyncStopReading()Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-eq v0, v1, :cond_3

    .line 3538
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "err 1920"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/uhf/api/cls/Reader$READER_ERR;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/uhf/api/cls/Reader;->ALOGS(Ljava/lang/String;)V

    return-object v0

    .line 3541
    :cond_3
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object v0

    :cond_4
    const-wide/16 v0, 0x14

    .line 3529
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3532
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method

.method public Str2Binary(Ljava/lang/String;I[B)V
    .locals 6

    .line 2655
    rem-int/lit8 v0, p2, 0x8

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_2

    move v2, v0

    move v3, v2

    :goto_1
    const/16 v4, 0x8

    if-ge v2, v4, :cond_1

    add-int v4, v1, v2

    add-int/lit8 v5, v4, 0x1

    .line 2662
    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result v4

    rsub-int/lit8 v5, v2, 0x7

    shl-int/2addr v4, v5

    int-to-byte v4, v4

    or-int/2addr v3, v4

    int-to-byte v3, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2664
    :cond_1
    div-int/lit8 v2, v1, 0x8

    aget-byte v4, p3, v2

    or-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, p3, v2

    add-int/lit8 v1, v1, 0x8

    goto :goto_0

    :cond_2
    return-void
.end method

.method public Str2Hex(Ljava/lang/String;I[B)V
    .locals 7

    if-nez p2, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_3

    .line 2646
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v4, "0123456789ABCDEF"

    invoke-virtual {v4, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    int-to-byte v2, v2

    add-int/lit8 v5, v1, 0x2

    if-gt v5, p2, :cond_1

    .line 2649
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    int-to-byte v3, v3

    goto :goto_1

    :cond_1
    move v3, v0

    .line 2650
    :goto_1
    rem-int/lit8 v4, v1, 0x2

    div-int/lit8 v1, v1, 0x2

    if-nez v4, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    :goto_2
    shl-int/lit8 v2, v2, 0x4

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, p3, v1

    move v1, v5

    goto :goto_0

    :cond_3
    return-void
.end method

.method public TagInventory([IIS[Lcom/uhf/api/cls/Reader$TAGINFO;[I)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 7

    .line 1530
    monitor-enter p0

    .line 1531
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v6, 0x0

    aget v1, v1, v6

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/uhf/api/cls/JniModuleAPI;->TagInventory_Raw(I[IIS[I)I

    move-result p1

    .line 1532
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1534
    sget-object p2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne p1, p2, :cond_1

    move p2, v6

    .line 1535
    :goto_0
    aget p3, p5, v6

    if-ge p2, p3, :cond_1

    .line 1536
    new-instance p3, Lcom/uhf/api/cls/Reader$TAGINFO;

    invoke-direct {p3, p0}, Lcom/uhf/api/cls/Reader$TAGINFO;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1537
    invoke-virtual {p0, p3}, Lcom/uhf/api/cls/Reader;->GetNextTag(Lcom/uhf/api/cls/Reader$TAGINFO;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 1538
    sget-object v1, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v0, v1, :cond_0

    .line 1539
    aput-object p3, p4, p2

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 1543
    :cond_1
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1544
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public TagInventory_BaseType([IIS[B[I)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 7

    .line 1658
    monitor-enter p0

    .line 1659
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/uhf/api/cls/JniModuleAPI;->TagInventory_BaseType(I[IIS[B[I)I

    move-result p1

    .line 1660
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1661
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1662
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public TagInventory_Raw([IIS[I)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 6

    .line 1549
    monitor-enter p0

    .line 1550
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/uhf/api/cls/JniModuleAPI;->TagInventory_Raw(I[IIS[I)I

    move-result p1

    .line 1551
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1552
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1553
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public TagInventory_Single([IIS[ILcom/uhf/api/cls/Reader$TAGINFO;)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 15

    move-object v1, p0

    move/from16 v0, p3

    move-object/from16 v8, p5

    .line 1558
    new-instance v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;

    invoke-direct {v2, p0}, Lcom/uhf/api/cls/Reader$EmbededData_ST;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1559
    sget-object v3, Lcom/uhf/api/cls/Reader$Mtr_Param;->MTR_PARAM_TAG_EMBEDEDDATA:Lcom/uhf/api/cls/Reader$Mtr_Param;

    invoke-virtual {p0, v3, v2}, Lcom/uhf/api/cls/Reader;->ParamGet(Lcom/uhf/api/cls/Reader$Mtr_Param;Ljava/lang/Object;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v3

    .line 1562
    sget-object v4, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-ne v3, v4, :cond_1

    .line 1563
    iget v2, v2, Lcom/uhf/api/cls/Reader$EmbededData_ST;->bytecnt:I

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move v11, v9

    goto :goto_1

    :cond_1
    :goto_0
    move v11, v10

    .line 1568
    :goto_1
    monitor-enter p0

    .line 1570
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 1571
    sget-object v2, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    move v14, v10

    .line 1575
    :cond_2
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v3, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    aget v3, v3, v10

    const/16 v6, 0x14

    move-object/from16 v4, p1

    move/from16 v5, p2

    move-object/from16 v7, p4

    invoke-virtual/range {v2 .. v7}, Lcom/uhf/api/cls/JniModuleAPI;->TagInventory_Raw(I[IIS[I)I

    move-result v2

    .line 1577
    invoke-static {v2}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v2

    .line 1578
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v2, v3, :cond_3

    aget v3, p4, v10

    if-lez v3, :cond_3

    goto :goto_2

    .line 1580
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v12

    int-to-long v5, v0

    cmp-long v3, v3, v5

    if-ltz v3, :cond_2

    .line 1582
    :goto_2
    sget-object v3, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v2, v3, :cond_7

    move v3, v10

    .line 1583
    :goto_3
    aget v4, p4, v10

    if-ge v3, v4, :cond_7

    .line 1585
    new-instance v4, Lcom/uhf/api/cls/Reader$TAGINFO;

    invoke-direct {v4, p0}, Lcom/uhf/api/cls/Reader$TAGINFO;-><init>(Lcom/uhf/api/cls/Reader;)V

    .line 1586
    invoke-virtual {p0, v4}, Lcom/uhf/api/cls/Reader;->GetNextTag(Lcom/uhf/api/cls/Reader$TAGINFO;)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v5

    .line 1587
    sget-object v6, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    if-ne v5, v6, :cond_6

    const/4 v5, 0x2

    if-eqz v11, :cond_4

    .line 1591
    iget-short v6, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    if-lez v6, :cond_6

    .line 1592
    iget v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->ReadCnt:I

    iput v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->ReadCnt:I

    .line 1593
    iget v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->RSSI:I

    iput v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->RSSI:I

    .line 1594
    iget-byte v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->AntennaID:B

    iput-byte v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->AntennaID:B

    .line 1595
    iget v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->Frequency:I

    iput v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->Frequency:I

    .line 1596
    iget v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->TimeStamp:I

    iput v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->TimeStamp:I

    .line 1597
    iget-object v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    iget-object v6, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    invoke-static {v3, v10, v6, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1598
    iget-object v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    iget-object v6, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    invoke-static {v3, v10, v6, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1600
    iget-short v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->Epclen:S

    new-array v3, v3, [B

    iput-object v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    .line 1601
    iget-short v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->Epclen:S

    iput-short v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->Epclen:S

    .line 1602
    iget-object v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    iget-object v6, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    iget-short v7, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->Epclen:S

    invoke-static {v3, v10, v6, v10, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1604
    iget-object v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->CRC:[B

    iget-object v6, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->CRC:[B

    invoke-static {v3, v10, v6, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1606
    iget-short v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    new-array v3, v3, [B

    iput-object v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    .line 1607
    iget-short v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    iput-short v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    .line 1609
    iget-object v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    iget-object v4, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    iget-short v5, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    invoke-static {v3, v10, v4, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1611
    aput v9, p4, v10

    goto :goto_4

    .line 1617
    :cond_4
    iget v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->ReadCnt:I

    iput v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->ReadCnt:I

    .line 1618
    iget v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->RSSI:I

    iput v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->RSSI:I

    .line 1619
    iget-byte v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->AntennaID:B

    iput-byte v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->AntennaID:B

    .line 1620
    iget v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->Frequency:I

    iput v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->Frequency:I

    .line 1621
    iget v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->TimeStamp:I

    iput v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->TimeStamp:I

    .line 1622
    iget-object v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    iget-object v6, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    invoke-static {v3, v10, v6, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1623
    iget-object v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    iget-object v6, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->PC:[B

    invoke-static {v3, v10, v6, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1625
    iget-short v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->Epclen:S

    new-array v3, v3, [B

    iput-object v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    .line 1626
    iget-short v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->Epclen:S

    iput-short v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->Epclen:S

    .line 1627
    iget-object v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    iget-object v6, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EpcId:[B

    iget-short v7, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->Epclen:S

    invoke-static {v3, v10, v6, v10, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1629
    iget-object v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->CRC:[B

    iget-object v6, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->CRC:[B

    invoke-static {v3, v10, v6, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1631
    iget-short v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    new-array v3, v3, [B

    iput-object v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    .line 1632
    iget-short v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    iput-short v3, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    .line 1633
    iget-short v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    if-lez v3, :cond_5

    .line 1634
    iget-object v3, v4, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    iget-object v4, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededData:[B

    iget-short v5, v8, Lcom/uhf/api/cls/Reader$TAGINFO;->EmbededDatalen:S

    invoke-static {v3, v10, v4, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1638
    :cond_5
    aput v9, p4, v10

    :goto_4
    move v14, v9

    goto :goto_5

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_3

    :cond_7
    :goto_5
    if-eqz v14, :cond_8

    goto :goto_6

    .line 1649
    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v12

    int-to-long v5, v0

    cmp-long v3, v3, v5

    if-ltz v3, :cond_2

    :goto_6
    if-nez v14, :cond_9

    .line 1651
    aput v10, p4, v10

    .line 1652
    :cond_9
    monitor-exit p0

    return-object v2

    :catchall_0
    move-exception v0

    .line 1653
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method TestModLive()Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 6

    .line 3272
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_OK_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    const/4 v1, 0x5

    new-array v2, v1, [B

    .line 3273
    fill-array-data v2, :array_0

    const/16 v3, 0x32

    new-array v4, v3, [B

    new-array v3, v3, [B

    const/16 v5, 0x3e8

    .line 3276
    invoke-virtual {p0, v2, v1, v5}, Lcom/uhf/api/cls/Reader;->DataTransportSend([BII)I

    .line 3277
    invoke-virtual {p0, v4, v1, v5}, Lcom/uhf/api/cls/Reader;->DataTransportRecv([BII)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 3278
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_CMD_FAILED_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    return-object v0

    :cond_0
    const/4 v1, 0x1

    .line 3279
    aget-byte v1, v4, v1

    add-int/lit8 v1, v1, 0x2

    invoke-virtual {p0, v3, v1, v5}, Lcom/uhf/api/cls/Reader;->DataTransportRecv([BII)I

    move-result v1

    if-ne v1, v2, :cond_1

    .line 3280
    sget-object v0, Lcom/uhf/api/cls/Reader$READER_ERR;->MT_CMD_FAILED_ERR:Lcom/uhf/api/cls/Reader$READER_ERR;

    :cond_1
    return-object v0

    nop

    :array_0
    .array-data 1
        -0x1t
        0x0t
        0x3t
        0x1dt
        0xct
    .end array-data
.end method

.method public TestV1()V
    .locals 0

    return-void
.end method

.method public WriteTagData(ICI[BI[BS)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 11

    move-object v1, p0

    .line 1511
    monitor-enter p0

    .line 1512
    :try_start_0
    iget-object v2, v1, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v0, v1, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v3, 0x0

    aget v3, v0, v3

    move v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p4

    move/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v10, p7

    invoke-virtual/range {v2 .. v10}, Lcom/uhf/api/cls/JniModuleAPI;->WriteTagData(IICI[BI[BS)I

    move-result v0

    .line 1513
    invoke-static {v0}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object v0

    .line 1514
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 1515
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public WriteTagEpcEx(I[BI[BS)Lcom/uhf/api/cls/Reader$READER_ERR;
    .locals 7

    .line 1520
    monitor-enter p0

    .line 1521
    :try_start_0
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->japi:Lcom/uhf/api/cls/JniModuleAPI;

    iget-object v1, p0, Lcom/uhf/api/cls/Reader;->hReader:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/uhf/api/cls/JniModuleAPI;->WriteTagEpcEx(II[BI[BS)I

    move-result p1

    .line 1522
    invoke-static {p1}, Lcom/uhf/api/cls/Reader$READER_ERR;->valueOf(I)Lcom/uhf/api/cls/Reader$READER_ERR;

    move-result-object p1

    .line 1523
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    .line 1524
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public addGpiTriggerBoundaryListener(Lcom/uhf/api/cls/GpiTriggerBoundaryListener;)V
    .locals 1

    .line 3402
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->gpitriboundListener:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addGpiTriggerListener(Lcom/uhf/api/cls/GpiTriggerListener;)V
    .locals 1

    .line 3394
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->gpitriListener:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addReadExceptionListener(Lcom/uhf/api/cls/ReadExceptionListener;)V
    .locals 1

    .line 3386
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->readExceptionListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addReadListener(Lcom/uhf/api/cls/ReadListener;)V
    .locals 1

    .line 3378
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->readListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeGpiTriggerBoundaryListener(Lcom/uhf/api/cls/GpiTriggerBoundaryListener;)V
    .locals 1

    .line 3406
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->gpitriboundListener:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeGpiTriggerListener(Lcom/uhf/api/cls/GpiTriggerListener;)V
    .locals 1

    .line 3398
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->gpitriListener:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeReadExceptionListener(Lcom/uhf/api/cls/ReadExceptionListener;)V
    .locals 1

    .line 3390
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->readExceptionListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeReadListener(Lcom/uhf/api/cls/ReadListener;)V
    .locals 1

    .line 3382
    iget-object v0, p0, Lcom/uhf/api/cls/Reader;->readListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
