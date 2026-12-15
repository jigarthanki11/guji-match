# Little Learners: Gujarati Match

A touch-first Flutter game that teaches toddlers Gujarati words. Each word is a
two-piece picture puzzle: drag the left and right halves of the picture into
place, and the app celebrates and says the word in Gujarati.

## What's in the app

- **Free:** 12 words in 2 categories, Animals (પ્રાણીઓ) and Fruits (ફળો)
- **Paid:** 195 more words in 13 categories, with a one-time in-app purchase
  through the App Store or Google Play: Pets, Vegetables, Food, Colours, Shapes,
  Transport, Actions, Body, Around the house, Bedroom, Bathroom, Buildings and
  Weather. No account is needed. See
  [`docs/IN_APP_PURCHASES.md`](docs/IN_APP_PURCHASES.md).
- **Two ways to learn:** English speakers learning Gujarati (the default), or
  Gujarati speakers learning English. Chosen in the parent area.
- **Harder puzzles:** 2, 3 or 4 pieces, which grow as a child finishes a category
- **Parent area:** behind a grown-up check, with sound, difficulty, categories, purchases and reset
- **Gentle gameplay:** wrong drops softly bounce back, with no penalty
- **Hints:** a faint outline shows what to build, and the pieces bob in the tray to invite a drag
- **Celebration:** tick, confetti and the word shown large in Gujarati, with transliteration and English
- **Pronunciation:** spoken with the device's or browser's text-to-speech; you can add your own recordings (see below)
- **Saved progress:** stars on the home screen, and the game resumes at the next unfinished word
- **Layouts:** phones and tablets, in portrait and landscape

See [`docs/PLAN.md`](docs/PLAN.md) for the product plan and roadmap.

## Running

Requires Flutter 3.27 or newer.

```bash
flutter pub get
flutter run
```

To run the tests:

```bash
flutter test
```

## Adding word recordings

Put `<word id>.mp3` files in `assets/audio/words/` (for example `dog.mp3` or
`mango.mp3`). A recording plays instead of text-to-speech for its word. The word
ids are listed in `lib/data/words.dart`.

English recordings, for **Learn English**, go in `assets/audio/words/en/`.

Without a recording, the app uses a text-to-speech voice:

- a Gujarati voice if the device or browser has one (Android usually does, as
  does Microsoft Edge);
- otherwise a Hindi voice, given the word in the Devanagari script, which
  sounds close (iPhone, iPad, Safari and Chrome on a computer have Hindi
  voices but usually no Gujarati one);
- otherwise the word is shown but not spoken.

The parent area says which of these the device is using.

## Adding words

1. Add an original square SVG to `assets/images/<id>.svg`. Keep the subject
   centred, so that both halves are recognisable.
2. Add a `Word(...)` entry to a category in `lib/data/words.dart`. Set
   `premium: true` on a category to put it behind the unlock.

The pictures for every category except Animals and Fruits are drawn by
scripts in `tool/art/`, one file per category. Edit those scripts, then run `python3 tool/art/generate.py`.

## Project structure

```
lib/
  main.dart, app.dart                 bootstrap, theme, providers
  data/words.dart                     word and category catalogue
  services/audio_service.dart         sound effects, recordings, TTS
  services/progress_store.dart        saved progress (shared_preferences)
  features/home/                      category picker
  features/puzzle/                    puzzle logic, screens and widgets
assets/
  images/      original illustrations
  audio/sfx/   original synthesized sound effects
  audio/words/ optional per-word recordings
  fonts/       Baloo Bhai 2 (SIL Open Font License)
```
