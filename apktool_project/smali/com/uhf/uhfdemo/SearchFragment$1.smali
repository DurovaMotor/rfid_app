.class Lcom/uhf/uhfdemo/SearchFragment$1;
.super Ljava/lang/Object;
.source "SearchFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/SearchFragment;->postResult([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/SearchFragment;

.field final synthetic val$epcStr:Ljava/lang/String;

.field final synthetic val$progressAndRssi:[I


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/SearchFragment;Ljava/lang/String;[I)V
    .locals 0

    .line 227
    iput-object p1, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    iput-object p2, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->val$epcStr:Ljava/lang/String;

    iput-object p3, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->val$progressAndRssi:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 231
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/SearchFragment;->access$000(Lcom/uhf/uhfdemo/SearchFragment;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->val$epcStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/SearchFragment;->access$100(Lcom/uhf/uhfdemo/SearchFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    iget-object v1, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->val$progressAndRssi:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 233
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/SearchFragment;->access$200(Lcom/uhf/uhfdemo/SearchFragment;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    const v4, 0x7f0f0034

    invoke-virtual {v3, v4}, Lcom/uhf/uhfdemo/SearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->val$progressAndRssi:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    iget-object v1, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->val$progressAndRssi:[I

    aget v1, v1, v2

    invoke-static {v0, v1}, Lcom/uhf/uhfdemo/SearchFragment;->access$300(Lcom/uhf/uhfdemo/SearchFragment;I)V

    .line 235
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/SearchFragment;->access$400(Lcom/uhf/uhfdemo/SearchFragment;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "postResult :  playSound "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/uhf/uhfdemo/SearchFragment$1;->val$progressAndRssi:[I

    aget v2, v3, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
