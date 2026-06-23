.class Lcom/uhf/uhfdemo/SearchFragment$2;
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


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/SearchFragment;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lcom/uhf/uhfdemo/SearchFragment$2;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 246
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment$2;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/SearchFragment;->access$000(Lcom/uhf/uhfdemo/SearchFragment;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment$2;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/SearchFragment;->access$200(Lcom/uhf/uhfdemo/SearchFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 248
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment$2;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/SearchFragment;->access$100(Lcom/uhf/uhfdemo/SearchFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method
