# Ontwerp: zo maak je een video echt interactief

## Vragen plaatsen

- **Vraag vóór de uitleg, niet erna.** Een vraag net vóór het moment waarop het antwoord in beeld of in de tekst komt, laat de speler voorspellen. Daarna ziet hij direct of hij gelijk had. Dat blijft beter hangen dan een vraag die terugkijkt.
- **Eén idee per vraag.** Kort, concreet, in de taal van de werkvloer.
- **Afleiders die echt verleiden.** Gebruik de misvattingen die mensen echt hebben ("even omhoog schuiven is genoeg"), geen onzinantwoorden. Geef bij elk antwoord een uitleg van één zin.
- **Meerdere antwoorden goed?** Gebruik een vraag met meerdere antwoorden (`mr`) en zeg in de vraag "Kies alles wat klopt".
- **Open vraag** voor toepassing of reflectie. Laat de AI van HiHaHo hem beoordelen met rubrieken: per criterium één zin die zegt wat een goed antwoord bevat.
- **Pauzescherm aan het begin** met de spelregel ("Voorspel de regel, haal jij 70%?") maakt de speler actief.
- **Inhoudsopgave** bij video's langer dan een minuut of twee, ingevouwen, zodat ze het beeld niet afdekt.

## Video met gesproken tekst: AI-taken

AI-taken start je met `POST /video/<id>/ai-task` en volg je met `GET /video/<id>/ai-task` tot de status `succeeded` of `failed` is. Een taak duurt meestal een paar minuten.

| Taak | Wat hij doet | Let op |
|---|---|---|
| `transcribe` | Maakt ondertitels in de taal van de video en stelt ook een titel voor | Eerst draaien; de andere taken bouwen erop |
| `generate_open_questions` | Maakt vragen, met rubrieken voor open vragen | Kies moeilijkheid (`easy`, `medium`, `hard`) en soort (`mix`, `open_only`, `multiple_choice_only`) |
| `generate_chapters` | Maakt een inhoudsopgave | Kies dichtheid (`fewer`, `default`, `more`) |
| `translate_subtitles` | Vertaalt ondertitels | Na `transcribe` |

- Vul eerst in de Studio **Doel** en **Leerdoel** in (Instellingen → Algemeen). De AI schrijft dan scherpere vragen.
- **Lees alles na.** AI-vragen komen soms op een onhandig moment, zoals midden in een feedbackfragment van een vertakte video. Ondertitels bevatten soms een verkeerd verstaan woord of een afkorting.

## Video zonder gesproken tekst

- `transcribe` faalt dan na enkele seconden, zonder duidelijke melding. Vragen en hoofdstukken kan de AI dan ook niet maken.
- Werk vanaf de beelden: maak frames (bijvoorbeeld elke twee seconden) en noteer wanneer een nieuwe regel, stap of situatie in beeld komt.
- Zet elke vraag één à twee seconden vóór dat moment.
- Hoofdstukken maak je zelf, op de overgangen tussen onderwerpen.

## Vertakken met knippen

Sommige video's zijn gemonteerd om te vertakken: vraag, dan een fragment voor goed, een fragment voor fout, en weer verder. Tussen de fragmenten staat vaak een **markeerkaart**: een effen beeld van ongeveer een seconde.

**Knippen vinden**
1. Zoek beeldwissels, bijvoorbeeld met ffmpeg: `ffmpeg -i video.mp4 -vf "select=gt(scene\,0.3),showinfo" -f null -`. Markeerkaarten geven twee wissels vlak na elkaar (begin en einde van de kaart).
2. Zoek stiltes: `ffmpeg -i video.mp4 -af silencedetect=noise=-35dB:d=0.8 -f null -`.
3. Leg beide naast de ondertitels. Zinnen als "Heel goed", "Dat is correct" horen bij goed; "Helaas", "Bijna goed" horen bij fout.
4. Maak een tabel van de fragmenten: begin, einde, inhoud, route.

**Routes bouwen**
- Zet de vraag op de markeerkaart vóór de feedbackfragmenten, met `feedback_type: no_feedback`: de video geeft de feedback zelf.
- Meerkeuze (`mc`): geef elk antwoord een eigen actie, een sprong naar het goed- of foutfragment.
- Meerdere antwoorden (`mr`): zet de actie op de vraag, met `correct` en `incorrect`. De API vraagt ook bij elk antwoord een actie; geef daar `continue_playing`.
- Zet aan het einde van elk fragment een `jump_to` naar het volgende stuk van de route, zodat de speler het fragment van de andere route niet ziet.
- Spring ook over elke markeerkaart heen. Spring naar ongeveer 0,05 seconde na het begin van het volgende fragment en zet de sprong ongeveer 0,05 seconde vóór het einde.
- Zegt het foutfragment iets als "alle antwoorden zijn goed", laat de route dan daarna door de uitleg lopen, zodat de speler hoort wat goed was.
- Laat in de Studio **Bereken de score op basis van alle vragen in de video** uit; dan tellen alleen beantwoorde vragen.

**Testen**
Speel elke route. In de player kun je met JavaScript de tijd van het video-element lezen (`document.querySelector('video').currentTime`) en zo nagaan of een sprong goed landt.

## Kleuren en thema

- Het thema van de map bepaalt de kleuren van knoppen, vragen, de playerbalk en het menu. Je stelt het niet per video in.
- Geef eigen interacties (pauzescherm, tekst) de hoofdkleur van het thema, of de hoofdkleur van de video zelf. Wit op een donkere, iets doorschijnende achtergrond is altijd goed leesbaar.
- Het standaardthema van HiHaHo is donker: playerbalk en vraagscherm `#043348`, knop `#198253`, accent `#29A96E`, tekst wit.
