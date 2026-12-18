---
type: Runbook
title: "TK-29 Interactieve video slim opbouwen in HiHaHo (met de hand en met AI)"
description: "Zo bouw je de interactie in een HiHaHo-video: AI laten voorzetten, video zonder gesproken tekst, vertakken met knippen, opmaak, slaaggrens en testen. Elke stap zelf in de Studio of met je AI-assistent."
tags: [taakkaart, content, hihaho, ai, nl]
timestamp: 2026-12-18
lifecycle: active
---

# 🧩 Taakkaart TK-29 — Interactieve video slim opbouwen in HiHaHo (met de hand en met AI)

> **Voor game managers.** Zo bouw je de interactie in een HiHaHo-video: vragen, vertakkingen, hoofdstukken, opmaak en slaaggrens. Elke stap kun je zelf doen in de Studio, of laten voorbereiden door je AI-assistent.
> **Status:** v1.0 · 18-12-2026 · onderdeel LearnStrike Kennisbank · taal: NL.

---

**Twee routes, één resultaat.** Deze kaart heeft bij elke stap twee blokken. **In de Studio** beschrijft de knoppen voor wie het zelf doet. **Met je AI-assistent** beschrijft wat een assistent voor je kan doen en wat jij daarna controleert. Hoe je een video in de juiste map zet en in LearnStrike krijgt, staat in TK-26.

---

## 📌 Highlights

| | |
|---|---|
| **Waar** | HiHaHo Studio → open de video → **Voeg interacties toe**. Rechts staat het paneel **hihaho AI Assistent**. Instellingen van de video via **Instellingen** |
| **Wanneer inzetten** | Een uitlegvideo interactief maken, een video met keuzes en eigen feedbackfragmenten, een video zonder gesproken tekst |
| **Twee routes** | Zelf bouwen in de Studio, of je AI-assistent laten voorbereiden met de skill [interactieve-video](../../skills/interactieve-video/SKILL.md) |
| **Wat je assistent nodig heeft** | Om te lezen en te schrijven: een eigen toegang tot HiHaHo voor jouw map. Die regelt 4Growth; instellen doe je met TK-30, in Claude Code |
| **Wat altijd met de hand gaat** | De slaaggrens, het thema van de player, en het verbeteren van een ondertitel |

---

## 🚀 Stappenplan

### 1. Voorbereiden

**In de Studio**
1. Open de video en ga naar **Instellingen** → **Algemeen**.
2. Vul **Doel** en **Leerdoel** in. De AI van HiHaHo gebruikt die om scherpere vragen en feedback te schrijven.
3. Bepaal: heeft de video gesproken tekst? Dan kan de AI veel voorbereiden (stap 2). Geen gesproken tekst? Ga dan naar stap 3.

**Met je AI-assistent**
- Vraag je assistent de video te bekijken: titel, duur, bestaande vragen en interacties, en of er ondertitels zijn. Lezen verandert niets.

### 2. AI laten voorzetten (video met gesproken tekst)

**In de Studio**
1. Klik in het paneel **hihaho AI Assistent** op **Video ondertiteling**. De ondertitels zijn ook de basis voor de andere AI-functies.
2. Klik daarna op **Vragen** voor een set vragen, of op **Menu interactie** voor een inhoudsopgave met hoofdstukken.
3. Open vragen kan de AI beoordelen met **rubrieken**: beoordelingscriteria waarop een antwoord wordt gescoord.
4. Lees alles na. Pas een vraag aan of verwijder hem als hij op een onhandig moment staat, bijvoorbeeld midden in een fragment.

**Met je AI-assistent**
- Je assistent kan dezelfde AI-taken starten (ondertitels, vragen, hoofdstukken) en laten weten wanneer ze klaar zijn. Een taak duurt een paar minuten.
- Daarna leest de assistent het resultaat en stelt verbeteringen voor: een vraag verplaatsen, een afleider scherper maken, een vraag schrappen.

### 3. Video zonder gesproken tekst

**In de Studio**
1. De AI kan bij een video zonder gesproken tekst geen ondertitels, vragen of hoofdstukken maken. De taak stopt dan zonder duidelijke melding.
2. Bouw de vragen zelf. Kijk de video door en noteer de momenten waarop een nieuwe regel of stap in beeld komt.
3. Zet elke vraag net vóór dat moment: de speler voorspelt de regel en ziet direct daarna of hij gelijk had.

**Met je AI-assistent**
- Een assistent die beelden kan bekijken, kan de video per seconde doorlopen, de momenten noteren en een voorstel doen met tijden, vragen, antwoorden en afleiders. Jij keurt het voorstel goed voordat hij iets plaatst.

### 4. Vertakken met knippen

Sommige video's zijn gemonteerd om te vertakken: na een vraag volgt een fragment voor een goed antwoord en een fragment voor een fout antwoord. Tussen de fragmenten staat vaak een korte **markeerkaart**, bijvoorbeeld een effen gekleurd beeld van een seconde.

**In de Studio**
1. Zoek de markeerkaarten op de tijdlijn en noteer per fragment begin en einde.
2. Zet de vraag op de markeerkaart vóór de feedbackfragmenten.
3. Open de vraag → tabblad **Feedback** → **Feedback inschakelen**: kies **Geen feedback**. De video geeft de feedback zelf.
4. Tabblad **Interactie instellen** → **Actie bij correct antwoord**: **Spring naar specifieke tijd in video**, naar het begin van het goed-fragment. Doe hetzelfde bij **Actie bij fout antwoord**, naar het fout-fragment.
5. Voeg aan het einde van elk fragment een interactie **Spring naar** toe: naar het fragment dat daarna hoort, zodat de speler het fragment van de andere route niet ziet.
6. Spring ook over elke markeerkaart heen, zodat die niet in beeld flitst.
7. Ga naar **Instellingen** → **Score** en laat **Bereken de score op basis van alle vragen in de video** uit. Dan tellen alleen de beantwoorde vragen mee; HiHaHo raadt dat aan bij vertakkingen.

