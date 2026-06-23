.class public Lcom/uhf/setting/LockTagFragment;
.super Lcom/uhf/event/BaseFragment;
.source "LockTagFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/uhf/event/BackResult;
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# instance fields
.field private BtRead:Landroid/widget/Button;

.field private EtAcPwdLock:Landroid/widget/EditText;

.field private EtAcPwdLockGB:Landroid/widget/EditText;

.field private EtFilterAdsLock:Landroid/widget/EditText;

.field private EtFilterDataGB:Landroid/widget/EditText;

.field private EtFilterDataLock:Landroid/widget/EditText;

.field private EtFilterLenLock:Landroid/widget/EditText;

.field private bt_lock_6b:Landroid/widget/Button;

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

.field private et_lock_address_6b:Landroid/widget/EditText;

.field private et_lock_match_tid_6b:Landroid/widget/EditText;

.field private gb_lock:Landroid/view/View;

.field private iso_lock:Landroid/view/View;

.field private lock_6b:Landroid/view/View;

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

.field private spFilterGB:Landroid/widget/Spinner;

.field private spFilterMbLock:Landroid/widget/Spinner;

.field private spLock:Landroid/widget/Spinner;

.field private spLockActionGB:Landroid/widget/Spinner;

.field private spLockGB:Landroid/widget/Spinner;

.field private spLockObjectGB:Landroid/widget/Spinner;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Lcom/uhf/event/BaseFragment;-><init>()V

    .line 282
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->dataMap:Ljava/util/Map;

    .line 304
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->realDataMap:Ljava/util/Map;

    .line 307
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->realKeyList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/uhf/setting/LockTagFragment;)Landroid/widget/ListView;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/uhf/setting/LockTagFragment;->mListView:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/uhf/setting/LockTagFragment;)Landroid/widget/EditText;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterDataLock:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$200(Lcom/uhf/setting/LockTagFragment;)Ljava/util/List;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/uhf/setting/LockTagFragment;->realKeyList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Lcom/uhf/setting/LockTagFragment;)Lcom/uhf/util/LockDataAdapter;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/uhf/setting/LockTagFragment;->mListAdapter:Lcom/uhf/util/LockDataAdapter;

    return-object p0
.end method

.method private clearData()V
    .locals 1

    .line 276
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 277
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->realDataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 278
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 279
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->mListAdapter:Lcom/uhf/util/LockDataAdapter;

    invoke-virtual {v0}, Lcom/uhf/util/LockDataAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private ifNotNull()Z
    .locals 1

    .line 251
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterAdsLock:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterLenLock:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterDataLock:Landroid/widget/EditText;

    .line 252
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtAcPwdLock:Landroid/widget/EditText;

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

.method private ifNotNullGB()Z
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtAcPwdLockGB:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterDataGB:Landroid/widget/EditText;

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

