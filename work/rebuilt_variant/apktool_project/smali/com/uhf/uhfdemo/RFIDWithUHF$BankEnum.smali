.class public final enum Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;
.super Ljava/lang/Enum;
.source "RFIDWithUHF.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/uhfdemo/RFIDWithUHF;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BankEnum"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

.field public static final enum RESERVED:Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

.field public static final enum TID:Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

.field public static final enum UII:Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

.field public static final enum USER:Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;


# instance fields
.field private final a:B


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 11
    new-instance v0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    const/4 v1, 0x0

    const-string v2, "RESERVED"

    invoke-direct {v0, v2, v1, v1}, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->RESERVED:Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    .line 12
    new-instance v0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    const/4 v2, 0x1

    const-string v3, "UII"

    invoke-direct {v0, v3, v2, v2}, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->UII:Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    .line 13
    new-instance v0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    const/4 v3, 0x2

    const-string v4, "TID"

    invoke-direct {v0, v4, v3, v3}, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->TID:Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    .line 14
    new-instance v0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    const/4 v4, 0x3

    const-string v5, "USER"

    invoke-direct {v0, v5, v4, v4}, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->USER:Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    const/4 v5, 0x4

    new-array v5, v5, [Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    .line 10
    sget-object v6, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->RESERVED:Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    aput-object v6, v5, v1

    sget-object v1, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->UII:Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    aput-object v1, v5, v2

    sget-object v1, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->TID:Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    aput-object v1, v5, v3

    aput-object v0, v5, v4

    sput-object v5, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->$VALUES:[Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IB)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B)V"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 23
    iput-byte p3, p0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->a:B

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;
    .locals 1

    .line 10
    const-class v0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    return-object p0
.end method

.method public static values()[Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;
    .locals 1

    .line 10
    sget-object v0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->$VALUES:[Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    invoke-virtual {v0}, [Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;

    return-object v0
.end method


# virtual methods
.method public final getValue()B
    .locals 1

    .line 19
    iget-byte v0, p0, Lcom/uhf/uhfdemo/RFIDWithUHF$BankEnum;->a:B

    return v0
.end method
