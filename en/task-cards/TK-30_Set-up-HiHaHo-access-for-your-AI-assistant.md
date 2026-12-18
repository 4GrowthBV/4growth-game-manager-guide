---
type: Runbook
title: "TK-30 Set up HiHaHo access for your AI assistant"
description: "What a token is, what it means for how you log in, and how to give your AI assistant access to your folder in HiHaHo in three steps. No technical knowledge needed."
tags: [task-card, hihaho, ai, access, en]
timestamp: 2026-12-18
lifecycle: active
---

# 🔑 Task card TK-30 — Set up HiHaHo access for your AI assistant

> **For game managers.** Want your AI assistant (for example Claude) to add questions and chapters to your HiHaHo videos? Then it needs its own key: a **token**. This card explains what that is and how to set it up in three steps. You don't need any technical knowledge.
> **Status:** v1.0 · 18-12-2026 · part of the LearnStrike Knowledge Base · language: EN · **tested on Windows, not on Mac.**

> ⚠️ **Work in Claude Code.** Your assistant can only write in HiHaHo from **Claude Code**: open the Claude desktop app on your Windows computer and choose the **Code** tab at the top. It does not work in the Chat tab, in Cowork or in Claude in the browser.

---

## 📌 Highlights

| | |
|---|---|
| **Where you work** | In **Claude Code**: the Claude desktop app on Windows, **Code** tab. Not in Chat, Cowork or the browser |
| **What is a token** | A long secret code that lets a program enter HiHaHo on your behalf. A key for your assistant, not a password for you |
| **Your own login** | Doesn't change. In the Studio you log in with your email address and password, as always |
| **Where the token is kept** | Only on your computer, in your own Windows profile. Not in the chat, not in a file |
| **What you need** | A HiHaHo account with access to your folder, the number of that folder, and Claude Code (the Claude desktop app on Windows, **Code** tab). 4Growth arranges the account and folder number |
| **Time** | About 5 minutes, once per computer |
| **Does not work in** | The Chat tab, Claude Cowork and Claude in the browser: there your assistant can't reach your token or HiHaHo. Reading through the HiHaHo connector does work there |
| **Mac** | Not tested yet. On a Mac, ask 4Growth first |

---

## 💡 How it works

There are two ways to work in HiHaHo. They are separate.

```mermaid
flowchart LR
    J([You]) -- "email + password" --> S[HiHaHo Studio]
    A([Your AI assistant<br/>in Claude Code]) --> T["Token<br/>(only on your computer)"]
    T --> API[HiHaHo]
    S --> M[(Your folder)]
    API --> M
```

- **Working yourself:** you open the Studio in your browser and log in with your email address and password. Nothing changes there.
- **Letting your assistant work:** the assistant uses the token stored on your computer. It works only in your folder, and only after you have approved its proposal.
- **The token belongs to your HiHaHo account.** It can do everything your account is allowed to do. Treat it like a house key: don't lend it out, don't leave it lying around.
- **The token is not tied to your Claude account.** Claude doesn't remember it and should never see it. On another computer, you set it up again.
- **Reading works without a token too:** with the HiHaHo connector in Claude you log in with your own account. It can only look, not change anything.

---

## 🚀 Step-by-step

### 1. Create a token in the Studio

1. Log in to HiHaHo Studio.
2. Go to your **account settings** → **API**.
3. Create a new token. Give it a name you will recognise, for example `claude-laptop`.
4. **Copy the token right away** (Ctrl+C). Assume you can't see it again later.
5. Paste it nowhere except in step 2. Not in a document, email or chat.

### 2. Let Claude set up the token

1. Open **Claude Code**: the Claude desktop app, **Code** tab. Say: **"Set up my HiHaHo access."**
2. A window **HiHaHo-toegang instellen** opens.
3. Paste your token in the **Token** field with Ctrl+V. You only see dots; that's how it should be.
4. Enter the folder number you received from 4Growth in the **Mapnummer** field.
5. Click **Opslaan en testen** (save and test).

The window tests right away whether it works. Only when it does is the token saved on your computer. Claude only sees whether it worked, never the token itself.

> **Never paste the token into the chat with Claude.** If that happened anyway, see *Something went wrong?* below.

### 3. Check

After saving, Claude reports: **"Gelukt: je toegang werkt. Je assistent werkt in map …"** (it worked) with the name of your folder. If that isn't your folder, stop and ask 4Growth.

Want to check again later? Tell Claude: **"Check my HiHaHo access."**

---

## 🆘 Something went wrong?

| Message or situation | What to do |
|---|---|
| *HiHaHo herkent dit token niet* (token not recognised) | Create a new token in the Studio and repeat step 2 |
| *Map … is met deze toegang niet te zien* (folder not visible) | Check the folder number. If it's correct, ask 4Growth to give your account access to that folder |
| *Geen verbinding met HiHaHo* (no connection) | Check your internet connection and try again |
| The window doesn't open | You are probably working in the browser, in Cowork or on a Mac. Use the **Code** tab of the desktop app on Windows, or ask 4Growth |
| The token appeared in a chat, email, document or screenshot | Go to **API** in the Studio, **revoke the token** and create a new one. Repeat step 2 and let 4Growth know |
| Your assignment ends or your test is done | Revoke the token in the Studio. Let 4Growth know |

---

## ⭐ Golden rules

- **One token per person.** Never use a colleague's token and never give yours to anyone.
- **Only paste it into the window.** Never in the chat, an email, a document, a ticket or a screenshot.
- **Losing it is no problem.** You don't need a backup: just create a new token.
- **Done or in doubt? Revoke it.** A revoked token stops working immediately.
- **Your assistant works only in your folder,** and only writes after your approval. See TK-29.

---

## ✅ Checklist

- [ ] Token created in the Studio, with a recognisable name
- [ ] Token pasted only into the window
- [ ] Message *Gelukt*, with the name of your folder
- [ ] Token appears nowhere else (chat, document, email, screenshot)

---

## 🔎 Still to be verified

| Point | How we verify it | Who |
|---|---|---|
| Does the setup work on a Mac? | Run through it on a Mac with the Claude desktop app | 4Growth |
| Are the Studio labels in step 1 correct (English Studio)? | Create a token and compare the labels | 4Growth |

---

*Basis: HiHaHo Studio and API v2, as of December 2026 · setup tested on Windows 11 by 4Growth on 18-12-2026, not on Mac. Tested in Claude Cowork: does not work (separate environment, no access to HiHaHo). Related cards: TK-26 (create & manage a gamified video), TK-29 (build smart interactive videos). Skill: interactieve-video.*
