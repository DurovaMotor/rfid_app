.class Lcom/uhf/uhfdemo/LeftFragment$6;
.super Ljava/util/TimerTask;
.source "LeftFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/LeftFragment;->setVolumeTimer()V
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

    .line 493
    iput-object p1, p0, Lcom/uhf/uhfdemo/LeftFragment$6;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 496
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    const v1, 0x3e4ccccd    # 0.2f

    invoke-virtual {v0, v1}, Lcom/uhf/uhfdemo/MyApp;->setVolume(F)V

    .line 497
    iget-object v0, p0, Lcom/uhf/uhfdemo/LeftFragment$6;->this$0:Lcom/uhf/uhfdemo/LeftFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/LeftFragment;->access$2100(Lcom/uhf/uhfdemo/LeftFragment;)Ljava/util/Timer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    return-void
.end method
