---
type: Runbook
title: "TK-08 Duplicate or copy a campaign"
description: "How to reuse an existing campaign: as a copy inside your own organisation, or as a transfer request to another organisation."
tags: [task-card, content, en]
timestamp: 2026-11-28
lifecycle: active
---

# 🎯 Task card TK-08 — Duplicate or copy a campaign

> **For game managers.** How to reuse an existing campaign: as a copy inside your own organisation, or as a transfer request to another organisation.
> **Status:** v1.1 · 28-11-2026 · part of the LearnStrike Knowledge Base · language: EN.

---

**Two routes, two purposes.** **Duplicate campaign** makes a copy inside your own organisation — a handy starting point for a new group or a variant. **Copy campaign** sends a transfer request to another organisation, which has to accept it first.

---

## 📌 Highlights

| | |
|---|---|
| **Where** | Control Panel → **Campaigns** → open the campaign → **three dots** to the right of the title → **Duplicate campaign** or **Copy campaign** |
| **When to use** | A new edition of an existing journey; the same content for another organisation or subdomain |
| **What you need** | For copying: the subdomain of the receiving organisation (e.g. yourcompany) |
| **What comes along** | The campaign with all its settings (including tournament times and the certificate checkbox), challenges, modules, linked skills and the link to the micro games. When copying to another organisation the achievements come along too; for duplicating that is still to verify (item 1 at the bottom) |
| **What does *not* come along to another organisation** | **Tags** on the campaign · **leaderboards** · the **certificate design** · **daily challenges** · the **Theme → Display** setting |
| **Acceptance** | Copying runs through a request: the receiving organisation **accepts or declines** (in bulk too) |
| **Micro games** | Option: **skip** micro games the receiver has no access to |
| **Permissions** | Manager role (or higher), 2FA active |

💡 **Looking for a button and can't find it?** Many actions in the Control Panel sit under the **three dots** to the right of the title. That goes for these two as well.

---

## 🚀 Step by step

**Route A — Duplicating (within your own organisation)**

1. Open the **Control Panel** → **Campaigns** and click the campaign open.
2. Click the **three dots** to the right of the campaign title and choose **Duplicate campaign**.
3. A copy appears in your campaign list as a **Draft** (not published). All settings from the original come along, including the linked skills. Whether the **achievement settings** come along too is **[still to verify]**.
4. Adjust the name, texts and settings, and publish when you are ready (TK-06, step 10).

**Route B — Copying to another organisation (transfer request)**

1. Open the campaign → **three dots** → **Copy campaign**.
2. Enter the **subdomain** of the receiving organisation (required) — the part before `.learnstrike.app`.
3. Decide whether you want to **skip missing micro games** (checkbox). On = the copy goes ahead, but micro game modules the receiver has no access to are left out. Off = the request may fail on this; exactly what happens then is **[still to verify]**.
4. Click **Send copy request**.
5. **The receiver** sees the request in the Control Panel under **Transfer requests** and chooses **accept** or **decline** — per request or in bulk.
6. Once accepted, the campaign sits in the receiving organisation as a copy; the manager there adjusts and publishes it themselves.
7. **Set the tags again.** Tags on the campaign do not come along to another organisation. Without a tag, everyone in the receiving organisation sees the campaign, including people outside the audience (TK-05, TK-06).
8. Check what sits outside the campaign and so does not come along: leaderboards (TK-20), the certificate design (TK-22), daily challenges (TK-17) and the organisation's **Theme → Display** setting. The full checklist is in TK-27.

---

## ⭐ Golden rules & common mistakes

- **A copy is a snapshot.** If you change the original later, the copy does **not** change with it (and vice versa).
- **Get everything right before you copy.** After copying, every text change has to be made in every copy separately. With ten organisations, one typo is ten times the work.
- **Many copies? Check the first one before you make the rest.** Whatever is missing in the first copy will be missing in all of them (TK-27).
- **Double-check the subdomain.** A typo means the request lands at the wrong organisation, or at none at all.
- **Go through the achievements in the copy.** As long as point 1 below is open: after duplicating, check the achievement settings yourself.
- **Think about micro game access up front.** If the receiving organisation does not have the same micro games, use the skip missing micro games option — and fill the gaps manually afterwards.
- **Copying publishes nothing.** The receiver has to check, adjust and publish the campaign themselves.
- **Agree on it first.** Warn your contact at the receiving organisation that a request is coming — otherwise it just sits there unnoticed.
- **Progress never comes along.** Player scores and progress stay with the original; a copy always starts empty.

---

## ✅ Checklist

- [ ] Right route chosen: duplicate (own organisation) or copy (another organisation)
- [ ] For copying: subdomain checked (spelling!)
- [ ] Decision made: skip missing micro games yes/no
- [ ] Receiver informed about the request
- [ ] After duplicating: achievements and skills checked in the copy
- [ ] After copying to another organisation: tags on the campaign set again
- [ ] After copying to another organisation: leaderboards, certificate design, daily challenges and display checked (TK-27)
- [ ] Name and texts adjusted (no leftover references to the old version)
- [ ] Copy played through yourself before publishing

---

## 🔍 Done? How to check

For duplicating: is the copy in your campaign list as a Draft, and is the content right? Put the two campaigns side by side and walk through challenges, modules, skills and achievements. For copying: ask the receiver to confirm that the request arrived under **Transfer requests** and, after accepting, to check that all challenges and modules are complete — paying extra attention to any skipped micro game modules.

---

## 🔎 Still to verify

| # | What | How to check | Who |
|---|---|---|---|
| 1 | Do the achievement settings come along when duplicating? | Duplicate a campaign that has achievements set up and compare both campaigns at achievement level | 4Growth |
| 2 | What happens to a transfer request when "skip missing micro games" is **off** and the receiver is missing a micro game? | Send a request to an organisation without that micro game and record the error message | 4Growth |

*This card will be updated as soon as the tests are finished.*

---

*Basis: LearnStrike platform, as of April 2026 · UI and behaviour verified by 4Growth on 30-08-2026 in the live environment · what does and does not come along when copying to another organisation added on 28-11-2026, established by 4Growth in November 2026 in the live environment. Related cards: TK-06 (create/publish a campaign), TK-07 (challenges), TK-09 (micro game module), TK-22 (achievements), TK-27 (organisation under a reseller).*
