package com.masterworldvip.app;

import android.Manifest;
import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.NetworkRequest;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiManager;
import android.net.wifi.WifiNetworkSuggestion;
import android.os.Build;
import android.os.Bundle;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;

public class WifiControlActivity extends Activity {
    private static final int WIFI_PERMISSION_REQUEST = 4102;
    private static final int TEST_BYTES = 1_000_000;
    private static final String PREFS = "mwvip_smart_wifi";
    private static final String PREF_AUTO = "auto_connect_enabled";
    private static final String PREF_MODE = "connection_mode";
    private static final String MODE_WIFI = "phone_wifi";
    private static final String MODE_VIP = "vip_mobile_data";

    private WifiManager wifiManager;
    private ConnectivityManager connectivityManager;
    private LinearLayout networkList;
    private TextView statusView;
    private TextView connectionView;
    private TextView speedView;
    private Network boundWifiNetwork;
    private ConnectivityManager.NetworkCallback networkCallback;
    private ConnectivityManager.NetworkCallback cellularCallback;
    private Network boundCellularNetwork;
    private BroadcastReceiver scanReceiver;
    private boolean receiverRegistered;
    private boolean autoConnectRequested;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        wifiManager = (WifiManager) getApplicationContext().getSystemService(WIFI_SERVICE);
        connectivityManager = (ConnectivityManager) getSystemService(CONNECTIVITY_SERVICE);
        autoConnectRequested = isAutoConnectEnabled();
        buildScreen();
        registerScanReceiver();
        monitorWifiNetworks();
        requestWifiPermissionsAndScan();
    }

    private boolean isAutoConnectEnabled() {
        return getSharedPreferences(PREFS, MODE_PRIVATE).getBoolean(PREF_AUTO, false);
    }

    private void setAutoConnectEnabled(boolean enabled) {
        getSharedPreferences(PREFS, MODE_PRIVATE).edit().putBoolean(PREF_AUTO, enabled).apply();
    }

    private void buildScreen() {
        ScrollView scroll = new ScrollView(this);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(18), dp(18), dp(18), dp(28));
        root.setBackgroundColor(0xFF080D18);
        scroll.addView(root);

        root.addView(text("MW UNIVERSAL WI-FI", 22, 0xFFF1C86B, true));
        root.addView(text("MASTER WORLD VIP-এর Smart Wi-Fi", 14, 0xFFD0D8E4, false));
        statusView = text("Wi-Fi অনুমতি যাচাই হচ্ছে…", 14, 0xFFFFD98A, false);
        statusView.setPadding(0, dp(14), 0, dp(8));
        root.addView(statusView);
        connectionView = text("Smart Wi-Fi: বন্ধ", 13, 0xFFB9C6D8, false);
        root.addView(connectionView);
        speedView = text("Download speed: এখনো পরীক্ষা হয়নি", 13, 0xFFB9C6D8, false);
        speedView.setPadding(0, dp(6), 0, dp(10));
        root.addView(speedView);

        root.addView(text("সংযোগ পদ্ধতি নির্বাচন করুন", 17, 0xFFF1C86B, true));
        TextView modeWarning = text(
            "⚠️ গুরুত্বপূর্ণ: Phone Wi-Fi Mode ফোনের অনুমোদিত Wi-Fi ব্যবহার করে। MASTER WORLD VIP Smart Connection Mode অ্যাপের নিজস্ব সংযোগের জন্য Mobile Data চাইবে এবং আপনার মোবাইল ডেটা খরচ হতে পারে। Android-এর নিয়মে অ্যাপ ফোনের Wi-Fi রেডিও জোর করে বন্ধ করতে পারে না; অন্য অ্যাপের নেটওয়ার্কও পরিবর্তন করা হবে না।",
            13, 0xFFFFD98A, false);
        modeWarning.setPadding(0, dp(8), 0, dp(12));
        root.addView(modeWarning);

        Button phoneWifiMode = button("১. Phone Wi-Fi Mode চালু করুন");
        phoneWifiMode.setOnClickListener(v -> connectPhoneWifiMode());
        root.addView(phoneWifiMode);

        Button vipSmartMode = button("২. MASTER WORLD VIP Smart Connection চালু করুন");
        vipSmartMode.setOnClickListener(v -> connectVipMobileDataMode());
        root.addView(vipSmartMode);

        Button connect = button("Phone Wi-Fi Connect");
        connect.setOnClickListener(v -> {
            setAutoConnectEnabled(true);
            autoConnectRequested = true;
            statusView.setText("অনুমোদিত নেটওয়ার্ক খোঁজা হচ্ছে… ৫ সেকেন্ড লক্ষ্য; Android অনুমতি/নেটওয়ার্কের কারণে বেশি সময় লাগতে পারে।");
            requestWifiPermissionsAndScan();
        });
        root.addView(connect);

        Button disconnect = button("Disconnect");
        disconnect.setOnClickListener(v -> disconnectSmartWifi());
        root.addView(disconnect);

        Button scan = button("আশেপাশের Wi-Fi খুঁজুন");
        scan.setOnClickListener(v -> requestWifiPermissionsAndScan());
        root.addView(scan);

        Button speed = button("বর্তমান Wi-Fi-এর 1 MB Speed Test");
        speed.setOnClickListener(v -> runSpeedTest());
        root.addView(speed);

        TextView disclosure = text(
            "বিনামূল্যে ইন্টারনেট ব্যবহার করতে আশেপাশে ইন্টারনেট-যুক্ত Wi-Fi সংযোগ থাকতে হবে। শুধু খোলা বা আগে থেকে ফোনে অনুমোদিত নেটওয়ার্ক ব্যবহার করা যাবে; কোনো পাসওয়ার্ড ভাঙা বা বাইপাস করা হয় না।",
            13, 0xFFFFD98A, false);
        disclosure.setPadding(0, dp(14), 0, dp(10));
        root.addView(disclosure);

        TextView privacy = text(
            "গোপনীয়তা: Wi-Fi নাম ও সিগন্যাল এই ফোনেই দেখানো হয়। অ্যাপ কোনো Wi-Fi password নেয় না, সংরক্ষণ করে না, দেখায় না বা recovery করে না।",
            12, 0xFFB9C6D8, false);
        privacy.setPadding(0, 0, 0, dp(14));
        root.addView(privacy);

        root.addView(text("আশেপাশের নেটওয়ার্ক", 17, 0xFFF1C86B, true));
        networkList = new LinearLayout(this);
        networkList.setOrientation(LinearLayout.VERTICAL);
        root.addView(networkList);

        TextView footer = text(
            "Android 10 বা পরবর্তী সংস্করণে অ্যাপ খোলা Wi-Fi নেটওয়ার্কগুলো Android-কে Suggest করতে পারে। Android নিজেই অনুমোদন ও সংযোগ নিয়ন্ত্রণ করে; প্রথমবার system approval লাগতে পারে। পুরোনো Android-এ শুধু আগে থেকে সংযুক্ত/সেভ করা Wi-Fi ব্যবহার করা যাবে। ৫ সেকেন্ড বা সব ফোনে সংযোগের নিশ্চয়তা নেই।",
            12, 0xFFFFD98A, false);
        footer.setPadding(0, dp(18), 0, 0);
        root.addView(footer);

        Button close = button("ফিরে যান");
        close.setOnClickListener(v -> finish());
        root.addView(close);
        setContentView(scroll);
        updateConnectState();
    }

    private void updateConnectState() {
        String mode = getSharedPreferences(PREFS, MODE_PRIVATE).getString(PREF_MODE, MODE_WIFI);
        if (MODE_VIP.equals(mode)) {
            connectionView.setText("MASTER WORLD VIP Smart Connection: Mobile Data mode নির্বাচিত");
        } else {
            connectionView.setText(isAutoConnectEnabled()
                ? "Phone Wi-Fi Mode: Auto Connect চালু · অ্যাপে প্রবেশ করলে পুনরায় চেষ্টা করবে"
                : "Phone Wi-Fi Mode: Disconnect");
        }
    }

    private void requestWifiPermissionsAndScan() {
        List<String> missing = new ArrayList<>();
        if (Build.VERSION.SDK_INT >= 23 &&
            checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION) != PackageManager.PERMISSION_GRANTED) {
            missing.add(Manifest.permission.ACCESS_FINE_LOCATION);
        }
        if (Build.VERSION.SDK_INT >= 33 &&
            checkSelfPermission(Manifest.permission.NEARBY_WIFI_DEVICES) != PackageManager.PERMISSION_GRANTED) {
            missing.add(Manifest.permission.NEARBY_WIFI_DEVICES);
        }
        if (!missing.isEmpty()) {
            statusView.setText("Wi-Fi scan-এর জন্য Android permission প্রয়োজন। ফোনের অবস্থান সার্ভারে পাঠানো হবে না।");
            requestPermissions(missing.toArray(new String[0]), WIFI_PERMISSION_REQUEST);
            return;
        }
        scanNetworks();
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == WIFI_PERMISSION_REQUEST) {
            boolean granted = grantResults.length > 0;
            for (int result : grantResults) granted = granted && result == PackageManager.PERMISSION_GRANTED;
            if (granted) scanNetworks();
            else statusView.setText("Wi-Fi scan/nearby devices permission দেওয়া হয়নি।");
        }
    }

    @SuppressWarnings("deprecation")
    private void registerScanReceiver() {
        scanReceiver = new BroadcastReceiver() {
            @Override public void onReceive(Context context, Intent intent) {
                if (WifiManager.SCAN_RESULTS_AVAILABLE_ACTION.equals(intent.getAction())) renderScanResults();
            }
        };
        IntentFilter filter = new IntentFilter(WifiManager.SCAN_RESULTS_AVAILABLE_ACTION);
        if (Build.VERSION.SDK_INT >= 33) registerReceiver(scanReceiver, filter, Context.RECEIVER_NOT_EXPORTED);
        else registerReceiver(scanReceiver, filter);
        receiverRegistered = true;
    }

    @SuppressWarnings("deprecation")
    private void scanNetworks() {
        if (wifiManager == null || !wifiManager.isWifiEnabled()) {
            statusView.setText("ফোনের Wi-Fi বন্ধ। Android Settings থেকে Wi-Fi চালু করুন।");
            return;
        }
        statusView.setText("Wi-Fi scan চলছে… Android scan throttling প্রয়োগ করতে পারে।");
        if (!wifiManager.startScan()) {
            statusView.setText("নতুন scan শুরু করা যায়নি; সর্বশেষ scan result দেখানো হচ্ছে।");
            renderScanResults();
        }
    }

    @SuppressWarnings("deprecation")
    private void renderScanResults() {
        if (networkList == null) return;
        networkList.removeAllViews();
        try {
            List<ScanResult> results = new ArrayList<>(wifiManager.getScanResults());
            Collections.sort(results, Comparator.comparingInt((ScanResult item) -> item.level).reversed());
            if (results.isEmpty()) {
                networkList.addView(text("কোনো Wi-Fi ফলাফল পাওয়া যায়নি। Wi-Fi ও Location Services পরীক্ষা করুন।", 13, 0xFFB9C6D8, false));
                if (autoConnectRequested) {
                    autoConnectRequested = false;
                    connectUsingAvailableNetworks(results);
                }
                return;
            }
            for (ScanResult result : results) {
                String ssid = result.SSID == null ? "" : result.SSID.trim();
                if (ssid.isEmpty() || "<unknown ssid>".equalsIgnoreCase(ssid)) continue;
                addNetworkRow(result, ssid);
            }
            statusView.setText("পাওয়া নেটওয়ার্ক: " + networkList.getChildCount() + " · সিগন্যাল অনুযায়ী সাজানো");
            if (autoConnectRequested) {
                autoConnectRequested = false;
                connectUsingAvailableNetworks(results);
            }
        } catch (SecurityException error) {
            statusView.setText("Android Wi-Fi permission না থাকায় scan result পড়া যায়নি।");
        }
    }

    private void addNetworkRow(ScanResult result, String ssid) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(12), dp(10), dp(12), dp(10));
        card.setBackgroundColor(0xFF172235);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        params.setMargins(0, dp(6), 0, dp(6));
        card.setLayoutParams(params);
        int bars = WifiManager.calculateSignalLevel(result.level, 5);
        card.addView(text(ssid, 15, 0xFFFFE4A0, true));
        card.addView(text("Signal: " + bars + "/4 · " + result.level + " dBm · " + securityType(result.capabilities),
            12, 0xFFD0D8E4, false));
        networkList.addView(card);
    }

    private String securityType(String capabilities) {
        String value = capabilities == null ? "" : capabilities.toUpperCase(Locale.ROOT);
        if (value.contains("EAP")) return "Enterprise";
        if (value.contains("SAE")) return "WPA3";
        if (value.contains("PSK")) return "WPA/WPA2";
        if (value.contains("WEP")) return "WEP";
        if (value.contains("OWE")) return "Enhanced Open";
        return "Open";
    }

    private void connectPhoneWifiMode() {\n        releaseCellularMode();\n        getSharedPreferences(PREFS, MODE_PRIVATE).edit().putString(PREF_MODE, MODE_WIFI).apply();\n        setAutoConnectEnabled(true);\n        autoConnectRequested = true;\n        statusView.setText("Phone Wi-Fi Mode নির্বাচিত। Android-এর Wi-Fi Settings ও অনুমোদন অনুযায়ী সংযোগ হবে।");\n        requestWifiPermissionsAndScan();\n    }\n\n    private void connectVipMobileDataMode() {\n        if (connectivityManager == null || Build.VERSION.SDK_INT < 21) {\n            statusView.setText("এই Android সংস্করণে Mobile Data network request সমর্থিত নয়।");\n            return;\n        }\n        setAutoConnectEnabled(false);\n        autoConnectRequested = false;\n        releaseCellularMode();\n        getSharedPreferences(PREFS, MODE_PRIVATE).edit().remove(PREF_MODE).apply();\n        if (connectivityManager != null) connectivityManager.bindProcessToNetwork(null);\n        if (networkCallback != null) {\n            try { connectivityManager.unregisterNetworkCallback(networkCallback); } catch (Exception ignored) { }\n            networkCallback = null;\n        }\n        getSharedPreferences(PREFS, MODE_PRIVATE).edit().putString(PREF_MODE, MODE_VIP).apply();\n        connectionView.setText("MASTER WORLD VIP Smart Connection: Mobile Data খোঁজা হচ্ছে…");\n        statusView.setText("Mobile Data সংযোগের অনুমতি চাওয়া হচ্ছে। ডেটা চার্জ হতে পারে; ফোনের Wi-Fi বন্ধ করা হবে না।");\n        cellularCallback = new ConnectivityManager.NetworkCallback() {\n            @Override public void onAvailable(Network network) {\n                NetworkCapabilities caps = connectivityManager.getNetworkCapabilities(network);\n                if (caps != null && caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)) {\n                    boundCellularNetwork = network;\n                    connectivityManager.bindProcessToNetwork(network);\n                    runOnUiThread(() -> {\n                        connectionView.setText("MASTER WORLD VIP Smart Connection: Mobile Data সংযুক্ত");\n                        statusView.setText("এই অ্যাপের network request Mobile Data-তে bind হয়েছে। মোবাইল ডেটা খরচ হবে; Android Wi-Fi ও অন্য অ্যাপ অপরিবর্তিত।");\n                    });\n                }\n            }\n            @Override public void onCapabilitiesChanged(Network network, NetworkCapabilities caps) {\n                if (network.equals(boundCellularNetwork) && caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED)) {\n                    runOnUiThread(() -> statusView.setText("Mobile Data Internet validation সফল। MASTER WORLD VIP-এর নিজস্ব request এই network ব্যবহার করবে।"));\n                }\n            }\n            @Override public void onLost(Network network) {\n                if (network.equals(boundCellularNetwork)) {\n                    boundCellularNetwork = null;\n                    connectivityManager.bindProcessToNetwork(null);\n                    runOnUiThread(() -> {\n                        connectionView.setText("VIP Smart Connection বিচ্ছিন্ন · System default restored");\n                        statusView.setText("Mobile Data সংযোগ হারিয়েছে। ফোনের Wi-Fi/অন্য অ্যাপের সংযোগ অপরিবর্তিত।");\n                    });\n                }\n            }\n            @Override public void onUnavailable() {\n                runOnUiThread(() -> statusView.setText("Mobile Data network পাওয়া যায়নি। Mobile Data চালু আছে কি না ও অপারেটরের সংযোগ পরীক্ষা করুন।"));\n            }\n        };\n        try {\n            NetworkRequest request = new NetworkRequest.Builder()\n                .addTransportType(NetworkCapabilities.TRANSPORT_CELLULAR)\n                .addCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)\n                .build();\n            connectivityManager.requestNetwork(request, cellularCallback, 20000);\n        } catch (Exception error) {\n            releaseCellularMode();\n            statusView.setText("Android Mobile Data network request গ্রহণ করেনি। ফোনের Network Settings পরীক্ষা করুন।");\n        }\n        updateConnectState();\n    }\n\n    private void releaseCellularMode() {\n        if (connectivityManager != null) {\n            connectivityManager.bindProcessToNetwork(null);\n            if (cellularCallback != null) {\n                try { connectivityManager.unregisterNetworkCallback(cellularCallback); } catch (Exception ignored) { }\n            }\n        }\n        cellularCallback = null;\n        boundCellularNetwork = null;\n    }\n\n    private void connectUsingAvailableNetworks(List<ScanResult> results) {
        if (bindCurrentValidatedWifi()) {
            statusView.setText("আগে থেকে সংযুক্ত ও Internet-validated Wi-Fi-তে MASTER WORLD VIP bind হয়েছে।");
            updateConnectState();
            return;
        }
        if (Build.VERSION.SDK_INT < 29) {
            statusView.setText("এই Android সংস্করণে নতুন Wi-Fi auto-suggestion সমর্থিত নয়। আগে থেকে অনুমোদিত Wi-Fi-তে ফোনটি সংযুক্ত করুন।");
            return;
        }
        List<WifiNetworkSuggestion> suggestions = new ArrayList<>();
        for (ScanResult result : results) {
            String ssid = result.SSID == null ? "" : result.SSID.trim();
            String caps = result.capabilities == null ? "" : result.capabilities.toUpperCase(Locale.ROOT);
            boolean open = !ssid.isEmpty() && !caps.contains("PSK") && !caps.contains("SAE")
                && !caps.contains("EAP") && !caps.contains("WEP") && !caps.contains("OWE");
            if (open && suggestions.size() < 5) {
                suggestions.add(new WifiNetworkSuggestion.Builder().setSsid(ssid).build());
            }
        }
        if (suggestions.isEmpty()) {
            statusView.setText("কোনো খোলা Wi-Fi পাওয়া যায়নি। আগে থেকে ফোনে সেভ/অনুমোদিত Wi-Fi সংযুক্ত থাকলে সেটি ব্যবহার করা যাবে; পাসওয়ার্ড চাওয়া বা bypass করা হবে না।");
            return;
        }
        try {
            int result = wifiManager.addNetworkSuggestions(suggestions);
            if (result == WifiManager.STATUS_NETWORK_SUGGESTIONS_SUCCESS) {
                statusView.setText("সেরা সিগন্যালের খোলা Wi-Fi Android-কে Suggest করা হয়েছে। System approval ও network availability অনুযায়ী সংযোগ হবে; ৫ সেকেন্ড নিশ্চিত নয়।");
            } else {
                statusView.setText("Android Wi-Fi suggestion গ্রহণ করেনি (code " + result + ")। Wi-Fi Settings-এ অনুমতি পরীক্ষা করুন।");
            }
        } catch (SecurityException error) {
            statusView.setText("Android Wi-Fi suggestion permission পাওয়া যায়নি।");
        }
    }

    private void monitorWifiNetworks() {
        if (connectivityManager == null) return;
        networkCallback = new ConnectivityManager.NetworkCallback() {
            @Override public void onAvailable(Network network) { updateBoundNetwork(network); }
            @Override public void onCapabilitiesChanged(Network network, NetworkCapabilities caps) {
                if (isValidatedWifi(caps)) {
                    boundWifiNetwork = network;
                    connectivityManager.bindProcessToNetwork(network);
                    runOnUiThread(() -> {
                        connectionView.setText("Connected · MASTER WORLD VIP process Wi-Fi-তে bind হয়েছে");
                        statusView.setText("Internet-validated Wi-Fi সংযোগ পাওয়া গেছে।");
                    });
                }
            }
            @Override public void onLost(Network network) {
                if (network.equals(boundWifiNetwork)) {
                    boundWifiNetwork = null;
                    connectivityManager.bindProcessToNetwork(null);
                    runOnUiThread(() -> connectionView.setText("Wi-Fi সংযোগ হারিয়েছে · Android default network restored"));
                }
            }
        };
        try {
            NetworkRequest request = new NetworkRequest.Builder()
                .addTransportType(NetworkCapabilities.TRANSPORT_WIFI)
                .addCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
                .build();
            connectivityManager.registerNetworkCallback(request, networkCallback);
        } catch (Exception error) {
            connectionView.setText("এই ফোনে Wi-Fi network callback সমর্থিত নয়।");
        }
    }

    private boolean isValidatedWifi(NetworkCapabilities caps) {
        return caps != null
            && caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI)
            && caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
            && caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED);
    }

    private void updateBoundNetwork(Network network) {
        NetworkCapabilities caps = connectivityManager.getNetworkCapabilities(network);
        if (isValidatedWifi(caps) && isAutoConnectEnabled()) {
            boundWifiNetwork = network;
            connectivityManager.bindProcessToNetwork(network);
            runOnUiThread(() -> connectionView.setText("Connected · MASTER WORLD VIP process Wi-Fi-তে bind হয়েছে"));
        }
    }

    private boolean bindCurrentValidatedWifi() {
        if (connectivityManager == null || Build.VERSION.SDK_INT < 23) return false;
        Network active = connectivityManager.getActiveNetwork();
        NetworkCapabilities caps = active == null ? null : connectivityManager.getNetworkCapabilities(active);
        if (isValidatedWifi(caps)) {
            boundWifiNetwork = active;
            connectivityManager.bindProcessToNetwork(active);
            connectionView.setText("Connected · MASTER WORLD VIP process Wi-Fi-তে bind হয়েছে");
            return true;
        }
        return false;
    }

    private void disconnectSmartWifi() {
        setAutoConnectEnabled(false);
        releaseCellularMode();
        getSharedPreferences(PREFS, MODE_PRIVATE).edit().remove(PREF_MODE).apply();
        autoConnectRequested = false;
        if (Build.VERSION.SDK_INT >= 29 && wifiManager != null) {
            try { wifiManager.removeNetworkSuggestions(Collections.emptyList()); }
            catch (Exception ignored) { }
        }
        if (connectivityManager != null) connectivityManager.bindProcessToNetwork(null);
        boundWifiNetwork = null;
        connectionView.setText("Smart Wi-Fi: Disconnect · Android-এর system Wi-Fi অপরিবর্তিত");
        statusView.setText("MASTER WORLD VIP-এর Smart Wi-Fi auto-connect বন্ধ হয়েছে। ফোনের Wi-Fi ও অন্য অ্যাপের সংযোগ অপরিবর্তিত থাকবে।");
        updateConnectState();
    }

    private void runSpeedTest() {
        final Network network = boundCellularNetwork != null ? boundCellularNetwork : boundWifiNetwork;
        if (network == null) {
            speedView.setText("Speed Test: Phone Wi-Fi বা VIP Mobile Data সংযোগ পাওয়া যায়নি।");
            return;
        }
        speedView.setText("1 MB download speed test চলছে… প্রায় 1 MB ডেটা লাগবে।");
        new Thread(() -> {
            long started = System.nanoTime();
            int total = 0;
            java.net.HttpURLConnection connection = null;
            try {
                java.net.URL url = new java.net.URL("https://speed.cloudflare.com/__down?bytes=" + TEST_BYTES);
                connection = (java.net.HttpURLConnection) network.openConnection(url);
                connection.setConnectTimeout(10000);
                connection.setReadTimeout(15000);
                connection.setUseCaches(false);
                try (java.io.InputStream input = connection.getInputStream()) {
                    byte[] buffer = new byte[8192];
                    int count;
                    while ((count = input.read(buffer)) != -1) total += count;
                }
                double seconds = Math.max(0.001, (System.nanoTime() - started) / 1_000_000_000.0);
                double mbps = (total * 8.0) / seconds / 1_000_000.0;
                String result = String.format(Locale.US, "Measured download: %.2f Mbps · %d KB · %.2f sec",
                    mbps, total / 1024, seconds);
                runOnUiThread(() -> speedView.setText(result));
            } catch (Exception error) {
                runOnUiThread(() -> speedView.setText("Speed Test ব্যর্থ: নির্বাচিত সংযোগে Internet নেই বা test server-এ পৌঁছানো যায়নি।"));
            } finally {
                if (connection != null) connection.disconnect();
            }
        }, "mwvip-wifi-speed-test").start();
    }

    @Override
    protected void onResume() {
        super.onResume();
        String mode = getSharedPreferences(PREFS, MODE_PRIVATE).getString(PREF_MODE, MODE_WIFI);
        if (MODE_VIP.equals(mode)) connectVipMobileDataMode();
        else {
            if (networkCallback == null) monitorWifiNetworks();
            if (isAutoConnectEnabled()) bindCurrentValidatedWifi();
        }
    }

    @Override
    protected void onUserLeaveHint() {
        super.onUserLeaveHint();
        if (connectivityManager != null) connectivityManager.bindProcessToNetwork(null);
        boundWifiNetwork = null;
    }

    @Override
    protected void onStop() {
        super.onStop();
        if (connectivityManager != null) connectivityManager.bindProcessToNetwork(null);
        boundWifiNetwork = null;
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        if (receiverRegistered) {
            try { unregisterReceiver(scanReceiver); } catch (Exception ignored) { }
            receiverRegistered = false;
        }
        if (networkCallback != null && connectivityManager != null) {
            try { connectivityManager.unregisterNetworkCallback(networkCallback); } catch (Exception ignored) { }
        }
        if (connectivityManager != null) connectivityManager.bindProcessToNetwork(null);
    }

    private TextView text(String value, int size, int color, boolean bold) {
        TextView view = new TextView(this);
        view.setText(value);
        view.setTextSize(size);
        view.setTextColor(color);
        if (bold) view.setTypeface(null, android.graphics.Typeface.BOLD);
        return view;
    }

    private Button button(String label) {
        Button view = new Button(this);
        view.setText(label);
        view.setAllCaps(false);
        view.setTextColor(0xFF171006);
        view.setBackgroundTintList(android.content.res.ColorStateList.valueOf(0xFFF1C86B));
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        params.setMargins(0, dp(7), 0, dp(7));
        view.setLayoutParams(params);
        return view;
    }

    private int dp(int value) {
        return (int) (value * getResources().getDisplayMetrics().density + 0.5f);
    }
}
