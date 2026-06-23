.class public Lcom/uhf/uhfdemo/RightFragment;
.super Lcom/uhf/event/BaseFragment;
.source "RightFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Lcom/uhf/event/OnKeyListener;


# instance fields
.field private fragment:Ljava/lang/Object;

.field private helpFragment:Lcom/uhf/setting/AboutHelpFragment;

.field private kTFragment:Lcom/uhf/setting/KillTagFragment;

.field private lTFragment:Lcom/uhf/setting/LockTagFragment;

.field private manager:Landroidx/fragment/app/FragmentManager;

.field private pSetFragment:Lcom/uhf/setting/PoweFrequencyFragment;

.field private testFragment:Lcom/uhf/setting/TestFragment;

.field private wTFragment:Lcom/uhf/setting/ReadOrWriteTagFragment;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lcom/uhf/event/BaseFragment;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lcom/uhf/uhfdemo/RightFragment;->fragment:Ljava/lang/Object;

    return-void
.end method

.method private setCurrentPage(I)V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/uhf/uhfdemo/RightFragment;->manager:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    if-eqz p1, :cond_a

    const/4 v1, 0x1

    if-eq p1, v1, :cond_8

    const/4 v1, 0x2

    if-eq p1, v1, :cond_6

    const/4 v1, 0x3

    if-eq p1, v1, :cond_4

    const/4 v1, 0x4

    if-eq p1, v1, :cond_2

    const/4 v1, 0x5

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->testFragment:Lcom/uhf/setting/TestFragment;

    if-nez p1, :cond_1

    .line 109
    new-instance p1, Lcom/uhf/setting/TestFragment;

    invoke-direct {p1}, Lcom/uhf/setting/TestFragment;-><init>()V

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->testFragment:Lcom/uhf/setting/TestFragment;

    .line 111
    :cond_1
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->testFragment:Lcom/uhf/setting/TestFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->fragment:Ljava/lang/Object;

    goto :goto_0

    .line 102
    :cond_2
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->helpFragment:Lcom/uhf/setting/AboutHelpFragment;

    if-nez p1, :cond_3

    .line 103
    new-instance p1, Lcom/uhf/setting/AboutHelpFragment;

    invoke-direct {p1}, Lcom/uhf/setting/AboutHelpFragment;-><init>()V

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->helpFragment:Lcom/uhf/setting/AboutHelpFragment;

    .line 105
    :cond_3
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->helpFragment:Lcom/uhf/setting/AboutHelpFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->fragment:Ljava/lang/Object;

    goto :goto_0

    .line 96
    :cond_4
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->kTFragment:Lcom/uhf/setting/KillTagFragment;

    if-nez p1, :cond_5

    .line 97
    new-instance p1, Lcom/uhf/setting/KillTagFragment;

    invoke-direct {p1}, Lcom/uhf/setting/KillTagFragment;-><init>()V

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->kTFragment:Lcom/uhf/setting/KillTagFragment;

    .line 99
    :cond_5
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->kTFragment:Lcom/uhf/setting/KillTagFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->fragment:Ljava/lang/Object;

    goto :goto_0

    .line 90
    :cond_6
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->lTFragment:Lcom/uhf/setting/LockTagFragment;

    if-nez p1, :cond_7

    .line 91
    new-instance p1, Lcom/uhf/setting/LockTagFragment;

    invoke-direct {p1}, Lcom/uhf/setting/LockTagFragment;-><init>()V

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->lTFragment:Lcom/uhf/setting/LockTagFragment;

    .line 93
    :cond_7
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->lTFragment:Lcom/uhf/setting/LockTagFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->fragment:Ljava/lang/Object;

    goto :goto_0

    .line 84
    :cond_8
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->wTFragment:Lcom/uhf/setting/ReadOrWriteTagFragment;

    if-nez p1, :cond_9

    .line 85
    new-instance p1, Lcom/uhf/setting/ReadOrWriteTagFragment;

    invoke-direct {p1}, Lcom/uhf/setting/ReadOrWriteTagFragment;-><init>()V

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->wTFragment:Lcom/uhf/setting/ReadOrWriteTagFragment;

    .line 87
    :cond_9
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->wTFragment:Lcom/uhf/setting/ReadOrWriteTagFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->fragment:Ljava/lang/Object;

    goto :goto_0

    .line 78
    :cond_a
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->pSetFragment:Lcom/uhf/setting/PoweFrequencyFragment;

    if-nez p1, :cond_b

    .line 79
    new-instance p1, Lcom/uhf/setting/PoweFrequencyFragment;

    invoke-direct {p1}, Lcom/uhf/setting/PoweFrequencyFragment;-><init>()V

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->pSetFragment:Lcom/uhf/setting/PoweFrequencyFragment;

    .line 81
    :cond_b
    iget-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->pSetFragment:Lcom/uhf/setting/PoweFrequencyFragment;

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->fragment:Ljava/lang/Object;

    :goto_0
    const p1, 0x7f090124

    .line 114
    iget-object v1, p0, Lcom/uhf/uhfdemo/RightFragment;->fragment:Ljava/lang/Object;

    check-cast v1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v0, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 115
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0028

    const/4 v0, 0x0

    .line 50
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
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

    .line 121
    invoke-static {}, Lcom/uhf/event/GetRFIDThread;->getInstance()Lcom/uhf/event/GetRFIDThread;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/event/GetRFIDThread;->getLockPostTag()Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, 0x7f0f0073

    .line 122
    invoke-static {p1}, Lcom/uhf/util/MUtil;->show(I)V

    goto :goto_0

    .line 124
    :cond_0
    invoke-direct {p0, p3}, Lcom/uhf/uhfdemo/RightFragment;->setCurrentPage(I)V

    :goto_0
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)V
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/uhf/uhfdemo/RightFragment;->fragment:Ljava/lang/Object;

    instance-of v1, v0, Lcom/uhf/event/OnKeyListener;

    if-eqz v1, :cond_0

    .line 139
    check-cast v0, Lcom/uhf/event/OnKeyListener;

    invoke-interface {v0, p1, p2}, Lcom/uhf/event/OnKeyListener;->onKeyUp(ILandroid/view/KeyEvent;)V

    :cond_0
    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)V
    .locals 2

    .line 131
    iget-object v0, p0, Lcom/uhf/uhfdemo/RightFragment;->fragment:Ljava/lang/Object;

    instance-of v1, v0, Lcom/uhf/event/OnKeyDownListener;

    if-eqz v1, :cond_0

    .line 132
    check-cast v0, Lcom/uhf/event/OnKeyDownListener;

    invoke-interface {v0, p1, p2}, Lcom/uhf/event/OnKeyDownListener;->onKeyDown(ILandroid/view/KeyEvent;)V

    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 55
    invoke-super {p0, p1, p2}, Lcom/uhf/event/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f09012c

    .line 56
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 57
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object p2

    invoke-virtual {p2}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/uhf/base/UHFManager;->ifJ06()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 58
    invoke-virtual {p1}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v0, 0x50

    .line 59
    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 60
    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    :cond_0
    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 63
    invoke-virtual {p1}, Landroid/widget/ListView;->requestFocusFromTouch()Z

    const/4 p2, 0x0

    .line 66
    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setSelection(I)V

    .line 68
    invoke-virtual {p0}, Lcom/uhf/uhfdemo/RightFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    iput-object p1, p0, Lcom/uhf/uhfdemo/RightFragment;->manager:Landroidx/fragment/app/FragmentManager;

    .line 69
    invoke-direct {p0, p2}, Lcom/uhf/uhfdemo/RightFragment;->setCurrentPage(I)V

    return-void
.end method
