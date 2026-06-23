.class public Lcom/uhf/uhfdemo/InventoryFragment;
.super Lcom/uhf/event/BaseFragment;
.source "InventoryFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/uhf/event/BackResult;


# instance fields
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

.field private epcList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ifHaveTag:Z

.field private ifSoundThreadAlive:Z

.field private lastTime:J

.field private mClearBtn:Landroid/widget/Button;

.field private mInventoryAdapter:Lcom/uhf/util/InventoryAdapter;

.field private mInventoryBtn:Landroid/widget/Button;

.field private mListView:Landroid/widget/ListView;

.field private mReadNumbersText:Landroid/widget/TextView;

.field private mTagNumbersText:Landroid/widget/TextView;

.field private mUseTimesText:Landroid/widget/TextView;

.field private pauseTime:J

.field private postDataTime:J

.field private readNumber:Ljava/lang/String;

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

.field private startTime:J

.field private tagNumber:Ljava/lang/String;

.field private takeTime:Ljava/lang/String;

.field private tidList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private typeList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private usTim:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Lcom/uhf/event/BaseFragment;-><init>()V

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->realDataMap:Ljava/util/Map;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->typeList:Ljava/util/List;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->tidList:Ljava/util/List;

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->epcList:Ljava/util/List;

    .line 140
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->dataMap:Ljava/util/Map;

    const/4 v0, 0x1

    .line 212
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->ifSoundThreadAlive:Z

    const/4 v0, 0x0

    .line 213
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->ifHaveTag:Z

    const-wide/16 v0, 0x0

    .line 215
    iput-wide v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->postDataTime:J

    return-void
.end method

.method static synthetic access$000(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->readNumber:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/uhf/uhfdemo/InventoryFragment;)Landroid/widget/TextView;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mReadNumbersText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/uhf/uhfdemo/InventoryFragment;)Landroid/widget/TextView;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mUseTimesText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->tagNumber:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/uhf/uhfdemo/InventoryFragment;)Landroid/widget/TextView;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mTagNumbersText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/uhf/uhfdemo/InventoryFragment;)Lcom/uhf/util/InventoryAdapter;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mInventoryAdapter:Lcom/uhf/util/InventoryAdapter;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/uhf/uhfdemo/InventoryFragment;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->ifSoundThreadAlive:Z

    return p0
.end method

