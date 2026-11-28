---
type: Runbook
title: "TK-20 Leaderboard aanmaken & exporteren"
description: "Zo maak je een eigen leaderboard over één of meer campagnes, en exporteer je de stand naar Excel."
tags: [taakkaart, spelvormen, nl]
timestamp: 2026-11-28
lifecycle: active
---

# 🎯 Taakkaart TK-20 — Leaderboard aanmaken & exporteren

> **Voor game managers.** Zo maak je een eigen leaderboard over één of meer campagnes, en exporteer je de stand naar Excel.
> **Status:** v1.1 · 28-11-2026 · onderdeel LearnStrike Kennisbank · taal: NL.

---

**Een handmatig leaderboard is een ranglijst die jíj samenstelt.** Anders dan het automatische scorebord (spelerskant: "Scorebord") dat elke campagne standaard heeft, bepaal jij hier zelf: welke campagnes tellen mee, welke periode telt, en wie erin meetelt (via labels). Ideaal voor een teamcompetitie of een actiemaand.

---

## 📌 Highlights

| | |
|---|---|
| **Waar** | Control Panel → **Leaderboards** → knop **Toevoegen** |
| **Wanneer inzetten** | Competitie over meerdere campagnes, een afgebakende actieperiode, of een ranglijst per doelgroep (label) |
| **Wat je nodig hebt** | Naam (per taal), de campagnes die meetellen, en eventueel labels om te filteren |
| **Meerdere campagnes** | Scores uit de gekozen campagnes worden **opgeteld** tot één ranglijst |
| **Labels** | Bepalen **wie in de ranglijst meetelt**: alleen spelers met het gekozen label. Zíen kan iedereen: elke geregistreerde speler ziet alle actieve leaderboards |
| **Hoe de score telt** | Per module de **hoogste score** binnen de scoreperiode (sinds november 2026, net als het scorebord van een campagne) |
| **Tijden** | Het Control Panel rekent in Nederlandse tijd; de spelerspagina toont de scoreperiode in **UTC** (zie stap 4) |
| **Verschil met scorebord** | Campagne-scorebord = automatisch, per campagne (uitzetten via campagne-vinkje "Verberg scorebord", TK-06). Leaderboard = handmatig, zelf samengesteld |
| **Waar spelers het zien** | Als knop **Leaderboards** in de hoofdnavigatie van de speler-app — niet als tegel op het dashboard |
| **Export** | XLSX (Excel), rechtstreeks vanuit de leaderboard-lijst |
| **Rechten** | Rol Manager (of hoger), 2FA actief |

---

## 🚀 Stappenplan

1. Open het **Control Panel** → **Leaderboards** → **Toevoegen**.
2. Vul de **Naam** in — per beschikbare taal (tabjes boven het veld). Kies een naam die spelers begrijpen, bijv. "Zomercompetitie 2026".
3. Stel de **zichtbaarheidsperiode** in: **Beschikbaar van** / **Beschikbaar tot**. Dit bepaalt wannéér spelers het leaderboard zien.
4. Stel de **scoreperiode** in: **Score van** / **Score tot**. Dit bepaalt welke scores meetellen. Alleen punten die in deze periode zijn behaald, komen in de ranglijst.
   - **Let op de tijd.** In een Nederlandse omgeving rekent het Control Panel in Nederlandse tijd, maar de spelerspagina van het leaderboard toont de periode in UTC: in de winter een uur vroeger, in de zomer twee uur. De telling zelf klopt.
   - **Omweg:** zet de scoreperiode op hele dagen en tel er een uur (wintertijd) of twee uur (zomertijd) bij op. Zet je de periode in de winter op 01:00 tot 01:00 de volgende dag, dan ziet de speler 00:00 tot 00:00. De echte speeltijd beperk je met de toernooimodus van de campagnes (TK-14).
5. Kies de **campagnes** die meetellen. Meerdere campagnes mag: de scores die een speler daarin haalde worden **bij elkaar opgeteld**.
6. Optioneel: filter op **labels** (tags). Zo werkt dat:
   - Het label bepaalt **wie in de ranglijst meetelt**. Filtert dit leaderboard op `manager`, dan staan alleen spelers met het label `manager` in de lijst.
   - Het label bepaalt **niet** wie het leaderboard ziet. Elke geregistreerde speler ziet alle actieve leaderboards van de organisatie, ook dat van een andere doelgroep.
   - Combineer het label met campagnes die dezelfde doelgroep bedienen. Dan krijg je één ranglijst met de opgetelde scores van díe campagnes, voor precies díe groep.
7. **Opslaan.** Het leaderboard verschijnt in de lijst.
8. Meerdere leaderboards? Bepaal de **volgorde** waarin spelers ze zien via de volgorde-functie in de lijst (**Volgorde opslaan**).
9. Exporteren: kies bij het leaderboard **Exporteren** → je krijgt een **XLSX**-bestand met de actuele stand.

---

## 💡 Wat telt er, en welk getal is waarvoor?

**Zo telt een leaderboard**

- Per module telt de **hoogste score** die de speler binnen de scoreperiode haalde. Opnieuw spelen levert dus alleen iets op als de score hoger is. Dat geldt sinds november 2026 en is gelijk aan het scorebord van een campagne.
- Bonuspunten van achievements in de gekozen campagnes tellen mee. Of dat ook geldt voor andere bonuspunten, zoals die van battles, is **[nog te toetsen]**.
- Of een leaderboard dat je later aanmaakt de eerdere scores binnen de scoreperiode alsnog meetelt, is **[nog te toetsen]**. Maak het daarom aan vóór de eerste speler speelt.

**Staat een speler er niet in? Drie mogelijke redenen**

