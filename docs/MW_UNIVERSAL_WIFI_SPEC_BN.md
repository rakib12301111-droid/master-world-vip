# MW Universal Wi-Fi — MASTER WORLD VIP

**তারিখ:** ২ ডিসেম্বর ২০২৬  
**কাজের branch:** `feature/mw-universal-wifi-20261202`  
**অবস্থা:** Native source added; CI build and physical-device acceptance pending.

## নির্ধারিত ফিচার

- আশেপাশের Wi-Fi SSID নাম ও signal strength দেখানো।
- ব্যবহারকারীর স্পষ্ট অনুমতি নিয়ে বাস্তব download speed test চালানো (সর্বোচ্চ 1 MB)।
- শুধু নিজের/অনুমতিপ্রাপ্ত নেটওয়ার্ক Android Wi-Fi Suggestion API-তে যোগ করা।
- Password masked input; অ্যাপ password দেখাবে না, সংরক্ষণ করবে না বা recovery/extraction করবে না।
- Android OS auto-join এবং network selection পরিচালনা করবে।
- MASTER WORLD VIP process-এর network binding প্রয়োগের চেষ্টা; অন্য app-এর process bind করা হবে না।

## Android-এর সীমা

- Wi-Fi scan-এর জন্য runtime location permission লাগতে পারে এবং Location Services চালু থাকা দরকার; app physical location সংগ্রহ বা সার্ভারে পাঠায় না।
- Android scan throttling প্রয়োগ করে।
- Wi-Fi Suggestion API-তে app-level Android approval লাগতে পারে। Android-ই কোন suggestion-এ যুক্ত হবে তা ঠিক করে।
- ব্যবহারকারীকে network ব্যবহারের অধিকার আছে বলে নিশ্চিত করতে হবে। Secure network-এর password গোপন field-এ নিয়ে Android Wi-Fi subsystem-এ পাঠানো হয়; app-এ রাখা হয় না।
- Speed test শুধু user action-এ চলে এবং প্রায় 1 MB download data ব্যবহার করে। এটি কাছাকাছি সব network-এর speed একসঙ্গে পরীক্ষা করে না।
- Captive portal, দুর্বল signal, router restriction, enterprise/WEP security, Android approval বা OEM restriction সংযোগে বাধা দিতে পারে। 100% auto-connect বা fastest network guarantee নেই।
- এই ফিচার নিজে Internet তৈরি করে না; বৈধ Wi-Fi access point ও Internet service লাগবে।

## পরীক্ষা বাকি

- GitHub Actions Android debug APK build pass।
- Android 13+ এবং একটি পুরোনো supported physical device-এ install/test।
- Wi-Fi permission ও scan behavior পরীক্ষা।
- Open/WPA2/WPA3 suggestion ও Android প্রথম approval পরীক্ষা।
- App-only process binding এবং অন্য app-এর normal network অপরিবর্তিত থাকা যাচাই।
- 1 MB speed test limit ও error handling যাচাই।
- Password log, app preferences বা backup-এ না থাকার যাচাই।
- Suggestion removal শুধু MASTER WORLD VIP-এর suggestion সরায় কি না যাচাই।

কোনো Production deployment, database migration, secret change বা Play Store release এই update-এর অংশ নয়।


## App-only isolation clarification

The module binds the MASTER WORLD VIP process to a validated Wi-Fi network when available. This controls this app's own network requests, but Android may continue to expose the system-default Wi-Fi connection to other apps. A normal third-party Android app cannot guarantee that an Internet-capable Wi-Fi network is exclusive to itself. Do not advertise strict device-wide exclusivity unless a managed-device/device-owner design is separately approved and tested.
