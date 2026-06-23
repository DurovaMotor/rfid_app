.class public Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;
.super Ljava/lang/Object;
.source "R2000_calibration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/uhf/api/cls/R2000_calibration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Tagtemperture_DATA"
.end annotation


# instance fields
.field BankData:[B

.field pvtAntenna:I

.field pvtFrequency:I

.field pvtLqi:I

.field pvtPhase:I

.field pvtPro:I

.field pvtReadCount:I

.field pvtTsmp:I

.field tagcrc:[B

.field tagepc:[B

.field taglen:I

.field tagpc:[B

.field temperdata:[B

.field final synthetic this$0:Lcom/uhf/api/cls/R2000_calibration;


# direct methods
.method public constructor <init>(Lcom/uhf/api/cls/R2000_calibration;)V
    .locals 0

    .line 605
    iput-object p1, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->this$0:Lcom/uhf/api/cls/R2000_calibration;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/uhf/api/cls/R2000_calibration;[BI)V
    .locals 7

    .line 609
    iput-object p1, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->this$0:Lcom/uhf/api/cls/R2000_calibration;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x2

    mul-int/2addr p3, p1

    .line 610
    new-array p3, p3, [B

    iput-object p3, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->temperdata:[B

    const/4 p3, 0x0

    .line 612
    aget-byte v0, p2, p3

    const/16 v1, 0x10

    and-int/2addr v0, v1

    const/4 v2, 0x4

    const/4 v3, 0x1

    if-eqz v0, :cond_9

    .line 616
    aget-byte v0, p2, v3

    shl-int/lit8 v0, v0, 0x8

    int-to-short v0, v0

    const/4 v4, 0x3

    .line 617
    aget-byte v5, p2, p1

    or-int/2addr v0, v5

    int-to-short v0, v0

    and-int/lit8 v5, v0, 0x1

    if-eqz v5, :cond_0

    .line 620
    aget-byte v4, p2, v4

    iput v4, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtReadCount:I

    move v4, v2

    :cond_0
    and-int/lit8 v5, v0, 0x2

    if-eqz v5, :cond_1

    add-int/lit8 v5, v4, 0x1

    .line 622
    aget-byte v4, p2, v4

    iput v4, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtLqi:I

    move v4, v5

    :cond_1
    and-int/lit8 v5, v0, 0x4

    if-eqz v5, :cond_3

    add-int/lit8 v5, v4, 0x1

    .line 625
    aget-byte v4, p2, v4

    and-int/lit8 v4, v4, 0xf

    iput v4, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtAntenna:I

    if-nez v4, :cond_2

    .line 627
    iput v1, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtAntenna:I

    :cond_2
    move v4, v5

    :cond_3
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_4

    add-int/lit8 v5, v4, 0x1

    .line 631
    aget-byte v4, p2, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/2addr v4, v1

    iput v4, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtFrequency:I

    add-int/lit8 v6, v5, 0x1

    .line 632
    aget-byte v5, p2, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    iput v4, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtFrequency:I

    add-int/lit8 v5, v6, 0x1

    .line 633
    aget-byte v6, p2, v6

    and-int/lit16 v6, v6, 0xff

    or-int/2addr v4, v6

    iput v4, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtFrequency:I

    move v4, v5

    :cond_4
    and-int/lit8 v5, v0, 0x10

    if-eqz v5, :cond_5

    add-int/lit8 v5, v4, 0x1

    .line 637
    aget-byte v4, p2, v4

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x18

    iput v4, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtTsmp:I

    add-int/lit8 v6, v5, 0x1

    .line 638
    aget-byte v5, p2, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v1, v5, 0x10

    or-int/2addr v1, v4

    iput v1, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtTsmp:I

    add-int/lit8 v4, v6, 0x1

    .line 639
    aget-byte v5, p2, v6

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v1, v5

    iput v1, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtTsmp:I

    add-int/lit8 v5, v4, 0x1

    .line 640
    aget-byte v4, p2, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v1, v4

    iput v1, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtTsmp:I

    move v4, v5

    :cond_5
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_6

    add-int/lit8 v1, v4, 0x1

    .line 646
    aget-byte v1, p2, v1

    iput v1, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtPhase:I

    add-int/lit8 v4, v4, 0x2

    :cond_6
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_7

    add-int/lit8 v1, v4, 0x1

    .line 650
    aget-byte v4, p2, v4

    iput v4, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtPro:I

    move v4, v1

    :cond_7
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_a

    .line 655
    aget-byte v0, p2, v4

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, v4, 0x1

    aget-byte v1, p2, v1

    or-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x8

    add-int/lit8 v4, v4, 0x2

    if-eqz v0, :cond_8

    .line 659
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->BankData:[B

    .line 660
    invoke-static {p2, v4, v1, p3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_8
    add-int/2addr v4, v0

    goto :goto_0

    :cond_9
    move v4, v3

    :cond_a
    :goto_0
    move v0, v4

    .line 667
    :goto_1
    iget-object v1, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->temperdata:[B

    array-length v5, v1

    add-int/2addr v5, v4

    if-ge v0, v5, :cond_b

    sub-int v5, v0, v4

    .line 669
    aget-byte v6, p2, v0

    aput-byte v6, v1, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_b
    add-int/lit8 v1, v0, 0x1

    .line 672
    aget-byte v0, p2, v0

    iput v0, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->taglen:I

    new-array v4, p1, [B

    .line 673
    iput-object v4, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagpc:[B

    add-int/lit8 v5, v1, 0x1

    .line 674
    aget-byte v1, p2, v1

    aput-byte v1, v4, p3

    add-int/lit8 v1, v5, 0x1

    .line 675
    aget-byte v5, p2, v5

    aput-byte v5, v4, v3

    sub-int/2addr v0, v2

    .line 676
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagepc:[B

    move v0, v1

    .line 677
    :goto_2
    iget-object v2, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagepc:[B

    array-length v4, v2

    add-int/2addr v4, v1

    if-ge v0, v4, :cond_c

    sub-int v4, v0, v1

    .line 678
    aget-byte v5, p2, v0

    aput-byte v5, v2, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_c
    new-array p1, p1, [B

    .line 679
    iput-object p1, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagcrc:[B

    add-int/lit8 v0, v1, 0x1

    .line 680
    aget-byte v1, p2, v1

    aput-byte v1, p1, p3

    .line 681
    aget-byte p2, p2, v0

    aput-byte p2, p1, v3

    return-void
.end method


# virtual methods
.method public Antenna()I
    .locals 1

    .line 584
    iget v0, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtAntenna:I

    return v0
.end method

.method public Data()[B
    .locals 1

    .line 597
    iget-object v0, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->temperdata:[B

    return-object v0
.end method

.method public Frequency()I
    .locals 1

    .line 576
    iget v0, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtFrequency:I

    return v0
.end method

.method public Lqi()I
    .locals 1

    .line 572
    iget v0, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtLqi:I

    return v0
.end method

.method public Phase()I
    .locals 1

    .line 580
    iget v0, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtPhase:I

    return v0
.end method

.method public Protocol()I
    .locals 1

    .line 592
    iget v0, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtPro:I

    return v0
.end method

.method public ReadCount()I
    .locals 1

    .line 568
    iget v0, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtReadCount:I

    return v0
.end method

.method public TagEpc()[B
    .locals 1

    .line 602
    iget-object v0, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->tagepc:[B

    return-object v0
.end method

.method public Timestamp()I
    .locals 1

    .line 588
    iget v0, p0, Lcom/uhf/api/cls/R2000_calibration$Tagtemperture_DATA;->pvtTsmp:I

    return v0
.end method
