.class Lcom/uhf/setting/ReadOrWriteTagFragment$1;
.super Ljava/lang/Object;
.source "ReadOrWriteTagFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/setting/ReadOrWriteTagFragment;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/setting/ReadOrWriteTagFragment;


# direct methods
.method constructor <init>(Lcom/uhf/setting/ReadOrWriteTagFragment;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/uhf/setting/ReadOrWriteTagFragment$1;->this$0:Lcom/uhf/setting/ReadOrWriteTagFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 252
    :goto_0
    iget-object v0, p0, Lcom/uhf/setting/ReadOrWriteTagFragment$1;->this$0:Lcom/uhf/setting/ReadOrWriteTagFragment;

    iget-object v0, v0, Lcom/uhf/setting/ReadOrWriteTagFragment;->threadAlive:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 253
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x1

    const-string v2, "00000000"

    const-string v6, "0"

    invoke-virtual/range {v1 .. v9}, Lcom/uhf/base/UHFManager;->readTag(Ljava/lang/String;IIILjava/lang/String;III)Ljava/lang/String;

    const-wide/16 v0, 0xc8

    .line 254
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    :cond_0
    return-void
.end method
