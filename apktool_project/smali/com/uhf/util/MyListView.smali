.class public Lcom/uhf/util/MyListView;
.super Landroid/widget/ListView;
.source "MyListView.java"


# instance fields
.field down:F

.field y:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 82
    iput p1, p0, Lcom/uhf/util/MyListView;->down:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 82
    iput p1, p0, Lcom/uhf/util/MyListView;->down:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 82
    iput p1, p0, Lcom/uhf/util/MyListView;->down:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x0

    .line 82
    iput p1, p0, Lcom/uhf/util/MyListView;->down:F

    return-void
.end method

.method private measureHight(II)I
    .locals 2

    .line 36
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    .line 37
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x1f4

    const/high16 v1, -0x80000000

    if-ne p1, v1, :cond_1

    .line 46
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    goto :goto_0

    :cond_1
    move p2, v0

    :goto_0
    return p2
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 88
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_1

    .line 95
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/uhf/util/MyListView;->y:F

    .line 96
    invoke-virtual {p0}, Lcom/uhf/util/MyListView;->isTop()Z

    move-result v0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v0, :cond_2

    .line 97
    iget v0, p0, Lcom/uhf/util/MyListView;->y:F

    iget v4, p0, Lcom/uhf/util/MyListView;->down:F

    sub-float/2addr v0, v4

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1

    .line 99
    invoke-virtual {p0}, Lcom/uhf/util/MyListView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    .line 102
    :cond_1
    invoke-virtual {p0}, Lcom/uhf/util/MyListView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 106
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/uhf/util/MyListView;->isBottom()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 107
    iget v0, p0, Lcom/uhf/util/MyListView;->y:F

    iget v4, p0, Lcom/uhf/util/MyListView;->down:F

    sub-float/2addr v0, v4

    cmpl-float v0, v0, v3

    if-lez v0, :cond_3

    .line 109
    invoke-virtual {p0}, Lcom/uhf/util/MyListView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_1

    .line 112
    :cond_3
    invoke-virtual {p0}, Lcom/uhf/util/MyListView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_1

    .line 90
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lcom/uhf/util/MyListView;->down:F

    .line 92
    invoke-virtual {p0}, Lcom/uhf/util/MyListView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 120
    :cond_5
    :goto_1
    invoke-super {p0, p1}, Landroid/widget/ListView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public isBottom()Z
    .locals 3

    .line 60
    invoke-virtual {p0}, Lcom/uhf/util/MyListView;->getFirstVisiblePosition()I

    move-result v0

    .line 61
    invoke-virtual {p0}, Lcom/uhf/util/MyListView;->getChildCount()I

    move-result v1

    .line 62
    invoke-virtual {p0}, Lcom/uhf/util/MyListView;->getCount()I

    move-result v2

    add-int/2addr v0, v1

    if-lt v0, v2, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isTop()Z
    .locals 1

    .line 75
    invoke-virtual {p0}, Lcom/uhf/util/MyListView;->getFirstVisiblePosition()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onMeasure(II)V
    .locals 1

    const v0, 0x1fffffff

    .line 27
    invoke-direct {p0, v0, p2}, Lcom/uhf/util/MyListView;->measureHight(II)I

    move-result p2

    const/high16 v0, -0x80000000

    .line 28
    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 30
    invoke-super {p0, p1, p2}, Landroid/widget/ListView;->onMeasure(II)V

    return-void
.end method
