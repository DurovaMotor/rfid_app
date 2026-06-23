.class Lcom/uhf/setting/PoweFrequencyFragment$5;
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

.field final synthetic val$area_fq:I


# direct methods
.method constructor <init>(Lcom/uhf/setting/PoweFrequencyFragment;I)V
    .locals 0

    .line 1006
    iput-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment$5;->this$0:Lcom/uhf/setting/PoweFrequencyFragment;

    iput p2, p0, Lcom/uhf/setting/PoweFrequencyFragment$5;->val$area_fq:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    .line 1011
    iget-object p1, p0, Lcom/uhf/setting/PoweFrequencyFragment$5;->this$0:Lcom/uhf/setting/PoweFrequencyFragment;

    invoke-static {p1}, Lcom/uhf/setting/PoweFrequencyFragment;->access$000(Lcom/uhf/setting/PoweFrequencyFragment;)Ljava/util/HashSet;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/HashSet;->size()I

    move-result p1

    new-array p2, p1, [I

    .line 1013
    iget-object v0, p0, Lcom/uhf/setting/PoweFrequencyFragment$5;->this$0:Lcom/uhf/setting/PoweFrequencyFragment;

    invoke-static {v0}, Lcom/uhf/setting/PoweFrequencyFragment;->access$000(Lcom/uhf/setting/PoweFrequencyFragment;)Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 1014
    iget-object v4, p0, Lcom/uhf/setting/PoweFrequencyFragment$5;->this$0:Lcom/uhf/setting/PoweFrequencyFragment;

    invoke-static {v4}, Lcom/uhf/setting/PoweFrequencyFragment;->access$100(Lcom/uhf/setting/PoweFrequencyFragment;)[I

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aget v3, v4, v3

    aput v3, p2, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1017
    :cond_0
    invoke-static {}, Lcom/uhf/uhfdemo/MyApp;->getMyApp()Lcom/uhf/uhfdemo/MyApp;

    move-result-object v0

    invoke-virtual {v0}, Lcom/uhf/uhfdemo/MyApp;->getUhfMangerImpl()Lcom/uhf/base/UHFManager;

    move-result-object v0

    iget v2, p0, Lcom/uhf/setting/PoweFrequencyFragment$5;->val$area_fq:I

    invoke-virtual {v0, v1, p1, p2, v2}, Lcom/uhf/base/UHFManager;->frequenceRange_Set(II[II)I

    move-result p1

    .line 1018
    iget-object p2, p0, Lcom/uhf/setting/PoweFrequencyFragment$5;->this$0:Lcom/uhf/setting/PoweFrequencyFragment;

    invoke-static {p2, p1}, Lcom/uhf/setting/PoweFrequencyFragment;->access$200(Lcom/uhf/setting/PoweFrequencyFragment;I)V

    return-void
.end method
