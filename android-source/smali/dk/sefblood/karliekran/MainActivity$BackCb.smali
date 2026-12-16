.class final Ldk/sefblood/karliekran/MainActivity$BackCb;
.super Ljava/lang/Object;
.implements Landroid/webkit/ValueCallback;

.field private final a:Landroid/app/Activity;

.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Ldk/sefblood/karliekran/MainActivity$BackCb;->a:Landroid/app/Activity;
    return-void
.end method

.method public onReceiveValue(Ljava/lang/Object;)V
    .registers 4
    const-string v0, "\"exit\""
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :no
    iget-object v1, p0, Ldk/sefblood/karliekran/MainActivity$BackCb;->a:Landroid/app/Activity;
    invoke-virtual {v1}, Landroid/app/Activity;->finish()V
    :no
    return-void
.end method
