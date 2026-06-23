.class Lcom/uhf/setting/AboutHelpFragment$2;
.super Ljava/lang/Object;
.source "AboutHelpFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/setting/AboutHelpFragment;->showDiaog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/setting/AboutHelpFragment;


# direct methods
.method constructor <init>(Lcom/uhf/setting/AboutHelpFragment;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/uhf/setting/AboutHelpFragment$2;->this$0:Lcom/uhf/setting/AboutHelpFragment;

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

    .line 199
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 200
    iget-object p2, p0, Lcom/uhf/setting/AboutHelpFragment$2;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {p2}, Lcom/uhf/setting/AboutHelpFragment;->access$600(Lcom/uhf/setting/AboutHelpFragment;)Landroid/widget/TextView;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p4, p0, Lcom/uhf/setting/AboutHelpFragment$2;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    const p5, 0x7f0f0090

    invoke-virtual {p4, p5}, Lcom/uhf/setting/AboutHelpFragment;->getString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 201
    iget-object p2, p0, Lcom/uhf/setting/AboutHelpFragment$2;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {p2, p1}, Lcom/uhf/setting/AboutHelpFragment;->access$102(Lcom/uhf/setting/AboutHelpFragment;Ljava/lang/String;)Ljava/lang/String;

    .line 202
    iget-object p1, p0, Lcom/uhf/setting/AboutHelpFragment$2;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {p1}, Lcom/uhf/setting/AboutHelpFragment;->access$700(Lcom/uhf/setting/AboutHelpFragment;)V

    .line 203
    iget-object p1, p0, Lcom/uhf/setting/AboutHelpFragment$2;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-static {p1}, Lcom/uhf/setting/AboutHelpFragment;->access$500(Lcom/uhf/setting/AboutHelpFragment;)Landroid/widget/Button;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method
