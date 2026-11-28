---
type: Runbook
title: "TK-27 Organisatie onder een reseller aanmaken & nalopen"
description: "Zo maak je als reseller een nieuwe organisatie aan met een kopie van je campagnes, en loop je na wat niet vanzelf meekomt."
tags: [taakkaart, organisatie, nl]
timestamp: 2026-11-28
lifecycle: active
---

# 🏢 Taakkaart TK-27 — Organisatie onder een reseller aanmaken & nalopen

> **Voor game managers met de rol Reseller.** Zo maak je een nieuwe organisatie aan met een kopie van je campagnes, en loop je na wat niet vanzelf meekomt.
> **Status:** v1.0 · 28-11-2026 · onderdeel LearnStrike Kennisbank · taal: NL.

---

**Een nieuwe organisatie krijgt je campagnes mee, maar niet alles eromheen.** Als reseller maak je voor elke klant of elk team een eigen organisatie aan en laat je de campagnes van je bronorganisatie kopiëren. Leaderboards, labels op campagnes, het certificaatontwerp en daily challenges komen niet mee. Deze kaart geeft de volgorde en de checklist waarmee je dat opvangt.

---

## 📌 Highlights

| | |
|---|---|
| **Waar** | **Admin → Organisaties** → een organisatie toevoegen. Bij het aanmaken: blok **Resources kopiëren** met de keuzes **Campagnes** en **Dashboard tegels** |
| **Wanneer inzetten** | Eén traject voor meerdere klanten of teams, elk in een eigen omgeving met een eigen ranglijst |
| **Wat je nodig hebt** | De rol Reseller, en een bronorganisatie waarin alles af en getest is |
| **Wat meekomt** | Campagnes met hun instellingen (ook toernooitijden en het vinkje voor het certificaat), challenges, modules, achievements en de koppeling naar de microgames |
| **Wat níet meekomt** | **Labels** op campagnes · **Thema → Weergave** · **leaderboards** · het **certificaatontwerp** · **daily challenges** · **logo** en **tijdzone** van de organisatie |
| **Rechten** | Rol Reseller, 2FA actief. Of jouw organisatie reseller is, regelt 4Growth |

---

## 🚀 Stappenplan

**A. Vóór het kopiëren: de bron af**

1. Maak in de bronorganisatie alles af: teksten, modules, toernooi-instellingen, het vinkje voor het certificaat. Na het kopiëren moet je elke wijziging in elke organisatie apart doen.
2. Loop de bron na op lege, dubbele en verouderde teksten. Werk je met een AI-assistent, laat hem dan de skill [tekst-audit](../../skills/tekst-audit/SKILL.md) volgen.
3. Test de bron als speler (TK-28).
4. Spreek een moment af waarna de inhoud niet meer verandert. Dat moment is het kopiëren.

**B. Eerst één organisatie**

5. Ga naar **Admin → Organisaties** en voeg één organisatie toe. Vink onder **Resources kopiëren** **Campagnes** aan, en **Dashboard tegels** als je het startscherm ook wilt overnemen.
6. Loop in die eerste organisatie de checklist hieronder af en zet goed wat ontbreekt.
7. Speel als speler in die organisatie, met een speleraccount per doelgroep (TK-28). Klopt wat elke doelgroep ziet? Staat de score op het leaderboard?
8. Schrijf op wat je moest herstellen. Dat is je werklijst voor de rest.

**C. Daarna de rest**

9. Maak pas nu de overige organisaties aan.
10. Loop per organisatie dezelfde checklist af. Zijn het er veel, dan kan een AI-assistent dit in bulk doen met de skill [veilig-bulkwerk](../../skills/veilig-bulkwerk/SKILL.md): eerst een proef op één organisatie, daarna de rest, en achteraf alles opnieuw inlezen.
11. Tel op de dag vóór de start per organisatie of de leaderboards bestaan en de labels op de campagnes staan.

---

## ✅ Checklist per organisatie

- [ ] **Labels op elke campagne** opnieuw gezet. Zonder label ziet iedereen alle campagnes, ook die van een andere doelgroep (TK-05, TK-06)
- [ ] **Thema → Weergave** gelijk aan de bron (licht of donker). Bij een verkeerde weergave kunnen teksten wegvallen tegen de achtergrond
- [ ] **Leaderboards** aangemaakt: naam, campagnes, labels en scoreperiode (TK-20). Heb je een ranglijst per doelgroep, dan is dat er één per doelgroep
- [ ] **Certificaatontwerp** overgezet. De nieuwe organisatie begint met het standaardcertificaat van het platform (TK-22)
- [ ] **Toernooimodus** en tijden nagekeken. Die komen mee met de campagne, maar controleer ze (TK-14)
- [ ] **Daily challenges** opnieuw gepland (TK-17)
- [ ] **Logo** en **tijdzone** van de organisatie ingesteld
- [ ] Als speler gekeken: juiste campagnes per doelgroep, score komt op het leaderboard

---

## ⭐ Gouden regels & veelgemaakte fouten

- **Maak de organisaties ruim op tijd aan.** Reken op twee weken vóór de start. Het nalopen kost per organisatie tijd, en bij veel organisaties loopt dat snel op.
- **Controleer de eerste kopie vóór je de rest maakt.** Wat in de eerste ontbreekt, ontbreekt straks in alle.
- **Na het kopiëren is elke wijziging een wijziging per organisatie.** Een tikfout in de bron herstel je daarna in elke kopie apart. Zet de inhoud dus op slot vóór je kopieert.
- **Het vinkje voor het certificaat komt mee, het ontwerp niet.** Het ontwerp telt pas bij het downloaden en kan dus nog na de start worden overgezet. Het vinkje moet aan staan vóórdat spelers afronden (TK-22).
- **Maak leaderboards aan vóór de eerste speler speelt.** Of een later aangemaakt leaderboard eerdere scores alsnog meetelt, is nog niet vastgesteld (TK-20, punt 1). En zonder leaderboard zien spelers geen stand.
- **Test in een gekopieerde organisatie, niet alleen in de bron.** Juist de dingen die niet meekomen, zie je alleen in de kopie.

---

## 🔍 Klaar? Zo controleer je

Open één gekopieerde organisatie als speler, met een gewoon speleraccount per doelgroep (TK-28). Zie je alleen de campagnes van jouw doelgroep? Speel een module en kijk of je score op het juiste leaderboard komt. Rond een campagne af en download het certificaat: is het jouw ontwerp? Tel daarna in het Control Panel per organisatie de leaderboards.

---

## 🔎 Nog te toetsen

| # | Wat | Hoe te checken | Wie |
|---|---|---|---|
| 1 | Telt een later aangemaakt leaderboard eerdere scores binnen de scoreperiode mee? | Zie TK-20, punt 1 | 4Growth |

---

*Grondslag: LearnStrike-platform, stand november 2026 · wat wel en niet meekomt en de checklist vastgesteld door 4Growth in november 2026 in de live omgeving. Verwante kaarten: TK-05 (labels), TK-08 (campagne kopiëren), TK-14 (toernooi), TK-17 (daily challenge), TK-20 (leaderboard), TK-22 (certificaten), TK-28 (testen als speler).*
