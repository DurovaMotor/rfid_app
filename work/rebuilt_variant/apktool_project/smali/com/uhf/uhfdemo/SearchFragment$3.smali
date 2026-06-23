.class Lcom/uhf/uhfdemo/SearchFragment$3;
.super Ljava/lang/Object;
.source "SearchFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/SearchFragment;->chargeChange(Z)V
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

    .line 351
    iput-object p1, p0, Lcom/uhf/uhfdemo/SearchFragment$3;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 354
    iget-object v0, p0, Lcom/uhf/uhfdemo/SearchFragment$3;->this$0:Lcom/uhf/uhfdemo/SearchFragment;

    const v1, 0x7f0f0071

    invoke-virtual {v0, v1}, Lcom/uhf/uhfdemo/SearchFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/uhf/util/MUtil;->show(Ljava/lang/String;)V

    return-void
.end method