.method private initView(Landroid/view/View;)V
    .locals 4

    const v0, 0x7f0900dd

    .line 73
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0900d4

    .line 74
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/uhf/setting/LockTagFragment;->iso_lock:Landroid/view/View;

    const v1, 0x7f0900b2

    .line 75
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/uhf/setting/LockTagFragment;->gb_lock:Landroid/view/View;

    .line 76
    iget-object v1, p0, Lcom/uhf/setting/LockTagFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 77
    iget-object v1, p0, Lcom/uhf/setting/LockTagFragment;->realDataMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 78
    iget-object v1, p0, Lcom/uhf/setting/LockTagFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    const v1, 0x7f090134

    .line 79
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    iput-object v1, p0, Lcom/uhf/setting/LockTagFragment;->spLock:Landroid/widget/Spinner;

    const v1, 0x7f09013f

    .line 80
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Spinner;

    iput-object v1, p0, Lcom/uhf/setting/LockTagFragment;->spFilterMbLock:Landroid/widget/Spinner;

    const v1, 0x7f090020

    .line 82
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterAdsLock:Landroid/widget/EditText;

    const v1, 0x7f090018

    .line 83
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterLenLock:Landroid/widget/EditText;

    const v1, 0x7f090015

    .line 84
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterDataLock:Landroid/widget/EditText;

    const v0, 0x7f090013

    .line 86
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtAcPwdLock:Landroid/widget/EditText;

    const v0, 0x7f090005

    .line 87
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09000e

    .line 88
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtAcPwdLock:Landroid/widget/EditText;

    const-string v1, "00000000"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 91
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterAdsLock:Landroid/widget/EditText;

    const-string v2, "32"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 92
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterLenLock:Landroid/widget/EditText;

    const-string v2, "96"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 93
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterDataLock:Landroid/widget/EditText;

    const-string v2, "1234567890ABCDEF12345678"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 96
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->gb_lock:Landroid/view/View;

    const v3, 0x7f090135

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->spLockGB:Landroid/widget/Spinner;

    .line 97
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->gb_lock:Landroid/view/View;

    const v3, 0x7f090139

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->spFilterGB:Landroid/widget/Spinner;

    .line 98
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->gb_lock:Landroid/view/View;

    const v3, 0x7f090138

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->spLockObjectGB:Landroid/widget/Spinner;

    .line 99
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->gb_lock:Landroid/view/View;

    const v3, 0x7f090137

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->spLockActionGB:Landroid/widget/Spinner;

    .line 100
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->gb_lock:Landroid/view/View;

    const v3, 0x7f0900a3

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtAcPwdLockGB:Landroid/widget/EditText;

    .line 101
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->gb_lock:Landroid/view/View;

    const v3, 0x7f0900a5

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterDataGB:Landroid/widget/EditText;

    .line 102
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->gb_lock:Landroid/view/View;

    const v3, 0x7f090073

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->spLockObjectGB:Landroid/widget/Spinner;

    invoke-virtual {v0, p0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 104
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtAcPwdLockGB:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 105
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterDataGB:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->spLockGB:Landroid/widget/Spinner;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    const v0, 0x7f0900d8

    .line 109
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->lock_6b:Landroid/view/View;

    const v2, 0x7f090072

    .line 110
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->bt_lock_6b:Landroid/widget/Button;

    .line 111
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->lock_6b:Landroid/view/View;

    const v2, 0x7f09009f

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->et_lock_address_6b:Landroid/widget/EditText;

    .line 112
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->lock_6b:Landroid/view/View;

    const v2, 0x7f0900a0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/LockTagFragment;->et_lock_match_tid_6b:Landroid/widget/EditText;

    .line 113
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->bt_lock_6b:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    sget v0, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-ne v0, v1, :cond_0

    .line 116
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->iso_lock:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 117
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->gb_lock:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 118
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->lock_6b:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 119
    :cond_0
    sget v0, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 120
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->iso_lock:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 121
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->gb_lock:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 122
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->lock_6b:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 123
    :cond_1
    sget v0, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 124
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->iso_lock:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 125
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->gb_lock:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 126
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->lock_6b:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    :goto_0
    const v0, 0x7f0900f8

    .line 130
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/uhf/setting/LockTagFragment;->BtRead:Landroid/widget/Button;

    .line 131
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090081

    .line 132
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifLockTagRead:Z

    const v1, 0x7f0900f9

    if-nez v0, :cond_3

    .line 134
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 136
    :cond_3
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    const v0, 0x7f09013d

    .line 138
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/uhf/setting/LockTagFragment;->mListView:Landroid/widget/ListView;

    .line 139
    iget-object p1, p0, Lcom/uhf/setting/LockTagFragment;->BtRead:Landroid/widget/Button;

    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result v0

    if-eqz v0, :cond_4

    const v0, 0x7f0f00af

    goto :goto_2

    :cond_4
    const v0, 0x7f0f007f

    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(I)V

    .line 140
    new-instance p1, Lcom/uhf/util/LockDataAdapter;

    invoke-virtual {p0}, Lcom/uhf/setting/LockTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/setting/LockTagFragment;->realKeyList:Ljava/util/List;

    invoke-direct {p1, v0, v1}, Lcom/uhf/util/LockDataAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/uhf/setting/LockTagFragment;->mListAdapter:Lcom/uhf/util/LockDataAdapter;

    .line 141
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 142
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/uhf/event/GetRFIDThread;->setBackResult(Lcom/uhf/event/BackResult;)V

    .line 143
    iget-object p1, p0, Lcom/uhf/setting/LockTagFragment;->mListView:Landroid/widget/ListView;

    new-instance v0, Lcom/uhf/setting/LockTagFragment$1;

    invoke-direct {v0, p0}, Lcom/uhf/setting/LockTagFragment$1;-><init>(Lcom/uhf/setting/LockTagFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method private lock(Z)V
    .locals 9

    .line 208
    invoke-direct {p0}, Lcom/uhf/setting/LockTagFragment;->ifNotNull()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 209
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterAdsLock:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 210
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterLenLock:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 211
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->spLock:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    add-int/lit8 v7, v0, 0x2

    .line 212
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->spFilterMbLock:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    if-eqz p1, :cond_0

    .line 217
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    iget-object v2, p0, Lcom/uhf/setting/LockTagFragment;->EtAcPwdLock:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/uhf/uhfdemo/MyApp;->UHF:[B

    aget-byte v3, v3, v0

    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterDataLock:Landroid/widget/EditText;

    .line 218
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    .line 217
    invoke-virtual/range {v1 .. v8}, Lcom/uhf/base/UHFManager;->lockMen(Ljava/lang/String;IIILjava/lang/String;II)Z

    move-result v0

    goto :goto_0

    .line 222
    :cond_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    iget-object v2, p0, Lcom/uhf/setting/LockTagFragment;->EtAcPwdLock:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/uhf/uhfdemo/MyApp;->UHF:[B

    aget-byte v3, v3, v0

    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterDataLock:Landroid/widget/EditText;

    .line 223
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    .line 222
    invoke-virtual/range {v1 .. v8}, Lcom/uhf/base/UHFManager;->unlockMen(Ljava/lang/String;IIILjava/lang/String;II)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    const p1, 0x7f0f0070

    goto :goto_1

    :cond_1
    const p1, 0x7f0f00bf

    goto :goto_1

    :cond_2
    if-eqz p1, :cond_3

    const p1, 0x7f0f006d

    goto :goto_1

    :cond_3
    const p1, 0x7f0f00be

    .line 226
    :goto_1
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_2

    :cond_4
    const p1, 0x7f0f0036

    .line 228
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    :goto_2
    return-void
.end method

.method private lock6b()V
    .locals 4

    .line 198
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->et_lock_address_6b:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const v1, 0x7f0f006d

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->et_lock_match_tid_6b:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 202
    :cond_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    iget-object v2, p0, Lcom/uhf/setting/LockTagFragment;->et_lock_address_6b:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lcom/uhf/setting/LockTagFragment;->et_lock_match_tid_6b:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/uhf/base/UHFManager;->lockTag6B(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f0f0070

    .line 203
    invoke-virtual {p0, v0}, Lcom/uhf/setting/LockTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v1}, Lcom/uhf/setting/LockTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    return-void

    .line 199
    :cond_2
    :goto_1
    invoke-virtual {p0, v1}, Lcom/uhf/setting/LockTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    return-void
.end method

.method private lockOrUnlockGB()V
    .locals 10

    .line 234
    invoke-direct {p0}, Lcom/uhf/setting/LockTagFragment;->ifNotNullGB()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 235
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtFilterDataGB:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 236
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->EtAcPwdLockGB:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 237
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->spLockGB:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v7

    .line 238
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->spLockObjectGB:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v8

    .line 239
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->spLockActionGB:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    const/4 v1, 0x1

    if-ne v8, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    move v9, v0

    .line 243
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v9}, Lcom/uhf/base/UHFManager;->lockGBTag(Ljava/lang/String;IIILjava/lang/String;III)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f0f0070

    goto :goto_0

    :cond_1
    const v0, 0x7f0f006d

    .line 244
    :goto_0
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_1

    :cond_2
    const v0, 0x7f0f0036

    .line 246
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    :goto_1
    return-void
.end method

.method private startOrStopRFID()V
    .locals 3

    const/4 v0, 0x0

    .line 260
    sput v0, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    .line 261
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 263
    sget-object v1, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v2

    if-ne v1, v2, :cond_0

    sget-boolean v1, Lcom/uhf/uhfdemo/MyApp;->if5100Module:Z

    .line 266
    :cond_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->startInventoryTag()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    goto :goto_0

    .line 268
    :cond_1
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->stopInventory()Z

    .line 271
    :goto_0
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/uhf/event/GetRFIDThread;->setLockPostTag(Z)V

    .line 272
    iget-object v1, p0, Lcom/uhf/setting/LockTagFragment;->BtRead:Landroid/widget/Button;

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

    .line 309
    invoke-virtual {p0}, Lcom/uhf/setting/LockTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    new-instance v1, Lcom/uhf/setting/LockTagFragment$2;

    invoke-direct {v1, p0, p2, p1}, Lcom/uhf/setting/LockTagFragment$2;-><init>(Lcom/uhf/setting/LockTagFragment;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 156
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0f0073

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 177
    :sswitch_0
    invoke-direct {p0}, Lcom/uhf/setting/LockTagFragment;->startOrStopRFID()V

    goto :goto_0

    .line 180
    :sswitch_1
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 181
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    .line 183
    :cond_0
    invoke-direct {p0}, Lcom/uhf/setting/LockTagFragment;->clearData()V

    goto :goto_0

    .line 187
    :sswitch_2
    invoke-direct {p0}, Lcom/uhf/setting/LockTagFragment;->lockOrUnlockGB()V

    goto :goto_0

    .line 190
    :sswitch_3
    invoke-direct {p0}, Lcom/uhf/setting/LockTagFragment;->lock6b()V

    goto :goto_0

    .line 169
    :sswitch_4
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 170
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 172
    invoke-direct {p0, p1}, Lcom/uhf/setting/LockTagFragment;->lock(Z)V

    goto :goto_0

    .line 160
    :sswitch_5
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 161
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    .line 163
    invoke-direct {p0, p1}, Lcom/uhf/setting/LockTagFragment;->lock(Z)V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090005 -> :sswitch_5
        0x7f09000e -> :sswitch_4
        0x7f090072 -> :sswitch_3
        0x7f090073 -> :sswitch_2
        0x7f090081 -> :sswitch_1
        0x7f0900f8 -> :sswitch_0
    .end sparse-switch
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0027

    const/4 v0, 0x0

    .line 63
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const p1, 0x1090009

    const p2, 0x1090008

    if-nez p3, :cond_0

    .line 330
    new-instance p3, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/setting/LockTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p4

    .line 331
    invoke-virtual {p0}, Lcom/uhf/setting/LockTagFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    const v0, 0x7f03000a

    invoke-virtual {p5, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p5

    invoke-direct {p3, p4, p2, p5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 332
    invoke-virtual {p3, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 333
    iget-object p1, p0, Lcom/uhf/setting/LockTagFragment;->spLockActionGB:Landroid/widget/Spinner;

    invoke-virtual {p1, p3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    goto :goto_0

    :cond_0
    const/4 p4, 0x1

    if-ne p3, p4, :cond_1

    .line 335
    new-instance p3, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/setting/LockTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p4

    .line 336
    invoke-virtual {p0}, Lcom/uhf/setting/LockTagFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    const v0, 0x7f03000c

    invoke-virtual {p5, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p5

    invoke-direct {p3, p4, p2, p5}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 337
    invoke-virtual {p3, p1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 338
    iget-object p1, p0, Lcom/uhf/setting/LockTagFragment;->spLockActionGB:Landroid/widget/Spinner;

    invoke-virtual {p1, p3}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)V
    .locals 0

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

    .line 68
    invoke-super {p0, p1, p2}, Lcom/uhf/event/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 69
    invoke-direct {p0, p1}, Lcom/uhf/setting/LockTagFragment;->initView(Landroid/view/View;)V

    return-void
.end method

.method public postInventoryRate(J)V
    .locals 0

    return-void
.end method

.method public postResult([Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    .line 286
    aget-object v0, p1, v0

    const/4 v1, 0x1

    .line 287
    aget-object p1, p1, v1

    .line 288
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

    .line 291
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 293
    iget-object v0, p0, Lcom/uhf/setting/LockTagFragment;->dataMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    invoke-direct {p0, p1, v1}, Lcom/uhf/setting/LockTagFragment;->updateUI(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method
