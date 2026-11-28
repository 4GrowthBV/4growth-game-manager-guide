---
type: Runbook
title: "TK-20 Create and export a leaderboard"
description: "How to build your own Leaderboard across one or more Campaigns, and export the standings to Excel."
tags: [task-card, game-modes, en]
timestamp: 2026-11-28
lifecycle: active
---

# 🎯 Task card TK-20 — Create and export a leaderboard

> **For game managers.** How to build your own Leaderboard across one or more Campaigns, and export the standings to Excel.
> **Status:** v1.1 · 28-11-2026 · part of the LearnStrike Knowledge Base · language: EN.

---

**A manual Leaderboard is a ranking that you put together yourself.** Unlike the automatic Leaderboard that every Campaign has by default (players see it as **Leaderboard**), here you decide: which Campaigns count, which period counts, and who counts in it (through tags). Ideal for a team competition or a themed month.

---

## 📌 Highlights

| | |
|---|---|
| **Where** | Control Panel → **Leaderboards** → **Add** button |
| **When to use** | Competition across several Campaigns, a fixed campaign period, or a ranking per audience (tag) |
| **What you need** | A name (per language), the Campaigns that count, and optionally tags to filter on |
| **Several Campaigns** | Scores from the Campaigns you pick are **added together** into a single ranking |
| **Tags** | Determine **who counts in the ranking**: only players with the chosen tag. *Seeing* it is open to everyone: every registered player sees all active Leaderboards |
| **How the score counts** | Per module the **highest score** within the score period (since November 2026, the same as the Campaign leaderboard) |
| **Times** | The Control Panel works in Dutch time; the player page shows the score period in **UTC** (see step 4) |
| **Difference from the Campaign leaderboard** | The Campaign leaderboard is automatic, one per Campaign (switch it off with the Campaign tickbox "Hide leaderboard", TK-06). A Leaderboard you create is manual, put together by you |
| **Where players see it** | As the **Leaderboards** button in the main navigation of the player app — not as a tile on the dashboard |
| **Export** | XLSX (Excel), straight from the Leaderboard list |
| **Permissions** | Manager role (or higher), 2FA enabled |

---

## 🚀 Step by step

1. Open the **Control Panel** → **Leaderboards** → **Add**.
2. Fill in the **Name** — per available language (tabs above the field). Pick a name players understand, e.g. "Summer competition 2026".
3. Set the **visibility period**: **Available from** / **Available until**. This decides *when* players see the Leaderboard.
4. Set the **score period**: **Score from** / **Score until**. This decides which scores count. Only points earned within this period make it into the ranking.
   - **Mind the time.** In a Dutch environment the Control Panel works in Dutch time, but the player page of the Leaderboard shows the period in UTC: one hour earlier in winter, two hours in summer. The counting itself is correct.
   - **Workaround:** set the score period to whole days and add one hour (winter time) or two hours (summer time). If in winter you set the period from 01:00 to 01:00 the next day, the player sees 00:00 to 00:00. Limit the actual playing time with the tournament mode of the Campaigns (TK-14).
5. Choose the **Campaigns** that count. Several Campaigns is fine: the scores a player earned in them are **added together**.
6. Optional: filter by **tags**. Here's how that works:
   - The tag decides **who counts in the ranking**. If this Leaderboard filters on `manager`, only players with the tag `manager` are in the list.
   - The tag does **not** decide who sees the Leaderboard. Every registered player sees all active Leaderboards of the organisation, including the one for another audience.
   - Combine the tag with Campaigns aimed at the same audience. You then get one ranking with the combined scores of *those* Campaigns, for exactly *that* group.
7. **Save.** The Leaderboard appears in the list.
8. Several Leaderboards? Decide the **order** in which players see them using the ordering function in the list (**Save order**).
9. Exporting: choose **Export** on the Leaderboard and you get an **XLSX** file with the current standings.

---

## 💡 What counts, and which number is for what?

**How a Leaderboard counts**

- Per module, the **highest score** the player achieved within the score period counts. Playing again only helps if the score is higher. This applies since November 2026 and matches the Campaign leaderboard.
- Bonus points from achievements in the chosen Campaigns count too. Whether that also applies to other bonus points, such as those from battles, is **[still to verify]**.
- Whether a Leaderboard you create later still counts the earlier scores within the score period is **[still to verify]**. So create it before the first player plays.

