---
type: Runbook
title: "TK-30 HiHaHo-toegang voor je AI-assistent instellen"
description: "Wat een token is, wat het betekent voor je inloggen, en hoe je in drie stappen je AI-assistent toegang geeft tot jouw map in HiHaHo. Zonder technische kennis."
tags: [taakkaart, hihaho, ai, toegang, nl]
timestamp: 2026-12-18
lifecycle: active
---

# 🔑 Taakkaart TK-30 — HiHaHo-toegang voor je AI-assistent instellen

> **Voor game managers.** Wil je dat je AI-assistent (bijvoorbeeld Claude) vragen en hoofdstukken in je HiHaHo-video's zet, dan heeft hij een eigen sleutel nodig: een **token**. Deze kaart legt uit wat dat is en hoe je het in drie stappen instelt. Je hebt er geen technische kennis voor nodig.
> **Status:** v1.0 · 18-12-2026 · onderdeel LearnStrike Kennisbank · taal: NL · **getest op Windows, niet op Mac.**

> ⚠️ **Werk in Claude Code.** Je assistent kan alleen in HiHaHo schrijven vanuit **Claude Code**: open de Claude-desktopapp op je Windows-computer en kies bovenin het tabblad **Code**. In het tabblad Chat, in Cowork en in Claude in de browser werkt het niet.

---

## 📌 Highlights

| | |
|---|---|
| **Waar werk je** | In **Claude Code**: de Claude-desktopapp op Windows, tabblad **Code**. Niet in Chat, Cowork of de browser |
| **Wat is een token** | Een lange geheime code waarmee een programma namens jou bij HiHaHo binnenkomt. Een sleutel voor je assistent, geen wachtwoord voor jou |
| **Je eigen inloggen** | Verandert niet. In de Studio log je in met je e-mailadres en wachtwoord, zoals altijd |
| **Waar het token staat** | Alleen op jouw computer, in je eigen Windows-profiel. Niet in de chat, niet in een bestand |
| **Wat je nodig hebt** | Een HiHaHo-account met toegang tot jouw map, het nummer van die map, en Claude Code (de Claude-desktopapp op Windows, tabblad **Code**). Account en mapnummer regelt 4Growth |
| **Tijd** | Ongeveer 5 minuten, één keer per computer |
| **Werkt niet in** | Het tabblad Chat, Claude Cowork en Claude in de browser: daar kan je assistent niet bij je token en niet bij HiHaHo. Lezen via de HiHaHo-koppeling kan daar wel |
| **Mac** | Nog niet getest. Werk je op een Mac, vraag dan eerst 4Growth |

---

## 💡 Zo werkt het

Er zijn twee manieren om in HiHaHo te werken. Ze staan los van elkaar.

```mermaid
flowchart LR
    J([Jij]) -- "e-mail + wachtwoord" --> S[HiHaHo Studio]
    A([Je AI-assistent<br/>in Claude Code]) --> T["Token<br/>(alleen op jouw computer)"]
    T --> API[HiHaHo]
    S --> M[(Jouw map)]
    API --> M
```

- **Zelf werken:** je opent de Studio in je browser en logt in met je e-mailadres en wachtwoord. Daar verandert niets aan.
- **Je assistent laten werken:** de assistent gebruikt het token dat op jouw computer staat. Hij werkt alleen in jouw map en pas nadat jij zijn voorstel hebt goedgekeurd.
- **Het token hoort bij jouw HiHaHo-account.** Het kan alles wat jouw account mag. Daarom behandel je het als een huissleutel: niet uitlenen, niet laten slingeren.
- **Het token zit niet vast aan je Claude-account.** Claude onthoudt het niet en hoort het nooit te zien. Werk je op een andere computer, dan stel je het daar opnieuw in.
- **Alleen lezen kan ook zonder token:** via de HiHaHo-koppeling in Claude log je in met je eigen account. Die kan alleen kijken, niets veranderen.

---

## 🚀 Stappenplan

### 1. Token aanmaken in de Studio

