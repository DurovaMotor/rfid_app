.class Lcom/uhf/uhfdemo/SelectActivity$1;
.super Ljava/lang/Object;
.source "SelectActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/uhfdemo/SelectActivity;->onSelectBaudEvent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/uhfdemo/SelectActivity;


# direct methods
.method constructor <init>(Lcom/uhf/uhfdemo/SelectActivity;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity$1;->this$0:Lcom/uhf/uhfdemo/SelectActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 94
    iget-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity$1;->this$0:Lcom/uhf/uhfdemo/SelectActivity;

    invoke-static {p1}, Lcom/uhf/uhfdemo/SelectActivity;->access$000(Lcom/uhf/uhfdemo/SelectActivity;)Lcom/tencent/mmkv/MMKV;

    move-result-object p1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    const-string p2, "921600"

    goto :goto_0

    :cond_0
    const-string p2, "115200"

    :goto_0
    const-string v0, "baud"

    invoke-virtual {p1, v0, p2}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method
