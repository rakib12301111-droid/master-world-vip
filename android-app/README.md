# MASTER WORLD VIP Android wrapper

This Android app opens the deployed MASTER WORLD VIP web app in an Android WebView.

- Application ID: `com.masterworldvip.app`
- Website: `https://rakib12301111-droid.github.io/master-world-vip/`
- Minimum Android: 6.0 (API 23)
- Build output: `app/build/outputs/apk/debug/app-debug.apk`

## Build

The repository workflow `.github/workflows/android-apk.yml` builds an installable debug APK on GitHub Actions. It runs on pushes affecting this folder or can be started manually from the Actions tab.

The generated APK is a debug build signed with the runner's debug key. It is suitable for direct installation/testing, not Play Store upload. A production release requires a separately managed signing key and a release build. Release Gradle tasks now fail closed if any signing environment variable is missing or the keystore file is absent; an unsigned release APK must not be produced accidentally.

The app is a WebView shell around the existing website. Backend services and website features remain subject to their own deployment/configuration status.

Build requested through the repository update on 2026-11-20.


## Current device-test checklist (2026-11-20)

- [ ] Install the latest debug APK on a physical Android phone and launch the hosted app.
- [ ] Sign in to the same Supabase project used by the PWA.
- [ ] Test two-account direct messaging, group messaging, inbox/unread/read behavior and broadcast permissions.
- [ ] Confirm navigation, keyboard, back button, network loss/reconnect and app resume.
- [ ] Web Push in this WebView is not certified: Service Worker Push is not reliably supported by Android WebView. Use Chrome-installed PWA for Web Push tests. Native APK push needs Firebase Cloud Messaging (FCM) integration and a server-side sender.
- [ ] Record Android version, device model, APK version and screenshots/logs for any failure.

A successful GitHub APK build verifies compilation and artifact creation only. It does not prove installation or live backend messaging/push on a physical phone.


## Signed release APK

A separate manual workflow `.github/workflows/android-release.yml` can build a signed release APK after the Owner creates and securely stores an Android upload/signing keystore. Configure these repository Actions secrets (never paste them into chat or commit them):

- `ANDROID_KEYSTORE_BASE64` — base64-encoded keystore file
- `ANDROID_KEYSTORE_PASSWORD`
- `ANDROID_KEY_ALIAS`
- `ANDROID_KEY_PASSWORD`

Then run Actions → **Build signed MASTER WORLD VIP Android release**, select `yes` only after confirming the signing key is the long-term project key, and download the verified artifact. Keep an offline backup of the keystore and passwords; losing them may prevent future updates signed with the same app identity. A successful signed APK build is not a Play Store publication or a physical-device acceptance test.


## MW Universal Wi-Fi (native Android module)

The Android APK includes a native Smart Wi-Fi screen opened from the MASTER WORLD VIP workspace through a restricted JavaScript bridge.

- Scans visible SSIDs and displays signal level (RSSI).
- Auto-connect is intentionally disabled because Android's internet-capable Wi-Fi suggestions may make the system Wi-Fi available to other apps.
- The app does not collect, display, store or recover Wi-Fi passwords.
- The app scans SSIDs, displays signal strength, binds its own process to an already validated Wi-Fi network where supported, and runs a user-triggered 1 MB download test.
- The app process may bind to an already validated Wi-Fi default network while the native Wi-Fi screen is open; Android may still expose that system Wi-Fi to other apps.
- Strict app-only Internet Wi-Fi isolation is not supported by ordinary Android app APIs; therefore automatic connection is not enabled.

Limitations: Android throttles scans; scan results require runtime permission and Location Services on supported devices. Android chooses among suggestions and the app cannot guarantee the fastest AP or 100% connection. Captive portals, unsupported enterprise/WEP networks, OEM behavior and user/system policy may prevent connection. The web/PWA build cannot use the native Wi-Fi APIs. Physical-device testing is required before calling this feature production-ready.


Important isolation note: process binding directs MASTER WORLD VIP's own requests to the selected validated Wi-Fi while the Wi-Fi screen is active. Android may still expose its system-default Wi-Fi network to other apps. A normal app cannot make an Internet-capable Wi-Fi network exclusive to itself; that would require managed-device/device-owner controls or a separately approved managed environment.
