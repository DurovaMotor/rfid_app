.class Lcom/uhf/setting/LockTagFragment$1;
.super Ljava/lang/Object;
.source "LockTagFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/setting/LockTagFragment;->initView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/setting/LockTagFragment;


# direct methods
.method constructor <init>(Lcom/uhf/setting/LockTagFragment;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/uhf/setting/LockTagFragment$1;->this$0:Lcom/uhf/setting/LockTagFragment;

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

    .line 146
    iget-object p1, p0, Lcom/uhf/setting/LockTagFragment$1;->this$0:Lcom/uhf/setting/LockTagFragment;

    invoke-static {p1}, Lcom/uhf/setting/LockTagFragment;->access$000(Lcom/uhf/setting/LockTagFragment;)Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/widget/ListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 147
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Data = "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/uhf/util/MLog;->e(Ljava/lang/String;)V

    .line 148
    iget-object p2, p0, Lcom/uhf/setting/LockTagFragment$1;->this$0:Lcom/uhf/setting/LockTagFragment;

    invoke-static {p2}, Lcom/uhf/setting/LockTagFragment;->access$100(Lcom/uhf/setting/LockTagFragment;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
