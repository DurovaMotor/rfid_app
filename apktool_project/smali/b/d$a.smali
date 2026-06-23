.class Lb/d$a;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements La/g;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/d;->a(Ljava/lang/String;Ljava/lang/String;Landroid/rmapi/listener/CallbackListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lb/d;


# direct methods
.method constructor <init>(Lb/d;)V
    .locals 0

    .line 1641
    iput-object p1, p0, Lb/d$a;->a:Lb/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .line 1654
    iget-object v0, p0, Lb/d$a;->a:Lb/d;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lb/d;->a(Lb/d;Z)Z

    const-string v0, "ContentValues"

    const-string v1, "onSuccess: success"

    .line 1655
    invoke-static {v0, v1}, Lb/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 1656
    invoke-static {}, Lb/d;->f()Landroid/rmapi/listener/CallbackListener;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "\u5347\u7ea7\u6210\u529f"

    invoke-interface {v0, v1, v2}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    return-void
.end method

.method public a(II)V
    .locals 0

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    .line 1661
    iget-object p1, p0, Lb/d$a;->a:Lb/d;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lb/d;->a(Lb/d;Z)Z

    .line 1662
    invoke-static {}, Lb/d;->f()Landroid/rmapi/listener/CallbackListener;

    move-result-object p1

    const-string v1, "\u5347\u7ea7\u5931\u8d25"

    invoke-interface {p1, v0, v1}, Landroid/rmapi/listener/CallbackListener;->callback(ZLjava/lang/String;)V

    return-void
.end method

.method public a([B)V
    .locals 1

    .line 1644
    iget-object v0, p0, Lb/d$a;->a:Lb/d;

    invoke-virtual {v0, p1}, Lb/d;->a([B)V

    return-void
.end method
