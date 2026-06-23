.class public Lcom/uhf/util/DataAdapter;
.super Landroid/widget/BaseAdapter;
.source "DataAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/uhf/util/DataAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private con:Landroid/content/Context;

.field private gtinList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mode:I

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

.field private rssiList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private tidList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private usrList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/Map;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Lcom/uhf/util/DataAdapter;->mode:I

    .line 28
    iput-object p1, p0, Lcom/uhf/util/DataAdapter;->con:Landroid/content/Context;

    .line 29
    iput-object p2, p0, Lcom/uhf/util/DataAdapter;->realDataMap:Ljava/util/Map;

    .line 30
    iput-object p3, p0, Lcom/uhf/util/DataAdapter;->realKeyList:Ljava/util/List;

    .line 31
    iput-object p4, p0, Lcom/uhf/util/DataAdapter;->tidList:Ljava/util/List;

    .line 32
    iput-object p5, p0, Lcom/uhf/util/DataAdapter;->usrList:Ljava/util/List;

    .line 33
    iput-object p6, p0, Lcom/uhf/util/DataAdapter;->rfuList:Ljava/util/List;

    .line 34
    iput-object p7, p0, Lcom/uhf/util/DataAdapter;->rssiList:Ljava/util/List;

    .line 35
    iput-object p8, p0, Lcom/uhf/util/DataAdapter;->gtinList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/uhf/util/DataAdapter;->realKeyList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/uhf/util/DataAdapter;->realKeyList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 10

    if-nez p2, :cond_0

    .line 61
    iget-object p2, p0, Lcom/uhf/util/DataAdapter;->con:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const p3, 0x7f0c0030

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 62
    new-instance p3, Lcom/uhf/util/DataAdapter$ViewHolder;

    invoke-direct {p3, p0, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;-><init>(Lcom/uhf/util/DataAdapter;Lcom/uhf/util/DataAdapter$1;)V

    const v0, 0x7f090094

    .line 63
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$102(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f090164

    .line 64
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$202(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f090179

    .line 65
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$302(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f0900fb

    .line 66
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$402(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f090100

    .line 67
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$502(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f0900c2

    .line 68
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$602(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f09009a

    .line 69
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$702(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/view/View;)Landroid/view/View;

    const v0, 0x7f090096

    .line 70
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$802(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/view/View;)Landroid/view/View;

    const v0, 0x7f090098

    .line 71
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$902(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/view/View;)Landroid/view/View;

    const v0, 0x7f090086

    .line 72
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$1002(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v0, 0x7f090132

    .line 73
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p3, v0}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$1102(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 74
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 76
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/uhf/util/DataAdapter$ViewHolder;

    .line 78
    :goto_0
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$100(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget v1, p0, Lcom/uhf/util/DataAdapter;->mode:I

    const/4 v2, 0x1

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-ne v1, v2, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v4

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 79
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$200(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget v1, p0, Lcom/uhf/util/DataAdapter;->mode:I

    const/4 v5, 0x6

    const/4 v6, 0x3

    if-eqz v1, :cond_3

    if-eq v1, v6, :cond_3

    if-ne v1, v5, :cond_2

    goto :goto_2

    :cond_2
    move v1, v4

    goto :goto_3

    :cond_3
    :goto_2
    move v1, v3

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 80
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$300(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget v1, p0, Lcom/uhf/util/DataAdapter;->mode:I

    const/4 v7, 0x4

    if-eq v1, v6, :cond_5

    if-ne v1, v7, :cond_4

    goto :goto_4

    :cond_4
    move v1, v3

    goto :goto_5

    :cond_5
    :goto_4
    move v1, v4

    :goto_5
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 81
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$400(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget v1, p0, Lcom/uhf/util/DataAdapter;->mode:I

    const/4 v8, 0x5

    if-eq v1, v8, :cond_7

    if-ne v1, v5, :cond_6

    goto :goto_6

    :cond_6
    move v1, v3

    goto :goto_7

    :cond_7
    :goto_6
    move v1, v4

    :goto_7
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 82
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$900(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/uhf/util/DataAdapter;->mode:I

    if-eqz v1, :cond_9

    if-eq v1, v6, :cond_9

    if-ne v1, v5, :cond_8

    goto :goto_8

    :cond_8
    move v1, v4

    goto :goto_9

    :cond_9
    :goto_8
    move v1, v3

    :goto_9
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 83
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$700(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/uhf/util/DataAdapter;->mode:I

    if-eq v1, v6, :cond_b

    if-ne v1, v7, :cond_a

    goto :goto_a

    :cond_a
    move v1, v3

    goto :goto_b

    :cond_b
    :goto_a
    move v1, v4

    :goto_b
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 84
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$800(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/uhf/util/DataAdapter;->mode:I

    if-eq v1, v8, :cond_d

    if-ne v1, v5, :cond_c

    goto :goto_c

    :cond_c
    move v1, v3

    goto :goto_d

    :cond_d
    :goto_c
    move v1, v4

    :goto_d
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 85
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$500(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 86
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$600(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 87
    iget v0, p0, Lcom/uhf/util/DataAdapter;->mode:I

    if-eqz v0, :cond_e

    if-eq v0, v6, :cond_e

    if-ne v0, v5, :cond_f

    :cond_e
    move v4, v2

    .line 89
    :cond_f
    iget-object v0, p0, Lcom/uhf/util/DataAdapter;->realKeyList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 90
    iget-object v1, p0, Lcom/uhf/util/DataAdapter;->tidList:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 91
    iget-object v3, p0, Lcom/uhf/util/DataAdapter;->usrList:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 92
    iget-object v5, p0, Lcom/uhf/util/DataAdapter;->rfuList:Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 93
    iget-object v6, p0, Lcom/uhf/util/DataAdapter;->rssiList:Ljava/util/List;

    invoke-interface {v6, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 94
    iget-object v7, p0, Lcom/uhf/util/DataAdapter;->gtinList:Ljava/util/List;

    invoke-interface {v7, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v4, :cond_10

    move-object v8, v0

    goto :goto_e

    :cond_10
    move-object v8, v1

    :goto_e
    if-eqz v4, :cond_11

    move-object v0, v1

    .line 103
    :cond_11
    iget-object v1, p0, Lcom/uhf/util/DataAdapter;->realDataMap:Ljava/util/Map;

    if-eqz v4, :cond_12

    move-object v4, v8

    goto :goto_f

    :cond_12
    move-object v4, v0

    :goto_f
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 104
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$1100(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v4

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    add-int/2addr p1, v2

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$100(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$200(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$300(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$400(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$1000(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$500(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    invoke-static {p3}, Lcom/uhf/util/DataAdapter$ViewHolder;->access$600(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public setMode(I)V
    .locals 0

    .line 39
    iput p1, p0, Lcom/uhf/util/DataAdapter;->mode:I

    return-void
.end method
