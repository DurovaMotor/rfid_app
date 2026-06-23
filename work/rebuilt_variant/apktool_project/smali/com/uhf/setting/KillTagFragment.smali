.class public Lcom/uhf/setting/KillTagFragment;
.super Lcom/uhf/event/BaseFragment;
.source "KillTagFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/uhf/event/BackResult;


# instance fields
.field private BtRead:Landroid/widget/Button;

.field private EtAcPwdKill:Landroid/widget/EditText;

.field private EtFilterAdsKill:Landroid/widget/EditText;

.field private EtFilterDataKill:Landroid/widget/EditText;

.field private EtFilterLenKill:Landroid/widget/EditText;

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

.field private mListAdapter:Lcom/uhf/util/LockDataAdapter;

.field private mListView:Landroid/widget/ListView;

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

.field private spFilterMbKill:Landroid/widget/Spinner;

.field private v:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Lcom/uhf/event/BaseFragment;-><init>()V

    .line 188
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/uhf/setting/KillTagFragment;->dataMap:Ljava/util/Map;

    .line 210
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/uhf/setting/KillTagFragment;->realDataMap:Ljava/util/Map;

    .line 213
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/uhf/setting/KillTagFragment;->realKeyList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/uhf/setting/KillTagFragment;)Landroid/widget/ListView;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/setting/KillTagFragment;->mListView:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/uhf/setting/KillTagFragment;)Landroid/widget/EditText;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterDataKill:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$200(Lcom/uhf/setting/KillTagFragment;)Ljava/util/List;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/setting/KillTagFragment;->realKeyList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Lcom/uhf/setting/KillTagFragment;)Lcom/uhf/util/LockDataAdapter;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/setting/KillTagFragment;->mListAdapter:Lcom/uhf/util/LockDataAdapter;

    return-object p0
.end method

.method private clearData()V
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 183
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->realDataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 184
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 185
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->mListAdapter:Lcom/uhf/util/LockDataAdapter;

    invoke-virtual {v0}, Lcom/uhf/util/LockDataAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private ifNotNull()Z
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterDataKill:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterAdsKill:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterLenKill:Landroid/widget/EditText;

    .line 164
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtAcPwdKill:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private startOrStopRFID()V
    .locals 3

    const/4 v0, 0x0

    .line 167
    sput v0, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    .line 168
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 170
    sget-object v1, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v2

    if-ne v1, v2, :cond_0

    sget-boolean v1, Lcom/uhf/uhfdemo/MyApp;->if5100Module:Z

    .line 173
    :cond_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->startInventoryTag()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    goto :goto_0

    .line 175
    :cond_1
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->stopInventory()Z

    .line 177
    :goto_0
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/uhf/event/GetRFIDThread;->setLockPostTag(Z)V

    .line 178
    iget-object v1, p0, Lcom/uhf/setting/KillTagFragment;->BtRead:Landroid/widget/Button;

    if-eqz v0, :cond_2

    const v0, 0x7f0f00af

    goto :goto_1

    :cond_2
    const v0, 0x7f0f007f

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(I)V

    return-void
.end method

