---
type: Runbook
title: "TK-23 Inzichten (Insights) & exports"
description: "Zo volg je voortgang en resultaten van spelers, en haal je alle data als Excel-bestanden uit het platform."
tags: [taakkaart, inzicht, nl]
timestamp: 2026-11-28
lifecycle: active
---

# 🎯 Taakkaart TK-23 — Inzichten (Insights) & exports

> **Voor game managers.** Zo volg je voortgang en resultaten van spelers, en haal je alle data als Excel-bestanden uit het platform.
> **Status:** v1.1 · 28-11-2026 · onderdeel LearnStrike Kennisbank · taal: NL.

> ⚠️ **Let op:** dit onderdeel van LearnStrike is na april 2026 gewijzigd. Deze kaart wordt bijgewerkt. Twijfel je, mail support@4growth.com.

---

**Inzichten (Insights) is je meetstation.** Je klikt van campagne naar challenge naar module en ziet op elk niveau wie wat heeft gespeeld en gescoord. Voor rapportages exporteer je naar Excel — van één voortgangsoverzicht tot een totaalexport met alles erop en eraan.

---

## 📌 Highlights

| | |
|---|---|
| **Waar** | Control Panel → **Inzichten** |
| **Navigatie** | Per campagne → per challenge → per module; plus inzichten per gebruiker |
| **Exports** | Voortgang per campagne (XLSX) · survey-antwoorden (XLSX) · totaalexport (ZIP met 17 Excel-sheets) · leaderboard-stand (XLSX, via TK-20) |
| **Totaalexport** | Datumbereik kiezen → wordt op de achtergrond gemaakt → **de downloadlink komt per e-mail** en is **één uur geldig**. Vraag **één export tegelijk** aan |
| **Wanneer inzetten** | Voortgang bewaken tijdens een campagne, evaluatie na afloop, rapportage aan opdrachtgever |
| **Rechten** | Rol Manager (of hoger), 2FA actief |

⚠️ **Zie je de mail met de downloadlink niet, of staat er geen link in?** Sommige mailprogramma's blokkeren links in dit soort berichten. Dat gebeurt bijvoorbeeld in de lokaal geïnstalleerde Outlook-app, door een beveiligingsinstelling. Open dezelfde mail dan in de webversie van je mailprogramma — daar werkt de link wel.

---

## 🚀 Stappenplan

**A. Voortgang bekijken**

1. Open het **Control Panel** → **Inzichten**. Je ziet het overzicht met je campagnes.
2. Klik een **campagne** aan voor het detail, met een **voortgangsscherm**: wie is gestart, wie heeft afgerond. Hier zit een **Exporteren**-knop (XLSX).
   - **Inzichten telt spelers per module, geen speelbeurten.** Een speler die een module vijf keer speelt, telt één keer. Wil je het aantal speelbeurten weten, gebruik dan de totaalexport (ModuleSessions).
3. Klik door naar een **challenge** en vervolgens een **module** voor detailcijfers per onderdeel.
4. Voor één specifieke speler: ga naar **Gebruikers → [gebruiker] → inzichten** — voortgang en survey-antwoorden van die persoon.

**B. Survey-resultaten exporteren**

5. Open in Inzichten de betreffende survey-module. Je kunt twee exports maken:
   - **Geaggregeerd** — totalen per vraag, voor snelle analyse.
   - **Individuele antwoorden** — elk antwoord per speler, voor kwalitatieve analyse.
6. Let op de optie **"alleen laatste"** (only latest): dan telt per speler alleen het meest recente antwoord mee — handig als spelers de survey vaker mochten invullen.

**C. Totaalexport maken**

7. Ga in Inzichten naar **Exporteren** (het exportformulier, **Ruwe data exporteren**) en kies een **datumbereik** van maximaal één jaar.
8. Start de export. Deze wordt **op de achtergrond** gemaakt — bij grote datasets duurt dit even. Je hoeft niet op het scherm te blijven wachten.
   - **Vraag één export tegelijk aan** en wacht op de mail voordat je de volgende aanvraagt. Vraag je er meer dan ongeveer twee per minuut aan, dan gaan aanvragen verloren, zonder foutmelding. Heb je exports van meerdere organisaties nodig, doe ze dan één voor één.
