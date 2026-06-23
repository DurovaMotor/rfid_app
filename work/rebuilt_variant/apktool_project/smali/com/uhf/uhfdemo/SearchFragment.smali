.class public Lcom/uhf/uhfdemo/SearchFragment;
.super Lcom/uhf/event/BaseFragment;
.source "SearchFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/uhf/event/BackResult;
.implements Lcom/uhf/event/OnLowPower;


# instance fields
.field private Bt_Clear:Landroid/widget/Button;

.field private Bt_SetFilter:Landroid/widget/Button;

.field private TAG:Ljava/lang/String;

.field private cBSetFilterSave:Landroid/widget/CheckBox;

.field private content:Ljava/lang/String;

.field private currentMinute:J

.field private currentTag:Landroid/widget/TextView;

.field private etSetAds:Landroid/widget/EditText;

.field private etSetData:Landroid/widget/EditText;

.field private etSetLen:Landroid/widget/EditText;

.field private maxValue:S

.field private minValue:S

.field private oldMinute:J

.field private searchFilterTag:Landroid/widget/Button;

.field private showRssi:Landroid/widget/TextView;

.field private singnalStrength:Landroid/widget/ProgressBar;

.field slrMoudle:I

.field private spSetFilterMb:Landroid/widget/Spinner;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Lcom/uhf/event/BaseFragment;-><init>()V

    const/4 v0, -0x1

    .line 181
    iput v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->slrMoudle:I

    const/16 v0, -0x1d

    .line 218
    iput-short v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->maxValue:S

    const/16 v0, -0x46

    iput-short v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->minValue:S

    return-void
.end method

.method static synthetic access$000(Lcom/uhf/uhfdemo/SearchFragment;)Landroid/widget/TextView;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/SearchFragment;->currentTag:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/uhf/uhfdemo/SearchFragment;)Landroid/widget/ProgressBar;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/SearchFragment;->singnalStrength:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$200(Lcom/uhf/uhfdemo/SearchFragment;)Landroid/widget/TextView;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/SearchFragment;->showRssi:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/uhf/uhfdemo/SearchFragment;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/uhf/uhfdemo/SearchFragment;->playSound(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/uhf/uhfdemo/SearchFragment;)Ljava/lang/String;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/uhf/uhfdemo/SearchFragment;->TAG:Ljava/lang/String;

    return-object p0
.end method