.method private updateUI(Ljava/lang/String;I)V
    .locals 2

    .line 215
    invoke-virtual {p0}, Lcom/uhf/setting/KillTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    new-instance v1, Lcom/uhf/setting/KillTagFragment$2;

    invoke-direct {v1, p0, p2, p1}, Lcom/uhf/setting/KillTagFragment$2;-><init>(Lcom/uhf/setting/KillTagFragment;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 119
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090003

    const v1, 0x7f0f0073

    if-eq p1, v0, :cond_3

    const v0, 0x7f090081

    if-eq p1, v0, :cond_1

    const v0, 0x7f0900f8

    if-eq p1, v0, :cond_0

    goto/16 :goto_2

    .line 146
    :cond_0
    invoke-direct {p0}, Lcom/uhf/setting/KillTagFragment;->startOrStopRFID()V

    goto/16 :goto_2

    .line 149
    :cond_1
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 150
    invoke-static {v1}, Lcom/uhf/util/MUtil;->show(I)V

    goto/16 :goto_2

    .line 152
    :cond_2
    invoke-direct {p0}, Lcom/uhf/setting/KillTagFragment;->clearData()V

    goto/16 :goto_2

    .line 121
    :cond_3
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 122
    invoke-static {v1}, Lcom/uhf/util/MUtil;->show(I)V

    goto/16 :goto_2

    .line 124
    :cond_4
    invoke-direct {p0}, Lcom/uhf/setting/KillTagFragment;->ifNotNull()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 125
    iget-object p1, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterAdsKill:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 126
    iget-object p1, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterLenKill:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 127
    iget-object p1, p0, Lcom/uhf/setting/KillTagFragment;->spFilterMbKill:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 131
    sget v0, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_5

    .line 132
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/setting/KillTagFragment;->EtAcPwdKill:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/uhf/uhfdemo/MyApp;->UHF:[B

    aget-byte v2, v2, p1

    iget-object p1, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterDataKill:Landroid/widget/EditText;

    .line 133
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 132
    invoke-virtual/range {v0 .. v5}, Lcom/uhf/base/UHFManager;->killTag(Ljava/lang/String;IIILjava/lang/String;)Z

    move-result p1

    goto :goto_0

    .line 135
    :cond_5
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    iget-object p1, p0, Lcom/uhf/setting/KillTagFragment;->EtAcPwdKill:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    iget-object p1, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterDataKill:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {v0 .. v5}, Lcom/uhf/base/UHFManager;->killGBTag(Ljava/lang/String;IIILjava/lang/String;)Z

    move-result p1

    :goto_0
    if-eqz p1, :cond_6

    const p1, 0x7f0f0066

    goto :goto_1

    :cond_6
    const p1, 0x7f0f0065

    .line 138
    :goto_1
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_2

    :cond_7
    const p1, 0x7f0f0036

    .line 140
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    :goto_2
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0024

    const/4 v0, 0x0

    .line 49
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    return-object p1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 7

    .line 54
    invoke-super {p0}, Lcom/uhf/event/BaseFragment;->onResume()V

    .line 55
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 56
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->realDataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 57
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 58
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    const v1, 0x7f09013f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/uhf/setting/KillTagFragment;->spFilterMbKill:Landroid/widget/Spinner;

    .line 60
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    const v1, 0x7f090020

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterAdsKill:Landroid/widget/EditText;

    .line 61
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    const v1, 0x7f090018

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterLenKill:Landroid/widget/EditText;

    .line 62
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    const v1, 0x7f090015

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterDataKill:Landroid/widget/EditText;

    .line 64
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    const v1, 0x7f090012

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtAcPwdKill:Landroid/widget/EditText;

    .line 65
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    const v1, 0x7f090003

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterDataKill:Landroid/widget/EditText;

    const-string v2, "1234567890ABCDEF12345678"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 68
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtAcPwdKill:Landroid/widget/EditText;

    const-string v2, "00000000"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 69
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterAdsKill:Landroid/widget/EditText;

    const-string v2, "32"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 70
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterLenKill:Landroid/widget/EditText;

    const-string v2, "96"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 71
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifLockTagRead:Z

    const v2, 0x7f0900f9

    const/4 v3, 0x0

    if-nez v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 74
    :cond_0
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 77
    :goto_0
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    const v2, 0x7f0900f8

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/uhf/setting/KillTagFragment;->BtRead:Landroid/widget/Button;

    .line 78
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    const v2, 0x7f090081

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    const v2, 0x7f09013d

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/uhf/setting/KillTagFragment;->mListView:Landroid/widget/ListView;

    .line 81
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->BtRead:Landroid/widget/Button;

    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result v2

    if-eqz v2, :cond_1

    const v2, 0x7f0f00af

    goto :goto_1

    :cond_1
    const v2, 0x7f0f007f

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(I)V

    .line 82
    new-instance v0, Lcom/uhf/util/LockDataAdapter;

    invoke-virtual {p0}, Lcom/uhf/setting/KillTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    iget-object v4, p0, Lcom/uhf/setting/KillTagFragment;->realKeyList:Ljava/util/List;

    invoke-direct {v0, v2, v4}, Lcom/uhf/util/LockDataAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/uhf/setting/KillTagFragment;->mListAdapter:Lcom/uhf/util/LockDataAdapter;

    .line 83
    iget-object v2, p0, Lcom/uhf/setting/KillTagFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 84
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/uhf/event/GetRFIDThread;->setBackResult(Lcom/uhf/event/BackResult;)V

    .line 85
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->mListView:Landroid/widget/ListView;

    new-instance v2, Lcom/uhf/setting/KillTagFragment$1;

    invoke-direct {v2, p0}, Lcom/uhf/setting/KillTagFragment$1;-><init>(Lcom/uhf/setting/KillTagFragment;)V

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 93
    sget v0, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 94
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/setting/KillTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v4, 0x1090008

    .line 95
    invoke-virtual {p0}, Lcom/uhf/setting/KillTagFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f03000d

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v2, v4, v5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v2, 0x1090009

    .line 96
    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 97
    iget-object v2, p0, Lcom/uhf/setting/KillTagFragment;->spFilterMbKill:Landroid/widget/Spinner;

    invoke-virtual {v2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 99
    :cond_2
    sget v0, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_3

    .line 100
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->spFilterMbKill:Landroid/widget/Spinner;

    invoke-virtual {v0, v3}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 101
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterAdsKill:Landroid/widget/EditText;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 102
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterLenKill:Landroid/widget/EditText;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 103
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterDataKill:Landroid/widget/EditText;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 104
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtAcPwdKill:Landroid/widget/EditText;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 105
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_2

    .line 107
    :cond_3
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->spFilterMbKill:Landroid/widget/Spinner;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setEnabled(Z)V

    .line 108
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterAdsKill:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 109
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterLenKill:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 110
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtFilterDataKill:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 111
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->EtAcPwdKill:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 112
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->v:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    :goto_2
    return-void
.end method

.method public postInventoryRate(J)V
    .locals 0

    return-void
.end method

.method public postResult([Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    .line 192
    aget-object v0, p1, v0

    const/4 v1, 0x1

    .line 193
    aget-object p1, p1, v1

    .line 194
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tid = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " epc = "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 197
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 199
    iget-object v0, p0, Lcom/uhf/setting/KillTagFragment;->dataMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    invoke-direct {p0, p1, v1}, Lcom/uhf/setting/KillTagFragment;->updateUI(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method
