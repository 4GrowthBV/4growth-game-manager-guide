---
type: Runbook
title: "TK-10 Module Quiz toevoegen"
description: "Zo bouw je een quiz-module met vragen, feedback en een slagingsdrempel — zonder technische kennis."
tags: [taakkaart, content, nl]
timestamp: 2026-11-28
lifecycle: active
---

# 🎯 Taakkaart TK-10 — Module Quiz toevoegen

> **Voor game managers.** Zo bouw je een quiz-module met vragen, feedback en een slagingsdrempel — zonder technische kennis.
> **Status:** v1.1 · 28-11-2026 · onderdeel LearnStrike Kennisbank · taal: NL.

---

**Een quiz toetst kennis direct in het platform** — geen Unity of aparte tool nodig. Je maakt vragen (enkel- of meerkeuze) met feedback per vraag, stelt tijd en slagingsdrempel in, en kunt vragen in bulk aanleveren via Excel.

---

## 📌 Highlights

| | |
|---|---|
| **Waar** | Control Panel → **Campagnes** → [campagne] → [challenge] → **Module toevoegen** → type **Quiz** |
| **Wanneer inzetten** | Kennischeck na een leeractiviteit; toetsmoment binnen een challenge |
| **Wat je nodig hebt** | Vragen + antwoorden (per taal), feedbackteksten, eventueel afbeeldingen per vraag |
| **Slagingsdrempel** | Percentage goede antwoorden (0–100%) dat nodig is om te slagen |
| **Tijd per vraag** | 15, 30, 45, 60, 75 of 90 seconden — standaard **30 seconden** |
| **Willekeurige selectie** | Toon 1–200 vragen per beurt, willekeurig gekozen uit je totale vragenset |
| **Bulk** | Vragen importeren/exporteren via **Excel** (incl. template om te downloaden). Let op: **importeren voegt alleen toe** |
| **Eén keer spelen** | **Herspeelbaar** uit = één poging. Een afgebroken quiz kan wel opnieuw worden gestart (zie het blok onder het stappenplan) |
| **Rechten** | Rol Manager (of hoger), 2FA actief |

---

## 🚀 Stappenplan

1. Open het **Control Panel** → **Campagnes** → [campagne] → [challenge] → **Module toevoegen** → **Quiz**.
2. Vul de algemene module-instellingen in — naam, omschrijving, score-factor, vaardigheden, herspeelbaar, begin-/eindscherm — zie TK-09, stap 4–7.
3. Stel de quiz-instellingen in:
   - **Drempel** (Threshold): percentage goede antwoorden om te slagen (0–100%).
   - **Tijd per vraag**: kies uit **15, 30, 45, 60, 75 of 90 seconden**. De standaardinstelling is 30 seconden.
   - **Aantal te tonen vragen** (1–200): het platform kiest per speelbeurt willekeurig dit aantal uit je vragenset. Handig i.c.m. herspeelbaar: elke beurt andere vragen.
4. Voeg vragen toe via **Vraag toevoegen**. Per vraag:
   - **Vraagtype**: enkelkeuze (één goed antwoord) of meerkeuze (meerdere goede antwoorden).
   - **Vraagtekst** (per taal) en optioneel een **afbeelding**.
   - **Antwoorden** via **Antwoord toevoegen** (per taal); vink per antwoord aan of het **goed** is.
   - **Feedback goed** en **Feedback fout** (per taal): korte uitleg die de speler na het antwoorden ziet — dit is je duidingsmoment (Kolb stap 3).
   - Optioneel: **Vaardigheden** per vraag.
5. Veel vragen? Gebruik de **Excel-route**:
   - Download eerst de **template** (bij de quizvragen: template downloaden).
   - Vul de template met je vragen en **importeer** het bestand.
   - **Importeren voegt alleen toe.** Bestaande vragen worden niet aangepast of vervangen, en het platform controleert niet op dubbele vragen. Begin daarom met een **lege module**, niet met een kopie waar nog vragen in staan.
   - **Exporteer** na elke import en tel de vragen tegen je bron. Zo zie je meteen of er te veel of te weinig in staan.
   - Importeer een bewerkte export **nooit terug in dezelfde module**: dan staat elke vraag er dubbel in. Wil je bestaande vragen wijzigen, doe dat dan in het scherm, of importeer het bewerkte bestand in een nieuwe, lege module.
   - Vervangen of in bulk verwijderen kan niet. Een vraag verwijder je per stuk in het scherm.
6. Klik **Opslaan** en versleep de module naar de juiste plek in de challenge.

---

## 💡 Eén keer spelen en de timer: wat de speler meemaakt

