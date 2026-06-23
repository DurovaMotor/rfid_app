.class Lcom/uhf/uhfdemo/LeftFragment$2;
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

    .line 258
    iput-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment$2;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 261
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$2;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    iget v0, v0, Lcom/uhf/uhfdemo/LeftFragment;->Temp:I

    const/16 v1, 0x37

    if-le v0, v1, :cond_0

    .line 262
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$2;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    iget-boolean v0, v0, Lcom/uhf/uhfdemo/LeftFragment;->ifOpenFan:Z

    if-nez v0, :cond_1

    .line 263
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->openFan()Z

    .line 264
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$2;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/uhf/uhfdemo/LeftFragment;->ifOpenFan:Z

    goto :goto_0

    .line 266
    :cond_0
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$2;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    iget v0, v0, Lcom/uhf/uhfdemo/LeftFragment;->Temp:I

    if-ge v0, v1, :cond_1

    .line 267
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$2;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    iget-boolean v0, v0, Lcom/uhf/uhfdemo/LeftFragment;->ifOpenFan:Z

    if-eqz v0, :cond_1

    .line 268
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/base/UHFManager;->closeFan()Z

    .line 269
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$2;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/uhf/uhfdemo/LeftFragment;->ifOpenFan:Z

    .line 272
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$2;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$100(Lcom/uhf/uhfdemo/LeftFragment;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1388

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
