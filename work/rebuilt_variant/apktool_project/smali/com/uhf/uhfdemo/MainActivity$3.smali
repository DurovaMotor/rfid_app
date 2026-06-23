.class Lcom/uhf/uhfdemo/MainActivity$3;
.super Ljava/util/TimerTask;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/MainActivity;->monitorEmsh()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/MainActivity;


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/MainActivity;)V
    .locals 0

    .line 450
    iput-object p1, p0, Lcom/uhf/uhfdemo/MainActivity$3;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 453
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.extra.EMSH_REQUEST"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "cmd"

    const-string v2, "emsh.REFRESH_BATTERY_STATUS"

    .line 454
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 455
    iget-object v1, p0, Lcom/uhf/uhfdemo/MainActivity$3;->this$0:Lcom/uhf/uhfdemo/MainActivity;

    invoke-virtual {v1, v0}, Lcom/uhf/uhfdemo/MainActivity;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
