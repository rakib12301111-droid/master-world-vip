package com.masterworldvip.app;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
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
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;

public class WifiControlActivity extends Activity {
    private static final int WIFI_PERMISSION_REQUEST = 4102;
    private static final int TEST_BYTES = 1_000_000;

    private WifiManager wifiManager;
    private ConnectivityManager connectivityManager;
    private LinearLayout networkList;
    private TextView statusView;
    private TextView connectionView;
    private TextView speedView;
    private Network boundWifiNetwork;
    private ConnectivityManager.NetworkCallback networkCallback;
    private BroadcastReceiver scanReceiver;
    private boolean receiverRegistered;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        wifiManager = (WifiManager) getApplicationContext().getSystemService(WIFI_SERVICE);
        connectivityManager = (ConnectivityManager) getSystemService(CONNECTIVITY_SERVICE);
        buildScreen();
        registerScanReceiver();
        monitorAppNetwork();
        requestWifiPermissionsAndScan();
    }

    private void buildScreen() {
        ScrollView scroll = new ScrollView(this);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(18), dp(18), dp(18), dp(28));
        root.setBackgroundColor(0xFF080D18);
        scroll.addView(root);

        TextView title = text("MW UNIVERSAL WI-FI", 22, 0xFFF1C86B, true);
        root.addView(title);
        root.addView(text("শুধু MASTER WORLD VIP অ্যাপের নেটওয়ার্ক ব্যবহারের জন্য", 13, 0xFFD0D8E4, false));

        statusView = text("Wi-Fi অনুমতি যাচাই হচ্ছে…", 14, 0xFFFFD98A, false);
        statusView.setPadding(0, dp(14), 0, dp(8));
        root.addView(statusView);

        connectionView = text("App network binding: not connected", 13, 0xFFB9C6D8, false);
        root.addView(connectionView);
        speedView = text("Download speed: not tested", 13, 0xFFB9C6D8, false);
        speedView.setPadding(0, dp(6), 0, dp(10));
        root.addView(speedView);

        Button scan = button("আশেপাশের Wi-Fi খুঁজুন");
        scan.setOnClickListener(v -> requestWifiPermissionsAndScan());
        root.addView(scan);

        Button speed = button("বর্তমান Wi-Fi-এর 1 MB Speed Test");
        speed.setOnClickListener(v -> runSpeedTest());
        root.addView(speed);

        Button remove = button("MW VIP-এর Wi-Fi Auto-Connect তালিকা মুছুন");
        remove.setOnClickListener(v -> removeSuggestions());
        root.addView(remove);

        TextView disclosure = text(
            "গোপনীয়তা: Wi-Fi নাম ও সিগন্যাল এই ফোনেই দেখানো হয়। পাসওয়ার্ড অ্যাপে দেখানো, সংরক্ষণ বা recovery করা হয় না; নিরাপদ নেটওয়ার্কে যোগ করার সময় masked input থেকে Android-এর Wi-Fi সিস্টেমে দেওয়া হয়। Android নিজস্বভাবে credential পরিচালনা করতে পারে। অ্যাপ কোনো পাসওয়ার্ড বের করে না।",
            12, 0xFFB9C6D8, false);
        disclosure.setPadding(0, dp(14), 0, dp(14));
        root.addView(disclosure);

        root.addView(text("আশেপাশের নেটওয়ার্ক", 17, 0xFFF1C86B, true));
        networkList = new LinearLayout(this);
        networkList.setOrientation(LinearLayout.VERTICAL);
        root.addView(networkList);

        TextView footer = text(
            "Auto-connect: আপনি যেসব নেটওয়ার্ক ব্যবহারের অধিকার রাখেন, সেগুলো Android-এর Wi-Fi Suggestion সিস্টেমে যোগ করা যাবে। প্রথমবার Android-কে MW VIP-এর Wi-Fi suggestions অনুমোদন করতে হতে পারে। কোন নেটওয়ার্কে যুক্ত হবে তা Android নির্ধারণ করে; সবচেয়ে দ্রুত নেটওয়ার্কের 100% নিশ্চয়তা অ্যাপ দিতে পারে না।",
            12, 0xFFFFD98A, false);
        footer.setPadding(0, dp(18), 0, 0);
        root.addView(footer);

        Button close = button("ফিরে যান");
        close.setOnClickListener(v -> finish());
        root.addView(close);
        setContentView(scroll);
    }

    private void requestWifiPermissionsAndScan() {
        List<String> missing = new ArrayList<>();
        if (Build.VERSION.SDK_INT >= 23 &&
            checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION) != PackageManager.PERMISSION_GRANTED) {
            missing.add(Manifest.permission.ACCESS_FINE_LOCATION);
        }
        if (!missing.isEmpty()) {
            statusView.setText("Wi-Fi scan-এর জন্য Android permission প্রয়োজন। ফোনের physical location সংগ্রহ বা সংরক্ষণ করা হবে না।");
            requestPermissions(missing.toArray(new String[0]), WIFI_PERMISSION_REQUEST);
            return;
        }
        scanNetworks();
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);
        if (requestCode == WIFI_PERMISSION_REQUEST) {
            boolean granted = grantResults.length > 0 && grantResults[0] == PackageManager.PERMISSION_GRANTED;
            if (granted) scanNetworks();
            else statusView.setText("Wi-Fi scan permission দেওয়া হয়নি। Android permission ছাড়া আশেপাশের SSID পড়তে দেবে না।");
        }
    }

    @SuppressWarnings("deprecation")
    private void registerScanReceiver() {
        scanReceiver = new BroadcastReceiver() {
            @Override public void onReceive(Context context, Intent intent) {
                if (WifiManager.SCAN_RESULTS_AVAILABLE_ACTION.equals(intent.getAction())) {
                    renderScanResults();
                }
            }
        };
        IntentFilter filter = new IntentFilter(WifiManager.SCAN_RESULTS_AVAILABLE_ACTION);
        if (Build.VERSION.SDK_INT >= 33) {
            registerReceiver(scanReceiver, filter, Context.RECEIVER_NOT_EXPORTED);
        } else {
            registerReceiver(scanReceiver, filter);
        }
        receiverRegistered = true;
    }

    @SuppressWarnings("deprecation")
    private void scanNetworks() {
        if (wifiManager == null || !wifiManager.isWifiEnabled()) {
            statusView.setText("ফোনের Wi-Fi বন্ধ আছে। Android Settings থেকে Wi-Fi চালু করুন, তারপর আবার Scan করুন।");
            return;
        }
        statusView.setText("Wi-Fi scan চলছে… Android scan throttling প্রয়োগ করতে পারে।");
        boolean started = wifiManager.startScan();
        if (!started) {
            statusView.setText("নতুন scan শুরু করা যায়নি; Android-এর সর্বশেষ scan result দেখানো হচ্ছে।");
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
                networkList.addView(text("কোনো Wi-Fi ফলাফল পাওয়া যায়নি। Location Services এবং Wi-Fi scan permission পরীক্ষা করুন।", 13, 0xFFB9C6D8, false));
                return;
            }
            for (ScanResult result : results) {
                String ssid = result.SSID == null ? "" : result.SSID.trim();
                if (ssid.isEmpty() || "<unknown ssid>".equalsIgnoreCase(ssid)) continue;
                addNetworkRow(result, ssid);
            }
            statusView.setText("পাওয়া নেটওয়ার্ক: " + networkList.getChildCount() + " · শুধু স্থানীয়ভাবে দেখানো হচ্ছে।");
        } catch (SecurityException error) {
            statusView.setText("Android Wi-Fi permission না থাকায় scan result পড়া যায়নি।");
        }
    }

    private void addNetworkRow(ScanResult result, String ssid) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(12), dp(10), dp(12), dp(10));
        card.setBackgroundColor(0xFF172235);
        LinearLayout.LayoutParams cardParams = new LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        cardParams.setMargins(0, dp(6), 0, dp(6));
        card.setLayoutParams(cardParams);

        int bars = WifiManager.calculateSignalLevel(result.level, 5);
        String security = securityType(result.capabilities);
        card.addView(text(ssid, 15, 0xFFFFE4A0, true));
        card.addView(text("Signal: " + bars + "/4  ·  " + result.level + " dBm  ·  " + security,
            12, 0xFFD0D8E4, false));
        Button add = button("আমার ব্যবহারের অনুমতিপ্রাপ্ত Wi-Fi হিসেবে যোগ করুন");
        add.setOnClickListener(v -> confirmAndAddSuggestion(result, ssid, security));
        card.addView(add);
        networkList.addView(card);
    }

    private String securityType(String capabilities) {
        String value = capabilities == null ? "" : capabilities.toUpperCase(Locale.ROOT);
        if (value.contains("EAP")) return "Enterprise (এখনো সমর্থিত নয়)";
        if (value.contains("SAE")) return "WPA3";
        if (value.contains("PSK")) return "WPA/WPA2";
        if (value.contains("WEP")) return "WEP (অনিরাপদ/সমর্থিত নয়)";
        if (value.contains("OWE")) return "Enhanced Open";
        return "Open";
    }

    private void confirmAndAddSuggestion(ScanResult result, String ssid, String security) {
        if (Build.VERSION.SDK_INT < 29) {
            new AlertDialog.Builder(this)
                .setTitle("Android সংস্করণ সীমাবদ্ধতা")
                .setMessage("স্বয়ংক্রিয় Wi-Fi suggestion-এর জন্য Android 10 (API 29) বা পরবর্তী সংস্করণ প্রয়োজন।")
                .setPositiveButton("ঠিক আছে", null).show();
            return;
        }
        if (security.contains("Enterprise") || security.contains("WEP")) {
            new AlertDialog.Builder(this)
                .setTitle("এই Wi-Fi সমর্থিত নয়")
                .setMessage("Enterprise বা WEP নেটওয়ার্ক এই প্রাথমিক সংস্করণে যোগ করা হবে না।")
                .setPositiveButton("ঠিক আছে", null).show();
            return;
        }

        String disclosure = "শুধু তখনই যোগ করুন, যদি এই Wi-Fi ব্যবহারের অনুমতি আপনার থাকে। " +
            "পাসওয়ার্ড MASTER WORLD VIP-এ দেখানো বা পুনরুদ্ধার করা হবে না। Android-এর সিস্টেমে সংযোগের তথ্য পাঠানো হবে।";
        new AlertDialog.Builder(this)
            .setTitle("অনুমতিপ্রাপ্ত Wi-Fi নিশ্চিত করুন")
            .setMessage(disclosure)
            .setNegativeButton("বাতিল", null)
            .setPositiveButton("আমার অনুমতি আছে", (dialog, which) -> {
                if (security.equals("Open") || security.equals("Enhanced Open")) {
                    addSuggestion(ssid, security, null);
                } else {
                    askForHiddenPassword(ssid, security);
                }
            }).show();
    }

    private void askForHiddenPassword(String ssid, String security) {
        EditText password = new EditText(this);
        password.setSingleLine(true);
        password.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_PASSWORD);
        password.setHint("Wi-Fi password (লুকানো থাকবে)");
        new AlertDialog.Builder(this)
            .setTitle("Wi-Fi password")
            .setMessage("পাসওয়ার্ডটি শুধু Android-এর Wi-Fi suggestion-এ পাঠানো হবে। অ্যাপে দেখানো বা recovery করা হবে না।")
            .setView(password)
            .setNegativeButton("বাতিল", null)
            .setPositiveButton("নিরাপদে যোগ করুন", (dialog, which) -> {
                String value = password.getText().toString();
                if (value.length() < 8) {
                    Toast.makeText(this, "Wi-Fi password সঠিক নয় বা খুব ছোট।", Toast.LENGTH_LONG).show();
                    return;
                }
                addSuggestion(ssid, security, value);
                password.setText("");
            }).show();
    }

    private void addSuggestion(String ssid, String security, String password) {
        try {
            WifiNetworkSuggestion.Builder builder = new WifiNetworkSuggestion.Builder().setSsid(ssid);
            if (password != null) {
                if ("WPA3".equals(security)) builder.setWpa3Passphrase(password);
                else builder.setWpa2Passphrase(password);
            } else if ("Enhanced Open".equals(security) && Build.VERSION.SDK_INT >= 29) {
                builder.setIsEnhancedOpen(true);
            }
            if (Build.VERSION.SDK_INT >= 30) builder.setIsInitialAutojoinEnabled(true);
            builder.setIsAppInteractionRequired(false);
            WifiNetworkSuggestion suggestion = builder.build();
            int status = wifiManager.addNetworkSuggestions(Collections.singletonList(suggestion));
            if (status == WifiManager.STATUS_NETWORK_SUGGESTIONS_SUCCESS) {
                statusView.setText("Wi-Fi suggestion যোগ হয়েছে। Android প্রথমবার MW VIP-এর Wi-Fi ব্যবস্থাপনা অনুমোদন চাইতে পারে; এরপর eligible network auto-join হতে পারে।");
                Toast.makeText(this, "Wi-Fi suggestion Android-এ জমা হয়েছে।", Toast.LENGTH_LONG).show();
            } else if (status == WifiManager.STATUS_NETWORK_SUGGESTIONS_ERROR_APP_DISALLOWED) {
                statusView.setText("Android Settings-এ MASTER WORLD VIP-এর Wi-Fi Control অনুমোদন প্রয়োজন।");
            } else {
                statusView.setText("Android Wi-Fi suggestion যোগ করতে পারেনি। Error code: " + status);
            }
        } catch (Exception error) {
            statusView.setText("Wi-Fi suggestion যোগ করা যায়নি। Android permission বা network security পরীক্ষা করুন।");
        }
    }

    private void monitorAppNetwork() {
        if (connectivityManager == null) return;
        networkCallback = new ConnectivityManager.NetworkCallback() {
            @Override public void onAvailable(Network network) {
                updateBoundNetwork(network);
            }
            @Override public void onCapabilitiesChanged(Network network, NetworkCapabilities capabilities) {
                if (capabilities.hasTransport(NetworkCapabilities.TRANSPORT_WIFI)
                    && capabilities.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
                    && capabilities.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED)) {
                    boundWifiNetwork = network;
                    connectivityManager.bindProcessToNetwork(network);
                    runOnUiThread(() -> connectionView.setText("App network binding: validated Wi-Fi · Android system default may remain shared"));
                }
            }
            @Override public void onLost(Network network) {
                if (network.equals(boundWifiNetwork)) {
                    boundWifiNetwork = null;
                    connectivityManager.bindProcessToNetwork(null);
                    runOnUiThread(() -> connectionView.setText("App network binding: disconnected · Android default network restored"));
                }
            }
        };
        try {
            if (Build.VERSION.SDK_INT >= 24) {
                connectivityManager.registerDefaultNetworkCallback(networkCallback);
            } else {
                NetworkRequest request = new NetworkRequest.Builder()
                    .addCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
                    .addTransportType(NetworkCapabilities.TRANSPORT_WIFI)
                    .build();
                connectivityManager.registerNetworkCallback(request, networkCallback);
            }
        } catch (Exception error) {
            connectionView.setText("App-only network binding এই ফোনে পাওয়া যায়নি।");
        }
    }

    private void updateBoundNetwork(Network network) {
        NetworkCapabilities caps = connectivityManager.getNetworkCapabilities(network);
        if (caps != null && caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI)
            && caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
            && caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED)) {
            boundWifiNetwork = network;
            connectivityManager.bindProcessToNetwork(network);
            runOnUiThread(() -> connectionView.setText("App-only Wi-Fi: connected · অন্য অ্যাপ Android-এর default network ব্যবহার করতে পারে"));
        }
    }

    private void runSpeedTest() {
        final Network network = boundWifiNetwork;
        if (network == null) {
            speedView.setText("Speed Test: MASTER WORLD VIP-এর জন্য validated Wi-Fi সংযোগ পাওয়া যায়নি।");
            return;
        }
        speedView.setText("1 MB download speed test চলছে… এতে প্রায় 1 MB ডেটা খরচ হবে।");
        new Thread(() -> {
            long started = System.nanoTime();
            int total = 0;
            HttpURLConnection connection = null;
            try {
                URL url = new URL("https://speed.cloudflare.com/__down?bytes=" + TEST_BYTES);
                connection = (HttpURLConnection) network.openConnection(url);
                connection.setConnectTimeout(10000);
                connection.setReadTimeout(15000);
                connection.setUseCaches(false);
                try (InputStream input = connection.getInputStream()) {
                    byte[] buffer = new byte[8192];
                    int count;
                    while ((count = input.read(buffer)) != -1) total += count;
                }
                long elapsedNs = Math.max(1L, System.nanoTime() - started);
                double seconds = elapsedNs / 1_000_000_000.0;
                double mbps = (total * 8.0) / seconds / 1_000_000.0;
                final String result = String.format(Locale.US, "Measured download: %.2f Mbps · %d KB · %.2f sec",
                    mbps, total / 1024, seconds);
                runOnUiThread(() -> speedView.setText(result));
            } catch (Exception error) {
                runOnUiThread(() -> speedView.setText("Speed Test ব্যর্থ: Wi-Fi-তে Internet নেই, captive portal আছে, অথবা test server-এ পৌঁছানো যায়নি।"));
            } finally {
                if (connection != null) connection.disconnect();
            }
        }, "mwvip-wifi-speed-test").start();
    }

    private void removeSuggestions() {
        if (Build.VERSION.SDK_INT < 29) return;
        new AlertDialog.Builder(this)
            .setTitle("Wi-Fi তালিকা মুছবেন?")
            .setMessage("MASTER WORLD VIP-এর যোগ করা সব Wi-Fi suggestions Android থেকে সরানো হবে। এটি অন্য অ্যাপের saved Wi-Fi মুছবে না।")
            .setNegativeButton("না", null)
            .setPositiveButton("হ্যাঁ, সরান", (dialog, which) -> {
                int status = wifiManager.removeNetworkSuggestions(new ArrayList<>());
                statusView.setText(status == WifiManager.STATUS_NETWORK_SUGGESTIONS_SUCCESS
                    ? "MASTER WORLD VIP-এর Wi-Fi suggestions সরানো হয়েছে।"
                    : "Wi-Fi suggestions সরানো যায়নি। Error code: " + status);
            }).show();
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
