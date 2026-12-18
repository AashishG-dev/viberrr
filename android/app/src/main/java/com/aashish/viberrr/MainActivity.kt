package com.aashish.viberrr

import android.Manifest
import android.annotation.SuppressLint
import android.graphics.Color
import android.os.Build
import android.os.Bundle
import android.view.ViewGroup
import android.webkit.WebChromeClient
import android.webkit.WebResourceRequest
import android.webkit.WebResourceResponse
import android.webkit.WebSettings
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.activity.ComponentActivity
import androidx.activity.SystemBarStyle
import androidx.activity.compose.BackHandler
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.systemBarsPadding
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color as ComposeColor
import androidx.compose.ui.viewinterop.AndroidView
import androidx.webkit.WebViewAssetLoader

class MainActivity : ComponentActivity() {

    private var webViewInstance: WebView? = null
    private lateinit var nativeBridge: ViberrNativeBridge

    private val notificationPermLauncher = registerForActivityResult(
        ActivityResultContracts.RequestPermission()
    ) { }

    private val audioPickerLauncher = registerForActivityResult(
        ActivityResultContracts.OpenMultipleDocuments()
    ) { uris ->
        uris.forEach { uri -> nativeBridge.importLocalUri(uri) }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        MediaPlaybackService.ensureChannels(this)

        nativeBridge = ViberrNativeBridge(
            context = this,
            onRequestNotificationPermission = {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                    notificationPermLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
                }
            },
            onPickLocalAudio = {
                runOnUiThread {
                    audioPickerLauncher.launch(arrayOf("audio/*"))
                }
            },
            onNotifyJsOfflineUpdated = {
                runOnUiThread {
                    webViewInstance?.evaluateJavascript(
                        "window.__viberrOfflineUpdated && window.__viberrOfflineUpdated();",
                        null
                    )
                }
            },
            onNotifyDownloadProgress = { progressJson ->
                runOnUiThread {
                    webViewInstance?.evaluateJavascript(
                        "window.__viberrDownloadProgress && window.__viberrDownloadProgress($progressJson);",
                        null
                    )
                }
            }
        )

        MediaPlaybackService.onMediaAction = { action, pos ->
            runOnUiThread {
                webViewInstance?.onResume()
                webViewInstance?.resumeTimers()
                val arg = pos?.toString() ?: "null"
                webViewInstance?.evaluateJavascript(
                    "window.__viberrNativeAction && window.__viberrNativeAction('$action', $arg);",
                    null
                )
            }
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            if (!nativeBridge.hasNotificationPermission()) {
                notificationPermLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
            }
        }

        enableEdgeToEdge(
            statusBarStyle = SystemBarStyle.dark(Color.parseColor("#09090B")),
            navigationBarStyle = SystemBarStyle.dark(Color.parseColor("#09090B"))
        )

        setContent {
            MaterialTheme(
                colorScheme = darkColorScheme(
                    background = ComposeColor(0xFF09090B),
                    surface = ComposeColor(0xFF111114)
                )
            ) {
                ViberrrApp(
                    bridge = nativeBridge,
                    onWebViewReady = { webViewInstance = it }
                )
            }
        }
    }

    override fun onPause() {
        super.onPause()
        // Keep JS timers & audio active in background when media session is active
        if (!MediaPlaybackService.isCurrentlyPlaying && !MediaPlaybackService.hasActiveSession) {
            webViewInstance?.onPause()
        }
    }

    override fun onResume() {
        super.onResume()
        webViewInstance?.onResume()
        webViewInstance?.resumeTimers()
    }
}

@SuppressLint("SetJavaScriptEnabled")
@Composable
fun ViberrrApp(
    bridge: ViberrNativeBridge,
    onWebViewReady: (WebView) -> Unit
) {
    var webViewRef by remember { mutableStateOf<WebView?>(null) }
    var isLoading by remember { mutableStateOf(true) }

    BackHandler(enabled = webViewRef?.canGoBack() == true) {
        webViewRef?.goBack()
    }

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(ComposeColor(0xFF09090B))
            .systemBarsPadding()
    ) {
        AndroidView(
            modifier = Modifier.fillMaxSize(),
            factory = { context ->
                val assetLoader = WebViewAssetLoader.Builder()
                    .addPathHandler(
                        "/offline/",
                        WebViewAssetLoader.InternalStoragePathHandler(context, bridge.offlineDir)
                    )
                    .addPathHandler("/", WebViewAssetLoader.AssetsPathHandler(context))
                    .build()

                WebView(context).apply {
                    layoutParams = ViewGroup.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT
                    )
                    setBackgroundColor(Color.parseColor("#09090B"))

                    settings.apply {
                        javaScriptEnabled = true
                        domStorageEnabled = true
                        databaseEnabled = true
                        mediaPlaybackRequiresUserGesture = false
                        mixedContentMode = WebSettings.MIXED_CONTENT_COMPATIBILITY_MODE
                        allowFileAccess = false
                        allowContentAccess = true
                    }

                    addJavascriptInterface(bridge, "ViberrNative")

                    webChromeClient = WebChromeClient()
                    webViewClient = object : WebViewClient() {
                        override fun shouldInterceptRequest(
                            view: WebView,
                            request: WebResourceRequest
                        ): WebResourceResponse? {
                            return assetLoader.shouldInterceptRequest(request.url)
                        }

                        override fun onPageFinished(view: WebView?, url: String?) {
                            super.onPageFinished(view, url)
                            isLoading = false
                        }
                    }

                    loadUrl("https://appassets.androidplatform.net/index.html")
                    webViewRef = this
                    onWebViewReady(this)
                }
            },
            update = { webView ->
                webViewRef = webView
            }
        )

        if (isLoading) {
            CircularProgressIndicator(
                modifier = Modifier.align(Alignment.Center),
                color = ComposeColor.White
            )
        }
    }
}
