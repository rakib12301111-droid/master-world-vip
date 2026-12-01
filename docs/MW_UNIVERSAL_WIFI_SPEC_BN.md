# MW Universal Wi-Fi — MASTER WORLD VIP

**আপডেট:** ২ ডিসেম্বর ২০২৬  
**Development branch:** feature/mw-vip-smart-wifi-autoconnect-20261202  
**অবস্থা:** PR #52 merged; PR-head Android debug APK build PASS; merged-branch rebuild and physical-device acceptance pending.

## ব্যবহারকারীর অনুমোদিত আচরণ

- MASTER WORLD VIP account-এ বৈধ Supabase login session থাকলেই native Smart Wi-Fi screen খোলা যাবে।
- প্রথমবার ব্যবহারকারী Connect চাপবেন; Auto Connect preference স্থানীয় Android app storage-এ থাকবে।
- পরবর্তী app launch-এ login session যাচাইয়ের পর saved preference থাকলে Smart Wi-Fi screen পুনরায় খোলার চেষ্টা হবে।
- Disconnect চাপলে Auto Connect preference বন্ধ হবে, app-এর Wi-Fi suggestions সরানো হবে এবং app-process binding release করা হবে।
- অ্যাপ থেকে বাইরে গেলে app-process binding release হবে; অন্য অ্যাপ ও Android system Wi-Fi অপরিবর্তিত থাকবে।
- UI-তে বার্তা: “বিনামূল্যে ইন্টারনেট ব্যবহার করতে আশেপাশে ইন্টারনেট-যুক্ত Wi-Fi সংযোগ থাকতে হবে।”
- Wi-Fi SSID ও signal strength স্থানীয়ভাবে দেখানো হয়।
- সংযুক্ত ও Internet-validated Wi-Fi-তে user-triggered সর্বোচ্চ 1 MB speed test রাখা হয়েছে।

## সংযোগের বাস্তব পদ্ধতি ও সীমা

- Android 10+ এ কাছাকাছি পাওয়া খোলা Wi-Fi network-গুলোর মধ্যে শক্তিশালী signal-যুক্ত সর্বোচ্চ পাঁচটি Android-এর কাছে WifiNetworkSuggestion হিসেবে জমা দেওয়া হয়। Android OS নিজে নির্বাচন, approval ও connection পরিচালনা করে।
- আগে থেকে ফোনে সংরক্ষিত/অনুমোদিত Wi-Fi নেটওয়ার্কে ফোন ইতিমধ্যে সংযুক্ত থাকলে app সেই validated Wi-Fi-তে নিজের process bind করতে পারে।
- Android 9 বা তার আগের সংস্করণে নতুন Wi-Fi auto-suggestion এই implementation দিয়ে সমর্থিত নয়; আগে থেকে সংযুক্ত/অনুমোদিত Wi-Fi প্রয়োজন।
- Password-protected Wi-Fi-তে কোনো password সংগ্রহ, অনুমান, recovery বা bypass করা হয় না।
- Signal strength প্রকৃত Internet throughput নয়। সব আশেপাশের network-এ আগে থেকে speed test করা যায় না; Android OS-এর নির্বাচিত সংযোগই শেষ পর্যন্ত ব্যবহৃত হয়। তাই “সবচেয়ে দ্রুত” network বা ৫ সেকেন্ডের মধ্যে connection নিশ্চিত করা যায় না।
- Android-এর first-use system approval, scan throttling, Location Services, runtime permissions, captive portal, router policy, OEM behavior এবং Internet validation সময়/ফল বদলাতে পারে।
- bindProcessToNetwork(null) app-কে Android-এর system-default network-এ ফিরিয়ে দেয়; এটি app-এর সব Internet traffic firewall করে না। Smart Wi-Fi binding ও auto-connect বন্ধ হয়, কিন্তু MASTER WORLD VIP-এর অন্যান্য সাধারণ app traffic system-default network ব্যবহার করতে পারে।
- Android system Wi-Fi অন্য app-ও ব্যবহার করতে পারে; normal app দিয়ে Wi-Fi-কে শুধু MASTER WORLD VIP-এর জন্য exclusive করা সম্ভব নয়।

## VIP login gate

- WebView bridge কেবল trusted MASTER WORLD VIP HTTPS page থেকে native screen খোলে।
- Native side Supabase /auth/v1/user endpoint-এ access token যাচাই করে; invalid/expired session হলে screen খোলে না।
- এটি authenticated MASTER WORLD VIP account gate; পৃথক paid-membership entitlement যাচাই নয়, কারণ এই feature-এর জন্য কোনো server-side VIP entitlement contract এখনো নির্ধারিত হয়নি।

## Security & privacy

- Wi-Fi password নেওয়া, সংরক্ষণ, দেখানো বা recovery করা হয় না।
- SSID ও signal scan local device-এ থাকে; এই module তা backend-এ পাঠায় না।
- Supabase access token bridge থেকে শুধু session validation-এর জন্য ব্যবহার হয়; token log বা persistent storage-এ রাখা হয় না।
- কোনো device-wide Wi-Fi disable, অন্য app-এর network control বা password bypass করা হয় না।

## পরীক্ষা বাকি

1. Android debug APK CI build সফল হওয়া।
2. Realme Android 13-এ permissions, scan, first-time suggestion approval, connect/disconnect ও app re-entry পরীক্ষা।
3. অন্তত একটি Android 10–12 device এবং একটি Android 9 বা তার আগের supported device পরীক্ষা।
4. Invalid/expired Supabase session-এ native screen blocked কি না যাচাই।
5. Open Wi-Fi suggestion, previously saved secured Wi-Fi এবং no-network অবস্থার test।
6. App background/exit-এ process binding release এবং other apps-এর system Wi-Fi অপরিবর্তিত থাকা যাচাই।
7. 1 MB speed test, network loss এবং captive portal error handling পরীক্ষা।

কোনো Production deployment, database migration, secret change বা Play Store release এই update-এর অংশ নয়। Source/CI pass হলেও physical-device acceptance না হওয়া পর্যন্ত feature-কে fully verified বলা যাবে না।
