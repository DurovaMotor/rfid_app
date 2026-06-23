.class Lcom/uhf/util/MyCrashHandler$1;
.super Ljava/lang/Object;
.source "MyCrashHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/util/MyCrashHandler;->handleExample(Ljava/lang/Throwable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/util/MyCrashHandler;


# direct methods
.method constructor <init>(Lcom/uhf/util/MyCrashHandler;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/uhf/util/MyCrashHandler$1;->this$0:Lcom/uhf/util/MyCrashHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 101
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 102
    iget-object v0, p0, Lcom/uhf/util/MyCrashHandler$1;->this$0:Lcom/uhf/util/MyCrashHandler;

    invoke-static {v0}, Lcom/uhf/util/MyCrashHandler;->access$000(Lcom/uhf/util/MyCrashHandler;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "\u5f88\u62b1\u6b49\uff0c\u7a0b\u5e8f\u51fa\u73b0\u5f02\u5e38\uff0c\u5373\u5c06\u9000\u51fa"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 103
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method