.method static synthetic access$1500(Lcom/uhf/uhfdemo/InventoryFragment;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->ifHaveTag:Z

    return p0
.end method

.method static synthetic access$1502(Lcom/uhf/uhfdemo/InventoryFragment;Z)Z
    .locals 0

    .line 35
    iput-boolean p1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->ifHaveTag:Z

    return p1
.end method

.method static synthetic access$1600(Lcom/uhf/uhfdemo/InventoryFragment;)J
    .locals 2

    .line 35
    iget-wide v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->lastTime:J

    return-wide v0
.end method

.method static synthetic access$1602(Lcom/uhf/uhfdemo/InventoryFragment;J)J
    .locals 0

    .line 35
    iput-wide p1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->lastTime:J

    return-wide p1
.end method

.method static synthetic access$1700(Lcom/uhf/uhfdemo/InventoryFragment;)J
    .locals 2

    .line 35
    iget-wide v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->postDataTime:J

    return-wide v0
.end method

.method static synthetic access$200(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/util/Map;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->realDataMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$300(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/util/List;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->tidList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/util/List;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->typeList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$500(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/util/List;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->epcList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$602(Lcom/uhf/uhfdemo/InventoryFragment;J)J
    .locals 0

    .line 35
    iput-wide p1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->pauseTime:J

    return-wide p1
.end method

.method static synthetic access$700(Lcom/uhf/uhfdemo/InventoryFragment;)J
    .locals 2

    .line 35
    iget-wide v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->usTim:J

    return-wide v0
.end method

.method static synthetic access$702(Lcom/uhf/uhfdemo/InventoryFragment;J)J
    .locals 0

    .line 35
    iput-wide p1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->usTim:J

    return-wide p1
.end method

.method static synthetic access$800(Lcom/uhf/uhfdemo/InventoryFragment;)J
    .locals 2

    .line 35
    iget-wide v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->startTime:J

    return-wide v0
.end method

.method static synthetic access$900(Lcom/uhf/uhfdemo/InventoryFragment;)Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->takeTime:Ljava/lang/String;

    return-object p0
.end method

.method private clearData()V
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 111
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->realDataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 112
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->tidList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 113
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->epcList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 114
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->typeList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const-wide/16 v0, 0x0

    .line 115
    iput-wide v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->pauseTime:J

    iput-wide v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->usTim:J

    .line 116
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mUseTimesText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->takeTime:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mTagNumbersText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->tagNumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mReadNumbersText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->readNumber:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mInventoryAdapter:Lcom/uhf/util/InventoryAdapter;

    invoke-virtual {v0}, Lcom/uhf/util/InventoryAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private initData()V
    .locals 7

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f0f00b5

    invoke-virtual {p0, v1}, Lcom/uhf/uhfdemo/InventoryFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->tagNumber:Ljava/lang/String;

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0f0081

    invoke-virtual {p0, v2}, Lcom/uhf/uhfdemo/InventoryFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->readNumber:Ljava/lang/String;

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0f00c0

    invoke-virtual {p0, v2}, Lcom/uhf/uhfdemo/InventoryFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->takeTime:Ljava/lang/String;

    .line 82
    new-instance v0, Lcom/uhf/util/InventoryAdapter;

    invoke-virtual {p0}, Lcom/uhf/uhfdemo/InventoryFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    iget-object v3, p0, Lcom/uhf/uhfdemo/InventoryFragment;->realDataMap:Ljava/util/Map;

    iget-object v4, p0, Lcom/uhf/uhfdemo/InventoryFragment;->typeList:Ljava/util/List;

    iget-object v5, p0, Lcom/uhf/uhfdemo/InventoryFragment;->tidList:Ljava/util/List;

    iget-object v6, p0, Lcom/uhf/uhfdemo/InventoryFragment;->epcList:Ljava/util/List;

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/uhf/util/InventoryAdapter;-><init>(Landroid/content/Context;Ljava/util/Map;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mInventoryAdapter:Lcom/uhf/util/InventoryAdapter;

    .line 83
    iget-object v1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 85
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mInventoryBtn:Landroid/widget/Button;

    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f0f00af

    goto :goto_0

    :cond_0
    const v1, 0x7f0f0084

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 87
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/uhf/event/GetRFIDThread;->setBackResult(Lcom/uhf/event/BackResult;)V

    .line 89
    invoke-direct {p0}, Lcom/uhf/uhfdemo/InventoryFragment;->clearData()V

    return-void
.end method

.method private initView(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f090079

    .line 66
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mInventoryBtn:Landroid/widget/Button;

    const v0, 0x7f090078

    .line 67
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mClearBtn:Landroid/widget/Button;

    const v0, 0x7f090152

    .line 68
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mListView:Landroid/widget/ListView;

    const v0, 0x7f09014d

    .line 69
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mTagNumbersText:Landroid/widget/TextView;

    const v0, 0x7f0900f7

    .line 70
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mReadNumbersText:Landroid/widget/TextView;

    const v0, 0x7f090178

    .line 71
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mUseTimesText:Landroid/widget/TextView;

    .line 73
    iget-object p1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mInventoryBtn:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object p1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mClearBtn:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private playSound()V
    .locals 2

    .line 218
    invoke-static {}, Lcom/uhf/util/ThreadUtil;->getInstance()Lcom/uhf/util/ThreadUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/util/ThreadUtil;->getExService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/uhf/uhfdemo/InventoryFragment$3;

    invoke-direct {v1, p0}, Lcom/uhf/uhfdemo/InventoryFragment$3;-><init>(Lcom/uhf/uhfdemo/InventoryFragment;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startOrStopReadRFID()V
    .locals 6

    .line 93
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 95
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v3

    invoke-virtual {v3}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v3

    invoke-virtual {v3, v2, v2, v2}, Lcom/uhf/base/UHFManager;->inventoryISO6BAnd6CTag(ZII)Z

    .line 96
    iget-wide v2, p0, Lcom/uhf/uhfdemo/InventoryFragment;->pauseTime:J

    .line 97
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    iput-wide v4, p0, Lcom/uhf/uhfdemo/InventoryFragment;->startTime:J

    .line 98
    iput-boolean v1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->ifSoundThreadAlive:Z

    .line 99
    invoke-direct {p0}, Lcom/uhf/uhfdemo/InventoryFragment;->playSound()V

    goto :goto_0

    .line 101
    :cond_0
    iput-boolean v2, p0, Lcom/uhf/uhfdemo/InventoryFragment;->ifHaveTag:Z

    .line 102
    iput-boolean v2, p0, Lcom/uhf/uhfdemo/InventoryFragment;->ifSoundThreadAlive:Z

    .line 103
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->stopInventory()Z

    .line 105
    :goto_0
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/uhf/event/GetRFIDThread;->setIfPostMsg(Z)V

    .line 106
    iget-object v1, p0, Lcom/uhf/uhfdemo/InventoryFragment;->mInventoryBtn:Landroid/widget/Button;

    if-eqz v0, :cond_1

    const v0, 0x7f0f00af

    goto :goto_1

    :cond_1
    const v0, 0x7f0f0084

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(I)V

    return-void
.end method

.method private updateUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 8

    .line 185
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/InventoryFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    new-instance v7, Lcom/uhf/uhfdemo/InventoryFragment$2;

    move-object v1, v7

    move-object v2, p0

    move v3, p4

    move-object v4, p2

    move-object v5, p1

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/uhf/uhfdemo/InventoryFragment$2;-><init>(Lcom/uhf/uhfdemo/InventoryFragment;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 124
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 126
    :pswitch_0
    invoke-direct {p0}, Lcom/uhf/uhfdemo/InventoryFragment;->startOrStopReadRFID()V

    goto :goto_0

    .line 129
    :pswitch_1
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, 0x7f0f0073

    .line 130
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    .line 132
    :cond_0
    invoke-direct {p0}, Lcom/uhf/uhfdemo/InventoryFragment;->clearData()V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f090078
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0022

    const/4 v0, 0x0

    .line 55
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 240
    invoke-super {p0}, Lcom/uhf/event/BaseFragment;->onDestroy()V

    const/4 v0, 0x0

    .line 241
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->ifHaveTag:Z

    .line 242
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->ifSoundThreadAlive:Z

    return-void
.end method

.method public onHiddenChanged(Z)V
    .locals 0

    .line 247
    invoke-super {p0, p1}, Lcom/uhf/event/BaseFragment;->onHiddenChanged(Z)V

    if-nez p1, :cond_0

    .line 249
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/uhf/event/GetRFIDThread;->setBackResult(Lcom/uhf/event/BackResult;)V

    :cond_0
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)V
    .locals 1

    .line 176
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "keyCode ="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    const/16 p2, 0x8a

    if-eq p1, p2, :cond_0

    const/16 p2, 0x86

    if-eq p1, p2, :cond_0

    const/16 p2, 0xbf

    if-eq p1, p2, :cond_0

    const/16 p2, 0xb7

    if-eq p1, p2, :cond_0

    const/16 p2, 0xbe

    if-ne p1, p2, :cond_1

    .line 180
    :cond_0
    invoke-direct {p0}, Lcom/uhf/uhfdemo/InventoryFragment;->startOrStopReadRFID()V

    :cond_1
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 60
    invoke-super {p0, p1, p2}, Lcom/uhf/event/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 61
    invoke-direct {p0, p1}, Lcom/uhf/uhfdemo/InventoryFragment;->initView(Landroid/view/View;)V

    .line 62
    invoke-direct {p0}, Lcom/uhf/uhfdemo/InventoryFragment;->initData()V

    return-void
.end method

.method public postInventoryRate(J)V
    .locals 2

    .line 162
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/InventoryFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 164
    :cond_0
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/InventoryFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/uhf/uhfdemo/InventoryFragment$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/uhf/uhfdemo/InventoryFragment$1;-><init>(Lcom/uhf/uhfdemo/InventoryFragment;J)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public postResult([Ljava/lang/String;)V
    .locals 6

    .line 144
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->postDataTime:J

    const/4 v0, 0x1

    .line 145
    iput-boolean v0, p0, Lcom/uhf/uhfdemo/InventoryFragment;->ifHaveTag:Z

    const/4 v1, 0x0

    .line 146
    aget-object v1, p1, v1

    .line 147
    aget-object v2, p1, v0

    const/4 v3, 0x2

    .line 148
    aget-object p1, p1, v3

    .line 149
    iget-object v3, p0, Lcom/uhf/uhfdemo/InventoryFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-nez v3, :cond_0

    .line 151
    iget-object v3, p0, Lcom/uhf/uhfdemo/InventoryFragment;->dataMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    invoke-direct {p0, v1, v2, p1, v0}, Lcom/uhf/uhfdemo/InventoryFragment;->updateUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 154
    :cond_0
    iget-object v4, p0, Lcom/uhf/uhfdemo/InventoryFragment;->dataMap:Ljava/util/Map;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    add-int/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/2addr v3, v0

    invoke-direct {p0, v1, v2, p1, v3}, Lcom/uhf/uhfdemo/InventoryFragment;->updateUI(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :goto_0
    return-void
.end method
