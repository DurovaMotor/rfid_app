.class Lcom/uhf/setting/AboutHelpFragment$4;
.super Ljava/lang/Object;
.source "AboutHelpFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/setting/AboutHelpFragment;->onSelectBaudEvent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/uhf/setting/AboutHelpFragment;


# direct methods
.method constructor <init>(Lcom/uhf/setting/AboutHelpFragment;)V
    .locals 0

    .line 238
    iput-object p1, p0, Lcom/uhf/setting/AboutHelpFragment$4;->this$0:Lcom/uhf/setting/AboutHelpFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 241
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
