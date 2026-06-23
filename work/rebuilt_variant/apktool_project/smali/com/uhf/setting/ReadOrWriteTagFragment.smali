.class public Lcom/uhf/setting/ReadOrWriteTagFragment;
.super Lcom/uhf/event/BaseFragment;
.source "ReadOrWriteTagFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/uhf/event/BackResult;
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field private BtRead:Landroid/widget/Button;

.field private CBFilterWr:Landroid/widget/CheckBox;

.field private CBFilterWrGB:Landroid/widget/CheckBox;

.field private EtAddressGB:Landroid/widget/EditText;

.field private EtAdsTagWr:Landroid/widget/EditText;

.field private EtDataGB:Landroid/widget/EditText;

.field private EtDataTagWr:Landroid/widget/EditText;

.field private EtFilterAdsTagWr:Landroid/widget/EditText;

.field private EtFilterDataTagWr:Landroid/widget/EditText;

.field private EtFilterlenTagWr:Landroid/widget/EditText;

.field private EtLenGB:Landroid/widget/EditText;

.field private EtLenTagWr:Landroid/widget/EditText;

.field private EtPassWordGB:Landroid/widget/EditText;

.field private EtPwdTagWr:Landroid/widget/EditText;

.field private EtSelectData:Landroid/widget/EditText;

.field private Et_Set_len_6B:Landroid/widget/EditText;

.field private Et_set_ads_6B:Landroid/widget/EditText;

.field private bottoms:Landroid/view/View;

.field private bt_read_6b:Landroid/widget/Button;

.field private bt_write_6b:Landroid/widget/Button;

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

.field private et_match_tid:Landroid/widget/EditText;

.field private et_read_data_6b:Landroid/widget/EditText;

.field private et_write_data_6b:Landroid/widget/EditText;

.field private et_write_match_tid_6b:Landroid/widget/EditText;

.field private et_write_start_6b:Landroid/widget/EditText;

.field private gbReadWrite:Landroid/view/View;

.field private layout_6b:Landroid/view/View;

.field private mListAdapter:Lcom/uhf/util/LockDataAdapter;

.field private mListView:Lcom/uhf/util/MyListView;

.field private openLED:Landroid/widget/Button;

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

.field private spFilterMbWr:Landroid/widget/Spinner;

.field private spGBArea:Landroid/widget/Spinner;

.field private spMbWr:Landroid/widget/Spinner;

.field private spinner_6b:Landroid/widget/Spinner;

.field private spirw:[Ljava/lang/String;

.field threadAlive:Ljava/lang/Boolean;

.field private tops:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 52
    invoke-direct {p0}, Lcom/uhf/event/BaseFragment;-><init>()V

    const-string v0, "RFU"

    const-string v1, "EPC"

    const-string v2, "TID"

    const-string v3, "USR"

    .line 58
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spirw:[Ljava/lang/String;

    const/4 v0, 0x1

    .line 59
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->threadAlive:Ljava/lang/Boolean;

    .line 474
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->dataMap:Ljava/util/Map;

    .line 496
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->realDataMap:Ljava/util/Map;

    .line 499
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->realKeyList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/uhf/setting/ReadOrWriteTagFragment;)Ljava/util/List;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->realKeyList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lcom/uhf/setting/ReadOrWriteTagFragment;)Lcom/uhf/util/LockDataAdapter;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->mListAdapter:Lcom/uhf/util/LockDataAdapter;

    return-object p0
.end method