.method private clearFilter()V
    .locals 8

    .line 160
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->spSetFilterMb:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 162
    iget-object v1, p0, Lcom/uhf/uhfdemo/SearchFragment;->cBSetFilterSave:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v7

    .line 164
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    sget-object v1, Lcom/uhf/uhfdemo/MyApp;->UHF:[B

    aget-byte v3, v1, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetData:Landroid/widget/EditText;

    .line 165
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {v2 .. v7}, Lcom/uhf/base/UHFManager;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f0f002d

    .line 167
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    .line 170
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    const/16 v1, 0x1e

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->powerSet(I)Z

    .line 171
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->frequencyModeSet(I)Z

    goto :goto_0

    :cond_0
    const v0, 0x7f0f002c

    .line 173
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    :goto_0
    return-void
.end method

.method private convertRssiToPrgress(Ljava/lang/String;)[I
    .locals 7

    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 256
    sget-object v2, Lcom/uhf/base/UHFModuleType;->UM_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v3, :cond_3

    .line 284
    invoke-virtual {p1, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v6, 0x4

    .line 285
    invoke-virtual {p1, v0, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    add-int/lit16 v2, v2, -0x100

    add-int/2addr v2, v5

    mul-int/lit16 v2, v2, 0x100

    add-int/lit16 p1, p1, -0x100

    add-int/2addr v2, p1

    .line 286
    div-int/lit8 v2, v2, 0xa

    .line 288
    iget-short p1, p0, Lcom/uhf/uhfdemo/SearchFragment;->maxValue:S

    if-lt v2, p1, :cond_0

    goto :goto_0

    .line 290
    :cond_0
    iget-short p1, p0, Lcom/uhf/uhfdemo/SearchFragment;->minValue:S

    if-gt v2, p1, :cond_1

    goto :goto_0

    :cond_1
    move p1, v2

    .line 293
    :goto_0
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifUM510:Z

    if-eqz v0, :cond_2

    .line 294
    iget-short v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->minValue:S

    add-int/lit8 v0, v0, -0xb

    goto :goto_1

    .line 296
    :cond_2
    iget-short v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->minValue:S

    sub-int/2addr v0, v5

    :goto_1
    sub-int/2addr p1, v0

    aput p1, v1, v4

    aput v2, v1, v5

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "rssi = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "tag"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 300
    :cond_3
    sget-object v0, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v2

    if-ne v0, v2, :cond_4

    .line 301
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    add-int/lit8 v0, p1, 0x46

    .line 302
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    aput v0, v1, v4

    aput p1, v1, v5

    :cond_4
    :goto_2
    return-object v1
.end method

.method private filter()V
    .locals 7

    .line 132
    invoke-direct {p0}, Lcom/uhf/uhfdemo/SearchFragment;->ifNotNull()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 133
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetAds:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 134
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetLen:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 135
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->spSetFilterMb:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 137
    iget-object v1, p0, Lcom/uhf/uhfdemo/SearchFragment;->cBSetFilterSave:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v6

    .line 139
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    sget-object v2, Lcom/uhf/uhfdemo/MyApp;->UHF:[B

    aget-byte v2, v2, v0

    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetData:Landroid/widget/EditText;

    .line 140
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {v1 .. v6}, Lcom/uhf/base/UHFManager;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 144
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->sessionModeSet(I)Z

    .line 145
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    const/16 v2, 0x19

    invoke-virtual {v0, v2}, Lcom/uhf/base/UHFManager;->powerSet(I)Z

    .line 148
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    const/4 v2, 0x4

    new-array v3, v2, [I

    fill-array-data v3, :array_0

    invoke-virtual {v0, v1, v2, v3, v1}, Lcom/uhf/base/UHFManager;->frequenceRange_Set(II[II)I

    const v0, 0x7f0f0049

    .line 149
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    :cond_0
    const v0, 0x7f0f0048

    .line 151
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    :cond_1
    const v0, 0x7f0f0036

    .line 154
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0xdf732
        0xdf926
        0xdfb1a
        0xdfd0e
    .end array-data
.end method

.method private ifNotNull()Z
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetAds:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetLen:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetData:Landroid/widget/EditText;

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

.method private playSound(I)V
    .locals 4

    .line 320
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifOpenSound:Z

    if-eqz v0, :cond_3

    const/16 v0, 0x1e

    if-le p1, v0, :cond_0

    .line 322
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->playSound()V

    .line 323
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->oldMinute:J

    goto :goto_0

    :cond_0
    const/16 v0, 0x14

    if-le p1, v0, :cond_1

    .line 325
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->currentMinute:J

    .line 326
    iget-wide v2, p0, Lcom/uhf/uhfdemo/SearchFragment;->oldMinute:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x12c

    cmp-long p1, v0, v2

    if-lez p1, :cond_3

    .line 327
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->playSound()V

    .line 328
    iget-wide v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->currentMinute:J

    iput-wide v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->oldMinute:J

    goto :goto_0

    :cond_1
    const/16 v0, 0xa

    if-le p1, v0, :cond_2

    .line 331
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->currentMinute:J

    .line 332
    iget-wide v2, p0, Lcom/uhf/uhfdemo/SearchFragment;->oldMinute:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x258

    cmp-long p1, v0, v2

    if-lez p1, :cond_3

    .line 333
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->playSound()V

    .line 334
    iget-wide v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->currentMinute:J

    iput-wide v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->oldMinute:J

    goto :goto_0

    :cond_2
    if-lez p1, :cond_3

    .line 337
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->currentMinute:J

    .line 338
    iget-wide v2, p0, Lcom/uhf/uhfdemo/SearchFragment;->oldMinute:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x384

    cmp-long p1, v0, v2

    if-lez p1, :cond_3

    .line 339
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/uhfdemo/MyApp;->playSound()V

    .line 340
    iget-wide v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->currentMinute:J

    iput-wide v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->oldMinute:J

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public chargeChange(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 349
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 350
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SearchFragment;->startOrStopRFID()V

    .line 351
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SearchFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    new-instance v0, Lcom/uhf/uhfdemo/SearchFragment$3;

    invoke-direct {v0, p0}, Lcom/uhf/uhfdemo/SearchFragment$3;-><init>(Lcom/uhf/uhfdemo/SearchFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public initView(Landroid/view/View;)V
    .locals 2

    const v0, 0x7f09013f

    .line 63
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->spSetFilterMb:Landroid/widget/Spinner;

    const v0, 0x7f090020

    .line 64
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetAds:Landroid/widget/EditText;

    const v0, 0x7f090018

    .line 65
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetLen:Landroid/widget/EditText;

    const v0, 0x7f090015

    .line 66
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetData:Landroid/widget/EditText;

    const v0, 0x7f090010

    .line 67
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->cBSetFilterSave:Landroid/widget/CheckBox;

    .line 68
    sget-object v0, Lcom/uhf/base/UHFModuleType;->SLR_MODULE:Lcom/uhf/base/UHFModuleType;

    invoke-static {}, Lcom/uhf/base/UHFManager;->getType()Lcom/uhf/base/UHFModuleType;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 69
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->cBSetFilterSave:Landroid/widget/CheckBox;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    :cond_0
    const v0, 0x7f090007

    .line 72
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->Bt_SetFilter:Landroid/widget/Button;

    const v0, 0x7f090002

    .line 73
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->Bt_Clear:Landroid/widget/Button;

    .line 74
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->Bt_SetFilter:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 75
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->Bt_Clear:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetAds:Landroid/widget/EditText;

    const-string v1, "32"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 81
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetLen:Landroid/widget/EditText;

    const-string v1, "96"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 84
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->etSetData:Landroid/widget/EditText;

    const-string v1, "1234567890ABCDEF12345678"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090088

    .line 86
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->currentTag:Landroid/widget/TextView;

    const v0, 0x7f09012a

    .line 87
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->showRssi:Landroid/widget/TextView;

    const v0, 0x7f09012d

    .line 88
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->singnalStrength:Landroid/widget/ProgressBar;

    const v0, 0x7f090106

    .line 89
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/uhf/uhfdemo/SearchFragment;->searchFilterTag:Landroid/widget/Button;

    .line 90
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0f0032

    .line 92
    invoke-virtual {p0, p1}, Lcom/uhf/uhfdemo/SearchFragment;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/uhf/uhfdemo/SearchFragment;->content:Ljava/lang/String;

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 116
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090002

    if-eq p1, v0, :cond_2

    const v0, 0x7f090007

    if-eq p1, v0, :cond_1

    const v0, 0x7f090106

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SearchFragment;->startOrStopRFID()V

    goto :goto_0

    .line 118
    :cond_1
    invoke-direct {p0}, Lcom/uhf/uhfdemo/SearchFragment;->filter()V

    goto :goto_0

    .line 121
    :cond_2
    invoke-direct {p0}, Lcom/uhf/uhfdemo/SearchFragment;->clearFilter()V

    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0029

    const/4 v0, 0x0

    .line 51
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string p2, "SearchFragment"

    .line 52
    iput-object p2, p0, Lcom/uhf/uhfdemo/SearchFragment;->TAG:Ljava/lang/String;

    return-object p1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)V
    .locals 1

    const-string p2, "idata"

    const-string v0, "onKeyDown"

    .line 209
    invoke-static {p2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p2, 0x8a

    if-eq p1, p2, :cond_0

    const/16 p2, 0x86

    if-eq p1, p2, :cond_0

    const/16 p2, 0xbf

    if-eq p1, p2, :cond_0

    const/16 p2, 0xb7

    if-ne p1, p2, :cond_1

    .line 212
    :cond_0
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SearchFragment;->startOrStopRFID()V

    :cond_1
    return-void
.end method

.method public onPause()V
    .locals 2

    .line 106
    invoke-super {p0}, Lcom/uhf/event/BaseFragment;->onPause()V

    .line 107
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/uhf/event/GetRFIDThread;->setSearchTag(Z)V

    .line 109
    iget v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->slrMoudle:I

    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->slrInventoryModelGet()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 110
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    iget v1, p0, Lcom/uhf/uhfdemo/SearchFragment;->slrMoudle:I

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->slrInventoryModeSet(I)Z

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 3

    .line 97
    invoke-super {p0}, Lcom/uhf/event/BaseFragment;->onResume()V

    .line 98
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/uhf/event/GetRFIDThread;->setBackResult(Lcom/uhf/event/BackResult;)V

    .line 99
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/uhf/event/GetRFIDThread;->setSearchTag(Z)V

    .line 100
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->slrInventoryModelGet()I

    move-result v0

    iput v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->slrMoudle:I

    .line 101
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startOrStopRFID: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/uhf/uhfdemo/SearchFragment;->slrMoudle:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 58
    invoke-super {p0, p1, p2}, Lcom/uhf/event/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 59
    invoke-virtual {p0, p1}, Lcom/uhf/uhfdemo/SearchFragment;->initView(Landroid/view/View;)V

    return-void
.end method

.method public postInventoryRate(J)V
    .locals 0

    return-void
.end method

.method public postResult([Ljava/lang/String;)V
    .locals 6

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 223
    aget-object v0, p1, v0

    const/4 v1, 0x2

    .line 224
    aget-object v2, p1, v1

    invoke-direct {p0, v2}, Lcom/uhf/uhfdemo/SearchFragment;->convertRssiToPrgress(Ljava/lang/String;)[I

    move-result-object v2

    .line 225
    iget-object v3, p0, Lcom/uhf/uhfdemo/SearchFragment;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "postResult: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, p1, v1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/uhf/uhfdemo/SearchFragment;->content:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 227
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SearchFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    new-instance v1, Lcom/uhf/uhfdemo/SearchFragment$1;

    invoke-direct {v1, p0, p1, v2}, Lcom/uhf/uhfdemo/SearchFragment$1;-><init>(Lcom/uhf/uhfdemo/SearchFragment;Ljava/lang/String;[I)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 240
    :cond_0
    iget-object p1, p0, Lcom/uhf/uhfdemo/SearchFragment;->singnalStrength:Landroid/widget/ProgressBar;

    invoke-virtual {p1}, Landroid/widget/ProgressBar;->getProgress()I

    move-result p1

    if-eqz p1, :cond_1

    .line 243
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/SearchFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    new-instance v0, Lcom/uhf/uhfdemo/SearchFragment$2;

    invoke-direct {v0, p0}, Lcom/uhf/uhfdemo/SearchFragment$2;-><init>(Lcom/uhf/uhfdemo/SearchFragment;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public startOrStopRFID()V
    .locals 3

    .line 185
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/event/GetRFIDThread;->isIfPostMsg()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 186
    sget-boolean v2, Lcom/uhf/uhfdemo/MyApp;->isLowPower:Z

    if-eqz v2, :cond_0

    const v0, 0x7f0f0071

    .line 187
    invoke-virtual {p0, v0}, Lcom/uhf/uhfdemo/SearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 191
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/uhf/base/UHFManager;->slrInventoryModeSet(I)Z

    .line 192
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->startInventoryTag()Z

    .line 193
    iget-object v1, p0, Lcom/uhf/uhfdemo/SearchFragment;->Bt_SetFilter:Landroid/widget/Button;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 194
    iget-object v1, p0, Lcom/uhf/uhfdemo/SearchFragment;->Bt_Clear:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 196
    :cond_1
    iget-object v2, p0, Lcom/uhf/uhfdemo/SearchFragment;->Bt_SetFilter:Landroid/widget/Button;

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 197
    iget-object v2, p0, Lcom/uhf/uhfdemo/SearchFragment;->Bt_Clear:Landroid/widget/Button;

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 198
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/base/UHFManager;->stopInventory()Z

    .line 201
    :goto_0
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/uhf/event/GetRFIDThread;->setIfPostMsg(Z)V

    .line 202
    iget-object v1, p0, Lcom/uhf/uhfdemo/SearchFragment;->searchFilterTag:Landroid/widget/Button;

    if-eqz v0, :cond_2

    const v0, 0x7f0f00af

    goto :goto_1

    :cond_2
    const v0, 0x7f0f0084

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(I)V

    return-void
.end method
