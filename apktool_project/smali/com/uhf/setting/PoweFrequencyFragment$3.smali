.class Lcom/uhf/setting/PoweFrequencyFragment$3;
.super Ljava/lang/Object;
.source "PoweFrequencyFragment.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uhf/setting/PoweFrequencyFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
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

    .line 115
    iput-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment$3;->this$0:Lcom/uhf/setting/PoweFrequencyFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 118
    sput-boolean p2, Lcom/uhf/uhfdemo/MyApp;->isZhuYanCustomReading:Z

    return-void
.end method
