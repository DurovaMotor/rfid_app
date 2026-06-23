.class Lcom/uhf/uhfdemo/InventoryFragment$3;
.super Ljava/lang/Object;
.source "InventoryFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/InventoryFragment;->playSound()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/InventoryFragment;


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/InventoryFragment;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/uhf/uhfdemo/InventoryFragment$3;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 221
    :cond_0
    :goto_0
    sget-boolean v0, Lcom/uhf/uhfdemo/MyApp;->ifOpenSound:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$3;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$1400(Lcom/uhf/uhfdemo/InventoryFragment;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 222
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$3;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$1500(Lcom/uhf/uhfdemo/InventoryFragment;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 223
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$3;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/uhf/uhfdemo/InventoryFragment;->access$1602(Lcom/uhf/uhfdemo/InventoryFragment;J)J

    .line 226
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$3;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$1600(Lcom/uhf/uhfdemo/InventoryFragment;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const-wide/16 v1, 0x258

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$3;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$1600(Lcom/uhf/uhfdemo/InventoryFragment;)J

    move-result-wide v3

    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$3;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    invoke-static {v0}, Lcom/uhf/uhfdemo/InventoryFragment;->access$1700(Lcom/uhf/uhfdemo/InventoryFragment;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    cmp-long v0, v3, v1

    if-lez v0, :cond_1

    .line 227
    iget-object v0, p0, Lcom/uhf/uhfdemo/InventoryFragment$3;->this$0:Lcom/uhf/uhfdemo/InventoryFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/uhf/uhfdemo/InventoryFragment;->access$1502(Lcom/uhf/uhfdemo/InventoryFragment;Z)Z

    goto :goto_0

    .line 230
    :cond_1
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->playSound()V

    .line 231
    invoke-static {v1, v2}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    :cond_2
    return-void
.end method
