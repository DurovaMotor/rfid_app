.class Lcom/uhf/setting/PoweFrequencyFragment$6;
.super Ljava/lang/Object;
.source "PoweFrequencyFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/setting/PoweFrequencyFragment;->selectFrq()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/setting/PoweFrequencyFragment;


# direct methods
.method constructor <init>(Lcom/uhf/setting/PoweFrequencyFragment;)V
    .locals 0

    .line 1021
    iput-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment$6;->this$0:Lcom/uhf/setting/PoweFrequencyFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1024
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment$6;->this$0:Lcom/uhf/setting/PoweFrequencyFragment;

    invoke-static {p1}, Lcom/uhf/setting/PoweFrequencyFragment;->access$300(Lcom/uhf/setting/PoweFrequencyFragment;)Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method
