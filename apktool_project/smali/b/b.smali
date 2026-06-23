.class public Lb/b;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static a:Z = true

.field private static b:Ljava/lang/String; = "RMModule"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 31
    sget-boolean p0, Lb/b;->a:Z

    if-nez p0, :cond_0

    return-void

    .line 33
    :cond_0
    sget-object p0, Lb/b;->b:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
