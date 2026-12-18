---
type: Runbook
title: "TK-29 Build smart interactive videos in HiHaHo (by hand and with AI)"
description: "How to build the interaction in a HiHaHo video: let AI prepare it, videos without speech, branching on cuts, layout, pass mark and testing. Every step by hand in the Studio or with your AI assistant."
tags: [task-card, content, hihaho, ai, en]
timestamp: 2026-12-18
lifecycle: active
---

# 🧩 Task card TK-29 — Build smart interactive videos in HiHaHo (by hand and with AI)

> **For game managers.** How to build the interaction in a HiHaHo video: questions, branches, chapters, layout and pass mark. You can do every step yourself in the Studio, or let your AI assistant prepare it.
> **Status:** v1.0 · 18-12-2026 · part of the LearnStrike Knowledge Base · language: EN.

---

**Two routes, one result.** Every step on this card has two blocks. **In the Studio** describes the buttons for doing it yourself. **With your AI assistant** describes what an assistant can do for you and what you check afterwards. How to put a video in the right folder and get it into LearnStrike is covered in TK-26.

> **Screen labels.** The labels on this card were checked in the Dutch Studio. The English labels are translations [still to verify]; the Dutch label is given in brackets where it helps.

---

## 📌 Highlights

| | |
|---|---|
| **Where** | HiHaHo Studio → open the video → **Add interactions** (Voeg interacties toe). On the right is the **hihaho AI Assistant** panel. Video settings via **Settings** |
| **When to use** | Making an explainer video interactive, a video with choices and its own feedback fragments, a video without speech |
| **Two routes** | Build it yourself in the Studio, or let your AI assistant prepare it with the skill [interactieve-video](../../skills/interactieve-video/SKILL.md) |
| **What your assistant needs** | To read and write: its own access to HiHaHo for your folder. 4Growth arranges that; you set it up with TK-30, in Claude Code |
| **Always by hand** | The pass mark, the player theme, and correcting a subtitle |

---

## 🚀 Step by step

### 1. Prepare

**In the Studio**
1. Open the video and go to **Settings** → **General** (Algemeen).
2. Fill in **Goal** (Doel) and **Learning objective** (Leerdoel). HiHaHo's AI uses them to write sharper questions and feedback.
3. Decide: does the video have speech? Then the AI can prepare a lot (step 2). No speech? Go to step 3.

**With your AI assistant**
- Ask your assistant to look at the video: title, length, existing questions and interactions, and whether there are subtitles. Reading changes nothing.

### 2. Let AI prepare it (video with speech)

**In the Studio**
1. In the **hihaho AI Assistant** panel, click **Video subtitles** (Video ondertiteling). The subtitles are also the basis for the other AI functions.
2. Then click **Questions** (Vragen) for a set of questions, or **Menu interaction** (Menu interactie) for a table of contents with chapters.
3. The AI can grade open questions with **rubrics**: criteria an answer is scored on.
4. Review everything. Edit or delete a question that sits at an awkward moment, for example in the middle of a fragment.

**With your AI assistant**
- Your assistant can start the same AI tasks (subtitles, questions, chapters) and tell you when they are done. A task takes a few minutes.
- It then reads the result and suggests improvements: move a question, sharpen a distractor, drop a question.

### 3. Video without speech

**In the Studio**
1. For a video without speech, the AI cannot create subtitles, questions or chapters. The task stops without a clear message.
2. Build the questions yourself. Watch the video and note the moments where a new rule or step appears on screen.
3. Place each question just before that moment: the player predicts the rule and sees right after whether they were right.

**With your AI assistant**
- An assistant that can look at images can step through the video, note the moments and propose times, questions, answers and distractors. You approve the proposal before it places anything.

### 4. Branching on cuts

Some videos are edited for branching: after a question comes a fragment for a correct answer and a fragment for a wrong answer. Between the fragments there is often a short **marker card**, for example a plain coloured frame of one second.

**In the Studio**
1. Find the marker cards on the timeline and note the start and end of each fragment.
2. Place the question on the marker card before the feedback fragments.
3. Open the question → **Feedback** tab → **Enable feedback** (Feedback inschakelen): choose **No feedback** (Geen feedback). The video gives the feedback itself.
4. **Set up interaction** tab (Interactie instellen) → **Action on correct answer** (Actie bij correct antwoord): **Jump to a specific time in the video** (Spring naar specifieke tijd in video), to the start of the correct fragment. Do the same for **Action on wrong answer** (Actie bij fout antwoord), to the wrong fragment.
5. At the end of each fragment, add a **Jump to** interaction (Spring naar): to the fragment that comes next, so the player does not see the fragment of the other route.
6. Also jump over every marker card, so it does not flash on screen.
7. Go to **Settings** → **Score** and leave **Calculate the score based on all questions in the video** off. Then only answered questions count; HiHaHo recommends this for branching.

