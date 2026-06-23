.class public Lcom/uhf/uhfdemo/LeftFragment;
.super Lcom/uhf/event/BaseFragment;
.source "LeftFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/uhf/event/BackResult;
.implements Landroid/widget/AdapterView$OnItemSelectedListener;
.implements Lcom/uhf/event/OnKeyListener;
.implements Lcom/uhf/event/OnLowPower;


# instance fields
.field Temp:I

.field private btn_power:Landroid/widget/Button;

.field private dataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private epcShow:Landroid/widget/TextView;

.field private epc_rfu_show_divd_Line:Landroid/view/View;

.field private epc_tid_show_divd_Line:Landroid/view/View;

.field private epc_usr_show_divd_Line:Landroid/view/View;

.field private et_power:Landroid/widget/EditText;

.field private export:Landroid/widget/TextView;

.field private gtinList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private handler:Landroid/os/Handler;

.field private ifHaveTag:Z

.field ifOpenFan:Z

.field private ifSoundThreadAlive:Z

.field private invDataSet:Landroid/widget/LinearLayout;

.field private invtDataTypeSet:Landroid/widget/Spinner;

.field isDown:Z

.field keyTime:J

.field private lastTime:J

.field private mListAdapter:Lcom/uhf/util/DataAdapter;

.field private mVolumeTimer:Ljava/util/Timer;

.field private mVolumeTimer2:Ljava/util/Timer;

.field private pauseTime:J

.field private postDataTime:J

.field private readNumber:Ljava/lang/String;

.field private readNumbers:Landroid/widget/TextView;

.field private read_RFID:Landroid/widget/TextView;

.field private realDataMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private realKeyList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private rfuList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private rfuShow:Landroid/widget/TextView;

.field private rssiList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private startTime:J

.field stop_time_task:Ljava/lang/Runnable;

.field private tagNumber:Ljava/lang/String;

.field private tagNumbers:Landroid/widget/TextView;

.field private takeTime:Ljava/lang/String;

.field task:Ljava/lang/Runnable;

.field private tempShow:Landroid/widget/TextView;

.field private tidList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private tidShow:Landroid/widget/TextView;

.field private usTim:J

.field private useTimes:Landroid/widget/TextView;

.field private usrList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private usrShow:Landroid/widget/TextView;

.field wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 64
    invoke-direct {p0}, Lcom/uhf/event/BaseFragment;-><init>()V

    .line 81
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 239
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifOpenFan:Z

    .line 314
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->dataMap:Ljava/util/Map;

    const-wide/16 v1, 0x0

    .line 316
    iput-wide v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->postDataTime:J

    .line 318
    iput v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->Temp:I

    const/4 v1, 0x1

    .line 394
    iput-boolean v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->isDown:Z

    .line 423
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->realDataMap:Ljava/util/Map;

    .line 426
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    .line 428
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidList:Ljava/util/List;

    .line 430
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->usrList:Ljava/util/List;

    .line 432
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->rfuList:Ljava/util/List;

    .line 434
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->rssiList:Ljava/util/List;

    .line 437
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->gtinList:Ljava/util/List;

    .line 524
    iput-boolean v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifSoundThreadAlive:Z

    .line 525
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifHaveTag:Z

    return-void
.end method

.method static synthetic access$000(Lcom/uhf/uhfdemo/LeftFragment;)Landroid/widget/EditText;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->et_power:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Lcom/uhf/uhfdemo/LeftFragment;)Landroid/os/Handler;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->rfuList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->gtinList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/uhf/uhfdemo/LeftFragment;J)J
    .locals 0

    .line 64
    iput-wide p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->pauseTime:J

    return-wide p1
.end method

.method static synthetic access$1300(Lcom/uhf/uhfdemo/LeftFragment;)J
    .locals 2

    .line 64
    iget-wide v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->usTim:J

    return-wide v0
.end method

.method static synthetic access$1302(Lcom/uhf/uhfdemo/LeftFragment;J)J
    .locals 0

    .line 64
    iput-wide p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->usTim:J

    return-wide p1
.end method

.method static synthetic access$1400(Lcom/uhf/uhfdemo/LeftFragment;)J
    .locals 2

    .line 64
    iget-wide v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->startTime:J

    return-wide v0
.end method

.method static synthetic access$1500(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->takeTime:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/uhf/uhfdemo/LeftFragment;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->useTimes:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->tagNumber:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/uhf/uhfdemo/LeftFragment;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->tagNumbers:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/uhf/uhfdemo/LeftFragment;)Lcom/uhf/util/DataAdapter;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->mListAdapter:Lcom/uhf/util/DataAdapter;

    return-object p0
.end method

.method static synthetic access$200(Lcom/uhf/uhfdemo/LeftFragment;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->read_RFID:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/uhf/uhfdemo/LeftFragment;)J
    .locals 2

    .line 64
    iget-wide v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->lastTime:J

    return-wide v0
.end method

.method static synthetic access$2002(Lcom/uhf/uhfdemo/LeftFragment;J)J
    .locals 0

    .line 64
    iput-wide p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->lastTime:J

    return-wide p1
.end method

