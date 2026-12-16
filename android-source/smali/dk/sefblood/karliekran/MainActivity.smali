.class public Ldk/sefblood/karliekran/MainActivity;
.super Landroid/app/Activity;

.field private web:Landroid/webkit/WebView;

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/16 v1, 0x480
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    new-instance v0, Landroid/webkit/WebView;
    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Ldk/sefblood/karliekran/MainActivity;->web:Landroid/webkit/WebView;

    const/high16 v1, -0x1000000
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;
    move-result-object v1
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setAllowFileAccessFromFileURLs(Z)V
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V
    const/4 v3, 0x0
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V
    const/4 v3, 0x0
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    new-instance v3, Ldk/sefblood/karliekran/MainActivity$Client;
    invoke-direct {v3, p0}, Ldk/sefblood/karliekran/MainActivity$Client;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    new-instance v3, Landroid/webkit/WebChromeClient;
    invoke-direct {v3}, Landroid/webkit/WebChromeClient;-><init>()V
    invoke-virtual {v0, v3}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V
    const/4 v1, 0x2
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOverScrollMode(I)V
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 0x1a
    if-lt v1, v2, :nofh
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setDefaultFocusHighlightEnabled(Z)V
    :nofh
    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    const-string v1, "file:///android_asset/index.html"
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    return-void
.end method

.method protected onPause()V
    .registers 3
    invoke-super {p0}, Landroid/app/Activity;->onPause()V
    iget-object v0, p0, Ldk/sefblood/karliekran/MainActivity;->web:Landroid/webkit/WebView;
    if-eqz v0, :done
    const-string v1, "KE_act('pause')"
    const/4 p0, 0x0
    invoke-virtual {v0, v1, p0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :done
    return-void
.end method

.method protected onResume()V
    .registers 3
    invoke-super {p0}, Landroid/app/Activity;->onResume()V
    iget-object v0, p0, Ldk/sefblood/karliekran/MainActivity;->web:Landroid/webkit/WebView;
    if-eqz v0, :done
    const-string v1, "KE_act('resume')"
    const/4 p0, 0x0
    invoke-virtual {v0, v1, p0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :done
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 7
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v0

    const/4 v1, 0x4
    if-ne v0, v1, :notback
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I
    move-result v2
    if-nez v2, :consumed
    iget-object v3, p0, Ldk/sefblood/karliekran/MainActivity;->web:Landroid/webkit/WebView;
    if-nez v3, :hasweb
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    goto :consumed
    :hasweb
    new-instance v4, Ldk/sefblood/karliekran/MainActivity$BackCb;
    invoke-direct {v4, p0}, Ldk/sefblood/karliekran/MainActivity$BackCb;-><init>(Landroid/app/Activity;)V
    const-string v1, "(window.KE_back?KE_back():'exit')"
    invoke-virtual {v3, v1, v4}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    goto :consumed

    :notback
    const/4 v1, 0x0
    sparse-switch v0, :keys
    goto :check

    :k_d0
    const-string v1, "KE_act('d0')"
    goto :check
    :k_d1
    const-string v1, "KE_act('d1')"
    goto :check
    :k_d2
    const-string v1, "KE_act('d2')"
    goto :check
    :k_d3
    const-string v1, "KE_act('d3')"
    goto :check
    :k_d4
    const-string v1, "KE_act('d4')"
    goto :check
    :k_d5
    const-string v1, "KE_act('d5')"
    goto :check
    :k_d6
    const-string v1, "KE_act('d6')"
    goto :check
    :k_d7
    const-string v1, "KE_act('d7')"
    goto :check
    :k_d8
    const-string v1, "KE_act('d8')"
    goto :check
    :k_d9
    const-string v1, "KE_act('d9')"
    goto :check
    :k_last
    const-string v1, "KE_act('last')"
    goto :check
    :k_up
    const-string v1, "KE_act('up')"
    goto :check
    :k_down
    const-string v1, "KE_act('down')"
    goto :check
    :k_chup
    const-string v1, "KE_act('chUp')"
    goto :check
    :k_chdown
    const-string v1, "KE_act('chDown')"
    goto :check
    :k_left
    const-string v1, "KE_act('left')"
    goto :check
    :k_right
    const-string v1, "KE_act('right')"
    goto :check
    :k_ok
    const-string v1, "KE_act('ok')"
    goto :check
    :k_menu
    const-string v1, "KE_act('menu')"
    goto :check
    :k_guide
    const-string v1, "KE_act('guide')"
    goto :check
    :k_info
    const-string v1, "KE_act('info')"
    goto :check
    :k_crt
    const-string v1, "KE_act('crt')"
    goto :check
    :k_full
    const-string v1, "KE_act('full')"
    goto :check

    :check
    if-eqz v1, :pass
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I
    move-result v2
    if-nez v2, :consumed
    iget-object v3, p0, Ldk/sefblood/karliekran/MainActivity;->web:Landroid/webkit/WebView;
    if-eqz v3, :consumed
    const/4 v4, 0x0
    invoke-virtual {v3, v1, v4}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :consumed
    const/4 v0, 0x1
    return v0

    :pass
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    return v0

    :keys
    .sparse-switch
        0x7 -> :k_d0
        0x8 -> :k_d1
        0x9 -> :k_d2
        0xa -> :k_d3
        0xb -> :k_d4
        0xc -> :k_d5
        0xd -> :k_d6
        0xe -> :k_d7
        0xf -> :k_d8
        0x10 -> :k_d9
        0x13 -> :k_up
        0x14 -> :k_down
        0x15 -> :k_left
        0x16 -> :k_right
        0x17 -> :k_ok
        0x29 -> :k_menu
        0x3e -> :k_menu
        0x42 -> :k_ok
        0x52 -> :k_menu
        0x55 -> :k_menu
        0x5c -> :k_chup
        0x5d -> :k_chdown
        0x60 -> :k_ok
        0x6c -> :k_menu
        0x7e -> :k_menu
        0x7f -> :k_menu
        0x90 -> :k_d0
        0x91 -> :k_d1
        0x92 -> :k_d2
        0x93 -> :k_d3
        0x94 -> :k_d4
        0x95 -> :k_d5
        0x96 -> :k_d6
        0x97 -> :k_d7
        0x98 -> :k_d8
        0x99 -> :k_d9
        0xa0 -> :k_ok
        0xa5 -> :k_info
        0xa6 -> :k_chup
        0xa7 -> :k_chdown
        0xac -> :k_guide
        0xb0 -> :k_menu
        0xb7 -> :k_guide
        0xb8 -> :k_crt
        0xb9 -> :k_info
        0xba -> :k_full
        0xe5 -> :k_last
    .end sparse-switch
.end method
