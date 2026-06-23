.class Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/uhfdemo/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "PowerStatusCheck"
.end annotation


# instance fields
.field private mWeak:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/uhf/uhfdemo/MainActivity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/uhf/uhfdemo/MainActivity;)V
    .locals 1

    .line 209
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 210
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;->mWeak:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic access$400(Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 206
    iget-object p0, p0, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;->mWeak:Ljava/lang/ref/WeakReference;

    return-object p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 216
    invoke-static {}, Lcom/uhf/util/ThreadUtil;->getInstance()Lcom/uhf/util/ThreadUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/uhf/util/ThreadUtil;->getExService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck$1;

    invoke-direct {v0, p0, p2}, Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck$1;-><init>(Lcom/uhf/uhfdemo/MainActivity$PowerStatusCheck;Landroid/content/Intent;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
