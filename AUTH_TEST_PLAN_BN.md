# Authentication & Role Authorization Test Plan

## পরীক্ষার লক্ষ্য
তিনটি পৃথক account—OWNER, ADMIN, MEMBER—দিয়ে login, role isolation, RLS এবং privileged endpoint authorization যাচাই।

## Test setup
- তিনটি পৃথক Auth test account এবং তিনটি পৃথক UID।
- Test accounts-এর credentials কেবল অনুমোদিত secret store-এ।
- Staging project-এ পরীক্ষা; Production-এ কোনো পরিবর্তন নয়।
- প্রত্যেক test run-এর commit SHA, workflow URL, timestamp ও ফলাফল সংরক্ষণ।

## Test cases
| ID | পরীক্ষা | প্রত্যাশিত ফল |
|---|---|---|
| AUTH-01 | OWNER valid login | সফল |
| AUTH-02 | ADMIN valid login | সফল |
| AUTH-03 | MEMBER valid login | সফল |
| AUTH-04 | ভুল password | প্রত্যাখ্যাত |
| ROLE-01 | Owner role server-side যাচাই | OWNER |
| ROLE-02 | Admin role server-side যাচাই | ADMIN |
| ROLE-03 | Member default role | MEMBER |
| ROLE-04 | Member নিজের role elevate করে | প্রত্যাখ্যাত |
| ROLE-05 | Admin Owner role assign করে | প্রত্যাখ্যাত |
| ACL-01 | Owner-only endpoint: OWNER | অনুমোদিত |
| ACL-02 | Owner-only endpoint: ADMIN | প্রত্যাখ্যাত |
| ACL-03 | Owner-only endpoint: MEMBER | প্রত্যাখ্যাত |
| ACL-04 | Admin endpoint: ADMIN | অনুমোদিত |
| ACL-05 | Admin endpoint: MEMBER | প্রত্যাখ্যাত |
| RLS-01 | Member নিজের row পড়ে | অনুমোদিত |
| RLS-02 | Member অন্য Member-এর row পড়ে | প্রত্যাখ্যাত |
| RLS-03 | Member অন্য Member-এর row update করে | প্রত্যাখ্যাত |
| RLS-04 | forged UID দিয়ে data access | প্রত্যাখ্যাত |
| SEC-01 | user_metadata role tampering | privilege বাড়বে না |
| SEC-02 | unauthenticated privileged request | প্রত্যাখ্যাত |
| AUD-01 | privileged mutation audit record | তৈরি হবে |

## Release gate
- সব critical positive/negative test পাস না করা পর্যন্ত 100% successful বলা যাবে না।
- কোনো RLS bypass, role escalation বা cross-member data leak থাকলে release BLOCKED।
- Test কেবল Staging-এ; Production migration/deletion নয়।
- ব্যর্থতার raw log, test run URL, commit SHA এবং সংশোধিত ফল handover-এ লিখতে হবে।

## Status
**Test plan প্রস্তুত। এটি test execution report নয়; বাস্তব run না হওয়া পর্যন্ত সব test PENDING।**