**Met je AI-assistent**
- Je assistent kan de knippen vinden (beeldwissels en stiltes in het geluid) en ze naast de ondertitels leggen. Zo herkent hij welk fragment bij goed en welk bij fout hoort.
- Hij stelt de routes voor in een tabel (tijd, fragment, wat er gebeurt) en plaatst na jouw akkoord de vragen en sprongen.

> 💡 **Laat je een video opnemen?** Neem per vraag een goed- en een foutfragment op en zet er een markeerkaart van een seconde tussen. Dan is de video later in een paar minuten te vertakken.

### 5. Opmaak

**In de Studio**
1. **Pauzescherm**: houd de tekst kort, groot en gecentreerd. Stel de opmaak in de teksteditor van het pauzescherm in.
2. **Inhoudsopgave** (op de tijdlijn als Inhoud): zet bij **Menu-instellingen** **Ingevouwen beginnen** en **Sluit het menu na navigeren naar het hoofdstuk** aan. Dan dekt het menu het beeld niet af.
3. **Thema**: de kleuren van knoppen, vragen en de playerbalk horen bij het thema van de map. Je stelt ze niet per video in. Wil je een ander thema? Dat regelt 4Growth. Geef je eigen interacties, zoals een pauzescherm, de hoofdkleur van het thema, dan sluit alles op elkaar aan.

**Met je AI-assistent**
- Je assistent kan pauzeschermen en inhoudsopgaven plaatsen met de juiste opmaak en kleuren. Bekijk het resultaat altijd in **Voorbeeld**.

### 6. Slaaggrens

**In de Studio**
1. Ga naar **Instellingen** → **Score** → **Percentage punten om te slagen** en vul het percentage in.

**Met je AI-assistent**
- Dit kan alleen in de Studio. Je assistent herinnert je eraan.

### 7. Versies

**In de Studio**
1. Maak vóór een grote wijziging een kopie, of zet een versie in de naam (bijvoorbeeld "_Bewerkt1", daarna "_Bewerkt2"). Zo zie je in het overzicht welke video bewerkt is.

**Met je AI-assistent**
- Je assistent past na elke bewerkingsronde de naam aan.

### 8. Testen

**In de Studio**
1. Klik op **Voorbeeld** en speel de video door.
2. Speel elke route: elk goed antwoord én elk fout antwoord. Controleer dat elke sprong op de goede plek landt en dat er geen markeerkaart in beeld flitst.
3. Test daarna in LearnStrike als speler (TK-28).

**Met je AI-assistent**
- Je assistent leest na het plaatsen alles terug en kan, als hij in je browser mag werken, de routes doorspelen en de tijd na elke sprong controleren. Wat hij niet heeft getest, meldt hij.

---

## ⭐ Gouden regels & veelgemaakte fouten

- **Laat de AI voorzetten, maar beslis zelf.** Lees elke gegenereerde vraag, rubriek en ondertitel na. Ondertitels bevatten soms een verkeerd verstaan woord; verbeter dat bij **Instellingen** → **Ondertiteling** met het potloodje.
- **Geen markeerkaart in beeld.** Spring er altijd overheen.
- **Test elke route**, niet alleen de goede.
- **Verplaats een video niet om een ander thema te krijgen.** De map bepaalt ook in welke LearnStrike-omgeving de video verschijnt (TK-26).
- **Eén ding tegelijk.** Laat je assistent eerst een voorstel doen en plaats pas na jouw akkoord.

---

## ✅ Checklist

- [ ] Doel en Leerdoel ingevuld
- [ ] AI-voorstellen nagelezen, of vragen zelf gebouwd bij een video zonder spraak
- [ ] Bij vertakken: Geen feedback, een actie bij correct en bij fout antwoord, sprongen aan het einde van elk fragment
- [ ] Geen markeerkaart zichtbaar
- [ ] Inhoudsopgave ingevouwen
- [ ] Slaaggrens ingesteld
- [ ] Versie in de naam
- [ ] Elke route getest in Voorbeeld, daarna als speler in LearnStrike

---

## 🔍 Klaar? Zo controleer je

Speel de video in **Voorbeeld** tot het einde, een keer met alleen goede en een keer met foute antwoorden. Landt elke sprong goed, zie je geen markeerkaart en staat de score aan het eind zoals je verwacht? Test daarna in LearnStrike (TK-28).

---

## 🔎 Nog te toetsen

| Punt | Hoe we het toetsen | Wie |
|---|---|---|
| Of LearnStrike video's uit een submap ophaalt (van belang voor een eigen thema per submap) | Testvideo in een submap publiceren en kijken of hij in LearnStrike verschijnt | 4Growth |
| Hoe de score van een vertakte video in LearnStrike doorkomt | Vertakte testvideo met goede en foute antwoorden doorspelen als speler en de punten vergelijken | 4Growth |
| Of een AI-assistent een ondertitel kan vervangen, of dat dit alleen in de Studio kan | Proberen met de skill interactieve-video | 4Growth |

---

*Grondslag: HiHaHo Studio, stand december 2026 · labels, AI-functies en vertakken nagelopen door 4Growth op 18-12-2026. Verwante kaarten: TK-25 (module Tekst & Video), TK-26 (gamified video maken & beheren), TK-28 (testen als speler). Skill: interactieve-video.*
