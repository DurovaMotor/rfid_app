.class Lcom/uhf/util/DataAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "DataAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/util/DataAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field private count:Landroid/widget/TextView;

.field private epc:Landroid/widget/TextView;

.field private epc_rfu_divd_Line:Landroid/view/View;

.field private epc_tid_divd_Line:Landroid/view/View;

.field private epc_usr_divd_Line:Landroid/view/View;

.field private gtin:Landroid/widget/TextView;

.field private rfu:Landroid/widget/TextView;

.field private rssi:Landroid/widget/TextView;

.field private sn:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/uhf/util/DataAdapter;

.field private tid:Landroid/widget/TextView;

.field private usr:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Lcom/uhf/util/DataAdapter;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->this$0:Lcom/uhf/util/DataAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/uhf/util/DataAdapter;Lcom/uhf/util/DataAdapter$1;)V
    .locals 0

    .line 116
    invoke-direct {p0, p1}, Lcom/uhf/util/DataAdapter$ViewHolder;-><init>(Lcom/uhf/util/DataAdapter;)V

    return-void
.end method

.method static synthetic access$100(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->epc:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->count:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->count:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$102(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->epc:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->sn:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1102(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->sn:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$200(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->tid:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$202(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->tid:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$300(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->usr:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$302(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->usr:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$400(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->rfu:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$402(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->rfu:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$500(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->rssi:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$502(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->rssi:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$600(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->gtin:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$602(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->gtin:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$700(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/view/View;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->epc_usr_divd_Line:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$702(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->epc_usr_divd_Line:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$800(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/view/View;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->epc_rfu_divd_Line:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$802(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->epc_rfu_divd_Line:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$900(Lcom/uhf/util/DataAdapter$ViewHolder;)Landroid/view/View;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->epc_tid_divd_Line:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$902(Lcom/uhf/util/DataAdapter$ViewHolder;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/uhf/util/DataAdapter$ViewHolder;->epc_tid_divd_Line:Landroid/view/View;

    return-object p1
.end method