- Hij heeft het label niet waarop het leaderboard filtert.
- Hij heeft binnen de scoreperiode nog geen punten gehaald in de gekozen campagnes.
- Het is een beheerder die geen lid is van de organisatie. Zo'n account komt niet op een leaderboard. Test daarom met een gewoon speleraccount (TK-28).

**Drie totalen die spelers door elkaar halen**

| Wat de speler ziet | Wat het telt | Waarvoor |
|---|---|---|
| **Scorebord** van een campagne | De punten in die ene campagne | De stand binnen één campagne |
| **Leaderboard** | De campagnes die jij hebt gekozen, binnen de scoreperiode, voor spelers met het label | De uitslag van je competitie |
| **XP** in het profiel | Het totaal van de speler in de organisatie, los van jouw scoreperiode en campagnekeuze **[nog te toetsen]** | Persoonlijke voortgang, geen uitslag |

De drie getallen zijn dus zelden gelijk. Zeg in je aankondiging welk getal de uitslag bepaalt.

---

## ⭐ Gouden regels & veelgemaakte fouten

- **Labels bepalen wie meetelt, niet wie kijkt.** Zo maak je per doelgroep een eigen ranglijst. Maar elke speler kan ook het leaderboard van de andere groep openen. Mogen groepen elkaars stand niet zien, dan is een label niet genoeg.
- **Zichtbaarheid ≠ scoreperiode.** Twee verschillende dingen: je kunt een leaderboard tot eind december tonen, terwijl alleen scores uit november meetellen. Stel beide bewust in.
- **Scoreperiode vergeten = lege of oneerlijke lijst.** Begint je actie op 1 september? Zet "Score van" op 1 september, anders tellen oude scores mee.
- **Label-filter? Check de labels eerst.** Controleer de labeltoewijzing (TK-05) vóór de start — een speler zonder label telt niet mee in de ranglijst.
- **Zet de scoreperiode op hele dagen, met een uur (winter) of twee uur (zomer) erbij.** Dan toont ook de spelerspagina hele dagen (stap 4).
- **Test met een gewoon speleraccount.** Een beheerder die geen lid is van de organisatie komt niet op een leaderboard; je ziet dan een lege lijst en denkt dat er iets stuk is.
- **Organisatie gekopieerd of nieuw aangemaakt?** Leaderboards gaan niet mee. Maak ze in elke organisatie opnieuw aan (TK-27).
- **Meertalig? Beide talen invullen.** Een lege taal toont een lege naam bij spelers met die taalinstelling.
- **Prijsuitreiking? Exporteer op de einddatum.** De export toont de stand van dát moment — plan je export direct na afloop van de scoreperiode.

---

## ✅ Checklist vóór livegang

- [ ] Naam in alle talen van de organisatie
- [ ] Zichtbaarheidsperiode klopt met de communicatie naar spelers
- [ ] Scoreperiode klopt met start en einde van de actie: hele dagen, met een uur (winter) of twee uur (zomer) erbij
- [ ] Juiste campagnes aangevinkt (scores worden opgeteld)
- [ ] Label-filter bewust gekozen (of bewust leeg gelaten)
- [ ] Gecontroleerd dat de bedoelde doelgroep het label daadwerkelijk heeft
- [ ] Volgorde van leaderboards logisch voor de speler
- [ ] In de aankondiging staat welk getal de uitslag bepaalt
- [ ] Getest met een gewoon speleraccount, zonder beheerrol

---

## 🔍 Klaar? Zo controleer je

Open de spelersomgeving (menu → **Bekijk app**) en kijk bovenin de hoofdnavigatie bij **Leaderboards**: staat jouw leaderboard er, klopt de naam, en verschijnen scores nadat je met een speleraccount een module hebt gespeeld in een meetellende campagne? Gebruik daarvoor een gewoon speleraccount, zonder beheerrol. Test bij een label-filter ook met een speleraccount zónder dat label: dat account hoort het leaderboard wel te zien, maar staat er niet in. Speel één module twee keer en controleer dat alleen de hoogste score telt (TK-28).

---

## 🔎 Nog te toetsen

| # | Wat | Hoe te checken | Wie |
|---|---|---|---|
| 1 | Telt een later aangemaakt leaderboard de scores mee die vóór het aanmaken, maar binnen de scoreperiode zijn gehaald? | Met een speleraccount een module spelen, daarna een leaderboard aanmaken met een scoreperiode die het speelmoment omvat, en kijken of de score erin staat | 4Growth |
| 2 | Wat zit er precies in het XP-totaal in het profiel van de speler? | Een speleraccount in twee campagnes laten spelen en het profiel naast de campagnes leggen | 4Growth |
| 3 | Ziet een speler zonder het label het leaderboard, zonder er zelf in te staan? | Met een speleraccount zonder het label de pagina Leaderboards openen | 4Growth |
| 4 | Welke bonuspunten tellen mee naast die van achievements, en over welke periode? | Een battle spelen binnen de scoreperiode en het leaderboard vergelijken | 4Growth |

---

*Grondslag: LearnStrike-platform, stand april 2026 · het optellen van scores over campagnes en de plek in de spelersnavigatie geverifieerd door 4Growth op 30-08-2026 · de werking van labels gecorrigeerd op 28-11-2026 (in de praktijk nog te bevestigen, zie Nog te toetsen, punt 3) · de tijdweergave, de telling per module en het gedrag van een beheerder die geen lid is, aangevuld op 28-11-2026 en vastgesteld door 4Growth in november 2026 in de live omgeving. Verwante kaarten: TK-05 (labels), TK-06 (campagne, scorebord aan/uit), TK-14 (toernooi), TK-21 (spelersdashboard), TK-23 (exports), TK-27 (organisatie onder een reseller), TK-28 (testen als speler).*
