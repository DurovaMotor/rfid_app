.class public Lrealid/rfidlib/EmshConstant$IntentExtra;
.super Ljava/lang/Object;
.source "EmshConstant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrealid/rfidlib/EmshConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IntentExtra"
.end annotation


# static fields
.field public static final EXTRA_COMMAND:Ljava/lang/String; = "cmd"

.field public static final EXTRA_PARAM_1:Ljava/lang/String; = "arg1"

.field public static final EXTRA_PARAM_2:Ljava/lang/String; = "arg2"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