1. Log in op de HiHaHo Studio.
2. Ga naar je **accountinstellingen** → **API**.
3. Maak een nieuw token aan. Geef het een naam waaraan je het herkent, bijvoorbeeld `claude-laptop`.
4. **Kopieer het token meteen** (Ctrl+C). Ga ervan uit dat je het later niet meer kunt zien.
5. Plak het nergens anders dan in stap 2. Niet in een document, mail of chat.

### 2. Claude het token laten instellen

1. Open **Claude Code**: de Claude-desktopapp, tabblad **Code**. Zeg: **"Stel mijn HiHaHo-toegang in."**
2. Er opent een venster **HiHaHo-toegang instellen**.
3. Plak bij **Token** je token met Ctrl+V. Je ziet alleen puntjes; dat hoort zo.
4. Vul bij **Mapnummer** het nummer in dat je van 4Growth hebt gekregen.
5. Klik op **Opslaan en testen**.

Het venster test meteen of het werkt. Pas als het lukt, wordt het token opgeslagen op je computer. Claude ziet alleen of het gelukt is, nooit het token zelf.

> **Plak het token nooit in de chat met Claude.** Is dat toch gebeurd, ga dan naar *Iets misgegaan?* hieronder.

### 3. Controleren

Na het opslaan meldt Claude: **"Gelukt: je toegang werkt. Je assistent werkt in map …"** met de naam van jouw map. Staat daar niet jouw map, stop dan en vraag 4Growth.

Later nog eens controleren? Zeg tegen Claude: **"Controleer mijn HiHaHo-toegang."**

---

## 🆘 Iets misgegaan?

| Melding of situatie | Wat je doet |
|---|---|
| *HiHaHo herkent dit token niet* | Maak in de Studio een nieuw token aan en doe stap 2 opnieuw |
| *Map … is met deze toegang niet te zien* | Controleer het mapnummer. Klopt het, vraag 4Growth om je account toegang te geven tot die map |
| *Geen verbinding met HiHaHo* | Controleer je internet en probeer het opnieuw |
| Het venster opent niet | Je werkt waarschijnlijk in de browser, in Cowork of op een Mac. Gebruik het tabblad **Code** van de desktopapp op Windows, of vraag 4Growth |
| Het token stond even in de chat, een mail, een document of op een screenshot | Ga in de Studio naar **API**, **trek het token in** en maak een nieuw. Doe stap 2 opnieuw en meld het aan 4Growth |
| Je stopt met je opdracht of je test is klaar | Trek het token in de Studio in. Meld het aan 4Growth |

---

## ⭐ Gouden regels

- **Eén token per persoon.** Gebruik nooit het token van een collega en geef het jouwe aan niemand.
- **Alleen in het venster plakken.** Nooit in de chat, een mail, een document, een ticket of op een screenshot.
- **Kwijt is niet erg.** Een reservekopie is niet nodig: maak gewoon een nieuw token.
- **Klaar of twijfel? Intrekken.** Een ingetrokken token werkt direct niet meer.
- **Je assistent werkt alleen in jouw map,** en schrijft pas na jouw akkoord. Zie TK-29.

---

## ✅ Checklist

- [ ] Token aangemaakt in de Studio, met een herkenbare naam
- [ ] Token alleen in het venster geplakt
- [ ] Melding *Gelukt*, met de naam van jouw map
- [ ] Token staat nergens anders (chat, document, mail, screenshot)

---

## 🔎 Nog te toetsen

| Punt | Hoe we het toetsen | Wie |
|---|---|---|
| Werkt het instellen op een Mac? | Op een Mac doorlopen met Claude Desktop | 4Growth |
| Kloppen de knoppen in de Studio (stap 1)? | Een token aanmaken en de labels vergelijken | 4Growth |

---

*Grondslag: HiHaHo Studio en API v2, stand december 2026 · instellen getest op Windows 11 door 4Growth op 18-12-2026, niet op Mac. In Claude Cowork getest: werkt niet (eigen omgeving, geen toegang tot HiHaHo). Verwante kaarten: TK-26 (gamified video maken & beheren), TK-29 (interactieve video slim opbouwen). Skill: interactieve-video.*
