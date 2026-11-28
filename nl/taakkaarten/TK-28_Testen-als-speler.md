---
type: Runbook
title: "TK-28 Testen als speler vóór livegang"
description: "Zo test je een campagne of toernooi zoals een speler het meemaakt: met een speleraccount, in browser en app, en met vier vaste randgevallen."
tags: [taakkaart, testen, nl]
timestamp: 2026-11-28
lifecycle: active
---

# 🧪 Taakkaart TK-28 — Testen als speler vóór livegang

> **Voor game managers.** Zo test je een campagne of toernooi zoals een speler het meemaakt: met een speleraccount, in browser en app, en met vier vaste randgevallen.
> **Status:** v1.0 · 28-11-2026 · onderdeel LearnStrike Kennisbank · taal: NL.

---

**Test met een account zonder beheerrol.** Een beheerder die geen lid is van de organisatie telt niet als speler: het account komt niet op een leaderboard en loopt langs sloten heen waar een speler op stuit. Of dat ook geldt voor je eigen account met de rol Manager, is nog te toetsen (punt 1 onderaan). Met een gewoon speleraccount weet je het zeker, en vind je de fouten die spelers anders op de eerste dag vinden.

---

## 📌 Highlights

| | |
|---|---|
| **Waar** | De spelersomgeving: in de browser én in de app op iOS en Android |
| **Wanneer inzetten** | Vóór elke livegang; bij een toernooi of evenement ruim van tevoren, en nog een keer in een gekopieerde organisatie (TK-27) |
| **Wat je nodig hebt** | Per doelgroep een **gewoon speleraccount** met de juiste labels (TK-01); een iPhone en een Android-toestel als je spelers de app gebruiken |
| **Beheerder** | Een beheerder die geen lid is van de organisatie telt niet als speler: staat niet op een leaderboard en omzeilt sloten |
| **Voorbeeld** | De voorbeeldweergave van een module schrijft geen scores weg. Handig om de inhoud te zien, niet om de telling te testen |
| **Rechten** | Voor het aanmaken van testaccounts: rol Manager (of hoger) |

---

## 🚀 Stappenplan

**A. Klaarzetten**

1. Maak per doelgroep een speleraccount aan, zonder de rol Manager, met dezelfde labels als de echte spelers (TK-01).
2. Test bij voorkeur in een aparte testorganisatie, zodat testscores niet in de echte ranglijst komen. Heb je er geen, vraag het na bij 4Growth. Werk je met gekopieerde organisaties, test dan ook in één kopie.
3. Log in als speler. Doe dat in de browser, en in de app op iOS en op Android. Wat in de browser werkt, werkt niet vanzelf in de app.

**B. De gewone doorloop**

4. Loop als elke doelgroep door de campagne. Zie je de juiste campagnes en niet die van een andere doelgroep? Kloppen de teksten, de volgorde en de sloten?
5. Speel elke module één keer. Komen punten en sterren binnen, en kloppen begin- en eindscherm?

**C. Vier vaste randgevallen**

6. **Twee keer spelen.** Speel één module twee keer, de tweede keer met een lagere score. Leg daarna het leaderboard naast de som van je campagnescores. Per module hoort alleen de hoogste score te tellen (TK-20).
7. **Niet halen.** Speel een quiz en haal hem bewust niet. Wat ziet de speler, en kan hij opnieuw? Klopt dat met wat je hebt ingesteld (TK-10)?
8. **Afbreken.** Begin een quiz, stop halverwege en open hem opnieuw. Kan de speler verder of opnieuw, en welke score telt?
9. **Wegklikken.** Ga tijdens een quizvraag langer dan de tijd per vraag naar een ander tabblad of een andere app, en kom terug. Wat ziet de speler? Zet wat je vindt in je instructie voor spelers.

**D. Vastleggen**

10. Noteer per stap wat je deed en wat je zag, met een screenshot, het tijdstip en of het de browser of de app was.
11. Schrijf ook op wat je níet hebt getest. "Alles nagelopen" klopt alleen als je kunt opsommen welke schermen en doelgroepen je hebt gezien.

---

## ⭐ Gouden regels & veelgemaakte fouten

- **Geen account met een beheerrol voor een test van punten of ranglijsten.** Je kunt een leeg leaderboard zien en zoeken naar een fout die er niet is, of een fout missen die er wel is.
- **De browser zegt niets over de app.** De app kan andere inhoud of een oudere versie tonen. Test op beide platforms, op een echt toestel.
- **Test per doelgroep.** Een test met één label zegt niets over wat de andere groep ziet.
- **Test ruim van tevoren.** Reken bij een toernooi op twee weken vóór de start. Een fout die je de avond ervoor vindt, herstel je onder druk.
- **Test in een kopie, niet alleen in de bron.** Leaderboards en labels op campagnes komen niet mee bij kopiëren naar een andere organisatie (TK-08, TK-27).
- **Bij een melding van een speler: eerst naspelen.** Speel de melding na met een speleraccount voordat je iets wijzigt of iets naar spelers stuurt. Vraag de speler om een screenshot, het tijdstip en of het de app of de browser was.

---

## ✅ Checklist

- [ ] Speleraccount per doelgroep, zonder de rol Manager, met de juiste labels
- [ ] Getest in de browser, in de app op iOS en in de app op Android
- [ ] Elke doelgroep ziet alleen de eigen campagnes
- [ ] Twee keer spelen: het leaderboard telt de hoogste score per module
- [ ] Quiz niet gehaald: gedrag klopt met de instelling
- [ ] Quiz afgebroken en opnieuw geopend: gedrag bekend
- [ ] Weggeklikt tijdens een vraag: gedrag bekend en opgenomen in de instructie voor spelers
- [ ] Vastgelegd wat is getest en wat niet

---

## 🔍 Klaar? Zo controleer je

Kun je voor elke doelgroep zeggen: dit account heeft op dit toestel deze campagne gespeeld, en de score staat op dit leaderboard? Dan ben je klaar. Kun je dat voor één doelgroep of één platform niet zeggen, dan is dat deel nog niet getest.

---

## 🔎 Nog te toetsen

| # | Wat | Hoe te checken | Wie |
|---|---|---|---|
| 1 | Telt een account met de rol Manager dat lid is van de organisatie wel als speler, of geldt hetzelfde als voor een beheerder die geen lid is? | Een Manager-account een module laten spelen en het leaderboard bekijken | 4Growth |
| 2 | Wat ziet de speler precies bij wegklikken tijdens een quizvraag? | Zie TK-10, punt 1 | 4Growth |

---

*Grondslag: LearnStrike-platform, stand november 2026 · het gedrag van een beheerder die geen lid is en de telling bij twee keer spelen vastgesteld door 4Growth in november 2026 in de live omgeving; de overige randgevallen zijn teststappen, zie Nog te toetsen. Verwante kaarten: TK-01 (gebruikers), TK-10 (quiz), TK-14 (toernooi), TK-20 (leaderboard), TK-27 (organisatie onder een reseller).*
