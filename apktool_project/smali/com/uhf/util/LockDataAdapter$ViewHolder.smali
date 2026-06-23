.class Lcom/uhf/util/LockDataAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "LockDataAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/util/LockDataAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field private epc:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/uhf/util/LockDataAdapter;


# direct methods
.method private constructor <init>(Lcom/uhf/util/LockDataAdapter;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/uhf/util/LockDataAdapter$ViewHolder;->this$0:Lcom/uhf/util/LockDataAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/uhf/util/LockDataAdapter;Lcom/uhf/util/LockDataAdapter$1;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/uhf/util/LockDataAdapter$ViewHolder;-><init>(Lcom/uhf/util/LockDataAdapter;)V

    return-void
.end method

.method static synthetic access$100(Lcom/uhf/util/LockDataAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/uhf/util/LockDataAdapter$ViewHolder;->epc:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$102(Lcom/uhf/util/LockDataAdapter$ViewHolder;Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/uhf/util/LockDataAdapter$ViewHolder;->epc:Landroid/widget/TextView;

    return-object p1
.end method
