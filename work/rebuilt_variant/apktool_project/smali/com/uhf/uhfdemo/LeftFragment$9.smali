.class Lcom/uhf/uhfdemo/LeftFragment$9;
.super Ljava/lang/Object;
.source "LeftFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/LeftFragment;->chargeChange(Z)V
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

    .line 810
    iput-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment$9;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 813
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$9;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    const v1, 0x7f0f0071

    invoke-virtual {v0, v1}, Lcom/uhf/uhfdemo/LeftFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    return-void
.end method
