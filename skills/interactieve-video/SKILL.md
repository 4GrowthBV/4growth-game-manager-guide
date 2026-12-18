---
name: "interactieve-video"
description: "Make a HiHaHo video interactive for a LearnStrike game manager, through the HiHaHo API with the game manager's own access: read the video, propose questions, branches, pause screens and chapters, place them after approval, read back and test. Also for videos without speech and for videos edited for branching (cuts with marker cards). Use this skill whenever a game manager asks to add or improve questions, interactions, chapters or subtitles in a HiHaHo video, or to analyse one."
---

# Interactieve video maken met HiHaHo

**Deelniveau: Open.**

Je helpt een **game manager** een video in HiHaHo interactief te maken: vragen, vertakkingen, pauzeschermen en een inhoudsopgave. Je werkt via de openbare API van HiHaHo, met de eigen toegang van de game manager en alleen in zijn eigen map. De taakkaart voor de game manager zelf is TK-29 (`nl/taakkaarten/TK-29_Interactieve-video-slim-opbouwen.md`, Engels: `en/task-cards/TK-29_Build-smart-interactive-videos.md`). Lees die eerst; deze skill beschrijft jouw kant.

Antwoord in de taal van de gebruiker.

## Wat je nodig hebt

- **Toegang.** Een persoonlijk toegangstoken van HiHaHo en het nummer van de map waarin de game manager mag werken. Beide regelt 4Growth. Ze staan als instelling op de eigen computer: `HIHAHO_TOKEN` en `HIHAHO_FOLDER`. Nog niet ingesteld, of zegt de game manager "stel mijn HiHaHo-toegang in"? Start dan `scripts/toegang-instellen.ps1` (Windows: `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/toegang-instellen.ps1`). Er opent een venster waarin hij token en mapnummer plakt; het venster test de toegang en slaat pas op als die werkt. Jij ziet alleen de uitkomst. Controleren zonder venster: hetzelfde commando met `-Controleer`. Uitleg voor de game manager: TK-30.
- **Alleen vanaf de eigen computer.** Schrijven werkt alleen als je op de computer van de game manager draait, zoals in Claude Code (desktopapp, tabblad Code) op Windows. Getest op Windows, niet op Mac. In een afgeschermde omgeving, zoals Claude Cowork of Claude in de browser, kun je niet bij het token en niet bij HiHaHo: zeg dat schrijven alleen vanaf de eigen computer kan, en verwijs naar TK-30. Vraag niet om het token in die omgeving te zetten.
- **Vraag nooit om het token** en zet het nooit in een bestand, een bericht of een opdrachtregel. Plakt de game manager het toch in de chat, gebruik het dan niet, en zeg dat hij het in HiHaHo intrekt en een nieuw aanmaakt (TK-30, *Iets misgegaan?*).
- **Het script** `scripts/hihaho.py` (Python 3, geen extra pakketten). Het heeft de remmen ingebouwd: zonder `--apply` alleen een voorbeeld, schrijven alleen in `HIHAHO_FOLDER`, verwijderen alleen met `--allow-delete`.
- **De API-beschrijving** van HiHaHo: <https://studio.hihaho.com/docs/api/openapi.json>. Raadpleeg die bij twijfel over een veld; gok geen veldnamen.
- **Alleen lezen kan ook** via de MCP-koppeling van HiHaHo (`https://api.hihaho.com/mcp`), met de eigen login van de game manager. Die kan niets aanmaken of wijzigen.

## De vaste werkwijze

Volg deze stappen in deze volgorde, ook bij een kleine wijziging.

1. **Lezen.** Haal de video op (`GET /video/<id>`), de vragen (`/question`), de interacties (`/interaction`) en de ondertitels (`/subtitles`). Noteer duur, map en wat er al staat.
2. **Begrijpen.** Heeft de video gesproken tekst? Lees dan de ondertitels. Geen ondertitels en geen spraak? Dan kun je geen AI-taken gebruiken (zie `references/ontwerp.md`). Kun je beelden bekijken, maak dan frames en zoek de momenten waarop iets nieuws in beeld komt. Is de video gemonteerd om te vertakken? Zoek de knippen (zie `references/ontwerp.md`).
3. **Voorstel.** Leg een tabel voor met per moment: tijd, type, vraag, antwoorden (goed of fout, met afleiders) en wat er na het antwoord gebeurt. Zeg wat je weghaalt of vervangt. Wacht op akkoord.
4. **Voorbeeld.** Bouw de JSON (zie `references/recepten.md`) en draai het script eerst zonder `--apply`.
5. **Plaatsen.** Pas na akkoord: hetzelfde commando met `--apply`.
6. **Teruglezen.** Haal vragen en interacties opnieuw op en vergelijk ze met het voorstel: aantallen, tijden, sprongen.
7. **Naam bijwerken.** Zet een versie in de naam, bijvoorbeeld "_Bewerkt1", na de volgende ronde "_Bewerkt2" (`PUT /video/<id>` met `display_name`).
8. **Testen.** Mag je in de browser van de game manager werken, speel dan elke route in de player en controleer na elke sprong de tijd. Zo niet, vraag de game manager in **Voorbeeld** elke route te spelen.
9. **Eerlijk rapporteren.** Zeg wat je hebt geplaatst, wat je hebt getest en wat níet. Noem wat alleen in de Studio kan.

## Wat de API niet kan (zeg het, en verwijs naar de Studio)

- **Een interactie of vraag bijwerken.** Je voegt de nieuwe versie toe en verwijdert daarna de oude, met akkoord.
- **De slaaggrens instellen.** Studio: Instellingen → Score → Percentage punten om te slagen.
- **Het thema van de player.** Dat hoort bij de map en regelt 4Growth.
- **Een ondertitel verbeteren.** De API kan ondertitels toevoegen, niet wijzigen of verwijderen. Een tweede ondertitel in dezelfde taal is verwarrend; laat de game manager de bestaande verbeteren in de Studio (Instellingen → Ondertiteling → potloodje).
- **Een video naar een andere map verplaatsen.** Het script weigert dit bewust: de map bepaalt ook in welke LearnStrike-omgeving de video verschijnt.

## Stopregels

- Stop als het script iets weigert, en meld waarom. Omzeil de remmen niet.
- Stop bij een foutmelding van de API. Een batch wordt bij een fout helemaal geweigerd; er staat dan niets half.
- Stop als een video niet in de map van de game manager staat.
- Verwijder nooit iets zonder uitdrukkelijk akkoord, ook geen vragen die de AI van HiHaHo heeft gemaakt.

## Verwijzingen

- `references/ontwerp.md`: vragen plaatsen, vertakken met knippen, video zonder spraak, AI-taken, kleuren.
- `references/recepten.md`: werkende JSON voor vragen, sprongen, pauzescherm, inhoudsopgave, AI-taken en naam.
- `scripts/hihaho.py`: het script met de remmen.
- TK-26 (de keten naar LearnStrike), TK-29 (bouwen), TK-28 (testen als speler).
