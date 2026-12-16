# Sabil-Life — App Store Connect changes report

**App:** Sabil-Life (Apple ID 6792456118, bundle `io.sabilLife.app`)
**Version:** iOS 1.3.0 (build 11)
**Date:** December 13, 2026
**Purpose:** store-listing fixes for the Dec 9, 2026 rejection (Guideline 1.2, user-generated content)

> **Not submitted.** "Submit for Review" / "Resubmit to App Review" was **not** clicked, and no reply was sent in the App Review thread.

---

## ⚠️ Needs your action before resubmitting

| # | Problem | What to do |
|---|---|---|
| 1 | **iPhone screenshot 03 (`03_school_detail`) is blank.** The image shows only the app's pink loading spinner; it was captured before the page loaded. The iPad version of this screenshot is fine. | Retake `03_school_detail` on iPhone (1320×2868) after the page fully loads. In Media Manager → iPhone → **iPhone with Dynamic Island (large display)**, delete the 3rd image, upload the new one and drag it to position 3. |
| 2 | **Screen recording link is missing from Review Notes.** The Notes still contain the placeholder `<the owner will add the link>`. | Record on a physical device: Terms screen before login → Report a review → Block a user. Upload it and replace the placeholder with the link. |
| 3 | **France is "Not Available".** It was already off before these changes and was left as is. | If that wasn't intentional: Pricing and Availability → Manage Availability → tick France. |
| 4 | **Keywords were shortened** (see section 4) because the requested list was 110 characters and Apple's limit is 100. | Check you're happy with the words that were dropped ("parents", "classes"), or swap in others. |
| 5 | **Age rating is still 4+.** User-generated content and messaging are now Yes, but App Store Connect still calculates 4+. | Nothing required. If you want a higher rating, use "Override to Higher Age Rating" in the age-rating questionnaire. |

---

## ✅ What was done

### Build and version (Dec 12)
- Version number changed from **1.2.0 → 1.3.0**.
- Build **1.2.0 (10)** removed; build **1.3.0 (11)** attached.
- Export compliance question did not appear.

### Screenshots
- iPhone 6.9" ("iPhone with Dynamic Island, large display"): **5 screenshots**, reordered to 01 → 05 (they had been uploaded in reverse order).
- iPad 13": **5 screenshots**, reordered to 01 → 05 (also reversed before).
- Old placeholder screenshots ("FEATURED IMAGE PLACEHOLDER", "Will AI take your job?") are gone.
- iPhone 6.1"/6.3" box is empty and uses the 6.9" screenshots automatically ("Using Existing Assets").
- Note: your first iPhone upload failed because the 1320×2868 files were dropped into the 6.1"/6.3" box instead of the 6.9" box.

### Section 0: pages live
- `https://support.sabil-life.com/terms` loads (Terms of Use with the zero-tolerance clause).
- `https://support.sabil-life.com/privacy` loads (Privacy Policy).
- On the first check (Dec 13, 15:35) both returned "Not found"; they worked on the retry.

### Section 1: privacy policy URL
- Already set to `https://support.sabil-life.com/privacy`; nothing to change.

### Section 2: App Privacy data types (published)

| Category | Data type | Purpose | Linked | Tracking |
|---|---|---|---|---|
| Contact Info | Name | App Functionality | Yes | No |
| Contact Info | Email Address | App Functionality | Yes | No |
| Contact Info | Phone Number | App Functionality | Yes | No |
| Location | Precise Location | App Functionality | **Yes** (was "not linked") | No |
| User Content | Photos or Videos | App Functionality | Yes | No |
| User Content | Other User Content | App Functionality | Yes | No |
| Identifiers | User ID | App Functionality | Yes | No |
| Identifiers | Device ID | App Functionality | Yes | No |

### Section 3: license agreement (EULA)
- Changed from **Apple's Standard License Agreement → Custom**.
- Text: the Terms of Use page from "Terms of Use" through "11. Contact", without the top links line ("Support · Terms of Use · Privacy Policy").
- Applied to **all 175 countries/regions**.

### Section 4: final check

**Version page (iOS App 1.3.0)**

| Field | Before | After |
|---|---|---|
| Build | 1.2.0 (10) | **1.3.0 (11)** ✅ |
| Keywords | `family app Qatar, tutoring Qatar, family entertainment Qatar, Qatar, family directory` | `Doha,Qatar,school,nursery,tutor,tutoring,kids,children,activities,masterclass,family,education` (94 chars) |
| Copyright | `Sabil-Life` | `2026 Sabil-Life` |
| Support URL | `https://support.sabil-life.com/` | unchanged ✅ |
| Description | leading spaces on each line; one sentence split across two lines ("read reviews and / save…") | leading spaces removed; split sentence rejoined; wording unchanged |
| Review Notes | empty | filled in: "Version 1.3.0 (build 11)", the 6 safeguards, the terms link, test steps, recording placeholder |
| Version release | Automatically release | **Manually release this version** |

**App Information**

| Field | Before | After |
|---|---|---|
| Subtitle | empty | `Schools, tutors & kids in Doha` |
| Primary category | Navigation | **Education** |
| Secondary category | Travel | **Lifestyle** |
| License Agreement | Apple's Standard | **Custom** |
| Age rating | 4+ (old answers) | 4+ (questionnaire updated; Jan 15, 2027 banner gone) |

**Age-rating answers set:** User-Generated Content = Yes (was already Yes), Messaging and Chat = **Yes**, Shared Location = **No**, Dating and Relationships = **No**, everything else = None / No.

**Pricing and Availability**
- **China mainland removed** (confirmed; Apple applies it within 24 hours). Now available in 173 countries/regions.
- France: Not Available (unchanged, see the table at the top).

---

## Review Notes text (as saved)

```
Version 1.3.0 (build 11) — Guideline 1.2 user-generated content safeguards:

1. Terms of Use (EULA): users must tick "I agree to the Terms of Use" before signing in or registering (login screen, sign-up screen and the quick sign-in sheet). The terms state zero tolerance for objectionable content and abusive users: https://support.sabil-life.com/terms
2. Content filtering: review text is checked server-side for objectionable language (English, Russian, Kazakh) before it is published.
3. Reporting: every review has a ⋯ menu → "Report review" with a reason. The review is hidden for the reporter immediately.
4. Blocking: the same ⋯ menu has "Block <user>". All of that user's reviews disappear immediately and our team is notified.
5. Moderation: every report emails our team; we act within 24 hours, remove the content and ban the author.
6. Account deletion: Settings → Delete account.

How to test: Settings → sign in with the demo account (tick the Terms box) → Schools → King's College Doha → Reviews → ⋯ → Report / Block.

Screen recording: <the owner will add the link>
```

---

## Remaining steps to resubmit

1. Replace iPhone screenshot 03 (blank).
2. Record the screen video on a physical device and put the link in Review Notes.
3. Make sure the demo account (`test@demo.kz`) shows the Terms checkbox on sign-in and that King's College Doha has reviews to report and block.
4. Optional: re-enable France; adjust keywords.
5. Reply in the App Review thread, then click **Resubmit to App Review**.
