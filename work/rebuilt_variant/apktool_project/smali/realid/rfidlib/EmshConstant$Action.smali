.class public Lrealid/rfidlib/EmshConstant$Action;
.super Ljava/lang/Object;
.source "EmshConstant.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lrealid/rfidlib/EmshConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Action"
.end annotation


# static fields
.field public static final INTENT_EMSH_BROADCAST:Ljava/lang/String; = "android.intent.extra.EMSH_STATUS"

.field public static final INTENT_EMSH_REQUEST:Ljava/lang/String; = "android.intent.extra.EMSH_REQUEST"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
