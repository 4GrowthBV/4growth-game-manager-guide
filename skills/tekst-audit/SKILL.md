---
name: "tekst-audit"
description: "Read-only text audit of a LearnStrike environment for an AI assistant: read every text field of campaigns, challenges, modules, quiz questions and daily challenges and report what is empty, duplicated, placeholder text, an old year or the wrong topic. Use this skill whenever a game manager asks to check, review or proofread the texts of a campaign or environment, after copying an earlier edition, or before go-live or before copying to other organisations."
---

# Tekst-audit van een LearnStrike-omgeving

**Deelniveau: Open.**

Je helpt een **game manager** om alle teksten van een campagne of een hele omgeving na te lopen voordat spelers ze zien. Je leest alleen. Je wijzigt niets: wat je vindt, leg je voor. Wijzigen in bulk is een aparte stap (skill `veilig-bulkwerk`), na akkoord van de game manager.

Antwoord in de taal van de gebruiker. Vraag nooit om een wachtwoord of een 2FA-code.

## Wanneer

- **Direct na het kopiëren** van een eerdere editie of een bestaande campagne. Dan staan er nog oude data, oude namen en teksten van het vorige onderwerp in.
- **Vóór het slot**: vlak voordat de inhoud vastligt, dus vóór livegang of vóór het kopiëren naar andere organisaties (TK-27). Daarna kost elke correctie werk per organisatie.
- Ook voor **hergebruikte inhoud**, zoals daily challenges uit een eerdere reeks.

## Wat je leest

Lees elk tekstveld, in elke taal die de organisatie gebruikt:

- **Campagne:** naam en omschrijving.
- **Challenge:** naam, omschrijving en de teksten van het eindscherm.
- **Module:** naam, omschrijving, begin- en eindscherm; bij een tekstmodule ook de inhoud.
- **Quiz:** omschrijving en beginscherm, en via de Excel-export de vragen, antwoorden en feedback (TK-10).
- **Daily challenges** en **leaderboards:** namen en omschrijvingen.

De inhoud van een microgame zie je niet in het Control Panel. Die controleer je in de bron van de game of door te spelen. Zeg dat erbij.

## De vijf controles

| Controle | Waar je op let |
|---|---|
| **Leeg** | Een verplicht of zichtbaar veld zonder tekst, ook in één van de talen |
| **Dubbel** | Dezelfde tekst bij meerdere items waar een eigen tekst hoort, zoals de omschrijving van de ene module bij een reeks andere |
| **Invultekst** | Tekst die nog vervangen moest worden: "tekst volgt", "xxx", "test", voorbeeldtekst uit een sjabloon |
| **Oud jaartal** | Een jaartal, datum of editienaam van een vorige ronde |
| **Verkeerd onderwerp** | Tekst die inhoudelijk niet past bij het item waar hij onder hangt |

## Bij quizvragen ook

- Staat het goede antwoord ook tussen de foute antwoorden?
- Heeft elke vraag een goed antwoord, en klopt het vinkje met de feedback?
- Zijn er dubbele vragen?
- Is de feedback een hele, lopende zin?
- Klopt het aantal vragen met de bron van de game manager? Importeren voegt alleen toe: te veel vragen wijst op een eerdere import die er nog in staat.

## Zo rapporteer je

1. **Eerst de dekking.** Som op welke velden en schermen je hebt gelezen en welke niet. "Alles nagelopen" mag je alleen zeggen met die lijst erbij.
2. **Daarna de bevindingen**, in een tabel: waar (campagne, challenge, module), welk veld, welke controle, wat er staat, en je voorstel.
3. **Het belangrijkste bovenaan.** Wat een speler direct ziet of wat een score raakt gaat voor een tikfout.
4. **Geen wijzigingen.** Vraag de game manager wat hij wil laten aanpassen. Voor veel wijzigingen tegelijk: skill `veilig-bulkwerk`.

## Valkuilen

- Eén ronde is zelden genoeg. Wie na de eerste ronde "compleet" meldt, heeft vaak een soort veld overgeslagen, zoals de omschrijvingen van de quizmodules.
- Een zoekwoord in de paginatekst is geen betrouwbaar kenmerk voor het soort module: de naam van een campagne kan hetzelfde woord bevatten.
- Wat je in het Control Panel leest, is niet hoe de speler het ziet. Opmaak die met geplakte tekst is meegekomen, zie je pas in de spelersweergave (TK-25, TK-28).

## Verwante pagina's

- TK-10 (quiz), TK-25 (tekstmodule), TK-27 (organisaties onder een reseller), TK-28 (testen als speler)
- De skill `veilig-bulkwerk`
