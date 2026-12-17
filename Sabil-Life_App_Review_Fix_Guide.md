# Sabil-Life iOS 1.2.0 — App Review Rejection Fix Guide

**App:** Sabil-Life (Apple ID 6792456118, bundle `io.sabilLife.app`)
**Version / build:** 1.2.0 (10)
**Rejected:** December 9, 2026, reviewed on iPad Air 11-inch (M3)
**Guideline:** 1.2 – Safety – User-Generated Content
**Submission ID:** 93f56207-f0aa-4175-87c0-3aaea55db6f5

> Version 1.2.0 has now been rejected **3 times** (Aug 18, Aug 29, Dec 9, 2026). The Dec 9 message says "upon further review, we identified additional issues", so this is a new finding on top of earlier rounds. Fix everything below in one pass to avoid a 4th rejection.

---

## 1. The rejection: why Apple considers this a UGC app

Users can write **reviews** ("Write a review" button and star ratings on listings) and **send requests** to tutoring centres and providers. Both count as user-generated content. Apple requires all of the safeguards below for any app where one user's content can be seen by others.

### Apple's 5 mandatory requirements

| # | Requirement | What it means in practice |
|---|---|---|
| 1 | **Terms / EULA accepted before registering or logging in** | A screen (or required checkbox) shown *before* sign-up and login. The terms must say there is **zero tolerance for objectionable content and abusive users**. |
| 2 | **Filtering of objectionable content** | Automatic filtering of reviews (and request text, if others can see it) before it is published. |
| 3 | **Flag / report content** | A "Report" action on every review (and anything else user-written that others see). |
| 4 | **Block abusive users** | A "Block user" action. Blocking must (a) **instantly** hide that user's content from the blocker's feed, and (b) **notify you (the developer)**. |
| 5 | **Act on reports within 24 hours** | Remove the content and ban ("eject") the user who posted it. You must have a real process, and say so. |

---

## 2. Implementation checklist

### 2.1 Terms of Use (EULA) with zero-tolerance clause

Your App Store "License Agreement" is currently **Apple's Standard License Agreement**, which does **not** contain a zero-tolerance clause. You need your own terms shown inside the app.

- [ ] Write Terms of Use and host them on your domain (e.g. `https://sabil-life.com/terms`). Don't use a Google Docs link.
- [ ] Include a clause like:
  > *"Sabil-Life has zero tolerance for objectionable content or abusive users. You agree not to post content that is offensive, hateful, sexually explicit, violent, harassing, defamatory, or otherwise objectionable. We may remove any such content and permanently suspend any user who posts it, without notice. Reports are reviewed within 24 hours."*
- [ ] **Show the terms before registration AND before login** (Apple explicitly says "before registering or logging in"):
  - Option A: a full-screen "Terms of Use" screen on first launch with an **"I Agree"** button. The user can't continue without agreeing.
  - Option B: an unchecked, required checkbox "I agree to the Terms of Use" (with a link) on **both** the sign-up and sign-in screens. Disable the button until it's checked.
