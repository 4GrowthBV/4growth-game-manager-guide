---
type: Runbook
title: "TK-28 Test as a player before go-live"
description: "How to test a campaign or tournament the way a player experiences it: with a player account, in the browser and the app, and with four fixed edge cases."
tags: [task-card, testing, en]
timestamp: 2026-11-28
lifecycle: active
---

# 🧪 Task card TK-28 — Test as a player before go-live

> **For game managers.** How to test a campaign or tournament the way a player experiences it: with a player account, in the browser and the app, and with four fixed edge cases.
> **Status:** v1.0 · 28-11-2026 · part of the LearnStrike Knowledge Base · language: EN.

---

**Test with an account without a management role.** An administrator who is not a member of the organisation does not count as a player: the account does not appear on a leaderboard and walks past locks that stop a player. Whether that also applies to your own account with the Manager role is still to verify (item 1 at the bottom). With an ordinary player account you know for sure, and you find the errors players would otherwise find on day one.

---

## 📌 Highlights

| | |
|---|---|
| **Where** | The player environment: in the browser *and* in the app on iOS and Android |
| **When to use** | Before every go-live; for a tournament or event well in advance, and once more in a copied organisation (TK-27) |
| **What you need** | An **ordinary player account** per audience with the right tags (TK-01); an iPhone and an Android device if your players use the app |
| **Administrator** | An administrator who is not a member of the organisation does not count as a player: is not on a leaderboard and bypasses locks |
| **Preview** | The preview of a module does not save scores. Useful for seeing the content, not for testing the counting |
| **Permissions** | To create test accounts: Manager role (or higher) |

---

## 🚀 Step by step

**A. Getting ready**

1. Create a player account per audience, without the Manager role, with the same tags as the real players (TK-01).
2. Preferably test in a separate test organisation, so test scores do not end up in the real ranking. If you don't have one, ask 4Growth. If you work with copied organisations, also test in one copy.
3. Log in as a player. Do that in the browser, and in the app on iOS and on Android. What works in the browser does not automatically work in the app.

**B. The ordinary run-through**

4. Go through the campaign as each audience. Do you see the right campaigns and not those of another audience? Are the texts, the order and the locks correct?
5. Play every module once. Do points and stars come in, and are the start and end screens right?

**C. Four fixed edge cases**

6. **Play twice.** Play one module twice, the second time with a lower score. Then compare the leaderboard with the sum of your campaign scores. Per module only the highest score should count (TK-20).
7. **Fail.** Play a quiz and fail it on purpose. What does the player see, and can they play again? Does that match what you set (TK-10)?
8. **Abandon.** Start a quiz, stop halfway and open it again. Can the player continue or start again, and which score counts?
9. **Switch away.** During a quiz question, switch to another tab or another app for longer than the time per question, and come back. What does the player see? Put what you find in your instructions for players.

**D. Recording**

10. Per step, note what you did and what you saw, with a screenshot, the time and whether it was the browser or the app.
11. Also write down what you did *not* test. "Checked everything" is only true if you can list which screens and audiences you have seen.

---

## ⭐ Golden rules & common mistakes

- **No account with a management role for a test of points or rankings.** You may see an empty leaderboard and look for an error that is not there, or miss one that is.
- **The browser says nothing about the app.** The app can show different content or an older version. Test on both platforms, on a real device.
- **Test per audience.** A test with one tag says nothing about what the other group sees.
- **Test well in advance.** For a tournament, allow two weeks before the start. An error you find the evening before has to be fixed under pressure.
- **Test in a copy, not only in the source.** Leaderboards and tags on campaigns do not come along when copying to another organisation (TK-08, TK-27).
- **A player reports a problem: replay it first.** Replay the report with a player account before you change anything or send anything to players. Ask the player for a screenshot, the time and whether it was the app or the browser.

---

## ✅ Checklist

- [ ] Player account per audience, without the Manager role, with the right tags
- [ ] Tested in the browser, in the app on iOS and in the app on Android
- [ ] Every audience sees only its own campaigns
- [ ] Played twice: the leaderboard counts the highest score per module
- [ ] Quiz failed: behaviour matches the setting
- [ ] Quiz abandoned and reopened: behaviour known
- [ ] Switched away during a question: behaviour known and included in the instructions for players
- [ ] Recorded what was tested and what was not

---

## 🔍 Done? How to check

Can you say for every audience: this account played this campaign on this device, and the score is on this leaderboard? Then you are done. If you cannot say that for one audience or one platform, that part has not been tested yet.

---

## 🔎 Still to verify

| # | What | How to check | Who |
|---|---|---|---|
| 1 | Does an account with the Manager role that is a member of the organisation count as a player, or does the same apply as for an administrator who is not a member? | Have a Manager account play a module and look at the leaderboard | 4Growth |
| 2 | What exactly does the player see when switching away during a quiz question? | See TK-10, item 1 | 4Growth |

---

*Basis: LearnStrike platform, as of November 2026 · the behaviour of an administrator who is not a member and the counting when playing twice established by 4Growth in November 2026 in the live environment; the other edge cases are test steps, see Still to verify. Related cards: TK-01 (users), TK-10 (quiz), TK-14 (tournament), TK-20 (leaderboard), TK-27 (organisation under a reseller).*
