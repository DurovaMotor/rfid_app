.class Lcom/uhf/setting/PoweFrequencyFragment$4;
.super Ljava/lang/Object;
.source "PoweFrequencyFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/setting/PoweFrequencyFragment;->selectFrq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/setting/PoweFrequencyFragment;


# direct methods
.method constructor <init>(Lcom/uhf/setting/PoweFrequencyFragment;)V
    .locals 0

    .line 993
    iput-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment$4;->this$0:Lcom/uhf/setting/PoweFrequencyFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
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

    const p1, 0x1020014

    .line 996
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckedTextView;

    .line 997
    invoke-virtual {p1}, Landroid/widget/CheckedTextView;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 998
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment$4;->this$0:Lcom/uhf/setting/PoweFrequencyFragment;

    invoke-static {p1}, Lcom/uhf/setting/PoweFrequencyFragment;->access$000(Lcom/uhf/setting/PoweFrequencyFragment;)Ljava/util/HashSet;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1000
    :cond_0
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment$4;->this$0:Lcom/uhf/setting/PoweFrequencyFragment;

    invoke-static {p1}, Lcom/uhf/setting/PoweFrequencyFragment;->access$000(Lcom/uhf/setting/PoweFrequencyFragment;)Ljava/util/HashSet;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method