**A player is missing? Three possible reasons**

- They don't have the tag the Leaderboard filters on.
- They haven't earned any points yet within the score period in the chosen Campaigns.
- It is an administrator who is not a member of the organisation. Such an account does not appear on a Leaderboard. So test with an ordinary player account (TK-28).

**Three totals players mix up**

| What the player sees | What it counts | What it is for |
|---|---|---|
| The **Campaign leaderboard** | The points in that one Campaign | The standings within one Campaign |
| A **Leaderboard** | The Campaigns you chose, within the score period, for players with the tag | The result of your competition |
| **XP** in the profile | The player's total in the organisation, regardless of your score period and choice of Campaigns **[still to verify]** | Personal progress, not a result |

So the three numbers are rarely the same. Say in your announcement which number decides the result.

---

## ⭐ Golden rules & common mistakes

- **Tags decide who counts, not who watches.** That is how you give each audience its own ranking. But every player can also open the other group's Leaderboard. If groups must not see each other's standings, a tag is not enough.
- **Visibility ≠ score period.** These are two different things: you can show a Leaderboard until the end of December while only November scores count. Set both deliberately.
- **Forget the score period and you get an empty or unfair list.** Does your campaign start on 1 September? Then set "Score from" to 1 September, otherwise old scores count too.
- **Filtering on tags? Check the tags first.** Check tag assignment (TK-05) before the start — a player without the tag does not count in the ranking.
- **Set the score period to whole days, plus one hour (winter) or two hours (summer).** Then the player page shows whole days too (step 4).
- **Test with an ordinary player account.** An administrator who is not a member of the organisation does not appear on a Leaderboard; you see an empty list and think something is broken.
- **Organisation copied or newly created?** Leaderboards do not come along. Create them again in every organisation (TK-27).
- **Multilingual? Fill in both languages.** An empty language shows an empty name to players with that language setting.
- **Handing out prizes? Export on the end date.** The export shows the standings at that moment — so plan your export right after the score period ends.

---

## ✅ Checklist before you go live

- [ ] Name filled in for every language the organisation uses
- [ ] Visibility period matches what you told players
- [ ] Score period matches the start and end of the campaign: whole days, plus one hour (winter) or two hours (summer)
- [ ] Right Campaigns ticked (scores are added together)
- [ ] Tag filter chosen deliberately (or deliberately left empty)
- [ ] Checked that the intended audience actually has the tag
- [ ] Order of Leaderboards makes sense for the player
- [ ] The announcement says which number decides the result
- [ ] Tested with an ordinary player account, without a management role

---

## 🔍 Done? How to check

Open the player environment (menu → **View app**) and look at **Leaderboards** in the main navigation at the top: is your Leaderboard there, is the name right, and do scores appear after you play a module with a player account in a Campaign that counts? Use an ordinary player account for this, without a management role. If you use a tag filter, also test with a player account *without* that tag: that account should see the Leaderboard, but is not in it. Play one module twice and check that only the highest score counts (TK-28).

---

## 🔎 Still to verify

| # | What | How to check | Who |
|---|---|---|---|
| 1 | Does a Leaderboard created later count scores that were earned before it was created, but within the score period? | Play a module with a player account, then create a Leaderboard with a score period that includes that moment, and see whether the score is in it | 4Growth |
| 2 | What exactly goes into the XP total in the player's profile? | Have a player account play in two Campaigns and compare the profile with the Campaigns | 4Growth |
| 3 | Does a player without the tag see the Leaderboard, without being in it? | Open the Leaderboards page with a player account without the tag | 4Growth |
| 4 | Which bonus points count besides those from achievements, and over which period? | Play a battle within the score period and compare the Leaderboard | 4Growth |

---

*Basis: LearnStrike platform, as of April 2026 · the adding up of scores across Campaigns and the place in the player navigation verified by 4Growth on 30-08-2026 · how tags work corrected on 28-11-2026 (still to be confirmed in practice, see Still to verify, item 3) · the time display, the counting per module and the behaviour of an administrator who is not a member added on 28-11-2026 and established by 4Growth in November 2026 in the live environment. Related cards: TK-05 (tags), TK-06 (Campaign, leaderboard on/off), TK-14 (tournament), TK-21 (player dashboard), TK-23 (exports), TK-27 (organisation under a reseller), TK-28 (testing as a player).*
