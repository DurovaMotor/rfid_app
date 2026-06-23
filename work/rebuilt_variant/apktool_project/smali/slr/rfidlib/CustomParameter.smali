.class public Lslr/rfidlib/CustomParameter;
.super Ljava/lang/Object;
.source "CustomParameter.java"


# instance fields
.field private highMode:I

.field private lowMode:I

.field private lowTagNum:I

.field private middleMode:I

.field private middleTagNum:I

.field private status:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1e

    .line 6
    iput v0, p0, Lslr/rfidlib/CustomParameter;->lowTagNum:I

    const/16 v0, 0xe

    .line 7
    iput v0, p0, Lslr/rfidlib/CustomParameter;->lowMode:I

    const/16 v0, 0x64

    .line 9
    iput v0, p0, Lslr/rfidlib/CustomParameter;->middleTagNum:I

    const/16 v0, 0xd

    .line 10
    iput v0, p0, Lslr/rfidlib/CustomParameter;->middleMode:I

    const/16 v0, 0x10

    .line 12
    iput v0, p0, Lslr/rfidlib/CustomParameter;->highMode:I

    return-void
.end method


# virtual methods
.method public getHighMode()I
    .locals 1

    .line 56
    iget v0, p0, Lslr/rfidlib/CustomParameter;->highMode:I

    return v0
.end method

.method public getLowMode()I
    .locals 1

    .line 31
    iget v0, p0, Lslr/rfidlib/CustomParameter;->lowMode:I

    return v0
.end method

.method public getLowTagNum()I
    .locals 1

    .line 23
    iget v0, p0, Lslr/rfidlib/CustomParameter;->lowTagNum:I

    return v0
.end method

.method public getMiddleMode()I
    .locals 1

    .line 47
    iget v0, p0, Lslr/rfidlib/CustomParameter;->middleMode:I

    return v0
.end method

.method public getMiddleTagNum()I
    .locals 1

    .line 39
    iget v0, p0, Lslr/rfidlib/CustomParameter;->middleTagNum:I

    return v0
.end method

.method public getStatus()I
    .locals 1

    .line 15
    iget v0, p0, Lslr/rfidlib/CustomParameter;->status:I

    return v0
.end method

.method public setHighMode(I)V
    .locals 0

    .line 60
    iput p1, p0, Lslr/rfidlib/CustomParameter;->highMode:I

    return-void
.end method

.method public setLowMode(I)V
    .locals 0

    .line 35
    iput p1, p0, Lslr/rfidlib/CustomParameter;->lowMode:I

    return-void
.end method

.method public setLowTagNum(I)V
    .locals 0

    .line 27
    iput p1, p0, Lslr/rfidlib/CustomParameter;->lowTagNum:I

    return-void
.end method

.method public setMiddleMode(I)V
    .locals 0

    .line 51
    iput p1, p0, Lslr/rfidlib/CustomParameter;->middleMode:I

    return-void
.end method

.method public setMiddleTagNum(I)V
    .locals 0

    .line 43
    iput p1, p0, Lslr/rfidlib/CustomParameter;->middleTagNum:I

    return-void
.end method

.method public setStatus(I)V
    .locals 0

    .line 19
    iput p1, p0, Lslr/rfidlib/CustomParameter;->status:I

    return-void
.end method
