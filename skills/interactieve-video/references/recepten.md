# Recepten: werkende JSON voor de HiHaHo-API

Alle recepten zijn getest tegen HiHaHo API v2 (december 2026). Draai ze met `scripts/hihaho.py`, eerst zonder `--apply` en dan pas mét. Tijden zijn in seconden.

## Algemeen

- **Batch.** Een batch-endpoint (`/question/batch`, `/interaction/batch`) verwacht een **kale JSON-lijst** als body, geen object eromheen. Bij succes antwoordt hij met HTTP 204, zonder ID's. Lees daarna de vragen of interacties opnieuw om de ID's te krijgen.
- **Geen update.** Een vraag of interactie bijwerken kan niet. Voeg de nieuwe versie toe en verwijder daarna de oude: `DELETE /video/<id>/question/<qid>` of `DELETE /video/<id>/interaction/<iid>` (met `--apply --allow-delete`).
- **`ref`** is een eigen kenmerk. Kies een leesbare naam (`q1_waarom`), dan herken je wat je hebt geplaatst.
- **Vragen zijn interacties.** In de lijst van interacties staan vragen ook, als type `question`.

## Studio-label en API-naam

Zo vertaal je wat de game manager in de Studio ziet naar de API (Nederlandse Studio, december 2026).

| Studio | API |
|---|---|
| Vraag Meerkeuze / Multiple Response / Open | `question`, `type`: `mc` / `mr` / `open` |
| Pauzescherm | interactie `pause` |
| Spring naar | interactie `jump_to` |
| Inhoud (inhoudsopgave) | interactie `chapter` |
| Ingevouwen beginnen | `should_start_collapsed` |
| Sluit het menu na navigeren naar het hoofdstuk | `should_collapse_after_menu_item_click` |
| Feedback inschakelen: Geen feedback / Feedback scherm / Directe feedback | `feedback_type`: `no_feedback` / `screen` / `direct` |
| Actie bij correct / fout antwoord | `action` met `correct` en `incorrect` (bij `mr`), of `action` per antwoord |
| Speel verder | action `continue_playing` |
| Spring naar specifieke tijd in video | action `jump` met `time` |
| Plaats antwoorden in willekeurige volgorde | `should_shuffle_answers` |
| Te behalen punten | `points` |
| Rubrieken bij een open vraag | `evaluation_rubrics` |
| Percentage punten om te slagen | niet in de API, alleen in de Studio |

## Meerkeuze met een sprong per antwoord

`POST /video/<id>/question/batch`

```json
[
  {
    "type": "mc",
    "ref": "q2_percentage",
    "active_at": 98.9,
    "points": 1,
    "text": "Hoeveel procent van de organisaties oefent niet jaarlijks?",
    "feedback_type": "no_feedback",
    "should_shuffle_answers": false,
    "answers": [
      {"text": "Ongeveer 20%", "is_correct": false, "action": {"type": "jump", "time": 108.1}},
      {"text": "Ongeveer 40%", "is_correct": false, "action": {"type": "jump", "time": 108.1}},
      {"text": "Ongeveer 60%", "is_correct": true,  "action": {"type": "jump", "time": 99.9}},
      {"text": "Ongeveer 80%", "is_correct": false, "action": {"type": "jump", "time": 108.1}}
    ]
  }
]
```

Zonder vertakking: laat `action` per antwoord weg of geef `{"type": "continue_playing"}`, en kies `feedback_type` `screen` (feedbackscherm) of `direct`. Per antwoord kun je dan een `feedback`-tekst meegeven.

## Meerdere antwoorden goed, met een sprong voor goed en fout

Bij `mr` staat de actie op de vraag. Elk antwoord heeft ook een actie nodig; geef daar `continue_playing`.

