.class public Lcom/uhf/setting/TagFilterFragment;
.super Lcom/uhf/event/BaseFragment;
.source "TagFilterFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private cBSetFilterSave:Landroid/widget/CheckBox;

.field private etSetAds:Landroid/widget/EditText;

.field private etSetData:Landroid/widget/EditText;

.field private etSetLen:Landroid/widget/EditText;

.field private spSetFilterMb:Landroid/widget/Spinner;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/uhf/event/BaseFragment;-><init>()V

    return-void
.end method

.method private clearFilter()V
    .locals 8

    .line 102
    iget-object v0, p0, Lcom/uhf/setting/TagFilterFragment;->spSetFilterMb:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 104
    iget-object v1, p0, Lcom/uhf/setting/TagFilterFragment;->cBSetFilterSave:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v7

    .line 107
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v2

    sget-object v1, Lcom/uhf/uhfdemo/MyApp;->UHF:[B

    aget-byte v3, v1, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/uhf/setting/TagFilterFragment;->etSetData:Landroid/widget/EditText;

    .line 108
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {v2 .. v7}, Lcom/uhf/base/UHFManager;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f0f002d

    .line 110
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    .line 113
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    const/16 v1, 0x1e

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->powerSet(I)Z

    .line 114
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->frequencyModeSet(I)Z

    goto :goto_0

    :cond_0
    const v0, 0x7f0f002c

    .line 116
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    :goto_0
    return-void
.end method

.method private filter()V
    .locals 7

    .line 76
    invoke-direct {p0}, Lcom/uhf/setting/TagFilterFragment;->ifNotNull()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 77
    iget-object v0, p0, Lcom/uhf/setting/TagFilterFragment;->etSetAds:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 78
    iget-object v0, p0, Lcom/uhf/setting/TagFilterFragment;->etSetLen:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 79
    iget-object v0, p0, Lcom/uhf/setting/TagFilterFragment;->spSetFilterMb:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 81
    iget-object v1, p0, Lcom/uhf/setting/TagFilterFragment;->cBSetFilterSave:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v6

    .line 84
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    sget-object v2, Lcom/uhf/uhfdemo/MyApp;->UHF:[B

    aget-byte v2, v2, v0

    iget-object v0, p0, Lcom/uhf/setting/TagFilterFragment;->etSetData:Landroid/widget/EditText;

    .line 85
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {v1 .. v6}, Lcom/uhf/base/UHFManager;->filterSet(IIILjava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 89
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    const/16 v1, 0x19

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->powerSet(I)Z

    .line 90
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/uhf/base/UHFManager;->frequencyModeSet(I)Z

    const v0, 0x7f0f0049

    .line 91
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    :cond_0
    const v0, 0x7f0f0048

    .line 93
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    :cond_1
    const v0, 0x7f0f0036

    .line 96
    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(I)V

    :goto_0
    return-void
.end method

.method private ifNotNull()Z
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/uhf/setting/TagFilterFragment;->etSetAds:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/TagFilterFragment;->etSetLen:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/uhf/setting/TagFilterFragment;->etSetData:Landroid/widget/EditText;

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


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 62
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090002

    if-eq p1, v0, :cond_1

    const v0, 0x7f090007

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 64
    :cond_0
    invoke-direct {p0}, Lcom/uhf/setting/TagFilterFragment;->filter()V

    goto :goto_0

    .line 67
    :cond_1
    invoke-direct {p0}, Lcom/uhf/setting/TagFilterFragment;->clearFilter()V

    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c002a

    const/4 v0, 0x0

    .line 31
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 36
    invoke-super {p0, p1, p2}, Lcom/uhf/event/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f09013f

    .line 37
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/uhf/setting/TagFilterFragment;->spSetFilterMb:Landroid/widget/Spinner;

    const p2, 0x7f090020

    .line 39
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lcom/uhf/setting/TagFilterFragment;->etSetAds:Landroid/widget/EditText;

    const p2, 0x7f090018

    .line 40
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lcom/uhf/setting/TagFilterFragment;->etSetLen:Landroid/widget/EditText;

    const p2, 0x7f090015

    .line 41
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lcom/uhf/setting/TagFilterFragment;->etSetData:Landroid/widget/EditText;

    const p2, 0x7f090010

    .line 43
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/CheckBox;

    iput-object p2, p0, Lcom/uhf/setting/TagFilterFragment;->cBSetFilterSave:Landroid/widget/CheckBox;

    const p2, 0x7f090007

    .line 45
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090002

    .line 46
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    iget-object p1, p0, Lcom/uhf/setting/TagFilterFragment;->etSetAds:Landroid/widget/EditText;

    const-string p2, "32"

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 53
    iget-object p1, p0, Lcom/uhf/setting/TagFilterFragment;->etSetLen:Landroid/widget/EditText;

    const-string p2, "96"

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 56
    iget-object p1, p0, Lcom/uhf/setting/TagFilterFragment;->etSetData:Landroid/widget/EditText;

    const-string p2, "1234567890ABCDEF12345678"

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
