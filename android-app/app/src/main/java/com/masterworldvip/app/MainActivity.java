package com.masterworldvip.app;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.view.Gravity;
import android.widget.Button;
import android.widget.FrameLayout;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.webkit.JavascriptInterface;

public class MainActivity extends Activity {
    private static final String APP_URL =
        "https://rakib12301111-droid.github.io/master-world-vip/";
    private static final String APP_HOST = "rakib12301111-droid.github.io";
    private WebView webView;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setStatusBarColor(Color.rgb(11, 18, 32));
        getWindow().setNavigationBarColor(Color.rgb(11, 18, 32));

        webView = new WebView(this);
        webView.setBackgroundColor(Color.rgb(11, 18, 32));
        WebSettings settings = webView.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setDatabaseEnabled(true);
        settings.setLoadsImagesAutomatically(true);
        settings.setSupportZoom(false);
        settings.setBuiltInZoomControls(false);
        settings.setDisplayZoomControls(false);
        settings.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        webView.setWebChromeClient(new WebChromeClient());
        webView.addJavascriptInterface(new NativeWifiBridge(), "MWNativeWifi");
        webView.setWebViewClient(new WebViewClient() {
            @Override
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                Uri uri = request.getUrl();
                String scheme = uri.getScheme() == null ? "" : uri.getScheme();
                String host = uri.getHost() == null ? "" : uri.getHost();
                if ("https".equalsIgnoreCase(scheme) && APP_HOST.equalsIgnoreCase(host)) {
                    return false;
                }
                try {
                    startActivity(new Intent(Intent.ACTION_VIEW, uri));
                } catch (Exception ignored) {
                    // Leave unsupported links inside the WebView fallback.
                    return false;
                }
                return true;
            }
        });
        FrameLayout appFrame = new FrameLayout(this);
        appFrame.addView(webView, new FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));

        Button wifiShortcut = new Button(this);
        wifiShortcut.setText("MW Smart Wi-Fi");
        wifiShortcut.setAllCaps(false);
        wifiShortcut.setTextColor(Color.rgb(25, 18, 7));
        wifiShortcut.setBackgroundTintList(android.content.res.ColorStateList.valueOf(Color.rgb(241, 200, 107)));
        wifiShortcut.setOnClickListener(v -> startActivity(new Intent(MainActivity.this, WifiControlActivity.class)));
        FrameLayout.LayoutParams wifiParams = new FrameLayout.LayoutParams(
            FrameLayout.LayoutParams.WRAP_CONTENT, FrameLayout.LayoutParams.WRAP_CONTENT,
            Gravity.BOTTOM | Gravity.END);
        wifiParams.setMargins(0, 0, 18, 22);
        appFrame.addView(wifiShortcut, wifiParams);

        setContentView(appFrame);
        webView.loadUrl(APP_URL);
    }

    private final class NativeWifiBridge {
        @JavascriptInterface
        public void openWifiManager() {
            runOnUiThread(() -> {
                Uri current = Uri.parse(webView.getUrl() == null ? "" : webView.getUrl());
                if ("https".equalsIgnoreCase(current.getScheme()) && APP_HOST.equalsIgnoreCase(current.getHost())) {
                    startActivity(new Intent(MainActivity.this, WifiControlActivity.class));
                }
            });
        }
    }

    @Override
    public void onBackPressed() {
        if (webView != null && webView.canGoBack()) {
            webView.goBack();
        } else {
            super.onBackPressed();
        }
    }
}
