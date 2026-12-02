import { readFileSync } from "node:fs";
import assert from "node:assert/strict";
const catalog = readFileSync("app/explore-services/index.html", "utf8");
const detail = readFileSync("app/explore-services/service.html", "utf8");
const homepage = readFileSync("index.html", "utf8");
assert.match(homepage, /app\/explore-services\/index\.html/, "homepage must link to Explore Services");
assert.match(catalog, /service\.html\?category=/, "catalog cards must open category detail pages");
for (const category of ["কাজ ও আয়","ব্যবসা","শিক্ষা","যোগাযোগ","AI","নিরাপত্তা","কেনাকাটা","অর্থ","ইউটিলিটি","স্বাস্থ্য","ভ্রমণ","বিনোদন","ক্লাউড","সাপোর্ট","ডেভেলপার"]) {
  assert.ok(detail.includes(category), `missing category: ${category}`);
}
assert.match(detail, /সার্ভারে পাঠানো বা সংরক্ষণ করা হয়নি/, "request UI must disclose that drafts are not submitted");
assert.match(detail, /provider approval, secure integration and acceptance tests/, "external integrations must not be represented as live");
console.log("Explore Services source checks passed (15 categories, navigation and safe status disclosures).");
