.class public Lcom/uhf/api/cls/Reader$SpecObject;
.super Ljava/lang/Object;
.source "Reader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/api/cls/Reader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SpecObject"
.end annotation


# instance fields
.field oval:Ljava/lang/Object;

.field final synthetic this$0:Lcom/uhf/api/cls/Reader;


# direct methods
.method public constructor <init>(Lcom/uhf/api/cls/Reader;)V
    .locals 0

    .line 3012
    iput-object p1, p0, Lcom/uhf/api/cls/Reader$SpecObject;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/uhf/api/cls/Reader;Ljava/lang/Object;)V
    .locals 0

    .line 3016
    iput-object p1, p0, Lcom/uhf/api/cls/Reader$SpecObject;->this$0:Lcom/uhf/api/cls/Reader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3017
    iput-object p2, p0, Lcom/uhf/api/cls/Reader$SpecObject;->oval:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method protected Set(Ljava/lang/Object;)V
    .locals 0

    .line 3026
    iput-object p1, p0, Lcom/uhf/api/cls/Reader$SpecObject;->oval:Ljava/lang/Object;

    return-void
.end method

.method public Val()Ljava/lang/Object;
    .locals 1

    .line 3021
    iget-object v0, p0, Lcom/uhf/api/cls/Reader$SpecObject;->oval:Ljava/lang/Object;

    return-object v0
.end method