- **Herspeelbaar uit = één poging.** Sinds november 2026 geldt: een quiz die is **afgerond en niet gehaald**, kan de speler niet opnieuw spelen. Een quiz die **niet is afgerond** (afgebroken, of de verbinding viel weg) kan hij wel opnieuw starten.
- **Houd rekening met afbreken.** Wie halverwege stopt, mag opnieuw beginnen. Bij een toets waar iets van afhangt, is dat een bekend restrisico.
- **Een gespeelde quiz opnieuw openen levert niets op.** Het platform maakt dan een lege poging aan en de speler ziet het scherm **Helaas!**. De echte score blijft staan. Tip voor spelers: open een gespeelde quiz niet opnieuw.
- **Tip voor spelers bij de timer:** blijf in het scherm van de quiz tot je de vraag hebt beantwoord. Wat er precies gebeurt als een speler tijdens een vraag naar een ander tabblad of een andere app gaat, is **[nog te toetsen]**.

Zet deze twee tips in je instructie voor spelers. Dat scheelt vragen van spelers.

---

## ⭐ Gouden regels & veelgemaakte fouten

- **Feedback is het leren.** Schrijf bij élke vraag inhoudelijke feedback — ook bij goed ("Klopt, want…"). Een quiz zonder feedback is een toets, geen leermiddel.
- **Stem de tijd af op de vraag.** 30 seconden werkt voor een korte kennisvraag; een vraag met een afbeelding of een langere casus verdient 45 tot 90 seconden. Lees de vraag zelf hardop voor en tel mee.
- **Meer vragen dan getoond = herhaling loont.** Maak bijv. 20 vragen en toon er 10; herspelen blijft dan interessant.
- **Drempel realistisch kiezen.** 70–80% is gebruikelijk; 100% frustreert bij tijdsdruk.
- **Meerkeuze goed uitleggen.** Spelers verwachten vaak één goed antwoord; maak in de vraagtekst duidelijk dat er meerdere goede antwoorden zijn.
- **Excel-import: gebruik altijd de template.** Eigen kolomindelingen mislukken. Controleer na import steekproefsgewijs een paar vragen in de UI.
- **Na elke import: exporteren en tellen.** Importeren voegt alleen toe. Een module waar al vragen in stonden, heeft na de import de oude én de nieuwe vragen. Je merkt het anders pas als een speler een oude vraag krijgt.
- **Laat je een AI-assistent vragen opschonen?** Laat hem de skill [veilig-bulkwerk](../../skills/veilig-bulkwerk/SKILL.md) volgen: eerst een volledige export als back-up, een plan per vragenset, een proef op de kleinste wijziging, en na afloop exporteren en vergelijken.
- **Eenmalige toets? Zet Herspeelbaar uit en vertel spelers wat dat betekent.** Zie het blok hierboven.
- **Meertalig? Alles per taal** — vragen, antwoorden én feedbackteksten.

---

## ✅ Checklist

- [ ] Algemene module-instellingen ingevuld (zie TK-09)
- [ ] Drempel, tijd per vraag en aantal te tonen vragen ingesteld
- [ ] Elke vraag heeft feedback goed én fout
- [ ] Goede antwoorden correct aangevinkt (dubbelcheck bij meerkeuze!)
- [ ] Alle teksten in alle talen
- [ ] Bij Excel-import: template gebruikt, in een lege module geïmporteerd
- [ ] Na de import geëxporteerd en het aantal vragen geteld tegen de bron
- [ ] Herspeelbaar bewust aan of uit gezet
- [ ] Bij een eenmalige toets: de twee tips staan in de instructie voor spelers
- [ ] Vaardigheden gekoppeld (module en/of per vraag)

---

## 🔍 Klaar? Zo controleer je

Speel de quiz zelf in de spelersomgeving (menu → **Bekijk app**). Beantwoord bewust vragen goed én fout: klopt de feedback, telt de tijd goed af, en klopt de slagen/zakken-uitkomst met je drempel? Speel twee keer bij willekeurige selectie: krijg je andere vragen? Staat Herspeelbaar uit, test dan met een gewoon speleraccount, zonder beheerrol (TK-28).

---

## 🔎 Nog te toetsen

| # | Wat | Hoe te checken | Wie |
|---|---|---|---|
| 1 | Wat gebeurt er met de tijd per vraag als een speler tijdens een vraag naar een ander tabblad of een andere app gaat, en wat ziet hij als de tijd om is? | Naspelen in de browser en in de app op iOS en Android, met een speleraccount | 4Growth |
| 2 | Werkt "één keer spelen" gelijk in de browser en in de app op Android en iOS? | Een quiz niet halen en een quiz afbreken, op alle drie | 4Growth |
| 3 | Telt bij een afgebroken en opnieuw gestarte quiz alleen de laatste poging? | Een quiz afbreken, opnieuw spelen en de score vergelijken | 4Growth |

---

*Grondslag: LearnStrike-platform, stand april 2026 · tijdsopties en standaardwaarde geverifieerd door 4Growth op 30-08-2026 in de live omgeving · importeren, één keer spelen en het opnieuw openen van een gespeelde quiz aangevuld op 28-11-2026, vastgesteld door 4Growth in november 2026 in de live omgeving. Verwante kaarten: TK-09 (algemene module-instellingen), TK-07 (challenge), TK-12 (questionnaire), TK-28 (testen als speler).*
