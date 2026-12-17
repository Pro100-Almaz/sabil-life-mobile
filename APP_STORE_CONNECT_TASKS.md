# Sabil-Life — App Store Connect tasks (for Claude in Chrome)

You are working in **App Store Connect** (https://appstoreconnect.apple.com), in the app **Sabil-Life** (Apple ID 6792456118, bundle `io.sabilLife.app`). This is the fix for the Dec 9, 2026 rejection under Guideline 1.2 (user-generated content). The code side is done; these are the store-listing changes.

**Rules**
- Do every task below and save after each page.
- **Do NOT click "Submit for Review" / "Resubmit to App Review"**, and do not reply in the App Review thread. The owner will do that after recording the screen video.
- If something doesn't match what this file says (button missing, field already has the value, a page asks to confirm something not listed), stop and ask the owner.
- If a file upload needs a local file you can't attach, tell the owner which files to drag in and where.

---

## 1. Select the new build

App Store → iOS App → the version in review prep → **Build** → choose build **1.3.0 (11)**.
If the version shown is still **1.2.0**, change the version number to **1.3.0** first (the new build is 1.3.0). If you can't change it, stop and ask the owner.

Export compliance question, if asked: the app only uses standard HTTPS → "None of the algorithms mentioned above" / exempt.

## 2. Screenshots

Same version page → **Previews and Screenshots**.

- **iPhone 6.9" Display**: delete all existing screenshots, upload, in order, the files from:
  `/Users/almazamanzholuly/Documents/sabil/sabil-life/mobile/build/screenshots/iphone/`
- **iPad 13" Display**: delete all existing screenshots (they show "FEATURED IMAGE PLACEHOLDER" and a "Will AI take your job?" event), upload, in order, the files from:
  `/Users/almazamanzholuly/Documents/sabil/sabil-life/mobile/build/screenshots/ipad/`

Order = file name order (`01_…`, `02_…`, …).

## 3. Version text fields

Same version page:

- **Promotional Text** (optional): `Find schools, nurseries, activities and masterclasses for your family in Doha.`
- **Description**: keep the existing text, but **remove the leading spaces at the start of each line**. Don't change the wording.
- **Keywords** (replace all):
  `Doha,Qatar,school,nursery,tutor,tutoring,kids,children,activities,masterclass,family,parents,education,classes`
- **Support URL**: `https://support.sabil-life.com/`
- **Marketing URL**: leave empty.
- **Copyright**: `2026 Sabil-Life`

### App Review Information (same page, lower down)
- Sign-in: keep the demo account `test@demo.kz` as it is (don't change the password field).
- **Notes** (replace all):

```
Guideline 1.2 — user-generated content safeguards in this build:

1. Terms of Use (EULA): users must tick "I agree to the Terms of Use" before signing in or registering (login screen, sign-up screen and the quick sign-in sheet). The terms state zero tolerance for objectionable content and abusive users: https://support.sabil-life.com/terms
2. Content filtering: review text is checked server-side for objectionable language (English, Russian, Kazakh) before it is published.
3. Reporting: every review has a ⋯ menu → "Report review" with a reason. The review is hidden for the reporter immediately.
4. Blocking: the same ⋯ menu has "Block <user>". All of that user's reviews disappear immediately and our team is notified.
5. Moderation: every report emails our team; we act within 24 hours, remove the content and ban the author.
6. Account deletion: Settings → Delete account.

How to test: Settings → sign in with the demo account (tick the Terms box) → Schools → King's College Doha → Reviews → ⋯ → Report / Block.

Screen recording: <the owner will add the link>
```

- Contact info: leave as is.

## 4. App Information (left sidebar)

- **Subtitle**: `Schools, tutors & kids in Doha`
- **Category**: Primary **Education**, Secondary **Lifestyle**.
- **Content Rights**: leave as is.
- **Age Rating → Edit**: answer honestly with these facts:
  - The app has **user-generated content** (public written reviews with star ratings) → answer **Yes** to user-generated content.
  - Users can send requests/messages to providers (tutors, schools) → answer **Yes** to messaging/chat if the questionnaire asks about communication between users.
  - Location: the app uses location to show nearby listings and distance; it does **not** share a user's location with other users → **No** to location sharing.
  - Dating: **No**.
  - No violence, sexual content, profanity, gambling, alcohol, drugs, horror, medical info, contests, or unrestricted web browsing → **None / No** for all of those.
  - Accept whatever rating results (likely 12+ or higher). This also clears the "update age rating answers by Jan 15, 2027" banner.
- **License Agreement → Edit** → choose a custom EULA and paste the full text of
  https://support.sabil-life.com/terms (open it in a tab and copy the page text; title line included). If the page shows "Not found", skip this step and tell the owner the backend still needs deploying.

## 5. App Privacy (left sidebar)

- **Privacy Policy URL**: `https://support.sabil-life.com/privacy` (replace the Google Docs link).
- **Data Types → Edit**. Make sure exactly these are declared. All are **linked to the user**, **not used for tracking**, purpose **App Functionality** (add nothing else):
  - Contact Info → **Name**
  - Contact Info → **Email Address**
  - Contact Info → **Phone Number** (optional profile field)
  - Location → **Precise Location** (nearby listings, distance) — set to **linked to the user** (the home location is saved to the account).
  - User Content → **Photos or Videos** (providers upload listing photos)
  - User Content → **Other User Content** (reviews, requests to providers)
  - Identifiers → **User ID**
  - Identifiers → **Device ID** (push-notification token, Firebase Cloud Messaging)
- Publish the privacy changes.

## 6. Pricing and Availability

- Remove **China mainland** from the availability list (there's no ICP filing; the app targets Qatar).
- Leave price as is.

## 7. Release setting (version page, "Version Release")

- Choose **Manually release this version**, so the owner decides the launch moment after approval.

---

## When you're done

Report back to the owner:
- each section above: done / skipped (with why),
- anything that looked wrong,
- confirmation that you did **not** submit for review.
