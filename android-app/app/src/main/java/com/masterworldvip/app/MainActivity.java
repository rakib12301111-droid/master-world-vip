package com.masterworldvip.app;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.webkit.JavascriptInterface;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

import java.net.HttpURLConnection;
import java.net.URL;

public class MainActivity extends Activity {
    private static final String APP_URL =
        "https://rakib12301111-droid.github.io/master-world-vip/";
    private static final String APP_HOST = "rakib12301111-droid.github.io";
    private static final String WIFI_PREFS = "mwvip_smart_wifi";
    private static final String WIFI_AUTO = "auto_connect_enabled";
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
                if ("https".equalsIgnoreCase(scheme) && APP_HOST.equalsIgnoreCase(host)) return false;
                try {
                    startActivity(new Intent(Intent.ACTION_VIEW, uri));
                } catch (Exception ignored) {
                    return false;
                }
                return true;
            }
        });
        setContentView(webView);
        webView.loadUrl(APP_URL);
    }

    private final class NativeWifiBridge {
        @JavascriptInterface
        public void openWifiManager(String accessToken, String supabaseUrl, String anonKey) {
            openAfterSessionCheck(accessToken, supabaseUrl, anonKey, false);
        }

        @JavascriptInterface
        public void resumeWifiManager(String accessToken, String supabaseUrl, String anonKey) {
            openAfterSessionCheck(accessToken, supabaseUrl, anonKey, true);
        }
    }

    private void openAfterSessionCheck(String accessToken, String supabaseUrl, String anonKey, boolean resumeOnly) {
        new Thread(() -> {
            if (resumeOnly && !getSharedPreferences(WIFI_PREFS, MODE_PRIVATE).getBoolean(WIFI_AUTO, false)) return;
            if (!isAuthenticatedSupabaseSession(accessToken, supabaseUrl, anonKey)) return;
            runOnUiThread(() -> {
                if (isFinishing() || isDestroyed()) return;
                startActivity(new Intent(MainActivity.this, WifiControlActivity.class));
            });
        }, "mwvip-wifi-session-check").start();
    }

    private boolean isAuthenticatedSupabaseSession(String accessToken, String supabaseUrl, String anonKey) {
        if (accessToken == null || accessToken.trim().isEmpty()
            || anonKey == null || anonKey.trim().isEmpty()
            || supabaseUrl == null || !supabaseUrl.startsWith("https://")) return false;
        HttpURLConnection connection = null;
        try {
            Uri base = Uri.parse(supabaseUrl);
            String host = base.getHost();
            if (host == null || !host.endsWith(".supabase.co")) return false;
            URL url = new URL(supabaseUrl.replaceAll("/+$", "") + "/auth/v1/user");
            connection = (HttpURLConnection) url.openConnection();
            connection.setRequestMethod("GET");
            connection.setConnectTimeout(8000);
            connection.setReadTimeout(8000);
            connection.setRequestProperty("apikey", anonKey);
            connection.setRequestProperty("Authorization", "Bearer " + accessToken);
            connection.setUseCaches(false);
            return connection.getResponseCode() == HttpURLConnection.HTTP_OK;
        } catch (Exception ignored) {
            return false;
        } finally {
            if (connection != null) connection.disconnect();
        }
    }

    @Override
    public void onBackPressed() {
        if (webView != null && webView.canGoBack()) webView.goBack();
        else super.onBackPressed();
    }
}