.method static synthetic access$2100(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/Timer;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->mVolumeTimer:Ljava/util/Timer;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/Timer;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->mVolumeTimer2:Ljava/util/Timer;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/uhf/uhfdemo/LeftFragment;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifSoundThreadAlive:Z

    return p0
.end method

.method static synthetic access$2400(Lcom/uhf/uhfdemo/LeftFragment;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifHaveTag:Z

    return p0
.end method

.method static synthetic access$2402(Lcom/uhf/uhfdemo/LeftFragment;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifHaveTag:Z

    return p1
.end method

.method static synthetic access$2500(Lcom/uhf/uhfdemo/LeftFragment;)J
    .locals 2

    .line 64
    iget-wide v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->postDataTime:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->readNumber:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lcom/uhf/uhfdemo/LeftFragment;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->readNumbers:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$500(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/Map;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->realDataMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$600(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$700(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->rssiList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$800(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$900(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/List;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/uhf/uhfdemo/LeftFragment;->usrList:Ljava/util/List;

    return-object p0
.end method

.method private cancelVolumeTimer()V
    .locals 2

    .line 513
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->mVolumeTimer:Ljava/util/Timer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 514
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 515
    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->mVolumeTimer:Ljava/util/Timer;

    .line 517
    :cond_0
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->mVolumeTimer2:Ljava/util/Timer;

    if-eqz v0, :cond_1

    .line 518
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 519
    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->mVolumeTimer2:Ljava/util/Timer;

    .line 521
    :cond_1
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/uhf/uhfdemo/MyApp;->setVolume(F)V

    return-void
.end method

.method private clearData()V
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 222
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->realDataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 223
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 224
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 225
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->usrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 226
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->rfuList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 227
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->rssiList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-wide/16 v0, 0x0

    .line 228
    iput-wide v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->pauseTime:J

    iput-wide v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->usTim:J

    .line 229
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->useTimes:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->takeTime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 230
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->tagNumbers:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->tagNumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 231
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->readNumbers:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->readNumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->mListAdapter:Lcom/uhf/util/DataAdapter;

    invoke-virtual {v0}, Lcom/uhf/util/DataAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private exportData()V
    .locals 12

    .line 700
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 702
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 703
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMdd_HH_mm_ss"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 704
    invoke-virtual {v2, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 705
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UHFDemo_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".xls"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 706
    sget v2, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    const/4 v3, 0x3

    const v4, 0x7f0f0088

    const v5, 0x7f0f00c1

    const v6, 0x7f0f00b8

    const/4 v7, 0x2

    const v8, 0x7f0f003a

    const v9, 0x7f0f003c

    const/4 v10, 0x0

    const/4 v11, 0x1

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_5

    .line 762
    :pswitch_0
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->rfuList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    new-array v2, v7, [Ljava/lang/String;

    .line 764
    invoke-virtual {p0, v8}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v10

    invoke-virtual {p0, v4}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v11

    .line 765
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 766
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->rfuList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 767
    invoke-virtual {p0, v9}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Lcom/uhf/util/ExcelUtil;->initExcel(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 768
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/uhf/util/ExcelUtil;->writeObjListToExcel(Ljava/util/List;Ljava/lang/String;Landroid/content/Context;)V

    goto/16 :goto_5

    :cond_1
    :goto_0
    return-void

    .line 752
    :pswitch_1
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->rfuList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    new-array v2, v3, [Ljava/lang/String;

    .line 754
    invoke-virtual {p0, v8}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v10

    invoke-virtual {p0, v6}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v11

    invoke-virtual {p0, v4}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v7

    .line 755
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 756
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 757
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->rfuList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 758
    invoke-virtual {p0, v9}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Lcom/uhf/util/ExcelUtil;->initExcel(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 759
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/uhf/util/ExcelUtil;->writeObjListToExcel(Ljava/util/List;Ljava/lang/String;Landroid/content/Context;)V

    goto/16 :goto_5

    :cond_3
    :goto_1
    return-void

    .line 742
    :pswitch_2
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->usrList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_4

    goto :goto_2

    :cond_4
    new-array v2, v3, [Ljava/lang/String;

    .line 744
    invoke-virtual {p0, v8}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v10

    invoke-virtual {p0, v6}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v11

    invoke-virtual {p0, v5}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v7

    .line 745
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 746
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 747
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->usrList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 748
    invoke-virtual {p0, v9}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Lcom/uhf/util/ExcelUtil;->initExcel(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 749
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/uhf/util/ExcelUtil;->writeObjListToExcel(Ljava/util/List;Ljava/lang/String;Landroid/content/Context;)V

    goto/16 :goto_5

    :cond_5
    :goto_2
    return-void

    .line 733
    :pswitch_3
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->usrList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_6

    goto :goto_3

    :cond_6
    new-array v2, v7, [Ljava/lang/String;

    .line 735
    invoke-virtual {p0, v8}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v10

    invoke-virtual {p0, v5}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v11

    .line 736
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 737
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->usrList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 738
    invoke-virtual {p0, v9}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Lcom/uhf/util/ExcelUtil;->initExcel(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 739
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/uhf/util/ExcelUtil;->writeObjListToExcel(Ljava/util/List;Ljava/lang/String;Landroid/content/Context;)V

    goto/16 :goto_5

    :cond_7
    :goto_3
    return-void

    .line 724
    :pswitch_4
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_9

    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_8

    goto :goto_4

    :cond_8
    new-array v2, v7, [Ljava/lang/String;

    .line 726
    invoke-virtual {p0, v8}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v10

    invoke-virtual {p0, v6}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v11

    .line 727
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 728
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 729
    invoke-virtual {p0, v9}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Lcom/uhf/util/ExcelUtil;->initExcel(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 730
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/uhf/util/ExcelUtil;->writeObjListToExcel(Ljava/util/List;Ljava/lang/String;Landroid/content/Context;)V

    goto :goto_5

    :cond_9
    :goto_4
    return-void

    .line 716
    :pswitch_5
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_a

    return-void

    :cond_a
    new-array v2, v11, [Ljava/lang/String;

    .line 718
    invoke-virtual {p0, v6}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v10

    .line 719
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 720
    invoke-virtual {p0, v9}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Lcom/uhf/util/ExcelUtil;->initExcel(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 721
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/uhf/util/ExcelUtil;->writeObjListToExcel(Ljava/util/List;Ljava/lang/String;Landroid/content/Context;)V

    goto :goto_5

    .line 708
    :pswitch_6
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_b

    return-void

    .line 710
    :cond_b
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-array v2, v11, [Ljava/lang/String;

    .line 711
    invoke-virtual {p0, v8}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v10

    .line 712
    invoke-virtual {p0, v9}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Lcom/uhf/util/ExcelUtil;->initExcel(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 713
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/uhf/util/ExcelUtil;->writeObjListToExcel(Ljava/util/List;Ljava/lang/String;Landroid/content/Context;)V

    :goto_5
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private initView(Landroid/view/View;)V
    .locals 11

    const v0, 0x7f09007a

    .line 98
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->btn_power:Landroid/widget/Button;

    const v0, 0x7f0900a2

    .line 99
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->et_power:Landroid/widget/EditText;

    .line 101
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->btn_power:Landroid/widget/Button;

    new-instance v1, Lcom/uhf/uhfdemo/LeftFragment$1;

    invoke-direct {v1, p0}, Lcom/uhf/uhfdemo/LeftFragment$1;-><init>(Lcom/uhf/uhfdemo/LeftFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0900f8

    .line 108
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->read_RFID:Landroid/widget/TextView;

    const v0, 0x7f090081

    .line 111
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09013d

    .line 112
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    const v1, 0x7f09014c

    .line 114
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->tagNumbers:Landroid/widget/TextView;

    const v1, 0x7f0900f6

    .line 115
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->readNumbers:Landroid/widget/TextView;

    const v1, 0x7f090177

    .line 116
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->useTimes:Landroid/widget/TextView;

    const v1, 0x7f0900ab

    .line 118
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->export:Landroid/widget/TextView;

    .line 119
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f090095

    .line 121
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->epcShow:Landroid/widget/TextView;

    const v1, 0x7f090165

    .line 122
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidShow:Landroid/widget/TextView;

    const v1, 0x7f09017a

    .line 123
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->usrShow:Landroid/widget/TextView;

    const v1, 0x7f0900fc

    .line 124
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->rfuShow:Landroid/widget/TextView;

    const v1, 0x7f09015f

    .line 125
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->tempShow:Landroid/widget/TextView;

    const v1, 0x7f090099

    .line 126
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->epc_tid_show_divd_Line:Landroid/view/View;

    const v1, 0x7f09009b

    .line 127
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->epc_usr_show_divd_Line:Landroid/view/View;

    const v1, 0x7f090097

    .line 128
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->epc_rfu_show_divd_Line:Landroid/view/View;

    const v1, 0x7f0900cf

    .line 129
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->invDataSet:Landroid/widget/LinearLayout;

    const v1, 0x7f0900d0

    .line 130
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->invtDataTypeSet:Landroid/widget/Spinner;

    .line 131
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->refreshUI()V

    .line 132
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->invtDataTypeSet:Landroid/widget/Spinner;

    invoke-virtual {p1, p0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 133
    sget p1, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    const/4 v1, -0x1

    if-le p1, v1, :cond_0

    const-wide/16 v1, 0x3e8

    .line 134
    invoke-static {v1, v2}, Landroid/os/SystemClock;->sleep(J)V

    .line 135
    sget p1, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    invoke-direct {p0, p1}, Lcom/uhf/uhfdemo/LeftFragment;->refreshTagDataTypeShow(I)V

    .line 136
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->invtDataTypeSet:Landroid/widget/Spinner;

    sget v1, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    invoke-virtual {p1, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 139
    :cond_0
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->read_RFID:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->read_RFID:Landroid/widget/TextView;

    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, 0x7f0f00af

    goto :goto_0

    :cond_1
    const v1, 0x7f0f0084

    :goto_0
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 142
    new-instance p1, Lcom/uhf/util/DataAdapter;

    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    iget-object v4, p0, Lcom/uhf/uhfdemo/LeftFragment;->realDataMap:Ljava/util/Map;

    iget-object v5, p0, Lcom/uhf/uhfdemo/LeftFragment;->realKeyList:Ljava/util/List;

    iget-object v6, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidList:Ljava/util/List;

    iget-object v7, p0, Lcom/uhf/uhfdemo/LeftFragment;->usrList:Ljava/util/List;

    iget-object v8, p0, Lcom/uhf/uhfdemo/LeftFragment;->rfuList:Ljava/util/List;

    iget-object v9, p0, Lcom/uhf/uhfdemo/LeftFragment;->rssiList:Ljava/util/List;

    iget-object v10, p0, Lcom/uhf/uhfdemo/LeftFragment;->gtinList:Ljava/util/List;

    move-object v2, p1

    invoke-direct/range {v2 .. v10}, Lcom/uhf/util/DataAdapter;-><init>(Landroid/content/Context;Ljava/util/Map;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    iput-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->mListAdapter:Lcom/uhf/util/DataAdapter;

    .line 143
    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 144
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/uhf/event/GetRFIDThread;->setBackResult(Lcom/uhf/event/BackResult;)V

    .line 145
    sget p1, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    .line 146
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->epcShow:Landroid/widget/TextView;

    const v0, 0x7f0f003a

    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 147
    :cond_2
    sget p1, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v0, 0x2

    const v1, 0x7f0f0031

    if-ne p1, v0, :cond_3

    .line 148
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->epcShow:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 149
    :cond_3
    sget p1, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_4

    .line 150
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->epcShow:Landroid/widget/TextView;

    const v0, 0x7f0f00b8

    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidShow:Landroid/widget/TextView;

    const v0, 0x7f0f00c1

    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 152
    :cond_4
    sget p1, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v0, 0x4

    if-ne p1, v0, :cond_5

    .line 153
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->epcShow:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidShow:Landroid/widget/TextView;

    const v0, 0x7f0f005c

    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    :goto_1
    return-void
.end method

.method private playSound()V
    .locals 2

    .line 529
    invoke-static {}, Lcom/uhf/util/ThreadUtil;->getInstance()Lcom/uhf/util/ThreadUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/util/ThreadUtil;->getExService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/uhf/uhfdemo/LeftFragment$8;

    invoke-direct {v1, p0}, Lcom/uhf/uhfdemo/LeftFragment$8;-><init>(Lcom/uhf/uhfdemo/LeftFragment;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private reducingPowerDissipation(Z)V
    .locals 2

    .line 796
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CONTINUCEUHF"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "ifStart"

    .line 797
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 798
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private refreshTagDataTypeShow(I)V
    .locals 8

    .line 557
    invoke-direct {p0}, Lcom/uhf/uhfdemo/LeftFragment;->clearData()V

    .line 558
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->epcShow:Landroid/widget/TextView;

    const/16 v1, 0x8

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 559
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->tidShow:Landroid/widget/TextView;

    const/4 v3, 0x6

    const/4 v4, 0x3

    if-eqz p1, :cond_2

    if-eq p1, v4, :cond_2

    if-ne p1, v3, :cond_1

    goto :goto_1

    :cond_1
    move v5, v2

    goto :goto_2

    :cond_2
    :goto_1
    move v5, v1

    :goto_2
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 560
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->usrShow:Landroid/widget/TextView;

    const/4 v5, 0x4

    if-eq p1, v4, :cond_4

    if-ne p1, v5, :cond_3

    goto :goto_3

    :cond_3
    move v6, v1

    goto :goto_4

    :cond_4
    :goto_3
    move v6, v2

    :goto_4
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 561
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->rfuShow:Landroid/widget/TextView;

    const/4 v6, 0x5

    if-eq p1, v6, :cond_6

    if-ne p1, v3, :cond_5

    goto :goto_5

    :cond_5
    move v7, v1

    goto :goto_6

    :cond_6
    :goto_5
    move v7, v2

    :goto_6
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 562
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->epc_tid_show_divd_Line:Landroid/view/View;

    if-eqz p1, :cond_8

    if-eq p1, v4, :cond_8

    if-ne p1, v3, :cond_7

    goto :goto_7

    :cond_7
    move v7, v2

    goto :goto_8

    :cond_8
    :goto_7
    move v7, v1

    :goto_8
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    .line 563
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->epc_usr_show_divd_Line:Landroid/view/View;

    if-eq p1, v4, :cond_a

    if-ne p1, v5, :cond_9

    goto :goto_9

    :cond_9
    move v4, v1

    goto :goto_a

    :cond_a
    :goto_9
    move v4, v2

    :goto_a
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 564
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->epc_rfu_show_divd_Line:Landroid/view/View;

    if-eq p1, v6, :cond_b

    if-ne p1, v3, :cond_c

    :cond_b
    move v1, v2

    :cond_c
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private setVolumeTimer()V
    .locals 4

    .line 492
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->mVolumeTimer:Ljava/util/Timer;

    .line 493
    new-instance v0, Lcom/uhf/uhfdemo/LeftFragment$6;

    invoke-direct {v0, p0}, Lcom/uhf/uhfdemo/LeftFragment$6;-><init>(Lcom/uhf/uhfdemo/LeftFragment;)V

    .line 500
    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->mVolumeTimer:Ljava/util/Timer;

    const v2, 0x493e0

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    .line 501
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->mVolumeTimer2:Ljava/util/Timer;

    .line 502
    new-instance v0, Lcom/uhf/uhfdemo/LeftFragment$7;

    invoke-direct {v0, p0}, Lcom/uhf/uhfdemo/LeftFragment$7;-><init>(Lcom/uhf/uhfdemo/LeftFragment;)V

    .line 509
    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->mVolumeTimer2:Ljava/util/Timer;

    const v2, 0x927c0

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

.method private updateUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 10

    .line 440
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 442
    :cond_0
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    new-instance v9, Lcom/uhf/uhfdemo/LeftFragment$5;

    move-object v1, v9

    move-object v2, p0

    move-object v3, p2

    move-object v4, p1

    move/from16 v5, p6

    move-object v6, p5

    move-object v7, p3

    move-object v8, p4

    invoke-direct/range {v1 .. v8}, Lcom/uhf/uhfdemo/LeftFragment$5;-><init>(Lcom/uhf/uhfdemo/LeftFragment;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public acquireWakeLock()V
    .locals 3

    .line 778
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_0

    .line 779
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const/4 v1, 0x6

    .line 780
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 781
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    :cond_0
    return-void
.end method

.method public chargeChange(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 808
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 809
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->startOrStopRFID()V

    .line 810
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    new-instance v0, Lcom/uhf/uhfdemo/LeftFragment$9;

    invoke-direct {v0, p0}, Lcom/uhf/uhfdemo/LeftFragment$9;-><init>(Lcom/uhf/uhfdemo/LeftFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public convertHexToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 681
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const/4 v1, 0x0

    .line 686
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_1

    add-int/lit8 v2, v1, 0x2

    .line 688
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x10

    .line 690
    invoke-static {v1, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    int-to-char v1, v1

    .line 692
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v1, v2

    goto :goto_0

    .line 695
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 193
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090081

    if-eq p1, v0, :cond_3

    const v0, 0x7f0900ab

    if-eq p1, v0, :cond_1

    const v0, 0x7f0900f8

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 195
    :cond_0
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->startOrStopRFID()V

    goto :goto_0

    .line 208
    :cond_1
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result p1

    if-eqz p1, :cond_2

    const p1, 0x7f0f0075

    .line 209
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    .line 211
    :cond_2
    invoke-direct {p0}, Lcom/uhf/uhfdemo/LeftFragment;->exportData()V

    goto :goto_0

    .line 200
    :cond_3
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result p1

    if-eqz p1, :cond_4

    const p1, 0x7f0f0073

    .line 201
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    .line 203
    :cond_4
    invoke-direct {p0}, Lcom/uhf/uhfdemo/LeftFragment;->clearData()V

    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 85
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const v0, 0x7f0f00b5

    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/uhf/uhfdemo/LeftFragment;->tagNumber:Ljava/lang/String;

    .line 86
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f0f0081

    invoke-virtual {p0, v1}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/uhf/uhfdemo/LeftFragment;->readNumber:Ljava/lang/String;

    .line 87
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f0f00c0

    invoke-virtual {p0, v1}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/uhf/uhfdemo/LeftFragment;->takeTime:Ljava/lang/String;

    const p3, 0x7f0c0025

    const/4 v0, 0x0

    .line 88
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 551
    invoke-super {p0}, Lcom/uhf/event/BaseFragment;->onDestroy()V

    const/4 v0, 0x0

    .line 552
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifHaveTag:Z

    .line 553
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifSoundThreadAlive:Z

    return-void
.end method

.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 569
    sget-boolean p1, Lcom/uhf/uhfdemo/MyApp;->ifFirst:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 570
    sput-boolean p2, Lcom/uhf/uhfdemo/MyApp;->ifFirst:Z

    return-void

    .line 573
    :cond_0
    sput p3, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    .line 574
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->mListAdapter:Lcom/uhf/util/DataAdapter;

    invoke-virtual {p1, p3}, Lcom/uhf/util/DataAdapter;->setMode(I)V

    .line 575
    invoke-direct {p0, p3}, Lcom/uhf/uhfdemo/LeftFragment;->refreshTagDataTypeShow(I)V

    .line 578
    sget-object p1, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object p4

    const/4 p5, 0x6

    const/16 v0, 0x18

    const-string v1, " readTagModeSet = "

    const-string v2, "position= "

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-ne p1, p4, :cond_c

    .line 579
    sget p1, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    if-ne p1, v5, :cond_4

    if-eqz p3, :cond_3

    if-eq p3, v7, :cond_2

    if-eq p3, v6, :cond_1

    goto :goto_0

    :cond_1
    move p3, v7

    goto :goto_0

    :cond_2
    move p3, v6

    goto :goto_0

    :cond_3
    move p3, p2

    .line 591
    :goto_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, p3, p2, p2, p2}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    goto/16 :goto_7

    .line 592
    :cond_4
    sget p1, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    if-ne p1, v4, :cond_7

    .line 593
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, p3, p2, p2, p2}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    .line 594
    iget-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->mListAdapter:Lcom/uhf/util/DataAdapter;

    if-nez p3, :cond_5

    move p4, p2

    goto :goto_1

    :cond_5
    move p4, v6

    :goto_1
    invoke-virtual {p1, p4}, Lcom/uhf/util/DataAdapter;->setMode(I)V

    if-nez p3, :cond_6

    goto :goto_2

    :cond_6
    move p2, v6

    .line 595
    :goto_2
    invoke-direct {p0, p2}, Lcom/uhf/uhfdemo/LeftFragment;->refreshTagDataTypeShow(I)V

    goto/16 :goto_7

    .line 596
    :cond_7
    sget p1, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    if-ne p1, v7, :cond_11

    packed-switch p3, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    move p3, v3

    goto :goto_3

    :pswitch_1
    move p3, v4

    goto :goto_3

    :pswitch_2
    move p3, v5

    goto :goto_3

    :pswitch_3
    move p3, v6

    goto :goto_3

    :pswitch_4
    move p3, v7

    goto :goto_3

    :pswitch_5
    move p3, p2

    :goto_3
    if-eq p3, v6, :cond_b

    if-ne p3, v5, :cond_8

    goto :goto_4

    :cond_8
    if-ne p3, v7, :cond_9

    .line 625
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, p3, p2, p5, p2}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    goto/16 :goto_7

    :cond_9
    if-ne p3, v3, :cond_a

    .line 627
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, p3, v4, v7, p2}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    goto/16 :goto_7

    .line 629
    :cond_a
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, p3, p2, p2, p2}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    move-result p1

    .line 630
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    goto/16 :goto_7

    .line 622
    :cond_b
    :goto_4
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, p3, p2, v0, p2}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    move-result p1

    .line 623
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_c
    packed-switch p3, :pswitch_data_1

    goto :goto_5

    :pswitch_6
    move p3, v3

    goto :goto_5

    :pswitch_7
    move p3, v4

    goto :goto_5

    :pswitch_8
    move p3, v5

    goto :goto_5

    :pswitch_9
    move p3, v6

    goto :goto_5

    :pswitch_a
    move p3, v7

    goto :goto_5

    :pswitch_b
    move p3, p2

    :goto_5
    if-eq p3, v6, :cond_10

    if-ne p3, v5, :cond_d

    goto :goto_6

    :cond_d
    if-ne p3, v7, :cond_e

    .line 662
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, p3, p2, p5, p2}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    goto :goto_7

    :cond_e
    if-ne p3, v3, :cond_f

    .line 664
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, p3, v4, v7, p2}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    goto :goto_7

    .line 666
    :cond_f
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, p3, p2, p2, p2}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    move-result p1

    .line 667
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    goto :goto_7

    .line 659
    :cond_10
    :goto_6
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p1

    invoke-virtual {p1, p3, p2, v0, p2}, Lcom/uhf/base/UHFManager;->readTagModeSet(IIII)Z

    move-result p1

    .line 660
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    :cond_11
    :goto_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)V
    .locals 1

    .line 398
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "KeyDown keyCode ="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    const/16 p2, 0x8a

    if-eq p1, p2, :cond_2

    const/16 p2, 0x86

    if-eq p1, p2, :cond_2

    const/16 p2, 0xbf

    if-eq p1, p2, :cond_2

    const/16 p2, 0xb7

    if-eq p1, p2, :cond_2

    const/16 p2, 0xbe

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/16 p2, 0xbd

    if-ne p1, p2, :cond_3

    .line 404
    iget-boolean p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->isDown:Z

    if-eqz p1, :cond_3

    .line 405
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getiScanInterface()Lcom/example/iscandemo/iScanInterface;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 407
    :cond_1
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getiScanInterface()Lcom/example/iscandemo/iScanInterface;

    move-result-object p1

    invoke-virtual {p1}, Lcom/example/iscandemo/iScanInterface;->scan_start()V

    const/4 p1, 0x0

    .line 408
    iput-boolean p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->isDown:Z

    goto :goto_1

    .line 402
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->startOrStopRFID()V

    :cond_3
    :goto_1
    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)V
    .locals 1

    .line 414
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "KeyUp keyCode ="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    const/16 p2, 0xbd

    if-ne p1, p2, :cond_1

    .line 416
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getiScanInterface()Lcom/example/iscandemo/iScanInterface;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 418
    :cond_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getiScanInterface()Lcom/example/iscandemo/iScanInterface;

    move-result-object p1

    invoke-virtual {p1}, Lcom/example/iscandemo/iScanInterface;->scan_stop()V

    const/4 p1, 0x1

    .line 419
    iput-boolean p1, p0, Lcom/uhf/uhfdemo/LeftFragment;->isDown:Z

    :cond_1
    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 93
    invoke-super {p0, p1, p2}, Lcom/uhf/event/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 94
    invoke-direct {p0, p1}, Lcom/uhf/uhfdemo/LeftFragment;->initView(Landroid/view/View;)V

    return-void
.end method

.method public postInventoryRate(J)V
    .locals 2

    .line 382
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 384
    :cond_0
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/uhf/uhfdemo/LeftFragment$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/uhf/uhfdemo/LeftFragment$4;-><init>(Lcom/uhf/uhfdemo/LeftFragment;J)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public postResult([Ljava/lang/String;)V
    .locals 12

    .line 321
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->postDataTime:J

    const/4 v0, 0x1

    .line 322
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifHaveTag:Z

    const/4 v1, 0x0

    .line 325
    aget-object v2, p1, v1

    .line 326
    aget-object v3, p1, v1

    .line 327
    aget-object v4, p1, v1

    const/4 v5, 0x2

    .line 328
    aget-object v6, p1, v5

    .line 329
    sget-boolean v7, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    const/4 v8, 0x3

    if-eqz v7, :cond_1

    .line 330
    iget v7, p0, Lcom/uhf/uhfdemo/LeftFragment;->Temp:I

    aget-object v9, p1, v8

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    if-eq v7, v9, :cond_0

    .line 331
    aget-object v7, p1, v8

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    iput v7, p0, Lcom/uhf/uhfdemo/LeftFragment;->Temp:I

    .line 332
    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "postResult: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lcom/uhf/uhfdemo/LeftFragment;->Temp:I

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v9, "TAG"

    invoke-static {v9, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    :cond_1
    sget v7, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    const/4 v9, 0x5

    const/4 v10, 0x4

    if-ne v7, v8, :cond_2

    .line 337
    aget-object v3, p1, v1

    goto :goto_0

    .line 338
    :cond_2
    sget v7, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    const/16 v8, 0x18

    if-ne v7, v10, :cond_3

    .line 339
    aget-object v2, p1, v1

    invoke-virtual {v2, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 340
    aget-object v3, p1, v1

    invoke-virtual {v3, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 341
    :cond_3
    sget v7, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    if-ne v7, v9, :cond_4

    .line 342
    aget-object v2, p1, v1

    invoke-virtual {v2, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 343
    aget-object v4, p1, v1

    aget-object v7, p1, v1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v5

    invoke-virtual {v4, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    .line 344
    :cond_4
    sget v7, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    const/4 v8, 0x6

    if-ne v7, v8, :cond_5

    .line 345
    aget-object v4, p1, v1

    .line 347
    :cond_5
    :goto_0
    aget-object v7, p1, v0

    .line 348
    sget-boolean v8, Lcom/uhf/uhfdemo/MyApp;->ifASCII:Z

    if-eqz v8, :cond_6

    .line 349
    invoke-virtual {p0, v2}, Lcom/uhf/uhfdemo/LeftFragment;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 350
    invoke-virtual {p0, v7}, Lcom/uhf/uhfdemo/LeftFragment;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 351
    invoke-virtual {p0, v3}, Lcom/uhf/uhfdemo/LeftFragment;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 352
    invoke-virtual {p0, v4}, Lcom/uhf/uhfdemo/LeftFragment;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 356
    :cond_6
    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v8

    sget-object v11, Lcom/uhf/base/UHFModuleType;->UM_MODULE:Lcom/uhf/base/UHFModuleType;

    if-eq v8, v11, :cond_7

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v8

    sget-object v11, Lcom/uhf/base/UHFModuleType;->RM_MODULE:Lcom/uhf/base/UHFModuleType;

    if-ne v8, v11, :cond_8

    .line 357
    :cond_7
    invoke-virtual {v6, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/16 v8, 0x10

    invoke-static {v1, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    .line 358
    invoke-virtual {v6, v5, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v6

    add-int/lit16 v1, v1, -0x100

    add-int/2addr v1, v0

    mul-int/lit16 v1, v1, 0x100

    add-int/lit16 v6, v6, -0x100

    add-int/2addr v1, v6

    .line 359
    div-int/lit8 v1, v1, 0xa

    .line 360
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    move-object v6, v1

    .line 362
    :cond_8
    sget v1, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    if-eq v1, v0, :cond_a

    sget v1, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    if-eq v1, v5, :cond_a

    sget v1, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    if-eq v1, v10, :cond_a

    sget v1, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    if-ne v1, v9, :cond_9

    goto :goto_1

    :cond_9
    move-object v1, v7

    goto :goto_2

    :cond_a
    :goto_1
    move-object v1, v2

    .line 369
    :goto_2
    iget-object v5, p0, Lcom/uhf/uhfdemo/LeftFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-nez v5, :cond_b

    .line 371
    iget-object v5, p0, Lcom/uhf/uhfdemo/LeftFragment;->dataMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v8, 0x1

    move-object v0, p0

    move-object v1, v7

    move-object v5, v6

    move v6, v8

    .line 372
    invoke-direct/range {v0 .. v6}, Lcom/uhf/uhfdemo/LeftFragment;->updateUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_3

    .line 374
    :cond_b
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    add-int/lit8 v8, v5, 0x1

    .line 375
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->dataMap:Ljava/util/Map;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p0

    move-object v1, v7

    move-object v5, v6

    move v6, v8

    .line 376
    invoke-direct/range {v0 .. v6}, Lcom/uhf/uhfdemo/LeftFragment;->updateUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :goto_3
    return-void
.end method

.method public refreshUI()V
    .locals 8

    .line 160
    invoke-super {p0}, Lcom/uhf/event/BaseFragment;->refreshUI()V

    .line 163
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->ifJ06()Z

    move-result v0

    const/16 v1, 0x8

    if-nez v0, :cond_5

    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifSupportR2000Fun:Z

    if-eqz v0, :cond_5

    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->if5100Module:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 165
    :cond_0
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    const v2, 0x7f030018

    const v3, 0x1090009

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    .line 166
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->invDataSet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 167
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->invtDataTypeSet:Landroid/widget/Spinner;

    new-instance v5, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/Context;

    .line 168
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v6, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 167
    invoke-virtual {v0, v5}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 169
    sget v0, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_6

    .line 170
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->invDataSet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 171
    sput v4, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    goto/16 :goto_1

    .line 173
    :cond_1
    sget-object v0, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v1

    if-ne v0, v1, :cond_2

    .line 174
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->invtDataTypeSet:Landroid/widget/Spinner;

    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/Context;

    .line 175
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v4, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 174
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    goto :goto_1

    .line 176
    :cond_2
    sget-object v0, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v1

    if-ne v0, v1, :cond_4

    .line 177
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->invDataSet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 178
    sget v0, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 179
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->invtDataTypeSet:Landroid/widget/Spinner;

    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    .line 180
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f030019

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 179
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    goto :goto_1

    .line 181
    :cond_3
    sget v0, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_6

    .line 182
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->invtDataTypeSet:Landroid/widget/Spinner;

    new-instance v1, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    .line 183
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/LeftFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f03001a

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 182
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    goto :goto_1

    .line 186
    :cond_4
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->invDataSet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1

    .line 164
    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->invDataSet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_6
    :goto_1
    return-void
.end method

.method public releaseWakeLock()V
    .locals 1

    .line 789
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 790
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    const/4 v0, 0x0

    .line 791
    iput-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment;->wakeLock:Landroid/os/PowerManager$WakeLock;

    :cond_0
    return-void
.end method

.method public startOrStopRFID()V
    .locals 6

    .line 241
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 242
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->isLowPower:Z

    if-eqz v2, :cond_0

    const v0, 0x7f0f0071

    .line 243
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    return-void

    .line 246
    :cond_0
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->invtDataTypeSet:Landroid/widget/Spinner;

    xor-int/lit8 v3, v0, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/Spinner;->setEnabled(Z)V

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 248
    sget-object v3, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v4

    if-ne v3, v4, :cond_1

    sget-boolean v3, Lcom/uhf/uhfdemo/MyApp;->if5100Module:Z

    if-eqz v3, :cond_1

    .line 249
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v3

    invoke-virtual {v3}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/uhf/base/UHFManager;->slrInventoryModeSet(I)Z

    .line 251
    :cond_1
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/base/UHFManager;->startInventoryTag()Z

    .line 253
    iget-wide v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->pauseTime:J

    .line 254
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    iput-wide v4, p0, Lcom/uhf/uhfdemo/LeftFragment;->startTime:J

    .line 255
    iput-boolean v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifSoundThreadAlive:Z

    .line 256
    invoke-direct {p0}, Lcom/uhf/uhfdemo/LeftFragment;->playSound()V

    .line 257
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    if-eqz v2, :cond_2

    sget-object v2, Lcom/uhf/base/UHFModuleType;->RM_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v3

    if-ne v2, v3, :cond_2

    .line 258
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/uhf/uhfdemo/LeftFragment$2;

    invoke-direct {v3, p0}, Lcom/uhf/uhfdemo/LeftFragment$2;-><init>(Lcom/uhf/uhfdemo/LeftFragment;)V

    iput-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->task:Ljava/lang/Runnable;

    const-wide/16 v4, 0x1388

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 276
    :cond_2
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifAutoStopLabel:Z

    if-eqz v2, :cond_3

    .line 277
    sget v2, Lcom/uhf/uhfdemo/MyApp;->stopLabelTime:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    .line 278
    iget-object v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/uhf/uhfdemo/LeftFragment$3;

    invoke-direct {v3, p0}, Lcom/uhf/uhfdemo/LeftFragment$3;-><init>(Lcom/uhf/uhfdemo/LeftFragment;)V

    iput-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->stop_time_task:Ljava/lang/Runnable;

    sget v4, Lcom/uhf/uhfdemo/MyApp;->stopLabelTime:I

    int-to-long v4, v4

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 286
    :cond_3
    invoke-direct {p0, v1}, Lcom/uhf/uhfdemo/LeftFragment;->reducingPowerDissipation(Z)V

    goto :goto_0

    .line 289
    :cond_4
    iput-boolean v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifHaveTag:Z

    .line 290
    iput-boolean v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifSoundThreadAlive:Z

    .line 291
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->stopInventory()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 292
    sget-boolean v1, Lcom/uhf/uhfdemo/MyApp;->ifRMModule:Z

    if-eqz v1, :cond_6

    sget-object v1, Lcom/uhf/base/UHFModuleType;->RM_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v3

    if-ne v1, v3, :cond_6

    .line 293
    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->task:Ljava/lang/Runnable;

    if-eqz v1, :cond_6

    .line 294
    iget-boolean v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifOpenFan:Z

    if-eqz v1, :cond_5

    .line 295
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->closeFan()Z

    .line 296
    iput-boolean v2, p0, Lcom/uhf/uhfdemo/LeftFragment;->ifOpenFan:Z

    .line 298
    :cond_5
    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->task:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 301
    :cond_6
    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->stop_time_task:Ljava/lang/Runnable;

    if-eqz v1, :cond_7

    .line 302
    iget-object v3, p0, Lcom/uhf/uhfdemo/LeftFragment;->handler:Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 304
    :cond_7
    invoke-direct {p0, v2}, Lcom/uhf/uhfdemo/LeftFragment;->reducingPowerDissipation(Z)V

    .line 307
    :goto_0
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/uhf/event/GetRFIDThread;->setIfPostMsg(Z)V

    .line 308
    iget-object v1, p0, Lcom/uhf/uhfdemo/LeftFragment;->read_RFID:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    const v0, 0x7f0f00af

    goto :goto_1

    :cond_8
    const v0, 0x7f0f0084

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method
