---
type: Runbook
title: "TK-27 Create & check an organisation under a reseller"
description: "How to create a new organisation as a reseller with a copy of your campaigns, and check what does not come along by itself."
tags: [task-card, organisation, en]
timestamp: 2026-11-28
lifecycle: active
---

# 🏢 Task card TK-27 — Create & check an organisation under a reseller

> **For game managers with the Reseller role.** How to create a new organisation with a copy of your campaigns, and check what does not come along by itself.
> **Status:** v1.0 · 28-11-2026 · part of the LearnStrike Knowledge Base · language: EN.

---

**A new organisation gets your campaigns, but not everything around them.** As a reseller you create a separate organisation for each client or team and have the campaigns of your source organisation copied. Leaderboards, tags on campaigns, the certificate design and daily challenges do not come along. This card gives you the order of work and the checklist to deal with that.

---

## 📌 Highlights

| | |
|---|---|
| **Where** | **Admin → Organisations** → add an organisation. While creating it: the **Copy resources** block with the options **Campaigns** and **Dashboard tiles** |
| **When to use** | One programme for several clients or teams, each in its own environment with its own ranking |
| **What you need** | The Reseller role, and a source organisation in which everything is finished and tested |
| **What comes along** | Campaigns with their settings (including tournament times and the certificate checkbox), challenges, modules, achievements and the link to the micro games |
| **What does *not* come along** | **Tags** on campaigns · **Theme → Display** · **leaderboards** · the **certificate design** · **daily challenges** · the organisation's **logo** and **time zone** |
| **Permissions** | Reseller role, 2FA active. Whether your organisation is a reseller is arranged by 4Growth |

---

## 🚀 Step by step

**A. Before copying: finish the source**

1. Finish everything in the source organisation: texts, modules, tournament settings, the certificate checkbox. After copying, every change has to be made in every organisation separately.
2. Check the source for empty, duplicate and outdated texts. If you work with an AI assistant, have it follow the [tekst-audit](../../skills/tekst-audit/SKILL.md) skill (text audit).
3. Test the source as a player (TK-28).
4. Agree on a moment after which the content no longer changes. That moment is the copying.

**B. One organisation first**

5. Go to **Admin → Organisations** and add one organisation. Under **Copy resources**, tick **Campaigns**, and **Dashboard tiles** if you also want to take over the home screen.
6. In that first organisation, work through the checklist below and fix what is missing.
7. Play as a player in that organisation, with a player account per audience (TK-28). Is what each audience sees correct? Does the score appear on the leaderboard?
8. Write down what you had to fix. That is your work list for the rest.

**C. Then the rest**

9. Only now create the other organisations.
10. Work through the same checklist per organisation. If there are many, an AI assistant can do this in bulk with the [veilig-bulkwerk](../../skills/veilig-bulkwerk/SKILL.md) skill (safe bulk work): a trial on one organisation first, then the rest, and read everything back in afterwards.
11. On the day before the start, count per organisation whether the leaderboards exist and the tags are on the campaigns.

---

## ✅ Checklist per organisation

- [ ] **Tags on every campaign** set again. Without a tag everyone sees all campaigns, including those of another audience (TK-05, TK-06)
- [ ] **Theme → Display** the same as the source (light or dark). With the wrong display, texts can disappear against the background
- [ ] **Leaderboards** created: name, campaigns, tags and score period (TK-20). If you have a ranking per audience, that is one per audience
- [ ] **Certificate design** moved across. The new organisation starts with the platform's default certificate (TK-22)
- [ ] **Tournament mode** and times checked. They come along with the campaign, but check them (TK-14)
- [ ] **Daily challenges** scheduled again (TK-17)
- [ ] The organisation's **logo** and **time zone** set
- [ ] Checked as a player: right campaigns per audience, score appears on the leaderboard

---

## ⭐ Golden rules & common mistakes

- **Create the organisations well in advance.** Allow two weeks before the start. Checking takes time per organisation, and with many organisations that adds up quickly.
- **Check the first copy before you make the rest.** Whatever is missing in the first will be missing in all of them.
- **After copying, every change is a change per organisation.** A typo in the source then has to be fixed in every copy separately. So lock the content before you copy.
- **The certificate checkbox comes along, the design does not.** The design only counts when the certificate is downloaded, so it can still be moved across after the start. The checkbox must be ticked before players complete the campaign (TK-22).
- **Create leaderboards before the first player plays.** Whether a leaderboard created later still counts earlier scores has not been established yet (TK-20, item 1). And without a leaderboard players see no standings.
- **Test in a copied organisation, not only in the source.** The things that do not come along are exactly the things you only see in the copy.

---

## 🔍 Done? How to check

Open one copied organisation as a player, with an ordinary player account per audience (TK-28). Do you only see the campaigns of your audience? Play a module and check that your score appears on the right leaderboard. Complete a campaign and download the certificate: is it your design? Then count the leaderboards per organisation in the Control Panel.

---

## 🔎 Still to verify

| # | What | How to check | Who |
|---|---|---|---|
| 1 | Does a leaderboard created later count earlier scores within the score period? | See TK-20, item 1 | 4Growth |

---

*Basis: LearnStrike platform, as of November 2026 · what does and does not come along and the checklist established by 4Growth in November 2026 in the live environment. Related cards: TK-05 (tags), TK-08 (copy a campaign), TK-14 (tournament), TK-17 (daily challenge), TK-20 (leaderboard), TK-22 (certificates), TK-28 (testing as a player).*