**With your AI assistant**
- Your assistant can find the cuts (scene changes and silences in the audio) and match them with the subtitles. That way it recognises which fragment belongs to correct and which to wrong.
- It proposes the routes in a table (time, fragment, what happens) and, after your approval, places the questions and jumps.

> 💡 **Having a video recorded?** Record a correct and a wrong fragment per question, with a one-second marker card in between. The video can then be branched in a few minutes.

### 5. Layout

**In the Studio**
1. **Pause screen**: keep the text short, large and centred. Set the layout in the pause screen's text editor.
2. **Table of contents** (shown on the timeline as Contents): under **Menu settings**, turn on **Start collapsed** (Ingevouwen beginnen) and **Close the menu after navigating to the chapter**. The menu then does not cover the picture.
3. **Theme**: the colours of buttons, questions and the player bar belong to the folder's theme. You do not set them per video. Want a different theme? 4Growth arranges that. Give your own interactions, such as a pause screen, the theme's main colour, so everything matches.

**With your AI assistant**
- Your assistant can place pause screens and tables of contents with the right layout and colours. Always check the result in **Preview**.

### 6. Pass mark

**In the Studio**
1. Go to **Settings** → **Score** → **Percentage of points to pass** (Percentage punten om te slagen) and enter the percentage.

**With your AI assistant**
- This can only be done in the Studio. Your assistant reminds you.

### 7. Versions

**In the Studio**
1. Before a big change, make a copy or put a version in the name (for example "_Edited1", then "_Edited2"). The overview then shows which video was edited.

**With your AI assistant**
- Your assistant updates the name after each editing round.

### 8. Test

**In the Studio**
1. Click **Preview** and play the video.
2. Play every route: every correct answer and every wrong answer. Check that every jump lands in the right place and that no marker card flashes on screen.
3. Then test in LearnStrike as a player (TK-28).

**With your AI assistant**
- After placing, your assistant reads everything back and, if it may work in your browser, can play the routes and check the time after each jump. It reports what it did not test.

---

## ⭐ Golden rules & common mistakes

- **Let AI prepare, but decide yourself.** Review every generated question, rubric and subtitle. Subtitles sometimes contain a misheard word; correct it under **Settings** → **Subtitles** with the pencil icon.
- **No marker card on screen.** Always jump over it.
- **Test every route**, not just the correct one.
- **Do not move a video to get a different theme.** The folder also decides in which LearnStrike environment the video appears (TK-26).
- **One thing at a time.** Let your assistant make a proposal first and place only after your approval.

---

## ✅ Checklist

- [ ] Goal and Learning objective filled in
- [ ] AI suggestions reviewed, or questions built yourself for a video without speech
- [ ] For branching: No feedback, an action on correct and on wrong answer, jumps at the end of each fragment
- [ ] No marker card visible
- [ ] Table of contents collapsed
- [ ] Pass mark set
- [ ] Version in the name
- [ ] Every route tested in Preview, then as a player in LearnStrike

---

## 🔍 Done? How to check

Play the video in **Preview** to the end, once with only correct answers and once with wrong answers. Does every jump land right, is no marker card visible and is the score at the end what you expect? Then test in LearnStrike (TK-28).

---

## 🔎 Still to verify

| Point | How we verify it | Who |
|---|---|---|
| Whether LearnStrike fetches videos from a subfolder (relevant for a separate theme per subfolder) | Publish a test video in a subfolder and see whether it appears in LearnStrike | 4Growth |
| How the score of a branched video comes through in LearnStrike | Play a branched test video as a player with correct and wrong answers and compare the points | 4Growth |
| Whether an AI assistant can replace a subtitle, or only the Studio can | Try it with the skill interactieve-video | 4Growth |
| The English screen labels on this card | Check in the Studio with the language set to English | 4Growth |

---

*Basis: HiHaHo Studio, as of December 2026 · labels, AI functions and branching checked by 4Growth on 18-12-2026 (Dutch Studio). Related cards: TK-25 (text & video modules), TK-26 (create & manage a gamified video), TK-28 (test as a player). Skill: interactieve-video.*
