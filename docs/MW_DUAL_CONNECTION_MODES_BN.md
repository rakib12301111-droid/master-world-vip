# MASTER WORLD VIP — Dual Connection Modes

**তারিখ:** ২ ডিসেম্বর ২০২৬  
**Feature branch:** `feature/mw-vip-dual-connection-modes-20261202`  
**অবস্থান:** MASTER WORLD VIP Android app-এর ভেতরের MW Smart Wi-Fi screen; আলাদা app নয়।

## ব্যবহারকারীকে দেখানো দুটি mode

1. **Phone Wi-Fi Mode** — ফোনে আগে থেকে অনুমোদিত/সংযুক্ত Wi-Fi অথবা Android-এর অনুমোদিত open-network suggestion ব্যবহার করে। Wi-Fi password সংগ্রহ, দেখা, সংরক্ষণ, recovery বা bypass করা হয় না।
2. **MASTER WORLD VIP Smart Connection** — Android-এর Cellular network request করে এবং কেবল MASTER WORLD VIP app process-কে পাওয়া Mobile Data network-এ bind করার চেষ্টা করে। Mobile Data operator-এর data charge প্রযোজ্য হতে পারে; এটি free Wi-Fi নয়।

একটি mode নির্বাচন করলে MASTER WORLD VIP-এর নিজস্ব process binding অন্য mode-এ স্যুইচ হয়। Disconnect বা app background/exit হলে app process binding release হয়। পুনরায় app-এ ফিরলে সংরক্ষিত mode অনুযায়ী পুনরায় সংযোগের চেষ্টা হতে পারে।

## স্থায়ী নিরাপত্তা সতর্কতা

- ⚠️ Android-এর নিয়মে সাধারণ app ফোনের Wi-Fi radio জোর করে বন্ধ বা চালু করতে পারে না।
- MASTER WORLD VIP Smart Connection চালু হলেও ফোনের Wi-Fi system নিজে থেকে বন্ধ হবে না; Mobile Data network পাওয়া গেলে app-এর নিজস্ব request সেটিতে bind হবে।
- অন্য app-এর system-default network বা Wi-Fi ব্যবহারে হস্তক্ষেপ করা হবে না।
- Mobile Data ব্যবহারে অপারেটরের data charge হতে পারে; ব্যবহারকারীকে mode চালুর আগে এই বিষয় জানানো হবে।
- Wi-Fi password কখনো collect/display/store/recover করা হবে না।
- কোনো internet source না থাকলে app নিজে থেকে internet তৈরি করতে পারবে না।
- Android permission, SIM/operator availability, data plan, OEM behavior ও OS network selection-এর কারণে network request ব্যর্থ হতে পারে।

## যাচাইয়ের সীমা

এই source update-এ Android code ও manifest পরিবর্তন হয়েছে। CI build, বাস্তব Realme Android 13 test, Mobile Data request/binding, Wi-Fi switching, app background/foreground, data usage এবং অন্যান্য app-এর network অপরিবর্তিত থাকার পরীক্ষা সফল না হওয়া পর্যন্ত feature-কে সম্পূর্ণ verified বলা যাবে না। এটি signed production APK, Play Store release বা production deployment নয়।
