.class Lcom/uhf/uhfdemo/SelectActivity$2;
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

    .line 98
    iput-object p1, p0, Lcom/uhf/uhfdemo/SelectActivity$2;->this$0:Lcom/uhf/uhfdemo/SelectActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 101
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