```json
[
  {
    "type": "mr",
    "ref": "q1_waarom_oefenen",
    "active_at": 44.6,
    "points": 1,
    "text": "Door regelmatig te oefenen leren wij… Kies alles wat klopt.",
    "feedback_type": "no_feedback",
    "should_shuffle_answers": true,
    "action": {
      "correct":   {"type": "jump", "time": 45.6},
      "incorrect": {"type": "jump", "time": 70.1}
    },
    "answers": [
      {"text": "Veilig en snel ontruimen",       "is_correct": true,  "action": {"type": "continue_playing"}},
      {"text": "De juiste vluchtroutes gebruiken", "is_correct": true, "action": {"type": "continue_playing"}},
      {"text": "Zo snel mogelijk naar je auto",  "is_correct": false, "action": {"type": "continue_playing"}}
    ]
  }
]
```

## Spring naar (onzichtbare sprong)

`POST /video/<id>/interaction/batch`. Zodra de video bij `start_time` komt, springt hij naar `time`. Zet de sprong ongeveer 0,05 seconde vóór het einde van het fragment.

```json
[
  {"type": "jump_to", "ref": "skip_marker_1", "title": "skip_marker_1", "start_time": 38.5,  "action": {"type": "jump", "time": 39.6}},
  {"type": "jump_to", "ref": "fout_naar_uitleg", "title": "fout_naar_uitleg", "start_time": 74.13, "action": {"type": "jump", "time": 52.5}}
]
```

Een sprong terug in de tijd mag: zo laat je de foutroute daarna alsnog door de uitleg lopen.

## Pauzescherm met opmaak die de player toont

De player toont opmaak alleen binnen een `div` met de klasse `rich-text`, met inline stijl per tekstblok.

```json
[
  {
    "type": "pause",
    "ref": "start",
    "title": "Start: voorspel de regel",
    "start_time": 3.0,
    "content_mode": "text",
    "continue_button_display_mode": "text_only",
    "text": "<div class=\"rich-text\"><p style=\"text-align: center;\"><span style=\"font-family: Roboto, sans-serif; font-size: 34px; color: rgba(255,255,255,1);\"><strong>Voorspel de regel!</strong></span></p><p style=\"text-align: center;\"><span style=\"font-family: Roboto, sans-serif; font-size: 20px; color: rgba(255,255,255,1);\">Bij elke situatie raad je eerst wat de regel is.</span></p></div>",
    "style": {
      "top": "18%", "left": "15%", "width": "70%", "height": "64%",
      "background_color": "rgba(0,70,140,0.94)",
      "border_radius": 16, "padding_top": 24, "padding_bottom": 24,
      "align_items": "center"
    }
  }
]
```

Vervang `background_color` door de hoofdkleur van het thema of van de video.

## Inhoudsopgave, ingevouwen

```json
[
  {
    "type": "chapter",
    "ref": "menu",
    "title": "Inhoud",
    "start_time": 0,
    "end_time": 116.8,
    "should_start_collapsed": true,
    "should_collapse_after_menu_item_click": true,
    "chapters": [
      {"title": "Start",      "start_time": 0,   "end_time": 8},
      {"title": "Hoofdstuk 1", "start_time": 8,  "end_time": 50},
      {"title": "Afsluiting", "start_time": 50,  "end_time": 116.8}
    ]
  }
]
```

Hoofdstukken mogen niet overlappen en het laatste eindigt op de duur van de video.

## AI-taken van HiHaHo

`POST /video/<id>/ai-task`, daarna `GET /video/<id>/ai-task` tot de status `succeeded` of `failed` is.

```json
{"task_type": "transcribe"}
```

```json
{"task_type": "generate_open_questions", "user_input": {"question_difficulty": "medium", "question_type_preference": "mix"}}
```

```json
{"task_type": "generate_chapters", "user_input": {"chapter_density": "default"}}
```

## Naam bijwerken

`PUT /video/<id>`

```json
{"display_name": "Mijn video_Bewerkt1"}
```

## Teruglezen

```
python hihaho.py GET /video/<id>/question
python hihaho.py GET /video/<id>/interaction
python hihaho.py GET /video/<id>/subtitles
```

Vergelijk aantallen, tijden en sprongdoelen met je voorstel.