9. Zodra de export klaar is, ontvang je een **e-mail met de downloadlink**. Zie je die link niet staan, open de mail dan via de webversie van je mailprogramma (zie de waarschuwing hierboven).
   - **De link is één uur geldig.** Download het bestand dus meteen.
   - **Blijft de mail uit?** Wacht een uur en vraag de export dan opnieuw aan. Lukt het daarna nog niet, mail support@4growth.com.
10. Het resultaat is een **ZIP met 17 Excel-sheets**, o.a.: GameProgress (campagnevoortgang), ModuleSessions (speelsessies per module), QuizAnswers, SurveyAnswers, QuestionnaireAnswers, Certificates, Achievements, Users, Challenges en Modules.

---

**Wat je in een export kunt tegenkomen**

- **Een verwijderd account** staat in de export met een code in plaats van een naam en e-mailadres. In het Control Panel telt dat account niet meer mee; je aantallen kunnen daardoor verschillen.
- **Dezelfde speler op twee plekken.** Een speler kan lid zijn van twee organisaties, en binnen één organisatie in meer dan één doelgroep spelen. Tel je spelers over organisaties of groepen heen, ontdubbel dan eerst.

---

## 💡 Wat gebruik je waarvoor?

| Doel | Pak dit |
|---|---|
| Voortgang bewaken tijdens de looptijd | Voortgangsscherm per campagne (+ export als momentopname) |
| Individuele speler helpen of aanspreken | Inzichten per gebruiker |
| Reflectie-/survey-uitkomsten evalueren | Survey-exports (geaggregeerd voor het overzicht, individueel voor de diepte) |
| Eindrapportage aan opdrachtgever | Totaalexport over de campagneperiode + leaderboard-export (TK-20) |
| Effect van één module beoordelen | Module-detail in Inzichten (bijv. ModuleSessions uit de totaalexport) |

---

## ⭐ Gouden regels & veelgemaakte fouten

- **Kies het datumbereik bewust.** Een te ruim bereik maakt de totaalexport traag en vervuilt je rapportage met oude data.
- **Houd je mailbox in de gaten na een totaalexport.** De link komt per mail en is één uur geldig; plan de export dus niet vlak voordat je offline gaat.
- **Eén export tegelijk.** Meerdere aanvragen kort na elkaar gaan verloren zonder dat je het merkt. Reken voor een reeks organisaties op één à twee minuten per export.
- **Bedenk vooraf welke cijfers je na afloop nodig hebt.** Inzichten telt spelers, de totaalexport bevat speelbeurten. Leg vóór de start vast wat je gaat rapporteren en hoe je telt.
- **Exporteer op vaste momenten.** Cijfers veranderen continu; spreek met je opdrachtgever een peildatum af en exporteer dan.
- **Privacy eerst.** Exports bevatten persoonsgegevens (namen, e-mail, antwoorden). Deel geaggregeerde cijfers waar het kan; deel individuele data alleen met wie het echt nodig heeft.
- **"Alleen laatste" bewust kiezen** bij surveys — anders tel je herhaal-invullingen dubbel.

---

## ✅ Checklist voor een rapportage

- [ ] Peildatum/datumbereik afgestemd met opdrachtgever
- [ ] Voortgangsexport per campagne gemaakt
- [ ] Survey-exports gemaakt (met bewuste keuze "alleen laatste")
- [ ] Totaalexport aangevraagd (één tegelijk), de mail ontvangen en binnen een uur gedownload
- [ ] ZIP gecontroleerd (openen de sheets?)
- [ ] Persoonsgegevens eruit gefilterd waar niet nodig
- [ ] Exports met persoonsgegevens na gebruik verwijderd, ook uit de downloads-map

---

## 🔍 Klaar? Zo controleer je

Open de geëxporteerde bestanden in Excel: kloppen de aantallen met wat je in het Inzichten-scherm ziet? Steekproef: zoek één testaccount op in GameProgress en vergelijk met de voortgang op het scherm.

---

*Grondslag: LearnStrike-platform, stand april 2026 · de levering van de downloadlink per e-mail en het blokkeergedrag van de lokale Outlook-app zijn geverifieerd door 4Growth op 30-08-2026 · het aanvragen één voor één, de geldigheid van de link, de telling op de pagina Inzichten en de bijzonderheden in een export aangevuld op 28-11-2026, vastgesteld door 4Growth in november 2026 in de live omgeving. Verwante kaarten: TK-11 (survey), TK-20 (leaderboard-export), TK-01 (gebruikers), TK-22 (certificaten/achievements in export).*
