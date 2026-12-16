# Sabil-Life — App Store Connect, step 2 (for Claude in Chrome)

App: **Sabil-Life** (Apple ID 6792456118, bundle `io.sabilLife.app`) in https://appstoreconnect.apple.com.
Goal: finish the store changes for the Guideline 1.2 fix now that the Terms and Privacy pages are online.

**Rules**
- **Do NOT click "Submit for Review" / "Resubmit to App Review"**, and do not reply in the App Review thread.
- Save after each page.
- If a page doesn't match what this file says, or asks you to confirm something not listed here, stop and ask the owner.

---

## 0. Check the pages are live

Open both in a tab:
- https://support.sabil-life.com/terms → should show "Terms of Use" with the "Zero tolerance for objectionable content and abusive users" box.
- https://support.sabil-life.com/privacy → should show "Privacy Policy".

If either shows "Not found", **stop** and tell the owner the backend isn't deployed yet. Do nothing else.

## 1. Privacy Policy URL

Left sidebar → **App Privacy** → Privacy Policy URL → **Edit**:
`https://support.sabil-life.com/privacy`
(replaces the Google Docs link). Save.

## 2. App Privacy data types

Same page → **Data Types → Edit**. Make the declared list exactly this (add what's missing, remove anything else):

| Category | Data type | Why the app collects it |
|---|---|---|
| Contact Info | Name | Account profile |
| Contact Info | Email Address | Sign-in, account |
| Contact Info | Phone Number | Optional profile field |
| Location | Precise Location | Nearby listings, distances, saved home location |
| User Content | Photos or Videos | Providers upload listing photos |
| User Content | Other User Content | Reviews and ratings, requests sent to providers |
| Identifiers | User ID | Account ID |
| Identifiers | Device ID | Push-notification token (Firebase Cloud Messaging) |

For **every** data type, answer the follow-up questions like this:
- Purpose: **App Functionality** only.
- Linked to the user's identity: **Yes**.
- Used for tracking: **No**.

Then click **Publish** at the top of the App Privacy page.

## 3. Custom License Agreement (EULA)

Left sidebar → **App Information** → License Agreement → **Edit**.
- Choose the custom license agreement option (not "Apple's Standard License Agreement").
- Open https://support.sabil-life.com/terms, copy the page text from the "Terms of Use" heading down to the end of "11. Contact", and paste it in.
- Leave out the top line of links ("Support · Terms of Use · Privacy Policy").
- Apply it to all countries if asked. Save.

## 4. Final check (change only if wrong)

Look at each of these. Fix only if it's wrong, and list in your report what you fixed.

**Version page (iOS App 1.3.0):**
- Build: **1.3.0 (11)** attached.
- Screenshots: 5 on the iPhone tab, 5 on the iPad tab, order 01→05.
- Keywords: `Doha,Qatar,school,nursery,tutor,tutoring,kids,children,activities,masterclass,family,parents,education,classes`
- Copyright: `2026 Sabil-Life`
- Support URL: `https://support.sabil-life.com/`
- Description: no leading spaces at the start of lines.
- App Review Information → Notes: mentions `https://support.sabil-life.com/terms`, version 1.3.0 (not 1.2.0), and still has the `<the owner will add the link>` placeholder for the recording. Leave the placeholder.
- Version Release: **Manually release this version**.

**App Information:**
- Subtitle: `Schools, tutors & kids in Doha`
- Category: Primary **Education**, Secondary **Lifestyle**.
- Age Rating: questionnaire completed, with user-generated content = Yes. The Jan 15, 2027 banner is gone.

**Pricing and Availability:**
- China mainland is **not** in the list.

---

## Report back to the owner

- Sections 0–4: done / skipped (with why).
- What you fixed in section 4.
- The age rating App Store Connect shows now.
- Confirm you did **not** submit for review.