- [ ] Store acceptance on the backend (`terms_accepted_at`, `terms_version`). Ask again if the terms change.
- [ ] Existing users who never accepted: show the agreement screen on next launch.
- [ ] Optional but recommended: App Store Connect → App Information → License Agreement → **Edit** → paste your custom EULA (with the same zero-tolerance clause).
- [ ] Make sure it works and looks right on **iPad** (that's where they tested).

### 2.2 Content filtering

- [ ] Server-side profanity and abuse filter on review text (and request messages if visible to others), covering **English, Russian and Kazakh**, since the app supports all three.
  - Reject or hold the post with a message like "Your review contains language that isn't allowed."
  - Libraries and services: word lists, plus an optional moderation API (e.g. OpenAI Moderation, Google Perspective, AWS Comprehend) for better coverage.
- [ ] Optional: auto-hide reviews that get N reports until a moderator checks them.
- [ ] Optional: new reviews go into a "pending" queue before being published (pre-moderation). This is the strongest option.

### 2.3 Report (flag) content

- [ ] On **every review** (and any other user-written item others see), add a **"⋯" menu → "Report"**.
- [ ] Report sheet with reasons: Spam, Offensive / hateful, Harassment, Sexual content, False information, Other (free text).
- [ ] On submit: confirmation "Thanks — we'll review this within 24 hours." Hide the reported item for the reporter right away.
- [ ] Backend: `reports` table (`id, reporter_id, content_type, content_id, reported_user_id, reason, created_at, status`).
- [ ] Send each report straight to you by email, Telegram or Slack, so you can act within 24 hours.

### 2.4 Block users

- [ ] In the same "⋯" menu on a review: **"Block [user name]"**, plus "Block" on a user's profile if profiles exist.
- [ ] Confirmation alert: "Block this user? You won't see their reviews or content anymore."
- [ ] **Instantly** remove all of that user's content from the blocker's screens. Do this client-side right away (filter the local list), not only after a refresh.
- [ ] Backend: `blocks` table (`blocker_id, blocked_id, created_at`). Exclude blocked users' content in all list and detail endpoints for that viewer.
- [ ] **Blocking must notify you.** Treat every block as a report too: create a `reports` row and send the same alert.
- [ ] Settings → "Blocked users" list with an unblock option (nice to have).

### 2.5 24-hour moderation process

- [ ] Admin panel (or at least a simple admin page) to see reports, **delete content**, and **ban users** (disable the account, hide all their content).
- [ ] Assign a person and alerts so every report is handled within 24 hours.
- [ ] Banned users can't log in or post again.

### 2.6 Optional extras that help review

- [ ] "Report a problem / Contact us" in Settings.
- [ ] Link to the Terms of Use in Settings.

---

## 3. Screen recording for Apple (required)

Record on a **physical device**, not the simulator. An iPhone is fine, but an iPad recording is a plus since they test on iPad. Use the built-in iOS Screen Recording.

**Script (about 1–2 minutes):**
1. Delete and reinstall the app, or log out fully. Launch it.
2. Show the **Terms of Use / EULA screen** appearing **before** sign-up and login. Scroll to the zero-tolerance clause, then tap "I Agree".
3. Sign in (or register).
4. Open a listing with reviews. Tap **⋯ → Report** on a review, pick a reason, submit, and show the confirmation.
5. Tap **⋯ → Block user** on a review, confirm, and show the user's review **disappearing immediately**.
6. Optional: try posting a review with a bad word and show the filter rejecting it.
7. Optional: show your admin panel receiving the report and block notification.

**Where to put it:**
- Upload to a link Apple can open without signing in (Google Drive with "Anyone with link", Dropbox, YouTube unlisted), or attach the file.
- Reply in the App Review message thread with the recording.
- Also paste the link in **App Store Connect → iOS App Version 1.2.0 → App Review Information → Notes**. This field is currently **empty**.

### Suggested reply to App Review

```
Hello App Review Team,

Thank you for your feedback regarding Guideline 1.2. We have implemented all
required user-generated content precautions in build 1.2.0 (XX):

1. Terms of Use (EULA): Users must agree to our Terms of Use before registering
   or logging in. The terms state that there is zero tolerance for objectionable
   content or abusive users.
2. Content filtering: All reviews are automatically filtered for objectionable
   content (English, Russian and Kazakh) before they are published.
3. Reporting: Every review has a "Report" option (⋯ menu).
4. Blocking: Users can block other users from the ⋯ menu. Blocked users' content
   is removed from the blocker's feed immediately, and our team is notified.
5. Moderation: Our team reviews all reports within 24 hours, removes
   objectionable content and permanently bans users who posted it.

Screen recording on a physical device: <LINK>
Demo account: test@demo.kz (password in App Review Information)

Steps: Launch app → Terms screen → I Agree → Sign in → open any school
→ Reviews → ⋯ → Report / Block.

Best regards,
Sabil-Life team
```

---

## 4. Other problems found in App Store Connect

I went through the whole app record. These may cause the **next** rejection or hurt the listing.

### 🔴 High risk of rejection

**4.1 Screenshots show placeholder content (Guidelines 2.3.3 / 2.1)**
The iPad 13" screenshots (5 uploaded) show grey **"FEATURED IMAGE PLACEHOLDER"** images, generic mountain placeholder thumbnails, and "0.0 · 0 reviews" listings. One screenshot is a "Will AI take your job?" event that looks unrelated to a family/schools directory. Apple often rejects apps for placeholder or unfinished-looking content, both in screenshots and in the app itself.
- [ ] Replace all screenshots with real content: real school photos, real listings.
- [ ] **Check the app itself**: if the reviewer sees placeholder images or empty data, they can reject under 2.1 (App Completeness). Fill the listings Apple will see with real images.
- [ ] Use sharp screenshots that match the current UI.

**4.2 Age rating is 4+ while the app has user-generated content**
Users can post free-text reviews, so the age-rating questionnaire should reflect that (user-generated content / unrestricted messaging). A wrong rating is a common follow-up rejection once UGC is in scope.
- [ ] App Information → Age Ratings → **Edit**. Answer the questionnaire accurately, including any user-generated content and messaging questions. The rating will probably go above 4+.
- [ ] A banner also asks you to **update age-rating answers (Location Sharing and Dating) by Jan 15, 2027**. Do it now while you're editing.

**4.3 Privacy policy is a Google Docs link**
Current URL: `https://docs.google.com/document/d/1oDx.../preview`. Google Docs links can break, ask for sign-in, or look unprofessional, and reviewers sometimes reject when they can't open them.
- [ ] Host the privacy policy on your own domain (e.g. `https://sabil-life.com/privacy`). Update it in App Privacy **and** link it inside the app (Settings).

**4.4 App Privacy "nutrition label" is incomplete**
Declared now: Name, Email, Precise Location only. The app also collects:
- [ ] **User Content → Other User Content** (reviews) — linked to the user.
- [ ] **User Content → Customer Support** or **Other User Content** (requests sent to providers).
- [ ] **Contact Info → Phone Number**, if requests or registration ask for it.
- [ ] **Identifiers → User ID** (account ID).
- [ ] Any analytics or crash SDKs (Firebase, Crashlytics, Sentry, etc.) → Usage Data / Diagnostics.
- [ ] Location is marked "Not linked to you". Check this is true. If location is stored with the account, it's "linked".

**4.5 Account deletion (Guideline 5.1.1(v))**
The app requires sign-in (demo account provided), so users must be able to **delete their account from inside the app**.
- [ ] Check that Settings → **Delete account** exists and actually deletes the account. Add it if it's missing; it's an automatic rejection reason.

### 🟡 Medium — metadata quality

**4.6 Wrong categories**
Currently **Primary: Navigation, Secondary: Travel**. The app is a family / education / activities directory. Apple can flag a mismatched category (Guideline 2.3.5), and it hurts search.
- [ ] Change to **Primary: Education** or **Lifestyle**, **Secondary: Lifestyle** or **Education**.

**4.7 Keywords waste space**
Current: `family app Qatar, tutoring Qatar, family entertainment Qatar, Qatar, family directory` — "Qatar" ×4, "family" ×3, plus spaces after commas. Apple indexes each word once, and the app name is already indexed.
- [ ] Use single words, no spaces, no repeats, e.g.:
  `Doha,Qatar,school,nursery,tutor,tutoring,kids,children,activities,masterclass,family,parents,education,classes`

**4.8 Description formatting**
The description has extra leading spaces on each line (copy-paste indentation). Remove them.
- [ ] Also make sure everything claimed works (map, filters, reviews, requests, EN/RU/KK language switch).

**4.9 Copyright field**
Currently just `Sabil-Life`.
- [ ] Use the standard format: `2026 Sabil-Life` (or your legal company name).

**4.10 Subtitle is empty**
- [ ] Add a subtitle (30 chars), e.g. `Schools, tutors & kids in Doha`.

**4.11 Marketing URL is empty** (optional)
- [ ] Add your website if you have one.

**4.12 Support URL**
`https://support.sabil-life.com/`
- [ ] Open it from a phone and make sure it loads and has real contact info (email or form). A dead support URL causes rejections (Guideline 1.5).

### 🟢 Low — check before resubmitting

**4.13 Demo account**
`test@demo.kz` is set as the reviewer login.
- [ ] Log in with it on a real device right before submitting. Make sure it has the reviews, report and block features available, and that it won't hit any "verify email / OTP" step.
- [ ] Make sure the demo account sees the **Terms** screen. If it already accepted the terms, the reviewer won't see it, so reset it or explain this in the Notes.

**4.14 App Review contact**
The contact phone and email are personal (Almaz Amanzholuly, gmail). That's fine, but make sure someone checks them during review.

**4.15 China mainland availability**
There's no **ICP Filing Number** set. Without one, the app can't be distributed in China mainland. This won't cause a rejection elsewhere.
- [ ] Either add an ICP filing or remove China mainland in **Pricing and Availability**. The app targets Qatar, so removing it is simplest.

**4.16 iPad layout**
Apple keeps testing on iPad.
- [ ] Run the full flow (terms → login → listings → reviews → report → block → delete account) on an iPad, in both orientations if supported.

**4.17 Release setting**
"Automatically release after App Review, no earlier than **Dec 12, 2026 6:00 PM**" is set. That date has effectively passed, so after approval it will release right away. Change it if you want a specific launch date.

---

## 5. Resubmission steps

1. Implement section 2 (terms, filter, report, block, moderation) and the in-app fixes (placeholders, account deletion).
2. Bump the build number (e.g. 1.2.0 **(11)**), archive, and upload to App Store Connect.
3. Record the screen recording on a physical device (section 3).
4. In App Store Connect:
   - Version 1.2.0 → **Build** → select the new build.
   - Replace screenshots (4.1).
   - Fix keywords, subtitle, copyright, description (4.7–4.10).
   - **App Review Information → Notes**: explanation and recording link.
   - App Information: categories (4.6), age rating (4.2), optional custom EULA (2.1).
   - App Privacy: privacy URL and data types (4.3–4.4).
5. Reply to Apple's message in the submission thread (template in section 3).
6. Click **Resubmit to App Review**.