.method private clearData()V
    .locals 1

    .line 468
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 469
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->realDataMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 470
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 471
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->mListAdapter:Lcom/uhf/util/LockDataAdapter;

    invoke-virtual {v0}, Lcom/uhf/util/LockDataAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private ifNotNull()Z
    .locals 1

    .line 435
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterAdsTagWr:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterlenTagWr:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterDataTagWr:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtAdsTagWr:Landroid/widget/EditText;

    .line 436
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtLenTagWr:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtDataTagWr:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtPwdTagWr:Landroid/widget/EditText;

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

    .line 439
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtSelectData:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtAddressGB:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtLenGB:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtPassWordGB:Landroid/widget/EditText;

    .line 440
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtDataGB:Landroid/widget/EditText;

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
    .locals 9

    const v0, 0x7f090180

    .line 82
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->tops:Landroid/view/View;

    const v0, 0x7f09017f

    .line 83
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bottoms:Landroid/view/View;

    .line 86
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->tops:Landroid/view/View;

    const v1, 0x7f09013f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spFilterMbWr:Landroid/widget/Spinner;

    .line 87
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->tops:Landroid/view/View;

    const v2, 0x7f090020

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterAdsTagWr:Landroid/widget/EditText;

    .line 88
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->tops:Landroid/view/View;

    const v3, 0x7f090018

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterlenTagWr:Landroid/widget/EditText;

    .line 89
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->tops:Landroid/view/View;

    const v4, 0x7f090015

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterDataTagWr:Landroid/widget/EditText;

    .line 91
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spFilterMbWr:Landroid/widget/Spinner;

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/widget/Spinner;->setSelection(I)V

    const v0, 0x7f09000f

    .line 92
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->CBFilterWr:Landroid/widget/CheckBox;

    .line 96
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterAdsTagWr:Landroid/widget/EditText;

    const-string v6, "32"

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterlenTagWr:Landroid/widget/EditText;

    const-string v6, "96"

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 102
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterDataTagWr:Landroid/widget/EditText;

    const-string v6, "1234567890ABCDEF12345678"

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 107
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bottoms:Landroid/view/View;

    const v7, 0x7f090050

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 110
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 112
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bottoms:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spMbWr:Landroid/widget/Spinner;

    .line 113
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v7, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spirw:[Ljava/lang/String;

    const v8, 0x1090008

    invoke-direct {v0, v1, v8, v7}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v1, 0x1090009

    .line 115
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 116
    iget-object v1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spMbWr:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 120
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spMbWr:Landroid/widget/Spinner;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 122
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bottoms:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtAdsTagWr:Landroid/widget/EditText;

    .line 123
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bottoms:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtLenTagWr:Landroid/widget/EditText;

    .line 124
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bottoms:Landroid/view/View;

    const v1, 0x7f090014

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtPwdTagWr:Landroid/widget/EditText;

    .line 125
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bottoms:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtDataTagWr:Landroid/widget/EditText;

    const v0, 0x7f090008

    .line 127
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f090006

    .line 128
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtPwdTagWr:Landroid/widget/EditText;

    const-string v3, "00000000"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 135
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtAdsTagWr:Landroid/widget/EditText;

    const-string v3, "2"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 138
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtLenTagWr:Landroid/widget/EditText;

    const-string v3, "6"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 141
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtDataTagWr:Landroid/widget/EditText;

    invoke-virtual {v2, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f090071

    .line 144
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    iput-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->openLED:Landroid/widget/Button;

    .line 148
    invoke-virtual {v2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f0900f8

    .line 151
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    iput-object v3, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->BtRead:Landroid/widget/Button;

    .line 152
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f090081

    .line 153
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f09013d

    .line 154
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/uhf/util/MyListView;

    iput-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->mListView:Lcom/uhf/util/MyListView;

    .line 155
    new-instance v2, Lcom/uhf/util/LockDataAdapter;

    invoke-virtual {p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    iget-object v4, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->realKeyList:Ljava/util/List;

    invoke-direct {v2, v3, v4}, Lcom/uhf/util/LockDataAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->mListAdapter:Lcom/uhf/util/LockDataAdapter;

    .line 156
    iget-object v3, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->mListView:Lcom/uhf/util/MyListView;

    invoke-virtual {v3, v2}, Lcom/uhf/util/MyListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 157
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->mListView:Lcom/uhf/util/MyListView;

    invoke-virtual {v2, p0}, Lcom/uhf/util/MyListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 158
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->ifLockTagRead:Z

    const v3, 0x7f0900f9

    const/16 v4, 0x8

    if-nez v2, :cond_0

    .line 159
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 161
    :cond_0
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 163
    :goto_0
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/uhf/event/GetRFIDThread;->setBackResult(Lcom/uhf/event/BackResult;)V

    .line 164
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 165
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->realDataMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 166
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->realKeyList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    const v2, 0x7f0900d7

    .line 169
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    .line 170
    sget-object v2, Lcom/uhf/base/UHFModuleType;->GX_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v3

    if-ne v2, v3, :cond_1

    sget v2, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    .line 171
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 172
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->tops:Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 173
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bottoms:Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 174
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->CBFilterWr:Landroid/widget/CheckBox;

    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 175
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 176
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 177
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->openLED:Landroid/widget/Button;

    invoke-virtual {p1, v4}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    .line 179
    :cond_1
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 180
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->tops:Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 181
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bottoms:Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 182
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->CBFilterWr:Landroid/widget/CheckBox;

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 183
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 184
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 185
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->openLED:Landroid/widget/Button;

    invoke-virtual {p1, v5}, Landroid/widget/Button;->setVisibility(I)V

    .line 187
    :goto_1
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    const v0, 0x7f090021

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->Et_set_ads_6B:Landroid/widget/EditText;

    .line 188
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    const v0, 0x7f090019

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->Et_Set_len_6B:Landroid/widget/EditText;

    .line 189
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    const v0, 0x7f0900a1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_match_tid:Landroid/widget/EditText;

    .line 190
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    const v0, 0x7f0900a8

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_write_start_6b:Landroid/widget/EditText;

    .line 191
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    const v0, 0x7f0900a7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_write_match_tid_6b:Landroid/widget/EditText;

    .line 192
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    const v0, 0x7f0900a6

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_write_data_6b:Landroid/widget/EditText;

    .line 193
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    const v0, 0x7f0900a4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_read_data_6b:Landroid/widget/EditText;

    .line 194
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    const v0, 0x7f09013e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spinner_6b:Landroid/widget/Spinner;

    .line 195
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    const v0, 0x7f090074

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bt_read_6b:Landroid/widget/Button;

    .line 196
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->layout_6b:Landroid/view/View;

    const v0, 0x7f090076

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bt_write_6b:Landroid/widget/Button;

    .line 197
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bt_read_6b:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->bt_write_6b:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    invoke-direct {p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->initViewGB()V

    return-void
.end method

.method private initViewGB()V
    .locals 6

    .line 222
    sget v0, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 223
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    .line 224
    invoke-virtual {p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f03000d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    const v3, 0x1090008

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v1, 0x1090009

    .line 225
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 226
    iget-object v2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spFilterMbWr:Landroid/widget/Spinner;

    invoke-virtual {v2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 228
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    .line 229
    invoke-virtual {p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f030009

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v3, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 230
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 231
    iget-object v1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spMbWr:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 233
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spMbWr:Landroid/widget/Spinner;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_0
    return-void
.end method

.method private startOrStopRFID()V
    .locals 4

    const/4 v0, 0x0

    .line 452
    sput v0, Lcom/uhf/uhfdemo/MyApp;->currentInvtDataType:I

    .line 453
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_1

    .line 455
    sget-object v2, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v3

    if-ne v2, v3, :cond_0

    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->if5100Module:Z

    if-eqz v2, :cond_0

    .line 456
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v2

    invoke-virtual {v2}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/uhf/base/UHFManager;->slrInventoryModeSet(I)Z

    .line 458
    :cond_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->startInventoryTag()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    goto :goto_0

    .line 460
    :cond_1
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->stopInventory()Z

    .line 463
    :goto_0
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/uhf/event/GetRFIDThread;->setLockPostTag(Z)V

    .line 464
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->BtRead:Landroid/widget/Button;

    if-eqz v1, :cond_2

    const v1, 0x7f0f00af

    goto :goto_1

    :cond_2
    const v1, 0x7f0f007f

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    return-void
.end method

.method private updateUI(Ljava/lang/String;I)V
    .locals 2

    .line 501
    invoke-virtual {p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    new-instance v1, Lcom/uhf/setting/ReadOrWriteTagFragment$2;

    invoke-direct {v1, p0, p2, p1}, Lcom/uhf/setting/ReadOrWriteTagFragment$2;-><init>(Lcom/uhf/setting/ReadOrWriteTagFragment;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public convertHexToString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 540
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const/4 v1, 0x0

    .line 545
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_1

    add-int/lit8 v2, v1, 0x2

    .line 547
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x10

    .line 549
    invoke-static {v1, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    int-to-char v1, v1

    .line 551
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v1, v2

    goto :goto_0

    .line 554
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public convertStringToHexString(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 572
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    .line 573
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    .line 574
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 575
    aget-char v2, p1, v1

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 577
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 26

    move-object/from16 v0, p0

    .line 240
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f090071

    const v3, 0x7f0f0073

    const/4 v5, 0x1

    if-eq v1, v2, :cond_1f

    const v2, 0x7f090081

    if-eq v1, v2, :cond_1d

    const v2, 0x7f0900f8

    if-eq v1, v2, :cond_1c

    const v6, 0x7f0f00c6

    const v7, 0x7f0f0085

    const v8, 0x7f0f0036

    const v9, 0x7f0f00c4

    const v10, 0x7f0f0080

    packed-switch v1, :pswitch_data_0

    .line 353
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 354
    invoke-static {v3}, Lcom/uhf/util/MUtil;->show(I)V

    goto/16 :goto_e

    .line 356
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->ifNotNull()Z

    move-result v1

    if-nez v1, :cond_1

    .line 357
    invoke-static {v8}, Lcom/uhf/util/MUtil;->show(I)V

    return-void

    .line 362
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getId()I

    move-result v1

    const v3, 0x7f090008

    if-ne v1, v3, :cond_2

    move v1, v5

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 365
    :goto_0
    iget-object v3, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->CBFilterWr:Landroid/widget/CheckBox;

    invoke-virtual {v3}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v3

    .line 366
    iget-object v8, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spFilterMbWr:Landroid/widget/Spinner;

    invoke-virtual {v8}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v8

    add-int/lit8 v13, v8, 0x1

    .line 367
    iget-object v8, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtPwdTagWr:Landroid/widget/EditText;

    invoke-virtual {v8}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v15

    .line 368
    iget-object v8, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterAdsTagWr:Landroid/widget/EditText;

    invoke-virtual {v8}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v14

    .line 369
    iget-object v8, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterlenTagWr:Landroid/widget/EditText;

    invoke-virtual {v8}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 370
    iget-object v11, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtFilterDataTagWr:Landroid/widget/EditText;

    invoke-virtual {v11}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v16

    .line 371
    iget-object v11, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spMbWr:Landroid/widget/Spinner;

    invoke-virtual {v11}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v12

    .line 372
    iget-object v11, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtAdsTagWr:Landroid/widget/EditText;

    invoke-virtual {v11}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 373
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtLenTagWr:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 374
    iget-object v4, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtDataTagWr:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_6

    if-eqz v1, :cond_4

    .line 384
    sget v3, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    if-ne v3, v5, :cond_3

    .line 385
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v3

    invoke-virtual {v3}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v3

    move v5, v11

    move-object v11, v3

    move v3, v12

    move-object v12, v15

    move v15, v8

    move/from16 v17, v3

    move/from16 v18, v5

    move/from16 v19, v2

    move-object/from16 v20, v4

    invoke-virtual/range {v11 .. v20}, Lcom/uhf/base/UHFManager;->writeTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z

    move-result v4

    goto/16 :goto_1

    :cond_3
    move v5, v11

    move v3, v12

    .line 387
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v11

    invoke-virtual {v11}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v11

    move-object v12, v15

    move v15, v8

    move/from16 v17, v3

    move/from16 v18, v5

    move/from16 v19, v2

    move-object/from16 v20, v4

    invoke-virtual/range {v11 .. v20}, Lcom/uhf/base/UHFManager;->writeGBTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z

    move-result v4

    goto/16 :goto_1

    :cond_4
    move v4, v11

    move v3, v12

    .line 390
    sget v11, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    if-ne v11, v5, :cond_5

    .line 391
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v5

    invoke-virtual {v5}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v11

    move-object v12, v15

    move v15, v8

    move/from16 v17, v3

    move/from16 v18, v4

    move/from16 v19, v2

    invoke-virtual/range {v11 .. v19}, Lcom/uhf/base/UHFManager;->readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_2

    .line 393
    :cond_5
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v5

    invoke-virtual {v5}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v11

    move-object v12, v15

    move v15, v8

    move/from16 v17, v3

    move/from16 v18, v4

    move/from16 v19, v2

    invoke-virtual/range {v11 .. v19}, Lcom/uhf/base/UHFManager;->readGBTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_2

    :cond_6
    move v8, v11

    move v3, v12

    if-eqz v1, :cond_9

    .line 400
    sget v11, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    if-ne v11, v5, :cond_8

    if-ne v5, v3, :cond_7

    .line 402
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v3

    invoke-virtual {v3}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v3

    invoke-virtual {v3, v15, v8, v2, v4}, Lcom/uhf/base/UHFManager;->writeDataToEpc(Ljava/lang/String;IILjava/lang/String;)Z

    move-result v4

    goto :goto_1

    .line 404
    :cond_7
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v5

    invoke-virtual {v5}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v14

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-string v19, "0"

    move/from16 v20, v3

    move/from16 v21, v8

    move/from16 v22, v2

    move-object/from16 v23, v4

    invoke-virtual/range {v14 .. v23}, Lcom/uhf/base/UHFManager;->writeTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z

    move-result v4

    goto :goto_1

    .line 407
    :cond_8
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v5

    invoke-virtual {v5}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v14

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-string v19, "0"

    move/from16 v20, v3

    move/from16 v21, v8

    move/from16 v22, v2

    move-object/from16 v23, v4

    invoke-virtual/range {v14 .. v23}, Lcom/uhf/base/UHFManager;->writeGBTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z

    move-result v4

    :goto_1
    const/4 v2, 0x0

    goto :goto_3

    .line 409
    :cond_9
    sget v4, Lcom/uhf/uhfdemo/MyApp;->protocolType:I

    if-ne v4, v5, :cond_a

    .line 410
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v4

    invoke-virtual {v4}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v14

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-string v19, "0"

    move/from16 v20, v3

    move/from16 v21, v8

    move/from16 v22, v2

    invoke-virtual/range {v14 .. v22}, Lcom/uhf/base/UHFManager;->readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 412
    :cond_a
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v4

    invoke-virtual {v4}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v14

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-string v19, "0"

    move/from16 v20, v3

    move/from16 v21, v8

    move/from16 v22, v2

    invoke-virtual/range {v14 .. v22}, Lcom/uhf/base/UHFManager;->readGBTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    move-result-object v2

    :goto_2
    const/4 v4, 0x0

    .line 417
    :goto_3
    invoke-virtual {v0, v7}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v1, :cond_c

    if-eqz v4, :cond_b

    .line 418
    invoke-virtual {v0, v6}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_b
    invoke-virtual {v0, v9}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_c
    if-nez v2, :cond_d

    invoke-virtual {v0, v10}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_d
    move-object v1, v3

    .line 419
    :goto_4
    invoke-static {v1}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    .line 420
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 426
    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtDataTagWr:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_e

    .line 300
    :pswitch_0
    invoke-direct/range {p0 .. p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->ifNotNullGB()Z

    move-result v1

    if-nez v1, :cond_e

    .line 301
    invoke-static {v8}, Lcom/uhf/util/MUtil;->show(I)V

    return-void

    .line 304
    :cond_e
    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->CBFilterWrGB:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    .line 305
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtSelectData:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v15

    .line 306
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spGBArea:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v22

    .line 307
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtAddressGB:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v23

    .line 308
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtLenGB:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v24

    .line 309
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtPassWordGB:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v17

    .line 310
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtDataGB:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v25

    if-eqz v1, :cond_f

    .line 313
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v10

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v11, v17

    move/from16 v16, v22

    move/from16 v17, v23

    move/from16 v18, v24

    move-object/from16 v19, v25

    invoke-virtual/range {v10 .. v19}, Lcom/uhf/base/UHFManager;->writeGBTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z

    move-result v1

    goto :goto_5

    .line 315
    :cond_f
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v16

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-string v21, "0"

    invoke-virtual/range {v16 .. v25}, Lcom/uhf/base/UHFManager;->writeGBTag(Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/String;)Z

    move-result v1

    :goto_5
    if-nez v1, :cond_10

    .line 317
    invoke-virtual {v0, v9}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_10
    invoke-virtual {v0, v6}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 318
    :goto_6
    invoke-static {v1}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    goto/16 :goto_e

    .line 343
    :pswitch_1
    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_write_start_6b:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_13

    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_write_match_tid_6b:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_13

    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_write_data_6b:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_8

    .line 347
    :cond_11
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_write_start_6b:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iget-object v3, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_write_match_tid_6b:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_write_data_6b:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/uhf/base/UHFManager;->writeTag6B(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 348
    invoke-virtual {v0, v6}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    :cond_12
    invoke-virtual {v0, v9}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_7
    invoke-static {v1}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    goto/16 :goto_e

    .line 344
    :cond_13
    :goto_8
    invoke-virtual {v0, v9}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    return-void

    .line 276
    :pswitch_2
    invoke-direct/range {p0 .. p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->ifNotNullGB()Z

    move-result v1

    if-nez v1, :cond_14

    .line 277
    invoke-static {v8}, Lcom/uhf/util/MUtil;->show(I)V

    return-void

    .line 280
    :cond_14
    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->CBFilterWrGB:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    .line 281
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtSelectData:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v16

    .line 282
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spGBArea:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v23

    .line 283
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtAddressGB:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v24

    .line 284
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtLenGB:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v25

    .line 285
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtPassWordGB:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v18

    if-eqz v1, :cond_15

    .line 288
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v12, v18

    move/from16 v17, v23

    move/from16 v18, v24

    move/from16 v19, v25

    invoke-virtual/range {v11 .. v19}, Lcom/uhf/base/UHFManager;->readGBTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    move-result-object v1

    goto :goto_9

    .line 290
    :cond_15
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v17

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-string v22, "0"

    invoke-virtual/range {v17 .. v25}, Lcom/uhf/base/UHFManager;->readGBTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    move-result-object v1

    :goto_9
    if-nez v1, :cond_16

    .line 292
    invoke-virtual {v0, v10}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_a

    :cond_16
    invoke-virtual {v0, v7}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 293
    :goto_a
    invoke-static {v2}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    .line 294
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_22

    .line 295
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtDataGB:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_e

    .line 323
    :pswitch_3
    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->spinner_6b:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    .line 324
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->Et_set_ads_6B:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1b

    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->Et_Set_len_6B:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_17

    goto :goto_d

    .line 329
    :cond_17
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_match_tid:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_18

    .line 330
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_match_tid:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_b

    :cond_18
    const/4 v2, 0x0

    .line 332
    :goto_b
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v3

    invoke-virtual {v3}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v3

    if-nez v1, :cond_19

    const/4 v4, 0x0

    goto :goto_c

    :cond_19
    const/4 v4, 0x2

    :goto_c
    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->Et_set_ads_6B:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iget-object v5, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->Et_Set_len_6B:Landroid/widget/EditText;

    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v4, v1, v5, v2}, Lcom/uhf/base/UHFManager;->readTag6B(IIILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 333
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 334
    invoke-virtual {v0, v10}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    goto/16 :goto_e

    .line 336
    :cond_1a
    iget-object v2, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->et_read_data_6b:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 337
    invoke-virtual {v0, v7}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    goto/16 :goto_e

    .line 325
    :cond_1b
    :goto_d
    invoke-virtual {v0, v10}, Lcom/uhf/setting/ReadOrWriteTagFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    return-void

    .line 266
    :cond_1c
    invoke-direct/range {p0 .. p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->startOrStopRFID()V

    goto :goto_e

    .line 269
    :cond_1d
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 270
    invoke-static {v3}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_e

    .line 272
    :cond_1e
    invoke-direct/range {p0 .. p0}, Lcom/uhf/setting/ReadOrWriteTagFragment;->clearData()V

    goto :goto_e

    .line 242
    :cond_1f
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 243
    invoke-static {v3}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_e

    .line 245
    :cond_20
    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->openLED:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->getTag()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "true"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 246
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->threadAlive:Ljava/lang/Boolean;

    .line 247
    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->openLED:Landroid/widget/Button;

    const-string v2, "false"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 248
    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->openLED:Landroid/widget/Button;

    const v2, 0x7f0f0030

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(I)V

    .line 249
    invoke-static {}, Lcom/uhf/util/ThreadUtil;->getInstance()Lcom/uhf/util/ThreadUtil;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/util/ThreadUtil;->getExService()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lcom/uhf/setting/ReadOrWriteTagFragment$1;

    invoke-direct {v2, v0}, Lcom/uhf/setting/ReadOrWriteTagFragment$1;-><init>(Lcom/uhf/setting/ReadOrWriteTagFragment;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_e

    :cond_21
    const/4 v1, 0x0

    .line 259
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->threadAlive:Ljava/lang/Boolean;

    .line 260
    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->openLED:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 261
    iget-object v1, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->openLED:Landroid/widget/Button;

    const v2, 0x7f0f0079

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(I)V

    :cond_22
    :goto_e
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f090074
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c002c

    const/4 v0, 0x0

    .line 70
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onHiddenChanged(Z)V
    .locals 0

    .line 583
    invoke-super {p0, p1}, Lcom/uhf/event/BaseFragment;->onHiddenChanged(Z)V

    if-nez p1, :cond_0

    .line 585
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/uhf/event/GetRFIDThread;->setBackResult(Lcom/uhf/event/BackResult;)V

    :cond_0
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 445
    iget-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->mListView:Lcom/uhf/util/MyListView;

    invoke-virtual {p1, p3}, Lcom/uhf/util/MyListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 446
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Data = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 447
    iget-object p2, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->EtDataTagWr:Landroid/widget/EditText;

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)V
    .locals 0

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 75
    invoke-super {p0, p1, p2}, Lcom/uhf/event/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 76
    invoke-direct {p0, p1}, Lcom/uhf/setting/ReadOrWriteTagFragment;->initView(Landroid/view/View;)V

    return-void
.end method

.method public postInventoryRate(J)V
    .locals 0

    return-void
.end method

.method public postResult([Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    .line 478
    aget-object v0, p1, v0

    const/4 v1, 0x1

    .line 479
    aget-object p1, p1, v1

    .line 480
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

    .line 483
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->dataMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    .line 485
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment;->dataMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 486
    invoke-direct {p0, p1, v1}, Lcom/uhf/setting/ReadOrWriteTagFragment;->updateUI(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method public setListViewHeightBasedOnChildren(Landroid/widget/ListView;)V
    .locals 5

    .line 519
    invoke-virtual {p1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    .line 524
    :goto_0
    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v4

    if-ge v2, v4, :cond_1

    const/4 v4, 0x0

    .line 525
    invoke-interface {v0, v2, v4, p1}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    .line 526
    invoke-virtual {v4, v1, v1}, Landroid/view/View;->measure(II)V

    .line 527
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 529
    :cond_1
    invoke-virtual {p1}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 530
    invoke-virtual {p1}, Landroid/widget/ListView;->getDividerHeight()I

    move-result v2

    .line 531
    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    mul-int/2addr v2, v0

    add-int/2addr v3, v2

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 532
    iget v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/lit8 v0, v0, 0x5

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 534
    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
