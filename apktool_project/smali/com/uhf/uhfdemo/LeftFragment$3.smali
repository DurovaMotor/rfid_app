.class Lcom/uhf/uhfdemo/LeftFragment$3;
.super Ljava/lang/Object;
.source "LeftFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/LeftFragment;->startOrStopRFID()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/LeftFragment;


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/LeftFragment;)V
    .locals 0

    .line 278
    iput-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment$3;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 281
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$3;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$200(Lcom/uhf/uhfdemo/LeftFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->performClick()Z

    return-void
.end method
